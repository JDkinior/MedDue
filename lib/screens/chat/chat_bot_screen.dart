import 'dart:async';
import 'dart:isolate';
import 'dart:ui' as ui;
import 'package:meditime/models/chat_message.dart';
import 'package:meditime/screens/shared/midi_opciones_page.dart';
import 'package:meditime/services/chat_follow_up_suggester.dart';
import 'package:meditime/widgets/chat/chat_bubble.dart';
import 'package:meditime/widgets/chat/midi_report_sheet.dart';
import 'package:meditime/widgets/chat/ai_glow_widgets.dart';
import 'package:meditime/widgets/glass_surface.dart';
import 'package:meditime/widgets/frosted_drawer_backdrop.dart';
import 'package:meditime/widgets/frosted_glass_bottom_sheet.dart';
import 'package:meditime/widgets/midi_blinking_icon.dart';
import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

// Services, Notifiers, Theme
import 'package:meditime/services/gemini_service.dart';
import 'package:meditime/services/voice_service.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/firestore_service.dart';
import 'package:meditime/services/treatment_service.dart';
import 'package:meditime/models/tratamiento.dart';
import 'package:meditime/models/treatment_form_data.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/services/notification_service.dart';
import 'package:meditime/widgets/drug_interaction_dialog.dart';
import 'package:meditime/repositories/treatment_repository.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/models/caregiver_profile.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/widgets/modern_app_bar.dart';
import 'package:meditime/widgets/modern_content_fade.dart';
import 'package:meditime/core/caregiver_l10n.dart';
import 'package:meditime/core/subscription_guard.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/notifiers/profile_notifier.dart';
import 'package:meditime/services/ai_quota_service.dart';
import 'package:meditime/screens/subscription/subscription_page.dart';
import 'package:meditime/core/app_icons.dart';

CaregiverProfile? _getActiveCaregiverProfile(BuildContext context) {
  try {
    final prefNotifier = context.read<PreferenceNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final isAnimal = prefNotifier.isAnimalMode;
    return (caregiverNotifier.isCaregiverModeActive || isAnimal)
        ? caregiverNotifier.getEffectiveActiveProfile(isAnimalMode: isAnimal)
        : null;
  } catch (_) {
    return null;
  }
}

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  static const String routeName = '/chatbot';

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _messageController = TextEditingController();
  final FocusNode _inputFocusNode = FocusNode();
  int _inputGlowTrigger = 0;
  final TextEditingController _historySearchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();
  final Random _random = Random();
  String _historySearchQuery = '';
  final ValueNotifier<bool> _showScrollToBottomNotifier =
      ValueNotifier<bool>(false);
  int _generationToken = 0;
  int _quotaRefreshTick = 0;

  final List<_ChatMessage> _messages = <_ChatMessage>[
    _ChatMessage(
      text:
          '¡Hola! Soy Midi, tu asistente virtual de MedDue. Estoy aquí para ayudarte a organizar tus medicamentos, recordarte tus dosis o responder cualquier duda que tengas sobre la aplicación. ¿En qué te puedo ayudar hoy?',
      isUser: false,
    ),
  ];

  String? _currentChatId;
  Stream<QuerySnapshot>? _chatSessionsStream;
  String? _lastStreamUserId;

  bool _isGenerating = false;
  bool _hasText = false;
  final ValueNotifier<bool> _isBlinkingNotifier = ValueNotifier<bool>(false);
  final GlobalKey _chatBackdropKey = GlobalKey();
  final ValueNotifier<ui.Image?> _chatBackdropImage = ValueNotifier<ui.Image?>(null);
  bool _capturingChatBackdrop = false;
  bool _isRecording = false;
  bool _isTranscribing = false;
  bool _wasLastInputVoice = false;
  Timer? _blinkTimer;
  VoiceService? _voiceService;
  String? _activeModeKey;
  MidiVariant? _manualVariantOverride;
  MidiVariant? _lastAppVariant;

  @override
  void initState() {
    super.initState();
    _messageController.addListener(_handleInputChanged);
    _scrollController.addListener(_handleScrollChanged);
    _historySearchController.addListener(_handleHistorySearchChanged);
    _scheduleBlink();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _triggerInputGlow();
    });
  }

  void _triggerInputGlow() {
    if (!mounted) return;
    setState(() => _inputGlowTrigger++);
  }

  void _handleScrollChanged() {
    if (!_scrollController.hasClients) return;
    final distanceFromBottom =
        _scrollController.position.maxScrollExtent - _scrollController.offset;
    final shouldShow = distanceFromBottom > 180;
    if (shouldShow != _showScrollToBottomNotifier.value) {
      _showScrollToBottomNotifier.value = shouldShow;
    }
  }

  void _handleHistorySearchChanged() {
    final q = _historySearchController.text.trim().toLowerCase();
    if (q != _historySearchQuery) {
      setState(() => _historySearchQuery = q);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final appVariant = MidiVariant.resolve(context, listen: false);
    if (_lastAppVariant != null && _lastAppVariant != appVariant) {
      // Follow automatic app mode when the user switches mode elsewhere
      _manualVariantOverride = null;
    }
    _lastAppVariant = appVariant;

    final variant = _effectiveVariant(listen: false);
    final activeProfile = _effectiveActiveProfileFor(variant);

    final currentModeKey = '${variant.name}_${activeProfile?.id ?? "general"}';

    final bool isFreshMount = _activeModeKey == null && _currentChatId == null;
    final bool modeChanged = _activeModeKey != null && _activeModeKey != currentModeKey;
    if (isFreshMount) {
      context.read<GeminiService>().clearHistory();
    } else if (modeChanged) {
      // Clear conversation and AI history when switching modes to prevent cross-mode leakage
      _voiceService?.stopSpeaking();
      final geminiService = context.read<GeminiService>();
      geminiService.clearHistory();
      _currentChatId = null;
      _messages.clear();
      _messages.add(_ChatMessage(text: '', isUser: false));
    }
    _activeModeKey = currentModeKey;

    if ((_messages.length == 1 && !_messages[0].isUser) || modeChanged) {
      _messages[0] = _ChatMessage(
        text: _buildWelcomeText(variant),
        isUser: false,
      );
    }

    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;
    if (user != null && user.uid != _lastStreamUserId) {
      _lastStreamUserId = user.uid;
      final firestoreService = Provider.of<FirestoreService>(context, listen: false);
      _chatSessionsStream = firestoreService.getChatSessionsStream(user.uid);
    } else if (user == null) {
      _lastStreamUserId = null;
      _chatSessionsStream = null;
    }
  }

  void _clearChatBackdrop() {
    final prev = _chatBackdropImage.value;
    _chatBackdropImage.value = null;
    prev?.dispose();
  }

  Future<void> _captureChatBackdrop() async {
    if (_capturingChatBackdrop) return;
    _capturingChatBackdrop = true;
    try {
      final image = await captureBlurredBackdrop(_chatBackdropKey);
      if (!mounted) {
        image?.dispose();
        return;
      }
      final prev = _chatBackdropImage.value;
      _chatBackdropImage.value = image;
      prev?.dispose();
    } finally {
      _capturingChatBackdrop = false;
    }
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _isBlinkingNotifier.dispose();
    _clearChatBackdrop();
    _chatBackdropImage.dispose();
    _voiceService?.dispose();
    _messageController.removeListener(_handleInputChanged);
    _messageController.dispose();
    _inputFocusNode.dispose();
    _historySearchController.removeListener(_handleHistorySearchChanged);
    _historySearchController.dispose();
    _scrollController.removeListener(_handleScrollChanged);
    _scrollController.dispose();
    _showScrollToBottomNotifier.dispose();
    super.dispose();
  }

  void _handleInputChanged() {
    final hasText = _messageController.text.trim().isNotEmpty;
    if (_hasText != hasText) {
      setState(() => _hasText = hasText);
    }
  }

  void _scheduleBlink() {
    final waitMs = 2200 + _random.nextInt(3800);
    _blinkTimer = Timer(Duration(milliseconds: waitMs), () {
      if (!mounted) {
        return;
      }
      _isBlinkingNotifier.value = true;
      _blinkTimer = Timer(const Duration(milliseconds: 150), () {
        if (!mounted) {
          return;
        }
        _isBlinkingNotifier.value = false;
        _scheduleBlink();
      });
    });
  }

  Future<void> _scanPrescription() async {
    _inputFocusNode.unfocus();
    final l10n = AppLocalizations.of(context);
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const AppIcon(icon: HugeIcons.strokeRoundedCamera01),
              title: Text(l10n?.chatBotTakeRecipePhoto ?? 'Foto de receta o caja'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const AppIcon(icon: HugeIcons.strokeRoundedImage01),
              title: Text(l10n?.chatBotSelectFromGallery ?? 'Seleccionar de la Galería'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source == null) return;

    final pickedFile = await _picker.pickImage(
      source: source,
      maxWidth: 1280,
      maxHeight: 1280,
      imageQuality: 80,
    );
    if (pickedFile == null) return;
    if (!mounted) return;

    setState(() {
      _messages.add(_ChatMessage(
        text: 'Analizando tu receta o medicamento... 🔍 Un momento por favor.',
        isUser: false,
        isStreaming: true,
      ));
    });
    _scrollToBottom();

    final loadingMessageIndex = _messages.length - 1;

    try {
      final geminiService = context.read<GeminiService>();
      final bytes = await pickedFile.readAsBytes();
      final base64Image = await Isolate.run(() => base64Encode(bytes));
      final extension = pickedFile.path.split('.').last.toLowerCase();
      final mimeType = extension == 'png' ? 'image/png' : 'image/jpeg';
      final result = await geminiService.analyzePrescriptionImage(base64Image, mimeType);

      if (result != null) {
        final parsedData = {
          'nombreMedicamento': result['nombreMedicamento'] ?? '',
          'presentacion': result['presentacion'] ?? '',
          'dosisPorToma': int.tryParse(result['dosisPorToma']?.toString() ?? '') ?? 1,
          'intervaloDosis': int.tryParse(result['intervaloDosis']?.toString() ?? '') ?? 8,
          'duracion': int.tryParse(result['duracion']?.toString() ?? '') ?? 7,
          'notas': result['notas'] ?? '',
          'isSaved': false,
        };

        setState(() {
          _messages.removeAt(loadingMessageIndex);
          _messages.add(_ChatMessage(
            text: AppLocalizations.of(context)?.chatRxAnalyzedPrompt ??
                'He analizado tu receta. Por favor, confirma los datos extraídos para poder guardarla:',
            isUser: false,
            prescriptionData: parsedData,
          ));
        });
      } else {
        throw Exception('No se pudo extraer información.');
      }
    } catch (e) {
      setState(() {
        _messages[loadingMessageIndex] = _ChatMessage(
          text: AppLocalizations.of(context)?.chatRxExtractFailed ??
              'No logré extraer la información de la receta. Por favor, asegúrate de que la foto sea clara e inténtalo de nuevo, o escribe los datos.',
          isUser: false,
        );
      });
    }
    _scrollToBottom();
  }

  void _sendSuggestion(String promptText) {
    _messageController.text = promptText;
    _sendMessage();
  }

  CaregiverProfile? _getActiveProfile() => _getActiveCaregiverProfile(context);

  MidiVariant _effectiveVariant({bool listen = false}) =>
      _manualVariantOverride ?? MidiVariant.resolve(context, listen: listen);

  List<MidiVariant> _availableVariants({bool listen = false}) {
    bool canFamily = false;
    bool canPatients = false;
    bool canVet = false;
    try {
      final sub = listen
          ? context.watch<SubscriptionNotifier>()
          : context.read<SubscriptionNotifier>();
      canFamily = sub.canUseCaregiverFamiliar;
      canPatients = sub.canUseCaregiverClinical;
      canVet = sub.canUseAnimalMode;
    } on ProviderNotFoundException {
      // Fallback gracefully in minimal widget test trees
    }
    return MidiVariant.availableForPlan(
      canUseFamily: canFamily,
      canUsePatients: canPatients,
      canUseVet: canVet,
      alwaysInclude: _effectiveVariant(listen: false),
    );
  }

  CaregiverProfile? _effectiveActiveProfileFor(MidiVariant variant) {
    if (variant == MidiVariant.personal) return null;
    final active = _getActiveProfile();
    if (active == null) return null;
    if (variant == MidiVariant.vet) return active.isAnimal ? active : null;
    return active.isAnimal ? null : active;
  }

  String _buildWelcomeText(MidiVariant variant) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n?.localeName ?? 'es';
    final isEn = lang.startsWith('en');
    final isPt = lang.startsWith('pt');
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final activeProfile = _effectiveActiveProfileFor(variant);

    if (variant == MidiVariant.vet) {
      if (activeProfile != null) {
        final petName = activeProfile.name.trim();
        final species = activeProfile.species?.trim().isNotEmpty == true
            ? ' (${CaregiverL10n.species(l10n, activeProfile.species!.trim())})'
            : '';
        return l10n?.chatWelcomeAnimalProfile(petName, species) ??
            '¡Hola! Soy Midi, tu asistente veterinario de MedDue 🐾. Te ayudo a organizar los tratamientos de **$petName**$species, consultar cuándo finaliza cada medicación, recordar las dosis prescritas por su veterinario y prevenir intoxicaciones con alimentos o fármacos humanos peligrosos. ¿En qué te ayudo hoy?';
      }
      final petCount =
          caregiverNotifier.managedProfiles.where((p) => p.isAnimal).length;
      final petsStr = petCount > 0
          ? (l10n?.chatWelcomeAnimalCount(petCount) ??
              ' ($petCount mascotas registradas)')
          : '';
      return l10n?.chatWelcomeAnimalGeneral(petsStr) ??
          '¡Hola! Soy Midi, tu asistente veterinario en la **vista general** 🐾$petsStr. Te ayudo a supervisar los tratamientos de todas tus mascotas, saber cuándo termina el tratamiento de cada una y cuidar su salud sin confusiones. ¿Sobre qué mascota o dosis deseas consultar?';
    }

    if (variant == MidiVariant.family) {
      final count =
          caregiverNotifier.managedProfiles.where((p) => !p.isAnimal).length;
      if (activeProfile != null) {
        final famName = activeProfile.name.trim();
        if (isEn) {
          return 'Hi! I\'m **Midi Family**, your warm home-care companion for **$famName**. I\'ll help you keep track of doses, reminders, and allergies calmly and clearly. How can I help today?';
        }
        if (isPt) {
          return 'Olá! Sou o **Midi Família**, seu assistente carinhoso para cuidar de **$famName** em casa. Ajudo a organizar doses, lembretes e alergias com tranquilidade. Como posso ajudar hoje?';
        }
        return '¡Hola! Soy **Midi Familia**, tu asistente cercano para el cuidado en casa de **$famName**. Te ayudo a organizar sus tomas, recordatorios y alergias con calma y claridad. ¿En qué te ayudo hoy?';
      }
      if (isEn) {
        return 'Hi! I\'m **Midi Family**, your home-care assistant${count > 0 ? ' ($count family members)' : ''}. I help you coordinate daily medications for your loved ones without confusion. Who would you like to check on today?';
      }
      if (isPt) {
        return 'Olá! Sou o **Midi Família**, seu assistente de cuidado em casa${count > 0 ? ' ($count familiares)' : ''}. Ajudo a coordenar os medicamentos da sua família com carinho e sem confusões. Sobre quem deseja consultar hoje?';
      }
      return '¡Hola! Soy **Midi Familia**, tu asistente para el cuidado en casa${count > 0 ? ' ($count familiares)' : ''}. Te ayudo a coordinar los medicamentos de tus seres queridos con cariño y sin confusiones. ¿Sobre quién quieres consultar hoy?';
    }

    if (variant == MidiVariant.patients) {
      if (activeProfile != null) {
        final patientName = activeProfile.name.trim();
        final room = activeProfile.roomNumber?.trim().isNotEmpty == true
            ? ' (${l10n?.chatBannerRoomShort(activeProfile.roomNumber!.trim()) ?? 'Hab. ${activeProfile.roomNumber!.trim()}'})'
            : '';
        return l10n?.chatWelcomeCaregiverProfile(patientName, room) ??
            '¡Hola! Soy Midi, tu asistente de cuidado de MedDue 🩺. Estoy enfocado en los tratamientos y seguridad de **$patientName**$room. Te asisto verificando dosis según los 5 correctos, alertándote de alergias y consultando cuándo termina cada tratamiento. ¿En qué te colaboro hoy?';
      }
      final patientCount =
          caregiverNotifier.managedProfiles.where((p) => !p.isAnimal).length;
      final patientsStr = patientCount > 0
          ? (l10n?.chatWelcomeCaregiverCount(patientCount) ??
              ' ($patientCount pacientes asignados)')
          : '';
      return l10n?.chatWelcomeCaregiverGeneral(patientsStr) ??
          '¡Hola! Soy Midi, tu asistente de cuidado en la **vista general de pacientes** 🩺$patientsStr. Supervisas múltiples pacientes y te ayudo a organizar sus tomas, revisar qué dosis tocan hoy por paciente y saber cuándo finalizan sus tratamientos. ¿En qué te asisto hoy?';
    }

    return l10n?.chatBotWelcome ??
        '¡Hola! Soy Midi, tu asistente virtual de MedDue. Estoy aquí para ayudarte a organizar tus medicamentos, recordarte tus dosis, saber cuándo termina tu tratamiento o responder cualquier duda que tengas sobre tu salud. ¿En qué te puedo ayudar hoy?';
  }

  void _selectVariant(MidiVariant target) {
    if (target == _effectiveVariant(listen: false)) return;
    HapticFeedback.selectionClick();
    _voiceService?.stopSpeaking();
    context.read<GeminiService>().clearHistory();
    final activeProfile = _effectiveActiveProfileFor(target);
    setState(() {
      _manualVariantOverride = target;
      _currentChatId = null;
      _isGenerating = false;
      _activeModeKey = '${target.name}_${activeProfile?.id ?? "general"}';
      _messages
        ..clear()
        ..add(_ChatMessage(text: _buildWelcomeText(target), isUser: false));
    });
    _triggerInputGlow();
    _scrollToBottom();
  }

  String _normalizeForMatch(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[áàäâ]'), 'a')
        .replaceAll(RegExp(r'[éèëê]'), 'e')
        .replaceAll(RegExp(r'[íìïî]'), 'i')
        .replaceAll(RegExp(r'[óòöô]'), 'o')
        .replaceAll(RegExp(r'[úùüû]'), 'u')
        .replaceAll('ñ', 'n')
        .replaceAll('ç', 'c');
  }

  CaregiverProfile? _resolveCaregiverProfile({String? name, String? id}) {
    try {
      final caregiverNotifier = context.read<CaregiverNotifier>();
      final prefNotifier = context.read<PreferenceNotifier>();
      final isAnimal = prefNotifier.isAnimalMode;
      final profiles = caregiverNotifier.managedProfiles;

      // 1. Direct ID match
      if (id != null && id.isNotEmpty && id != 'general') {
        final match = profiles.where((p) => p.id == id);
        if (match.isNotEmpty) return match.first;
      }

      // 2. Accent-insensitive name, relationship, species, or room match
      if (name != null && name.trim().isNotEmpty) {
        final cleanName = _normalizeForMatch(name);
        // Personal profile keywords
        if (cleanName == 'yo' ||
            cleanName == 'mi perfil' ||
            cleanName == 'personal' ||
            cleanName == 'mi' ||
            cleanName == 'propio') {
          return null;
        }

        final modeProfiles = profiles.where((p) => isAnimal ? p.isAnimal : !p.isAnimal).toList();
        final pool = modeProfiles.isNotEmpty ? modeProfiles : profiles;

        // Exact name match
        final exact = pool.where((p) => _normalizeForMatch(p.name) == cleanName);
        if (exact.isNotEmpty) return exact.first;

        // Partial/contains name match
        final contains = pool.where((p) {
          final normP = _normalizeForMatch(p.name);
          return normP.contains(cleanName) || cleanName.contains(normP);
        });
        if (contains.isNotEmpty) return contains.first;

        // Unique match by relationship, species, or roomNumber
        final metaMatches = pool.where((p) {
          final rel = _normalizeForMatch(p.relationship);
          final sp = p.species != null ? _normalizeForMatch(p.species!) : '';
          final room = p.roomNumber != null ? _normalizeForMatch(p.roomNumber!) : '';
          return (rel.isNotEmpty && (cleanName.contains(rel) || rel.contains(cleanName))) ||
              (sp.isNotEmpty && (cleanName.contains(sp) || sp.contains(cleanName))) ||
              (room.isNotEmpty && (cleanName.contains(room) || room.contains(cleanName)));
        }).toList();
        if (metaMatches.length == 1) return metaMatches.first;
      }

      // 3. Fallback to active selected profile
      final active = _getActiveProfile();
      if (active != null) return active;

      // 4. Default for Animal mode if single animal
      if (isAnimal) {
        final pets = profiles.where((p) => p.isAnimal).toList();
        if (pets.length == 1) return pets.first;
      }
    } catch (_) {}
    return null;
  }

  Future<void> _sendMessage({bool fromVoice = false}) async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isGenerating) {
      return;
    }

    final authService = context.read<AuthService>();
    final user = authService.currentUser;
    if (user != null) {
      final quotaService = context.read<AiQuotaService>();
      final isPremium = context.read<SubscriptionNotifier>().isPremium;

      // 1. Anti-burst cooldown check
      if (await quotaService.isCoolingDown(user.uid)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)?.chatRateLimitWait ??
                    'Por favor, espera un momento antes de enviar otra consulta.',
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        }
        return;
      }

      // 2. Daily quota limit check
      final canSend = await quotaService.canSendMessage(user.uid, isPremium: isPremium);
      if (!canSend) {
        if (mounted) {
          _showQuotaExceededDialog(isPremium: isPremium);
        }
        return;
      }

      await quotaService.recordMessageSent(user.uid);
      if (mounted) {
        setState(() => _quotaRefreshTick++);
      }
    }
    if (!mounted) return;

    _messageController.clear();
    FocusScope.of(context).unfocus();

    _wasLastInputVoice = fromVoice;
    final genToken = ++_generationToken;
    final now = DateTime.now();

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true, timestamp: now));
      _messages.add(
        _ChatMessage(text: '', isUser: false, isStreaming: true, timestamp: now),
      );
      _isGenerating = true;
    });
    _scrollToBottom();

    final geminiService = context.read<GeminiService>();
    final firestoreService = context.read<FirestoreService>();
    final prefNotifier = context.read<PreferenceNotifier>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final profileNotifier = context.read<ProfileNotifier>();
    final userName = profileNotifier.userName ?? user?.displayName;
    final lang = prefNotifier.languageCode;
    final effectiveLang = lang == 'system' ? Localizations.localeOf(context).languageCode : lang;
    final variant = _effectiveVariant(listen: false);
    final isAnimalMode = variant == MidiVariant.vet;
    final isCaregiverMode =
        variant == MidiVariant.family || variant == MidiVariant.patients;
    final caregiverModeType = variant == MidiVariant.patients
        ? CaregiverModeType.clinico
        : CaregiverModeType.familiar;
    final allProfiles = caregiverNotifier.managedProfiles;
    final activeProfile = _effectiveActiveProfileFor(variant);

    List<Tratamiento>? allTreatments;
    List<Tratamiento>? activeTreatments;
    if (user != null) {
      try {
        if (activeProfile != null) {
          // Vista individual (paciente o mascota específico)
          allTreatments = await firestoreService.getMedicamentos(user.uid, activeProfile);
          activeTreatments = allTreatments.where((t) => t.isActivo || !t.isFinalizado).toList();
        } else if (isAnimalMode) {
          // Vista general de animales: Cargar tratamientos de todas las mascotas registradas
          final petProfiles = allProfiles.where((p) => p.isAnimal).toList();
          final List<Tratamiento> combined = [];
          for (final pet in petProfiles) {
            final txs = await firestoreService.getMedicamentos(user.uid, pet);
            combined.addAll(txs);
          }
          allTreatments = combined;
          activeTreatments = combined.where((t) => t.isActivo || !t.isFinalizado).toList();
        } else if (isCaregiverMode) {
          // Vista general de cuidadores: Cargar tratamientos de todos los pacientes asignados
          final patientProfiles = allProfiles.where((p) => !p.isAnimal).toList();
          final List<Tratamiento> combined = [];
          for (final patient in patientProfiles) {
            final txs = await firestoreService.getMedicamentos(user.uid, patient);
            combined.addAll(txs);
          }
          allTreatments = combined;
          activeTreatments = combined.where((t) => t.isActivo || !t.isFinalizado).toList();
        } else {
          // Modo Base / Personal
          allTreatments = await firestoreService.getMedicamentos(user.uid, null);
          activeTreatments = allTreatments.where((t) => t.isActivo || !t.isFinalizado).toList();
        }
      } catch (e) {
        assert(() { debugPrint('Error al obtener medicamentos para Midi: $e'); return true; }());
      }
    }

    final botMessageIndex = _messages.length - 1;

    // Variables to collect tool-call actions for the UI
    final List<Map<String, dynamic>> prescriptionDataList = [];
    bool showAdherenceChart = false;
    Map<String, dynamic>? adherenceChartData;
    final List<Map<String, dynamic>> updateDoseActions = [];
    final List<Map<String, dynamic>> updateInventoryActions = [];

    Map<String, dynamic> normalizePrescription(Map<String, dynamic> raw) {
      final data = Map<String, dynamic>.from(raw);
      data.remove('targetProfileNames');
      data['isSaved'] = false;
      final dosis = int.tryParse(data['dosisPorToma']?.toString() ?? '');
      data['dosisPorToma'] = (dosis != null && dosis > 0) ? dosis : 1;
      final intervalo = int.tryParse(data['intervaloDosis']?.toString() ?? '');
      data['intervaloDosis'] = (intervalo != null && intervalo > 0) ? intervalo : 8;
      final duracion = int.tryParse(data['duracion']?.toString() ?? '');
      data['duracion'] = (duracion != null && duracion > 0) ? duracion : 7;
      final pres = data['presentacion']?.toString().trim() ?? '';
      if (pres.isEmpty) data['presentacion'] = 'Comprimidos';
      return data;
    }

    final responseStyle = prefNotifier.midiResponseStyle;
    try {
      await for (final partialText in geminiService.streamResponse(
        text,
        activeTreatments: activeTreatments,
        allTreatments: allTreatments,
        activeProfile: activeProfile,
        allProfiles: allProfiles,
        isAnimalMode: isAnimalMode,
        isCaregiverMode: isCaregiverMode,
        caregiverModeType: caregiverModeType,
        userName: userName,
        language: effectiveLang,
        responseStyle: responseStyle,
        onToolCalls: (toolCalls) {
          if (genToken != _generationToken) return;
          // Process UI-level tool calls from function calling
          for (final tc in toolCalls) {
            switch (tc.functionName) {
              case 'create_treatment':
                final rawNames = tc.arguments['targetProfileNames'];
                if (rawNames is List && rawNames.isNotEmpty) {
                  for (final rawName in rawNames) {
                    final pName = rawName?.toString().trim() ?? '';
                    if (pName.isEmpty) continue;
                    final data = normalizePrescription(tc.arguments);
                    final resolved = _resolveCaregiverProfile(name: pName);
                    if (resolved != null) {
                      data['targetProfileId'] = resolved.id;
                      data['targetProfileName'] = resolved.name;
                    } else {
                      data['targetProfileName'] = pName;
                    }
                    prescriptionDataList.add(data);
                  }
                } else {
                  final data = normalizePrescription(tc.arguments);
                  final resolved = _resolveCaregiverProfile(
                    name: data['targetProfileName']?.toString(),
                    id: data['targetProfileId']?.toString(),
                  );
                  if (resolved != null) {
                    data['targetProfileId'] = resolved.id;
                    data['targetProfileName'] = resolved.name;
                  }
                  prescriptionDataList.add(data);
                }
                break;
              case 'update_dose_status':
                updateDoseActions.add(tc.arguments);
                break;
              case 'update_treatment_inventory':
                updateInventoryActions.add(tc.arguments);
                break;
              case 'show_adherence_chart':
                showAdherenceChart = true;
                adherenceChartData = Map<String, dynamic>.from(tc.arguments);
                break;
            }
          }
        },
      )) {
        if (!mounted || genToken != _generationToken) break;
        setState(() {
          _messages[botMessageIndex] = _messages[botMessageIndex].copyWith(
            text: partialText,
            isStreaming: true,
          );
        });
        _scrollToBottom();
      }
    } catch (error) {
      if (!mounted || genToken != _generationToken) return;
      setState(() {
        _messages[botMessageIndex] = _ChatMessage(
          text: _buildUserFriendlyError(error),
          isUser: false,
          isStreaming: false,
        );
      });
    } finally {
      if (mounted && genToken == _generationToken) {
        final botMsg = _messages[botMessageIndex];

        // Automatic fallback: ensure the interactive adherence chart card is ALWAYS rendered
        // if user asked for a report/progress or if the assistant provided an adherence report
        if (!showAdherenceChart && _isAdherenceReportRequest(text, botMsg.text)) {
          showAdherenceChart = true;
          adherenceChartData ??= _extractAdherencePeriod(text, botMsg.text);
        }

        // If adherence chart is shown and text caught an error, replace with a clean intro
        String finalText = botMsg.text.trim();
        if (showAdherenceChart &&
            (finalText.contains('Bad state') ||
             finalText.contains('No fue posible generar una respuesta') ||
             finalText.isEmpty)) {
          final args = adherenceChartData ?? {};
          final l10n = mounted ? AppLocalizations.of(context) : null;
          final p = args['periodo']?.toString() ?? 'solicitado';
          final pText = p == 'dia'
              ? (l10n?.chatAdhIntroToday ?? 'del día de hoy')
              : (p == 'mes'
                  ? (l10n?.chatAdhIntroMonth ?? 'del mes en curso')
                  : (p == 'anio'
                      ? (l10n?.chatAdhIntroYear ?? 'del año en curso')
                      : (l10n?.chatAdhIntroPeriod ?? 'del período consultado')));
          finalText = l10n?.chatAdhIntroMessage(pText) ??
              'Aquí tienes tu reporte de adherencia $pText con el progreso de tus tratamientos y dosis:';
        }

        setState(() {
          _messages[botMessageIndex] = botMsg.copyWith(
            text: finalText,
            isStreaming: false,
            prescriptionData:
                prescriptionDataList.isNotEmpty ? prescriptionDataList.first : null,
            showAdherenceChart: showAdherenceChart,
            adherenceChartData: adherenceChartData,
          );
          for (int i = 1; i < prescriptionDataList.length; i++) {
            _messages.add(
              _ChatMessage(
                text: '',
                isUser: false,
                prescriptionData: prescriptionDataList[i],
                timestamp: DateTime.now(),
              ),
            );
          }
          _isGenerating = false;
        });

        // Execute dose update actions from function calling
        for (final action in updateDoseActions) {
          final med = action['medicamento']?.toString() ?? '';
          final status = action['status']?.toString() ?? 'tomada';
          final mins = int.tryParse(action['minutosAplazo']?.toString() ?? '') ?? 30;
          final updateAll = action['updateAll'] == true || action['updateAll'] == 'true';
          final targetProfileName = action['targetProfileName']?.toString();
          final horaDosis = action['horaDosis']?.toString();
          _executeUpdateDose(
            med,
            status,
            mins,
            updateAll,
            targetProfileName: targetProfileName,
            horaDosis: horaDosis,
            suppressSuccessBubble: true,
          );
        }

        // Execute inventory update actions from function calling
        for (final action in updateInventoryActions) {
          final med = action['medicamento']?.toString() ?? '';
          final cantidad = int.tryParse(action['cantidad']?.toString() ?? '') ?? -1;
          final modo = action['modo']?.toString() ?? 'set';
          final targetProfileName = action['targetProfileName']?.toString();
          if (cantidad >= 0) {
            _executeUpdateInventory(
              med,
              cantidad,
              modo,
              targetProfileName: targetProfileName,
            );
          }
        }

        // TTS: respect user's auto-read preference after Midi finishes responding
        final prefNotifier = context.read<PreferenceNotifier>();
        final autoReadMode = prefNotifier.midiVoiceAutoRead;
        final shouldAutoSpeak = autoReadMode == 'always' ||
            (autoReadMode == 'voice_only' && fromVoice);
        if (shouldAutoSpeak && finalText.isNotEmpty) {
          final vs = _getOrCreateVoiceService();
          final lang = prefNotifier.languageCode;
          final effectiveLang =
              lang == 'system' ? Localizations.localeOf(context).languageCode : lang;
          final messageId = _messageSpeechId(botMessageIndex, _messages[botMessageIndex]);
          unawaited(
            _autoSpeakResponse(
              vs,
              finalText,
              messageId: messageId,
              languageCode: effectiveLang,
              preferredVoiceName: prefNotifier.midiVoiceName,
              speedMultiplier: prefNotifier.midiVoiceSpeed,
            ),
          );
        }

        _scrollToBottom();
      }
      await _saveChatToFirestore();
    }
  }

  Future<void> _autoSpeakResponse(
    VoiceService vs,
    String text, {
    required String messageId,
    required String languageCode,
    required String? preferredVoiceName,
    required double speedMultiplier,
  }) async {
    await vs.configure(
      languageCode: languageCode,
      preferredVoiceName: preferredVoiceName,
      speedMultiplier: speedMultiplier,
      updatePreferredVoice: true,
    );
    if (!mounted) return;
    await vs.speak(text, messageId: messageId);
  }

  bool _isAdherenceReportRequest(String userText, String assistantText) {
    final u = userText.toLowerCase();
    final a = assistantText.toLowerCase();

    final userAskedReport = u.contains('reporte') ||
        u.contains('adherencia') ||
        u.contains('progreso') ||
        u.contains('estadistica') ||
        u.contains('estadística') ||
        u.contains('cumplimiento') ||
        u.contains('cómo voy') ||
        u.contains('como voy');

    final assistantHasReport = a.contains('reporte de adherencia') ||
        a.contains('informe de adherencia') ||
        (a.contains('cumplimiento global') && a.contains('dosis'));

    return userAskedReport || assistantHasReport;
  }

  Map<String, dynamic> _extractAdherencePeriod(String userText, String assistantText) {
    final combined = '$userText $assistantText'.toLowerCase();

    if (combined.contains('hoy') ||
        combined.contains('del día') ||
        combined.contains('del dia') ||
        combined.contains('de hoy') ||
        combined.contains('diario')) {
      return {'periodo': 'dia', 'dias': 1};
    }

    if (combined.contains('mes') ||
        combined.contains('mensual') ||
        combined.contains('30 días') ||
        combined.contains('30 dias')) {
      return {'periodo': 'mes', 'dias': 30};
    }

    if (combined.contains('año') ||
        combined.contains('ano') ||
        combined.contains('anual') ||
        combined.contains('365')) {
      return {'periodo': 'anio', 'dias': 365};
    }

    final regexDays = RegExp(r'(\d+)\s+d[ií]as');
    final match = regexDays.firstMatch(userText.toLowerCase());
    if (match != null) {
      final days = int.tryParse(match.group(1) ?? '');
      if (days != null && days > 0) {
        return {'periodo': 'personalizado', 'dias': days};
      }
    }

    return {'periodo': 'semana', 'dias': 7};
  }

  void _showQuotaExceededDialog({required bool isPremium}) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const AppIcon(icon: HugeIcons.strokeRoundedHourglass, color: Colors.amber, size: 24),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n?.chatQuotaExceededTitle ?? 'Límite diario alcanzado',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Text(
          isPremium
              ? (l10n?.chatQuotaExceededPremium(AiQuotaService.premiumDailyLimit) ??
                  'Has alcanzado el límite de seguridad de ${AiQuotaService.premiumDailyLimit} consultas diarias con Midi. Tu cuota se reiniciará automáticamente a las 00:00.')
              : (l10n?.chatQuotaExceededFree(
                    AiQuotaService.freeDailyLimit,
                    AiQuotaService.premiumDailyLimit,
                  ) ??
                  'Has completado tus ${AiQuotaService.freeDailyLimit} consultas diarias gratuitas con Midi. Tu cuota se renovará automáticamente a medianoche.\n\nPuedes actualizar a MedDue Premium para disfrutar de hasta ${AiQuotaService.premiumDailyLimit} consultas diarias y respuestas prioritarias.'),
          style: const TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n?.chatQuotaUnderstood ?? 'Entendido'),
          ),
          if (!isPremium)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pop(dialogCtx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubscriptionPage(
                      sourceFeature: l10n?.chatQuotaSourceExpanded ??
                          'consultas ampliadas con el asistente de IA Midi',
                    ),
                  ),
                );
              },
              child: Text(l10n?.chatQuotaViewPremium ?? 'Ver Planes Premium'),
            ),
        ],
      ),
    );
  }

  String _resolveAppModeKey() {
    final pref = context.read<PreferenceNotifier>();
    final caregiver = context.read<CaregiverNotifier>();
    if (pref.isAnimalMode) return 'animal';
    if (caregiver.isCaregiverModeActive) {
      return caregiver.modeType == CaregiverModeType.clinico
          ? 'caregiver_clinico'
          : 'caregiver_familiar';
    }
    return 'personal';
  }

  Future<void> _reportAssistantMessage(int index, _ChatMessage message) async {
    final user = context.read<AuthService>().currentUser;
    if (user == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)?.chatReportLoginRequired ??
                'Inicia sesión para poder enviar reportes.',
          ),
        ),
      );
      return;
    }

    String precedingPrompt = '';
    for (int i = index - 1; i >= 0; i--) {
      if (_messages[i].isUser) {
        precedingPrompt = _messages[i].text;
        break;
      }
    }

    final submitted = await MidiReportSheet.show(
      context,
      userId: user.uid,
      midiMessage: message.text,
      userPrompt: precedingPrompt,
      appMode: _resolveAppModeKey(),
    );

    if (submitted == true && mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n?.midiReportSuccessSnack ??
                '¡Gracias! Recibimos tu reporte sobre Midi.',
          ),
          backgroundColor: AppTheme.of(context).primaryColor,
        ),
      );
    }
  }

  void _showMidiHubSheet(int remaining, bool isPremium) {
    final limit = isPremium
        ? AiQuotaService.premiumDailyLimit
        : AiQuotaService.freeDailyLimit;
    final used = (limit - remaining).clamp(0, limit);
    final isLow = remaining <= 3;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (sheetCtx) {
        return Consumer<PreferenceNotifier>(
          builder: (ctx, pref, _) {
            final palette = AppTheme.of(ctx);
            final isDark = Theme.of(ctx).brightness == Brightness.dark;
            final useGlass =
                pref.interfaceStyle == 'modern' && !pref.highContrast;
            final innerSurfaceColor = useGlass
                ? palette.backgroundColor.withValues(alpha: isDark ? 0.52 : 0.72)
                : palette.backgroundColor;
            final showBorders = pref.showCardBorder || pref.highContrast;
            final innerBorderColor = useGlass
                ? (isDark ? Colors.white : Colors.black)
                    .withValues(alpha: isDark ? 0.08 : 0.07)
                : palette.borderColor.withValues(alpha: 0.6);
            final ringProgress =
                limit > 0 ? (remaining / limit).clamp(0.0, 1.0) : 0.0;
            final accentColor = isLow
                ? const Color(0xFFF59E0B)
                : (isPremium ? const Color(0xFF7C3AED) : palette.primaryColor);

            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(ctx).size.height * 0.85,
              ),
              child: FrostedGlassBottomSheet(
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: StatefulBuilder(
                    builder: (_, setSheetState) => Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 38,
                          height: 4,
                          decoration: BoxDecoration(
                            color: palette.borderColor.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Builder(
                            builder: (sheetHeaderCtx) {
                              final sheetVariant = _effectiveVariant(
                                listen: false,
                              );
                              final sheetL10n =
                                  AppLocalizations.of(sheetHeaderCtx);
                              final sheetMidiName = _midiDisplayName(
                                sheetL10n,
                                sheetVariant,
                              );
                              return Expanded(
                                child: Row(
                                  children: [
                                    _MidiQuotaAvatarRing(
                                      progress: ringProgress,
                                      isPremium: isPremium,
                                      isLow: isLow,
                                      isBlinkingNotifier: _isBlinkingNotifier,
                                      variant: sheetVariant,
                                      size: 52,
                                      avatarSize: 40,
                                      strokeWidth: 3.2,
                                      primaryColor: sheetVariant.palette.accent,
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  sheetMidiName,
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w700,
                                                    color: palette
                                                        .primaryTextColor,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 3,
                                                ),
                                                decoration: BoxDecoration(
                                                  gradient: isPremium
                                                      ? const LinearGradient(
                                                          colors: [
                                                            Color(0xFF8B5CF6),
                                                            Color(0xFF4F46E5),
                                                          ],
                                                        )
                                                      : null,
                                                  color: isPremium
                                                      ? null
                                                      : palette.primaryColor
                                                          .withValues(
                                                          alpha: 0.12,
                                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        isPremium
                                            ? 'PRO'
                                            : (AppLocalizations.of(sheetCtx)
                                                    ?.chatLimitsBadgeFree ??
                                                'Gratuito'),
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w800,
                                          color: isPremium
                                              ? Colors.white
                                              : palette.primaryColor,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                    ),
                                              ],
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              AppLocalizations.of(sheetCtx)
                                                      ?.chatLimitsTitle ??
                                                  'Límites de uso y configuración rápida',
                                              style: TextStyle(
                                                fontSize: 12.5,
                                                color:
                                                    palette.secondaryTextColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                      Builder(
                        builder: (switcherCtx) {
                          final available = _availableVariants(listen: false);
                          if (available.length <= 1) {
                            return const SizedBox(height: 20);
                          }
                          final current = _effectiveVariant(listen: false);
                          final sheetL10n = AppLocalizations.of(switcherCtx);
                          return Padding(
                            padding: const EdgeInsets.only(top: 14, bottom: 16),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: available.map((v) {
                                  final selected = v == current;
                                  final accent = v.palette.accent;
                                  final label = _midiDisplayName(sheetL10n, v);
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: Semantics(
                                      button: true,
                                      selected: selected,
                                      label: label,
                                      child: GestureDetector(
                                        onTap: () {
                                          if (!selected) {
                                            _selectVariant(v);
                                            setSheetState(() {});
                                          }
                                        },
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 180),
                                          curve: Curves.easeOutCubic,
                                          constraints: const BoxConstraints(minHeight: 44),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: selected
                                                ? accent.withValues(alpha: 0.14)
                                                : innerSurfaceColor,
                                            borderRadius: BorderRadius.circular(14),
                                            border: Border.all(
                                              color: selected
                                                  ? accent.withValues(alpha: 0.65)
                                                  : innerBorderColor,
                                              width: selected ? 1.4 : 1.0,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              MidiFaceAvatar(
                                                size: 24,
                                                variant: v,
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                label,
                                                style: TextStyle(
                                                  fontSize: 12.5,
                                                  fontWeight: selected
                                                      ? FontWeight.w700
                                                      : FontWeight.w500,
                                                  color: selected
                                                      ? accent
                                                      : palette.primaryTextColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          );
                        },
                      ),

                      // ── Límite diario ──
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: innerSurfaceColor,
                          borderRadius: BorderRadius.circular(16),
                          border: showBorders
                              ? Border.all(
                                  color: innerBorderColor,
                                )
                              : null,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppLocalizations.of(sheetCtx)
                                          ?.chatLimitsUsedToday ??
                                      'Consultas utilizadas hoy',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    color: palette.primaryTextColor,
                                  ),
                                ),
                                Text(
                                  '$used / $limit',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: palette.primaryTextColor,
                                    fontFeatures: const [
                                      ui.FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: ringProgress,
                                minHeight: 8,
                                backgroundColor:
                                    palette.borderColor.withValues(alpha: 0.3),
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(accentColor),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppLocalizations.of(sheetCtx)
                                          ?.chatLimitsAvailable(remaining) ??
                                      '$remaining consultas disponibles',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isLow
                                        ? (isDark
                                            ? const Color(0xFFFBBF24)
                                            : const Color(0xFFB45309))
                                        : palette.secondaryTextColor,
                                  ),
                                ),
                                Text(
                                  AppLocalizations.of(sheetCtx)
                                          ?.chatLimitsResetAt ??
                                      'Reinicia a las 00:00',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: palette.secondaryTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (!isPremium) ...[
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: palette.primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const AppIcon(icon: HugeIcons.strokeRoundedStar),
                            label: Text(
                              AppLocalizations.of(sheetCtx)
                                      ?.chatLimitsUpgradeButton ??
                                  'Ampliar límite con Premium',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            onPressed: () {
                              final sheetL10n = AppLocalizations.of(sheetCtx);
                              Navigator.pop(sheetCtx);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SubscriptionPage(
                                    sourceFeature: sheetL10n?.chatQuotaSourceUpTo(
                                          AiQuotaService.premiumDailyLimit,
                                        ) ??
                                        'hasta ${AiQuotaService.premiumDailyLimit} consultas diarias con el asistente Midi',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),

                      // ── Estilo de respuesta ──
                      Text(
                        AppLocalizations.of(sheetCtx)?.chatLimitsStyleLabel ??
                            'Estilo de respuesta',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: palette.primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _HubStyleChip(
                            label: AppLocalizations.of(sheetCtx)
                                    ?.midiStyleConcise ??
                                'Conciso',
                            isSelected: pref.midiResponseStyle == 'concise',
                            palette: palette,
                            surfaceColor: innerSurfaceColor,
                            borderColor: innerBorderColor,
                            showBorder: showBorders,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              pref.setMidiResponseStyle('concise');
                            },
                          ),
                          const SizedBox(width: 8),
                          _HubStyleChip(
                            label: AppLocalizations.of(sheetCtx)
                                    ?.midiStyleBalanced ??
                                'Equilibrado',
                            isSelected: pref.midiResponseStyle == 'balanced',
                            palette: palette,
                            surfaceColor: innerSurfaceColor,
                            borderColor: innerBorderColor,
                            showBorder: showBorders,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              pref.setMidiResponseStyle('balanced');
                            },
                          ),
                          const SizedBox(width: 8),
                          _HubStyleChip(
                            label: AppLocalizations.of(sheetCtx)
                                    ?.midiStyleDetailed ??
                                'Detallado',
                            isSelected: pref.midiResponseStyle == 'detailed',
                            palette: palette,
                            surfaceColor: innerSurfaceColor,
                            borderColor: innerBorderColor,
                            showBorder: showBorders,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              pref.setMidiResponseStyle('detailed');
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // ── Lectura automática ──
                      Text(
                        AppLocalizations.of(sheetCtx)?.midiAutoReadLabel ??
                            'Lectura automática',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: palette.primaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: innerSurfaceColor,
                          borderRadius: BorderRadius.circular(14),
                          border: showBorders
                              ? Border.all(
                                  color: innerBorderColor,
                                )
                              : null,
                        ),
                        child: Row(
                          children: [
                            _HubSegmentedOption(
                              label: AppLocalizations.of(sheetCtx)
                                      ?.midiAutoReadVoiceOnly ??
                                  'Solo voz',
                              isSelected:
                                  pref.midiVoiceAutoRead == 'voice_only',
                              palette: palette,
                              onTap: () {
                                HapticFeedback.lightImpact();
                                pref.setMidiVoiceAutoRead('voice_only');
                              },
                            ),
                            _HubSegmentedOption(
                              label: AppLocalizations.of(sheetCtx)
                                      ?.midiAutoReadAlways ??
                                  'Siempre',
                              isSelected: pref.midiVoiceAutoRead == 'always',
                              palette: palette,
                              onTap: () {
                                HapticFeedback.lightImpact();
                                pref.setMidiVoiceAutoRead('always');
                              },
                            ),
                            _HubSegmentedOption(
                              label: AppLocalizations.of(sheetCtx)
                                      ?.midiAutoReadOff ??
                                  'Off',
                              isSelected: pref.midiVoiceAutoRead == 'off',
                              palette: palette,
                              onTap: () {
                                HapticFeedback.lightImpact();
                                pref.setMidiVoiceAutoRead('off');
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ── Configuración completa de voz neuronal ──
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () async {
                          HapticFeedback.lightImpact();
                          final nav = Navigator.of(context);
                          await _voiceService?.stopSpeaking();
                          if (sheetCtx.mounted) {
                            Navigator.pop(sheetCtx);
                          }
                          if (!mounted) return;
                          nav.push(
                            MaterialPageRoute(
                              builder: (_) => const MidiOpcionesPage(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: innerSurfaceColor,
                            borderRadius: BorderRadius.circular(16),
                            border: showBorders
                                ? Border.all(
                                    color: innerBorderColor,
                                  )
                                : null,
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: palette.primaryColor
                                      .withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: AppIcon(
                                  icon: HugeIcons.strokeRoundedVoice,
                                  size: 18,
                                  color: palette.primaryColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(sheetCtx)
                                              ?.chatLimitsVoiceTitle ??
                                          'Voz neuronal y velocidad',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: palette.primaryTextColor,
                                      ),
                                    ),
                                    Text(
                                      AppLocalizations.of(sheetCtx)
                                              ?.chatLimitsVoiceSubtitle ??
                                          'Elige y prueba las voces disponibles',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: palette.secondaryTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: palette.secondaryTextColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  ),
                ),
              ),
              ),
            );
          },
        );
      },
    );
  }

  String _midiDisplayName(AppLocalizations? l10n, MidiVariant variant) {
    final lang = l10n?.localeName ?? 'es';
    switch (variant) {
      case MidiVariant.vet:
        return l10n?.chatMidiNameVet ?? 'Midi Veterinario';
      case MidiVariant.patients:
        return l10n?.chatMidiNamePatients ?? 'Midi Pacientes';
      case MidiVariant.family:
        if (lang.startsWith('en')) return 'Midi Family';
        if (lang.startsWith('pt')) return 'Midi Família';
        return 'Midi Familia';
      case MidiVariant.personal:
        return l10n?.chatMidiNamePersonal ?? 'Midi';
    }
  }

  String? _midiContextSubtitle(BuildContext context, MidiVariant variant) {
    if (variant == MidiVariant.personal) return null;
    final l10n = AppLocalizations.of(context);
    final lang = l10n?.localeName ?? 'es';
    final caregiverNotifier = context.watch<CaregiverNotifier>();
    final activeProfile = _effectiveActiveProfileFor(variant);

    if (variant == MidiVariant.vet) {
      if (activeProfile != null) {
        final petName = activeProfile.name.trim();
        final species = activeProfile.species?.trim().isNotEmpty == true
            ? CaregiverL10n.species(l10n, activeProfile.species!.trim())
            : (l10n?.chatBannerPetDefaultSpecies ?? 'Mascota');
        final weight = activeProfile.weight?.trim().isNotEmpty == true
            ? ' • ${activeProfile.weight!.trim()}'
            : '';
        return '$petName • $species$weight';
      }
      final petCount =
          caregiverNotifier.managedProfiles.where((p) => p.isAnimal).length;
      return l10n?.chatHeaderOverviewPets(petCount) ??
          'Vista general • $petCount mascotas';
    }

    if (activeProfile != null) {
      final patientName = activeProfile.name.trim();
      final extra = activeProfile.relationship.trim().isNotEmpty
          ? ' • ${CaregiverL10n.relationship(l10n, activeProfile.relationship.trim())}'
          : (activeProfile.roomNumber != null &&
                  activeProfile.roomNumber!.trim().isNotEmpty
              ? ' • ${l10n?.chatBannerRoomShort(activeProfile.roomNumber!.trim()) ?? 'Hab. ${activeProfile.roomNumber!.trim()}'}'
              : '');
      return '$patientName$extra';
    }
    final patientCount =
        caregiverNotifier.managedProfiles.where((p) => !p.isAnimal).length;
    if (variant == MidiVariant.family) {
      if (lang.startsWith('en')) return 'Family overview • $patientCount members';
      if (lang.startsWith('pt')) return 'Visão familiar • $patientCount familiares';
      return 'Vista familiar • $patientCount familiares';
    }
    return l10n?.chatHeaderOverviewPatients(patientCount) ??
        'Vista general • $patientCount pacientes';
  }

  Widget _buildMidiHeaderTitle() {
    final authService = context.watch<AuthService>();
    final user = authService.currentUser;
    final quotaService = context.read<AiQuotaService>();
    final isPremium = context.watch<SubscriptionNotifier>().isPremium;
    final variant = _effectiveVariant(listen: true);
    final palette = AppTheme.of(context);
    final l10n = AppLocalizations.of(context);
    final midiName = _midiDisplayName(l10n, variant);
    final subtitle = _midiContextSubtitle(context, variant);
    final limit = isPremium
        ? AiQuotaService.premiumDailyLimit
        : AiQuotaService.freeDailyLimit;

    Widget buildHeader(int remaining) {
      final isLow = remaining <= 3;
      final progress = limit > 0 ? (remaining / limit).clamp(0.0, 1.0) : 0.0;

      return Tooltip(
        message: l10n?.chatLimitsTooltip(remaining, limit) ??
            'Límites y configuración de Midi ($remaining/$limit disponibles)',
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragEnd: (details) {
            final v = details.primaryVelocity ?? 0;
            if (v.abs() <= 150) return;
            final available = _availableVariants(listen: false);
            if (available.length <= 1) return;
            final idx = available.indexOf(variant);
            if (idx == -1) return;
            final nextIdx = v < 0
                ? (idx + 1) % available.length
                : (idx - 1 + available.length) % available.length;
            _selectVariant(available[nextIdx]);
          },
          child: _PressableScale(
          scaleFactor: 0.96,
          onTap: () => _showMidiHubSheet(remaining, isPremium),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _MidiQuotaAvatarRing(
                  progress: progress,
                  isPremium: isPremium,
                  isLow: isLow,
                  isBlinkingNotifier: _isBlinkingNotifier,
                  variant: variant,
                  size: 46,
                  avatarSize: 36,
                  strokeWidth: 3.0,
                  primaryColor: variant.palette.accent,
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              midiName,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: subtitle != null ? 18.5 : 22,
                                height: 1.12,
                                color: palette.primaryTextColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: 8.5,
                            height: 8.5,
                            decoration: const BoxDecoration(
                              color: Color(0xFF59C156),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                            color: palette.secondaryTextColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        ),
      );
    }

    if (user == null) {
      return buildHeader(limit);
    }

    return FutureBuilder<int>(
      key: ValueKey('midi_quota_${user.uid}_${isPremium}_$_quotaRefreshTick'),
      future: quotaService.getRemainingMessages(user.uid, isPremium: isPremium),
      builder: (context, snapshot) {
        final remaining = snapshot.data ?? limit;
        return buildHeader(remaining);
      },
    );
  }

  // ─── Voice Chat Methods ───

  void _editMessageDialog(int index, String oldText) {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: oldText);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.chatBotEditMessageTitle ?? 'Editar mensaje'),
        content: TextField(
          controller: controller,
          maxLines: null,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.commonCancel ?? 'Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _editMessage(index, controller.text);
            },
            child: Text(l10n?.chatBotSaveAndResend ?? 'Guardar y re-enviar'),
          ),
        ],
      ),
    );
  }

  void _editMessage(int index, String newText) {
    if (newText.trim().isEmpty) return;

    setState(() {
      _messages.removeRange(index, _messages.length);
      final List<Map<String, dynamic>> newHistory = [];
      for (final msg in _messages) {
        if (msg.text.isNotEmpty && !msg.isStreaming) {
          newHistory.add({
            'role': msg.isUser ? 'user' : 'assistant',
            'content': msg.text,
          });
        }
      }
      context.read<GeminiService>().syncHistory(newHistory);
    });

    _messageController.text = newText;
    _sendMessage();
  }

  String _messageSpeechId(int index, _ChatMessage msg) =>
      'msg_${index}_${msg.timestamp.microsecondsSinceEpoch}';

  VoiceService _getOrCreateVoiceService() {
    if (_voiceService == null) {
      _voiceService = VoiceService();
      _voiceService!.onTtsComplete = () {
        if (!mounted ||
            _isRecording ||
            _isTranscribing ||
            _isGenerating ||
            !_wasLastInputVoice ||
            _messages.isEmpty) {
          return;
        }
        final lastMsg = _messages.last.text.trim();
        if (lastMsg.endsWith('?') || lastMsg.endsWith(':')) {
          _startVoiceRecording();
        }
      };
      if (mounted) {
        setState(() {});
      }
    }
    return _voiceService!;
  }

  void _stopGeneration() {
    if (!_isGenerating) return;
    HapticFeedback.lightImpact();
    _generationToken++;
    setState(() {
      if (_messages.isNotEmpty && _messages.last.isStreaming) {
        final currentText = _messages.last.text.trim();
        _messages[_messages.length - 1] = _messages.last.copyWith(
          text: currentText.isEmpty ? 'Respuesta detenida.' : currentText,
          isStreaming: false,
        );
      }
      _isGenerating = false;
    });
    _saveChatToFirestore();
  }

  void _regenerateLastResponse() {
    if (_isGenerating || _messages.length < 2) return;
    int lastUserIdx = -1;
    for (int i = _messages.length - 1; i >= 0; i--) {
      if (_messages[i].isUser) {
        lastUserIdx = i;
        break;
      }
    }
    if (lastUserIdx < 0) return;

    final userPrompt = _messages[lastUserIdx].text;
    _voiceService?.stopSpeaking();

    setState(() {
      _messages.removeRange(lastUserIdx, _messages.length);
      final newHistory = <Map<String, dynamic>>[];
      for (final msg in _messages) {
        if (msg.text.isNotEmpty && !msg.isStreaming) {
          newHistory.add({
            'role': msg.isUser ? 'user' : 'assistant',
            'content': msg.text,
          });
        }
      }
      context.read<GeminiService>().syncHistory(newHistory);
    });

    _messageController.text = userPrompt;
    _sendMessage();
  }

  Future<void> _toggleSpeakMessage(int index, _ChatMessage message) async {
    final vs = _getOrCreateVoiceService();
    final msgId = _messageSpeechId(index, message);
    if (vs.speakingMessageIdNotifier.value == msgId) {
      await vs.stopSpeaking();
      return;
    }

    final pref = context.read<PreferenceNotifier>();
    final lang = pref.languageCode;
    final effectiveLang =
        lang == 'system' ? Localizations.localeOf(context).languageCode : lang;
    await vs.configure(
      languageCode: effectiveLang,
      preferredVoiceName: pref.midiVoiceName,
      speedMultiplier: pref.midiVoiceSpeed,
      updatePreferredVoice: true,
    );
    await vs.speak(message.text, messageId: msgId);
  }

  Future<void> _startVoiceRecording() async {
    if (_isGenerating || _isRecording) return;

    final canProceed = await SubscriptionGuard.canUseVoiceAssistant(context);
    if (!canProceed || !mounted) return;

    final vs = _getOrCreateVoiceService();
    final pref = context.read<PreferenceNotifier>();
    final lang = pref.languageCode;
    final effectiveLang =
        lang == 'system' ? Localizations.localeOf(context).languageCode : lang;
    await vs.configure(
      languageCode: effectiveLang,
      preferredVoiceName: pref.midiVoiceName,
      speedMultiplier: pref.midiVoiceSpeed,
      updatePreferredVoice: true,
    );

    try {
      await vs.startRecordingAndTranscribe(
        onSilence: () {
          if (mounted) _stopVoiceRecordingAndSend();
        },
      );
      setState(() => _isRecording = true);
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.chatRecordingStartError(e.toString()) ??
                  'Error al iniciar grabación: $e',
            ),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _cancelVoiceRecording() async {
    if (!_isRecording || _voiceService == null) return;
    await _voiceService!.cancelRecording();
    setState(() => _isRecording = false);
  }

  Future<void> _stopVoiceRecordingAndSend() async {
    if (!_isRecording || _voiceService == null) return;

    setState(() {
      _isRecording = false;
      _isTranscribing = true;
    });

    try {
      final transcribedText = await _voiceService!.stopRecordingAndTranscribe();
      if (transcribedText.trim().isEmpty) {
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n?.chatBotNoAudioDetected ??
                    'No se detectó audio. Intenta de nuevo.',
              ),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      _messageController.text = transcribedText;
      _sendMessage(fromVoice: true);
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.chatTranscribeError(e.toString()) ??
                  'Error al transcribir: $e',
            ),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isTranscribing = false);
      }
    }
  }

  Future<void> _executeUpdateDose(
    String medName,
    String statusStr,
    int minutes,
    bool updateAll, {
    String? targetProfileName,
    String? horaDosis,
    bool suppressSuccessBubble = false,
  }) async {
    final authService = context.read<AuthService>();
    final firestoreService = context.read<FirestoreService>();
    final user = authService.currentUser;
    if (user == null) return;

    try {
      CaregiverProfile? targetProfile;
      if (targetProfileName != null && targetProfileName.isNotEmpty) {
        targetProfile = _resolveCaregiverProfile(name: targetProfileName);
      }
      targetProfile ??= _getActiveProfile();

      List<Tratamiento> treatments = [];
      final normQuery = _normalizeForMatch(medName);

      // If profile is still null, but in Caregiver or Animal mode in Vista General,
      // search across managed profiles to find the one holding this medication
      if (targetProfile == null) {
        final prefNotifier = context.read<PreferenceNotifier>();
        final caregiverNotifier = context.read<CaregiverNotifier>();
        final isAnimal = prefNotifier.isAnimalMode;
        final isCaregiver = caregiverNotifier.isCaregiverModeActive;

        if (isCaregiver || isAnimal) {
          final candidates = caregiverNotifier.managedProfiles
              .where((p) => isAnimal ? p.isAnimal : !p.isAnimal)
              .toList();

          for (final candidate in candidates) {
            final txs = await firestoreService.getMedicamentos(user.uid, candidate);
            final match = txs.any((t) {
              if (!t.isActivo && t.isFinalizado) return false;
              if (normQuery.isEmpty) return true;
              final normMed = _normalizeForMatch(t.nombreMedicamento);
              return normMed.contains(normQuery) || normQuery.contains(normMed);
            });
            if (match) {
              targetProfile = candidate;
              treatments = txs;
              break;
            }
          }
        }
      }

      if (treatments.isEmpty) {
        treatments = await firestoreService.getMedicamentosStream(user.uid, targetProfile).first;
      }
      // Filter out finished treatments from medical history
      final runningTreatments = treatments.where((t) => t.isActivo || !t.isFinalizado).toList();

      final DoseStatus status = DoseStatus.fromString(statusStr);
      final profileLabel = targetProfile != null ? ' para **${targetProfile.name}**' : '';

      final isAll = normQuery == 'todos' ||
          normQuery == 'todas' ||
          normQuery == 'todo' ||
          normQuery == 'all';

      if (isAll) {
        int updatedCount = 0;
        for (final treatment in runningTreatments) {
          final doseTime = _findClosestDose(treatment, targetStatus: status);
          if (doseTime != null) {
            if (status == DoseStatus.aplazada) {
              final newDoseTime = doseTime.add(Duration(minutes: minutes));
              final docRef = firestoreService.getMedicamentoDocRef(user.uid, treatment.id, targetProfile);
              await FirebaseFirestore.instance.runTransaction((transaction) async {
                final snapshot = await transaction.get(docRef);
                if (!snapshot.exists) return;
                final t = Tratamiento.fromFirestore(snapshot as DocumentSnapshot<Map<String, dynamic>>);
                final updatedMap = Map<String, DoseStatus>.from(t.doseStatus);
                final oldKey = doseTime.toIso8601String();
                updatedMap.remove(oldKey);
                updatedMap[newDoseTime.toIso8601String()] = DoseStatus.aplazada;
                transaction.update(docRef, {'doseStatus': updatedMap.map((k, v) => MapEntry(k, v.value))});
              });
              final doc = await docRef.get();
              if (doc.exists) {
                final updatedTratamiento = Tratamiento.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>);
                await NotificationService.rescheduleNextPendingDose(updatedTratamiento, user.uid);
              }
            } else {
              await firestoreService.updateDoseStatus(
                user.uid,
                treatment.id,
                doseTime,
                status,
                targetProfile,
              );
            }
            updatedCount++;
          }
        }

        final l10n = mounted ? AppLocalizations.of(context) : null;
        final statusLabel = switch (status) {
          DoseStatus.tomada => l10n?.adhCardStatusTaken ?? status.displayName,
          DoseStatus.omitida => l10n?.adhCardStatusMissed ?? status.displayName,
          DoseStatus.notificada =>
            l10n?.adhCardStatusNotified ?? status.displayName,
          _ => l10n?.adhCardStatusPending ?? status.displayName,
        };
        if (!suppressSuccessBubble || updatedCount == 0) {
          setState(() {
            _messages.add(_ChatMessage(
              text: updatedCount > 0
                  ? (l10n?.chatDoseBulkUpdated(
                        updatedCount,
                        profileLabel,
                        statusLabel,
                      ) ??
                      '¡Se actualizaron **$updatedCount** dosis de tus medicamentos activos$profileLabel a **$statusLabel** con éxito!')
                  : (l10n?.chatDoseNoneFound ??
                      'No encontré ninguna dosis programada o pendiente cercana para actualizar.'),
              isUser: false,
            ));
          });
        }
      } else {
        final l10n = mounted ? AppLocalizations.of(context) : null;
        final statusLabel = switch (status) {
          DoseStatus.tomada => l10n?.adhCardStatusTaken ?? status.displayName,
          DoseStatus.omitida => l10n?.adhCardStatusMissed ?? status.displayName,
          DoseStatus.notificada =>
            l10n?.adhCardStatusNotified ?? status.displayName,
          _ => l10n?.adhCardStatusPending ?? status.displayName,
        };
        final isGeneric = normQuery.isEmpty ||
            normQuery == 'dosis' ||
            normQuery == 'medicamento' ||
            normQuery == 'pastilla' ||
            normQuery == 'toma';
        final treatment = (isGeneric && runningTreatments.length == 1)
            ? runningTreatments.first
            : runningTreatments.firstWhere(
                (t) {
                  final normMed = _normalizeForMatch(t.nombreMedicamento);
                  return normQuery.isNotEmpty &&
                      (normMed.contains(normQuery) || normQuery.contains(normMed));
                },
                orElse: () => throw Exception(
                  l10n?.chatDoseMedNotFound(medName) ??
                      'No se encontró el medicamento "$medName".',
                ),
              );

        if (updateAll) {
          final now = DateTime.now();
          final limitTime = now.add(const Duration(hours: 4));
          final List<DateTime> pendingDoses = [];
          
          treatment.doseStatus.forEach((key, doseStat) {
            if (doseStat == DoseStatus.pendiente || doseStat == DoseStatus.aplazada || doseStat == DoseStatus.notificada) {
              final time = DateTime.tryParse(key);
              if (time != null && time.isBefore(limitTime)) {
                pendingDoses.add(time);
              }
            }
          });

          if (pendingDoses.isEmpty) {
            setState(() {
              _messages.add(_ChatMessage(
                text: l10n?.chatDoseNoneForMed(
                      treatment.nombreMedicamento,
                      profileLabel,
                    ) ??
                    'No encontré ninguna dosis pendiente o programada cercana para **${treatment.nombreMedicamento}**$profileLabel.',
                isUser: false,
              ));
            });
            _scrollToBottom();
            return;
          }

          int updatedCount = 0;
          for (final doseTime in pendingDoses) {
            if (status == DoseStatus.aplazada) {
              final newDoseTime = doseTime.add(Duration(minutes: minutes));
              final docRef = firestoreService.getMedicamentoDocRef(user.uid, treatment.id, targetProfile);
              await FirebaseFirestore.instance.runTransaction((transaction) async {
                final snapshot = await transaction.get(docRef);
                if (!snapshot.exists) return;
                final t = Tratamiento.fromFirestore(snapshot as DocumentSnapshot<Map<String, dynamic>>);
                final updatedMap = Map<String, DoseStatus>.from(t.doseStatus);
                final oldKey = doseTime.toIso8601String();
                updatedMap.remove(oldKey);
                updatedMap[newDoseTime.toIso8601String()] = DoseStatus.aplazada;
                transaction.update(docRef, {'doseStatus': updatedMap.map((k, v) => MapEntry(k, v.value))});
              });
              final doc = await docRef.get();
              if (doc.exists) {
                final updatedTratamiento = Tratamiento.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>);
                await NotificationService.rescheduleNextPendingDose(updatedTratamiento, user.uid);
              }
            } else {
              await firestoreService.updateDoseStatus(
                user.uid,
                treatment.id,
                doseTime,
                status,
                targetProfile,
              );
            }
            updatedCount++;
          }

          if (!suppressSuccessBubble) {
            setState(() {
              _messages.add(_ChatMessage(
                text: l10n?.chatDoseBulkUpdatedMed(
                      updatedCount,
                      treatment.nombreMedicamento,
                      profileLabel,
                      statusLabel,
                    ) ??
                    '¡Se actualizaron **$updatedCount** dosis de **${treatment.nombreMedicamento}**$profileLabel a **$statusLabel** con éxito!',
                isUser: false,
                timestamp: DateTime.now(),
              ));
            });
          }
        } else {
          final doseTime = _findClosestDose(
            treatment,
            horaDosis: horaDosis,
            targetStatus: status,
          );
          if (doseTime == null) {
            setState(() {
              _messages.add(_ChatMessage(
                text: l10n?.chatDoseNoneForMed(
                      treatment.nombreMedicamento,
                      profileLabel,
                    ) ??
                    'No encontré ninguna dosis pendiente o programada cercana para **${treatment.nombreMedicamento}**$profileLabel.',
                isUser: false,
                timestamp: DateTime.now(),
              ));
            });
            _scrollToBottom();
            return;
          }

          if (status == DoseStatus.aplazada) {
            final newDoseTime = doseTime.add(Duration(minutes: minutes));
            final docRef = firestoreService.getMedicamentoDocRef(user.uid, treatment.id, targetProfile);
            
            await FirebaseFirestore.instance.runTransaction((transaction) async {
              final snapshot = await transaction.get(docRef);
              if (!snapshot.exists) return;
              final t = Tratamiento.fromFirestore(snapshot as DocumentSnapshot<Map<String, dynamic>>);
              final updatedMap = Map<String, DoseStatus>.from(t.doseStatus);
              final oldKey = doseTime.toIso8601String();
              updatedMap.remove(oldKey);
              updatedMap[newDoseTime.toIso8601String()] = DoseStatus.aplazada;
              transaction.update(docRef, {'doseStatus': updatedMap.map((k, v) => MapEntry(k, v.value))});
            });

            final doc = await docRef.get();
            if (doc.exists) {
              final updatedTratamiento = Tratamiento.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>);
              await NotificationService.rescheduleNextPendingDose(updatedTratamiento, user.uid);
            }

            if (!suppressSuccessBubble) {
              setState(() {
                _messages.add(_ChatMessage(
                  text: l10n?.chatDoseSnoozed(
                        treatment.nombreMedicamento,
                        profileLabel,
                        minutes,
                      ) ??
                      '¡Dosis de **${treatment.nombreMedicamento}**$profileLabel aplazada por **$minutes minutos** con éxito!',
                  isUser: false,
                ));
              });
            }
          } else {
            final inventoryResult = await firestoreService.updateDoseStatus(
              user.uid,
              treatment.id,
              doseTime,
              status,
              targetProfile,
            );

            final hasLowStock =
                status == DoseStatus.tomada && inventoryResult?.stockBajo == true;
            if (!suppressSuccessBubble) {
              String successMsg = l10n?.chatDoseMarked(
                    treatment.nombreMedicamento,
                    profileLabel,
                    statusLabel,
                  ) ??
                  '¡Dosis de **${treatment.nombreMedicamento}**$profileLabel marcada como **$statusLabel** con éxito!';
              if (hasLowStock) {
                successMsg += l10n?.chatDoseLowStockWarn(
                      inventoryResult!.dosisRestantes,
                    ) ??
                    '\n⚠️ *Advertencia: Stock bajo de este medicamento. Te quedan ${inventoryResult!.dosisRestantes} dosis.*';
              }

              setState(() {
                _messages.add(_ChatMessage(
                  text: successMsg,
                  isUser: false,
                ));
              });
            } else if (hasLowStock) {
              final warnMsg = l10n?.chatDoseLowStockWarn(
                    inventoryResult!.dosisRestantes,
                  ) ??
                  '⚠️ *Advertencia: Stock bajo de **${treatment.nombreMedicamento}**$profileLabel. Te quedan ${inventoryResult!.dosisRestantes} dosis.*';
              setState(() {
                _messages.add(_ChatMessage(
                  text: warnMsg.trim(),
                  isUser: false,
                ));
              });
            }
          }
        }
      }
      _scrollToBottom();
      _saveChatToFirestore();
    } catch (e) {
      final l10n = mounted ? AppLocalizations.of(context) : null;
      setState(() {
        _messages.add(_ChatMessage(
          text: l10n?.chatDoseUpdateError(e.toString()) ??
              'No pude realizar la acción de actualización: ${e.toString()}',
          isUser: false,
        ));
      });
      _scrollToBottom();
      _saveChatToFirestore();
    }
  }

  Future<void> _executeUpdateInventory(
    String medName,
    int cantidad,
    String modo, {
    String? targetProfileName,
  }) async {
    final authService = context.read<AuthService>();
    final firestoreService = context.read<FirestoreService>();
    final user = authService.currentUser;
    if (user == null || cantidad < 0) return;

    try {
      CaregiverProfile? targetProfile;
      if (targetProfileName != null && targetProfileName.isNotEmpty) {
        targetProfile = _resolveCaregiverProfile(name: targetProfileName);
      }
      targetProfile ??= _getActiveProfile();

      List<Tratamiento> treatments = [];
      final normQuery = _normalizeForMatch(medName);

      if (targetProfile == null) {
        final prefNotifier = context.read<PreferenceNotifier>();
        final caregiverNotifier = context.read<CaregiverNotifier>();
        final isAnimal = prefNotifier.isAnimalMode;
        final isCaregiver = caregiverNotifier.isCaregiverModeActive;

        if (isCaregiver || isAnimal) {
          final candidates = caregiverNotifier.managedProfiles
              .where((p) => isAnimal ? p.isAnimal : !p.isAnimal)
              .toList();

          for (final candidate in candidates) {
            final txs = await firestoreService.getMedicamentos(user.uid, candidate);
            final match = txs.any((t) {
              if (!t.isActivo && t.isFinalizado) return false;
              if (normQuery.isEmpty) return true;
              final normMed = _normalizeForMatch(t.nombreMedicamento);
              return normMed.contains(normQuery) || normQuery.contains(normMed);
            });
            if (match) {
              targetProfile = candidate;
              treatments = txs;
              break;
            }
          }
        }
      }

      if (treatments.isEmpty) {
        treatments = await firestoreService.getMedicamentosStream(user.uid, targetProfile).first;
      }
      final runningTreatments = treatments.where((t) => t.isActivo || !t.isFinalizado).toList();
      final isGeneric = normQuery.isEmpty ||
          normQuery == 'dosis' ||
          normQuery == 'medicamento' ||
          normQuery == 'pastilla' ||
          normQuery == 'pastillas' ||
          normQuery == 'caja';

      final treatment = (isGeneric && runningTreatments.length == 1)
          ? runningTreatments.first
          : runningTreatments.firstWhere(
              (t) {
                final normMed = _normalizeForMatch(t.nombreMedicamento);
                return normQuery.isNotEmpty &&
                    (normMed.contains(normQuery) || normQuery.contains(normMed));
              },
              orElse: () => throw Exception(
                AppLocalizations.of(context)?.chatDoseMedNotFound(medName) ??
                    'No se encontró el medicamento "$medName".',
              ),
            );

      await firestoreService.updateTreatmentInventory(
        userId: user.uid,
        docId: treatment.id,
        cantidad: cantidad,
        modo: modo,
        profile: targetProfile,
      );
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _messages.add(_ChatMessage(
          text: l10n?.chatDoseUpdateError(e.toString()) ??
              'No pude actualizar el inventario: ${e.toString()}',
          isUser: false,
        ));
      });
      _scrollToBottom();
      _saveChatToFirestore();
    }
  }

  DateTime? _findClosestDose(
    Tratamiento t, {
    String? horaDosis,
    DoseStatus? targetStatus,
  }) {
    final now = DateTime.now();
    final candidates = <({DateTime time, DoseStatus status, bool isRecorded})>[];

    t.doseStatus.forEach((key, status) {
      final time = DateTime.tryParse(key);
      if (time != null) {
        candidates.add((time: time, status: status, isRecorded: true));
      }
    });

    // Include calculated doses for today that aren't already recorded within 30 min
    final todayDoses = GeminiService.calculateDayDoses(t, now, now: now);
    for (final item in todayDoses) {
      final time = item['time'] as DateTime;
      final isRecorded = item['isRecorded'] == true;
      final status = item['status'] as DoseStatus;
      final duplicate = candidates.any(
        (existing) => existing.time.difference(time).inMinutes.abs() <= 30,
      );
      if (!isRecorded && !duplicate) {
        candidates.add((time: time, status: status, isRecorded: false));
      }
    }

    if (candidates.isEmpty) return null;

    DateTime closestTo(
      Iterable<({DateTime time, DoseStatus status, bool isRecorded})> pool,
      DateTime reference,
    ) {
      var best = pool.first.time;
      var minDiff = best.difference(reference).abs();
      for (final c in pool.skip(1)) {
        final diff = c.time.difference(reference).abs();
        if (diff < minDiff) {
          minDiff = diff;
          best = c.time;
        }
      }
      return best;
    }

    // Priority 1: Explicit horaDosis match ("HH:mm")
    if (horaDosis != null && horaDosis.trim().isNotEmpty) {
      final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(horaDosis.trim());
      if (match != null) {
        final h = int.tryParse(match.group(1)!);
        final m = int.tryParse(match.group(2)!);
        if (h != null && m != null && h >= 0 && h <= 23 && m >= 0 && m <= 59) {
          final requestedToday = DateTime(now.year, now.month, now.day, h, m);
          final nearToday = candidates.where(
            (c) => c.time.difference(requestedToday).inMinutes.abs() <= 90,
          ).toList();
          if (nearToday.isNotEmpty) {
            return closestTo(nearToday, requestedToday);
          }

          final targetMinutes = h * 60 + m;
          final recorded = candidates.where((c) => c.isRecorded).toList();
          if (recorded.isNotEmpty) {
            var best = recorded.first;
            var bestMinDiff = ((best.time.hour * 60 + best.time.minute) - targetMinutes).abs();
            for (final c in recorded.skip(1)) {
              final d = ((c.time.hour * 60 + c.time.minute) - targetMinutes).abs();
              if (d < bestMinDiff) {
                bestMinDiff = d;
                best = c;
              }
            }
            if (bestMinDiff <= 90) {
              return best.time;
            }
          }
        }
      }
    }

    // Priority 2: Actionable doses (unrecorded or pending/notified/snoozed) not already in targetStatus
    final actionable = candidates.where((c) {
      final isActionable = !c.isRecorded ||
          c.status == DoseStatus.pendiente ||
          c.status == DoseStatus.notificada ||
          c.status == DoseStatus.aplazada;
      return isActionable && (targetStatus == null || c.status != targetStatus);
    }).toList();
    if (actionable.isNotEmpty) {
      return closestTo(actionable, now);
    }

    // Priority 3: Status-different doses (e.g. an omitida dose when marking tomada)
    if (targetStatus != null) {
      final differentStatus = candidates.where((c) => c.status != targetStatus).toList();
      if (differentStatus.isNotEmpty) {
        return closestTo(differentStatus, now);
      }
    }

    // Priority 4: Fallback to closest candidate overall
    return closestTo(candidates, now);
  }

  Future<void> _saveChatToFirestore() async {
    final authService = context.read<AuthService>();
    final firestoreService = context.read<FirestoreService>();
    final user = authService.currentUser;
    if (user == null || _messages.isEmpty) return;

    final userMessages = _messages.where((m) => m.isUser).toList();
    if (userMessages.isEmpty) return;

    final firstUserMsg = userMessages.first.text;
    final title = firstUserMsg.length > 30 ? '${firstUserMsg.substring(0, 27)}...' : firstUserMsg;

    _currentChatId ??= FirebaseFirestore.instance.collection('dummy').doc().id;

    final messagesData = _messages
        .where((m) => !m.isStreaming)
        .map((m) => {
              'text': m.text,
              'isUser': m.isUser,
              'timestamp': m.timestamp.toIso8601String(),
              if (m.prescriptionData != null) 'prescriptionData': m.prescriptionData,
              if (m.showAdherenceChart) 'showAdherenceChart': true,
              if (m.adherenceChartData != null) 'adherenceChartData': m.adherenceChartData,
            })
        .toList();

    try {
      await firestoreService.saveChatSession(
        user.uid,
        _currentChatId!,
        title,
        messagesData,
        midiVariant: _effectiveVariant(listen: false).name,
      );
    } catch (e) {
      assert(() { debugPrint("Error saving chat session: $e"); return true; }());
    }
  }

  void _loadChatSession(String chatId, String title, List<dynamic> messagesData) {
    // Clear AI memory to prevent stale medication context from previous sessions
    final geminiService = context.read<GeminiService>();
    geminiService.clearHistory();

    setState(() {
      _currentChatId = chatId;
      _messages.clear();
      for (final m in messagesData) {
        if (m is Map) {
          final rawTime = m['timestamp'] as String?;
          final parsedTime = rawTime != null ? DateTime.tryParse(rawTime) : null;
          _messages.add(_ChatMessage(
            text: m['text'] as String? ?? '',
            isUser: m['isUser'] as bool? ?? false,
            timestamp: parsedTime,
            prescriptionData: m['prescriptionData'] != null
                ? Map<String, dynamic>.from(m['prescriptionData'] as Map)
                : null,
            showAdherenceChart: m['showAdherenceChart'] as bool? ?? false,
            adherenceChartData: m['adherenceChartData'] != null
                ? Map<String, dynamic>.from(m['adherenceChartData'] as Map)
                : null,
          ));
        }
      }
      _isGenerating = false;
    });
    final newHistory = <Map<String, dynamic>>[];
    for (int i = 0; i < _messages.length; i++) {
      final msg = _messages[i];
      if (i == 0 && !msg.isUser) continue;
      if (msg.text.isNotEmpty && !msg.isStreaming) {
        newHistory.add({
          'role': msg.isUser ? 'user' : 'assistant',
          'content': msg.text,
        });
      }
    }
    geminiService.syncHistory(newHistory);
    _scrollToBottom();
  }

  void _startNewChat() {
    _voiceService?.stopSpeaking();
    // Clear AI memory to start fresh without stale treatment context
    final geminiService = context.read<GeminiService>();
    geminiService.clearHistory();

    setState(() {
      _currentChatId = null;
      _messages.clear();
      _messages.add(
        _ChatMessage(
          text: _buildWelcomeText(_effectiveVariant(listen: false)),
          isUser: false,
        ),
      );
      _isGenerating = false;
    });
    _triggerInputGlow();
    _scrollToBottom();
  }

  String _buildUserFriendlyError(Object error) {
    final l10n = mounted ? AppLocalizations.of(context) : null;
    final errorText = error.toString();
    final normalized = errorText.toLowerCase();

    if (normalized.contains('falta la clave') ||
        normalized.contains('missing groq api key')) {
      return l10n?.chatErrMissingGroqKey ??
          'Falta configurar la clave de Groq API (--dart-define=GROQ_API_KEY=tu_clave).';
    }

    if (normalized.contains('401') ||
        normalized.contains('invalid api key') ||
        normalized.contains('autenticación') ||
        normalized.contains('invalid_api_key')) {
      return l10n?.chatErrInvalidGroqKey ??
          'La clave de Groq no es válida o expiró (Error 401). Verifica tu clave en console.groq.com.';
    }

    if (normalized.contains('413') || normalized.contains('request too large') || normalized.contains('extenso')) {
      return l10n?.chatErrTooLarge ??
          'El mensaje fue demasiado extenso (Error 413). Intenta con una pregunta más corta o inicia una nueva conversación para limpiar el contexto.';
    }

    if (normalized.contains('429') ||
        normalized.contains('rate limit') ||
        normalized.contains('quota') ||
        normalized.contains('rate_limit_exceeded')) {
      return l10n?.chatErrRateLimit ??
          'Se alcanzó el límite gratuito temporal de Groq (Error 429). Espera un minuto e inténtalo nuevamente.';
    }

    if (normalized.contains('404') ||
        normalized.contains('model_not_found') ||
        normalized.contains('does not exist')) {
      return l10n?.chatErrModelNotFound ??
          'El modelo de IA solicitado no está disponible temporalmente en tu cuenta de Groq (Error 404).';
    }

    if (normalized.contains('timeout') || normalized.contains('timed out')) {
      return l10n?.chatErrTimeout ??
          'La respuesta tardó demasiado. Verifica tu conexión a internet e inténtalo de nuevo.';
    }

    return l10n?.chatErrGeneric(errorText) ??
        'No fue posible generar una respuesta. Detalle técnico: $errorText';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Widget _buildQuickActionCard({
    required String title,
    required String subtitle,
    required AppIconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    final pref = context.watch<PreferenceNotifier>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isHighContrast = pref.highContrast;

    final cardGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? [
              Color.alphaBlend(color.withValues(alpha: 0.06), Theme.of(context).cardColor),
              Color.alphaBlend(color.withValues(alpha: 0.16), Theme.of(context).cardColor),
            ]
          : [
              Color.alphaBlend(color.withValues(alpha: 0.03), Colors.white),
              Color.alphaBlend(color.withValues(alpha: 0.10), Colors.white),
            ],
    );

    return Expanded(
      child: _PressableScale(
        onTap: onTap,
        scaleFactor: 0.97,
        child: Container(
          margin: const EdgeInsets.all(6),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          decoration: BoxDecoration(
            gradient: cardGradient,
            borderRadius: BorderRadius.circular(18),
            border: AppTheme.showCardBorderOf(context)
                ? Border.all(
                    color: isHighContrast ? color : AppTheme.of(context).borderColor,
                    width: isHighContrast ? 1.5 : 1.0,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.22)
                    : color.withValues(alpha: 0.08),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: isDark ? 0.22 : 0.15),
                  shape: BoxShape.circle,
                ),
                child: AppIcon(icon: icon, color: color, size: 24),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryTextColor,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? Color.lerp(color, Colors.white, 0.30)
                      : Color.lerp(color, AppTheme.primaryTextColor, 0.15),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFollowUpChips(_ChatMessage lastMessage, MidiVariant variant) {
    final pref = context.read<PreferenceNotifier>();
    final palette = AppTheme.of(context);
    final showBorder = pref.showCardBorder || pref.highContrast;
    final suggestions = ChatFollowUpSuggester.suggest(
      lastAssistantMessage: lastMessage.text,
      isAnimalMode: variant == MidiVariant.vet,
      isCaregiverMode:
          variant == MidiVariant.family || variant == MidiVariant.patients,
      isFamilyCaregiver: variant == MidiVariant.family,
      activeProfileName: _effectiveActiveProfileFor(variant)?.name,
      hasPrescriptionCard: lastMessage.prescriptionData != null,
      hasAdherenceChart: lastMessage.showAdherenceChart,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 2, bottom: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: suggestions.map((label) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ActionChip(
                label: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: palette.primaryColor,
                  ),
                ),
                backgroundColor: palette.primaryColor.withValues(alpha: 0.08),
                side: showBorder
                    ? BorderSide(
                        color: palette.primaryColor.withValues(
                          alpha: pref.highContrast ? 0.85 : 0.30,
                        ),
                      )
                    : BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _sendSuggestion(label);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDisclaimerCard(MidiVariant variant) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n?.localeName ?? 'es';
    final isEn = lang.startsWith('en');
    final isPt = lang.startsWith('pt');
    final prefNotifier = context.read<PreferenceNotifier>();

    String disclaimerText;
    AppIconData icon = HugeIcons.strokeRoundedShield01;
    Color color = AppTheme.primaryColor;

    if (variant == MidiVariant.vet) {
      disclaimerText = l10n?.chatDisclaimerAnimal ??
          'Midi no reemplaza la consulta con un médico veterinario colegiado. Ante sospecha de intoxicación por fármacos humanos o emergencias, acude de inmediato a una clínica veterinaria.';
      icon = HugeIcons.strokeRoundedPawPrint;
      color = Colors.green;
    } else if (variant == MidiVariant.family) {
      disclaimerText = isEn
          ? 'Midi Family helps organize home care with love and clarity. Always double-check doses and allergies with your family\'s doctor.'
          : (isPt
              ? 'O Midi Família ajuda a organizar os cuidados em casa com carinho e clareza. Confirme sempre doses e alergias com o médico da família.'
              : 'Midi Familia te acompaña en el cuidado en casa con calma y claridad. Verifica siempre dosis y alergias con el médico de tu familia.');
      icon = HugeIcons.strokeRoundedShield01;
      color = MidiVariant.family.palette.accent;
    } else if (variant == MidiVariant.patients) {
      disclaimerText = l10n?.chatDisclaimerCaregiver ??
          'Midi es un asistente de apoyo al cuidado. La administración de medicamentos debe ser verificada según las prescripciones médicas y la regla de los 5 correctos.';
      icon = HugeIcons.strokeRoundedFirstAidKit;
      color = Colors.indigo;
    } else {
      disclaimerText = l10n?.chatBotMedicalDisclaimer ??
          'Midi no reemplaza la opinión médica profesional. Ante cualquier duda de salud, consulta a tu médico.';
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: (prefNotifier.interfaceStyle == 'modern' &&
                !prefNotifier.highContrast)
            ? ((Theme.of(context).brightness == Brightness.dark)
                ? color.withValues(alpha: 0.08)
                : color.withValues(alpha: 0.06))
            : color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: AppTheme.showCardBorderOf(context)
            ? Border.all(
                color: prefNotifier.highContrast
                    ? color
                    : AppTheme.of(context).borderColor,
                width: prefNotifier.highContrast ? 1.5 : 1.0,
              )
            : null,
      ),
      child: Row(
        children: [
          AppIcon(icon: icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              disclaimerText,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.secondaryTextColor,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialOptions(MidiVariant variant) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n?.localeName ?? 'es';
    final isEn = lang.startsWith('en');
    final isPt = lang.startsWith('pt');
    final isAnimal = variant == MidiVariant.vet;
    final isFamily = variant == MidiVariant.family;
    final isPatients = variant == MidiVariant.patients;
    final activeProfile = _effectiveActiveProfileFor(variant);

    List<Widget> optionRows;

    if (isAnimal) {
      if (activeProfile != null) {
        final petName = activeProfile.name.trim();
        optionRows = [
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickPlanOf(petName) ?? 'Plan de $petName',
                subtitle: l10n?.chatQuickDosesSchedules ?? 'Dosis y horarios',
                icon: HugeIcons.strokeRoundedMedicine02,
                color: const Color(0xFF2F6DB4),
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPetActive(petName) ??
                      '¿Cuáles son los tratamientos activos de $petName?',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickWhenEndsTitle ?? '¿Cuándo termina?',
                subtitle:
                    l10n?.chatQuickWhenEndsShort ?? 'Días restantes y fin',
                icon: HugeIcons.strokeRoundedCalendar04,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPetWhenEnds(petName) ??
                      '¿Cuándo va a terminar el tratamiento de $petName y cuántos días faltan?',
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickDoseByWeightTitle ?? 'Dosis por peso',
                subtitle: l10n?.chatQuickDoseByWeightSub(petName) ??
                    'Cálculo para $petName',
                icon: HugeIcons.strokeRoundedPawPrint,
                color: Colors.green,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPetDoseWeight(petName) ??
                      '¿Cómo se calculan las dosis por peso para $petName y por qué es peligroso asumir dosis humanas?',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickToxicDrugsTitle ?? 'Fármacos tóxicos',
                subtitle:
                    l10n?.chatQuickToxicDrugsSub ?? 'Peligros para mascotas',
                icon: HugeIcons.strokeRoundedAlert02,
                color: Colors.redAccent,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptToxicDrugs ??
                      '¿Qué medicamentos humanos comunes son tóxicos o mortales para perros y gatos?',
                ),
              ),
            ],
          ),
        ];
      } else {
        optionRows = [
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickTreatmentsTitle ?? 'Tratamientos',
                subtitle:
                    l10n?.chatQuickAllPetsSub ?? 'Ver todas las mascotas',
                icon: HugeIcons.strokeRoundedMedicine02,
                color: const Color(0xFF2F6DB4),
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptAllPetsActive ??
                      '¿Cuáles son los tratamientos activos de cada una de mis mascotas?',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickWhenTheyEndTitle ?? '¿Cuándo terminan?',
                subtitle: l10n?.chatQuickEndPerPetSub ?? 'Fin por mascota',
                icon: HugeIcons.strokeRoundedCalendar04,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptAllPetsWhenEnds ??
                      '¿Cuándo finaliza el tratamiento de cada una de mis mascotas y cuántos días le quedan a cada una?',
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickToxicDrugsTitle ?? 'Fármacos tóxicos',
                subtitle:
                    l10n?.chatQuickToxicDrugsDeadlySub ?? 'Peligros mortales',
                icon: HugeIcons.strokeRoundedAlert02,
                color: Colors.redAccent,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptToxicDrugs ??
                      '¿Qué medicamentos humanos comunes son tóxicos o mortales para perros y gatos?',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickForbiddenFoodsTitle ??
                    'Alimentos prohibidos',
                subtitle: l10n?.chatQuickForbiddenFoodsSub ??
                    'Comidas y plantas tóxicas',
                icon: HugeIcons.strokeRoundedUtensilsCrossed,
                color: Colors.orange,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptForbiddenFoods ??
                      '¿Qué alimentos y plantas habituales en el hogar son tóxicos para perros y gatos?',
                ),
              ),
            ],
          ),
        ];
      }
    } else if (isFamily) {
      final familyColor = MidiVariant.family.palette.accent;
      if (activeProfile != null) {
        final famName = activeProfile.name.trim();
        optionRows = [
          Row(
            children: [
              _buildQuickActionCard(
                title: isEn
                    ? '$famName\'s plan'
                    : (isPt ? 'Plano de $famName' : 'Plan de $famName'),
                subtitle: isEn
                    ? 'Meds & times'
                    : (isPt ? 'Remédios e horários' : 'Tomas y horarios'),
                icon: HugeIcons.strokeRoundedMedicine02,
                color: familyColor,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'What medications and schedules does $famName have today?'
                      : (isPt
                          ? 'Quais medicamentos e horários $famName tem hoje?'
                          : '¿Qué medicamentos y horarios tiene $famName hoy?'),
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickWhenEndsTitle ?? '¿Cuándo termina?',
                subtitle: l10n?.chatQuickWhenEndsSubtitle ??
                    'Fechas y días restantes',
                icon: HugeIcons.strokeRoundedCalendar04,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'When does $famName\'s treatment end and how many days are left?'
                      : (isPt
                          ? 'Quando termina o tratamento de $famName e quantos dias faltam?'
                          : '¿Cuándo termina el tratamiento de $famName y cuántos días faltan?'),
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildQuickActionCard(
                title: isEn
                    ? 'Home care tips'
                    : (isPt ? 'Cuidados em casa' : 'Cuidados en casa'),
                subtitle: isEn
                    ? 'Calm daily routine'
                    : (isPt ? 'Rotina tranquila' : 'Rutina sin estrés'),
                icon: HugeIcons.strokeRoundedShield01,
                color: Colors.amber.shade800,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'Give me simple home-care tips to organize $famName\'s medications calmly.'
                      : (isPt
                          ? 'Dê dicas simples para organizar os medicamentos de $famName em casa.'
                          : 'Dame consejos prácticos para organizar las tomas de $famName en casa con calma.'),
                ),
              ),
              _buildQuickActionCard(
                title: isEn
                    ? 'Alerts & allergies'
                    : (isPt ? 'Alertas e alergias' : 'Alertas y alergias'),
                subtitle: isEn
                    ? 'Safety notes'
                    : (isPt ? 'Cuidados importantes' : 'Precauciones'),
                icon: HugeIcons.strokeRoundedAlert02,
                color: Colors.purple,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'What precautions or allergies should I watch for with $famName\'s treatments?'
                      : (isPt
                          ? 'Quais cuidados ou alergias devo observar nos tratamentos de $famName?'
                          : '¿Qué precauciones y posibles alergias debo vigilar con los tratamientos de $famName?'),
                ),
              ),
            ],
          ),
        ];
      } else {
        optionRows = [
          Row(
            children: [
              _buildQuickActionCard(
                title: isEn
                    ? 'Family doses'
                    : (isPt ? 'Doses da família' : 'Dosis de mi familia'),
                subtitle: isEn
                    ? 'Today\'s summary'
                    : (isPt ? 'Resumo de hoje' : 'Resumen de hoy'),
                icon: HugeIcons.strokeRoundedMedicine02,
                color: familyColor,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'What doses are due today for each member of my family?'
                      : (isPt
                          ? 'Quais doses estão programadas hoje para cada familiar?'
                          : '¿Qué dosis tocan hoy para cada uno de mis familiares?'),
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickWhenTheyEndTitle ?? '¿Cuándo terminan?',
                subtitle: isEn
                    ? 'End date per member'
                    : (isPt ? 'Fim por familiar' : 'Fin por familiar'),
                icon: HugeIcons.strokeRoundedCalendar04,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'When does each family member\'s treatment end and how many days are left?'
                      : (isPt
                          ? 'Quando termina o tratamento de cada familiar e quantos dias faltam?'
                          : '¿Cuándo termina el tratamiento de cada familiar y cuántos días faltan?'),
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildQuickActionCard(
                title: isEn
                    ? 'Home care tips'
                    : (isPt ? 'Cuidados em casa' : 'Cuidados en casa'),
                subtitle: isEn
                    ? 'Daily routine help'
                    : (isPt ? 'Rotina diária' : 'Apoyo en casa'),
                icon: HugeIcons.strokeRoundedShield01,
                color: Colors.amber.shade800,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'Give me simple tips to manage medications at home for several family members without confusion.'
                      : (isPt
                          ? 'Dê dicas simples para organizar remédios de vários familiares em casa sem confusão.'
                          : 'Dame consejos sencillos para cuidar y organizar los medicamentos de varios familiares en casa sin confusiones.'),
                ),
              ),
              _buildQuickActionCard(
                title: isEn
                    ? 'Today\'s log'
                    : (isPt ? 'Registro de hoje' : 'Tomas de hoy'),
                subtitle: isEn
                    ? 'Taken & pending'
                    : (isPt ? 'Tomadas e pendentes' : 'Tomadas y pendientes'),
                icon: HugeIcons.strokeRoundedCheckList,
                color: Colors.purple,
                onTap: () => _sendSuggestion(
                  isEn
                      ? 'Which doses today are taken or still pending for each family member?'
                      : (isPt
                          ? 'Quais doses de hoje já foram tomadas ou estão pendentes para cada familiar?'
                          : '¿Qué dosis de hoy ya se tomaron o están pendientes para cada familiar?'),
                ),
              ),
            ],
          ),
        ];
      }
    } else if (isPatients) {
      if (activeProfile != null) {
        final patientName = activeProfile.name.trim();
        optionRows = [
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickPlanOf(patientName) ??
                    'Plan de $patientName',
                subtitle: l10n?.chatQuickMedsSchedulesSub ??
                    'Medicamentos y horarios',
                icon: HugeIcons.strokeRoundedFirstAidKit,
                color: Colors.indigo,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPatientActive(patientName) ??
                      '¿Cuáles son los tratamientos y horarios programados para $patientName?',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickWhenEndsTitle ?? '¿Cuándo termina?',
                subtitle: l10n?.chatQuickWhenEndsSubtitle ??
                    'Fechas y días restantes',
                icon: HugeIcons.strokeRoundedCalendar04,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPatientWhenEnds(patientName) ??
                      '¿Cuándo finaliza el tratamiento de $patientName y cuántos días le faltan?',
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickFiveRightsTitle ?? 'Los 5 correctos',
                subtitle: l10n?.chatQuickFiveRightsSub ??
                    'Seguridad en administración',
                icon: HugeIcons.strokeRoundedCheckmarkBadge01,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptFiveRightsPatient(patientName) ??
                      'Recuérdame la regla de los 5 correctos para la administración segura de medicamentos a $patientName.',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickAlertsCareTitle ?? 'Alertas y cuidados',
                subtitle: l10n?.chatQuickAlertsCareSub ?? 'Alergias y notas',
                icon: HugeIcons.strokeRoundedAlert02,
                color: Colors.amber.shade800,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPatientAlerts(patientName) ??
                      '¿Qué precauciones y posibles alergias debo vigilar con los tratamientos de $patientName?',
                ),
              ),
            ],
          ),
        ];
      } else {
        optionRows = [
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickPatientDosesTitle ?? 'Dosis de pacientes',
                subtitle: l10n?.chatQuickTodaySummarySub ?? 'Resumen de hoy',
                icon: HugeIcons.strokeRoundedFirstAidKit,
                color: Colors.indigo,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPatientsDosesToday ??
                      '¿Cuáles son las dosis programadas para hoy agrupadas por paciente?',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickWhenTheyEndTitle ?? '¿Cuándo terminan?',
                subtitle: l10n?.chatQuickEndPerPatientSub ??
                    'Fin de tratamiento por paciente',
                icon: HugeIcons.strokeRoundedCalendar04,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPatientsWhenEnds ??
                      '¿Cuándo termina el tratamiento de cada paciente y cuántos días restan para cada uno?',
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildQuickActionCard(
                title: l10n?.chatQuickFiveRightsTitle ?? 'Los 5 correctos',
                subtitle:
                    l10n?.chatQuickClinicalSafetySub ?? 'Seguridad clínica',
                icon: HugeIcons.strokeRoundedCheckmarkBadge01,
                color: Colors.teal,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptFiveRightsGeneral ??
                      'Recuérdame la regla de los 5 correctos para la administración segura de medicamentos.',
                ),
              ),
              _buildQuickActionCard(
                title: l10n?.chatQuickDoseLogTitle ?? 'Registro de tomas',
                subtitle: l10n?.chatQuickPendingPerPatientSub ??
                    'Pendientes por paciente',
                icon: HugeIcons.strokeRoundedCheckList,
                color: Colors.purple,
                onTap: () => _sendSuggestion(
                  l10n?.chatPromptPatientsPending ??
                      '¿Qué dosis de hoy están marcadas como tomadas o pendientes según cada paciente?',
                ),
              ),
            ],
          ),
        ];
      }
    } else {
      optionRows = [
        Row(
          children: [
            _buildQuickActionCard(
              title: l10n?.chatBotQuickMeds ?? 'Mis medicamentos',
              subtitle: l10n?.chatBotQuickMedsSubtitle ?? 'Info, dosis y horarios',
              icon: HugeIcons.strokeRoundedMedicine02,
              color: const Color(0xFF2F6DB4),
              onTap: () => _sendSuggestion(l10n?.chatPromptMyMeds ?? 'Háblame de mis medicamentos activos'),
            ),
            _buildQuickActionCard(
              title: l10n?.chatQuickWhenEndsTitle ?? '¿Cuándo termina?',
              subtitle: l10n?.chatQuickWhenEndsSubtitle ?? 'Fechas y días restantes',
              icon: HugeIcons.strokeRoundedCalendar04,
              color: Colors.teal,
              onTap: () => _sendSuggestion(l10n?.chatPromptWhenEnds ?? '¿Cuándo va a terminar mi tratamiento y cuántos días me faltan?'),
            ),
          ],
        ),
        Row(
          children: [
            _buildQuickActionCard(
              title: l10n?.chatBotQuickReminders ?? 'Recordatorios',
              subtitle: l10n?.chatBotQuickRemindersSubtitle ?? 'Alarmas y notificaciones',
              icon: HugeIcons.strokeRoundedNotification01,
              color: Colors.green,
              onTap: () => _sendSuggestion(l10n?.chatPromptReminders ?? '¿Cuáles son mis próximos recordatorios para hoy?'),
            ),
            _buildQuickActionCard(
              title: l10n?.chatBotQuickProgress ?? 'Mi progreso',
              subtitle: l10n?.chatBotQuickProgressSubtitle ?? 'Adherencia y estadísticas',
              icon: HugeIcons.strokeRoundedChartNoAxesColumn,
              color: Colors.purple,
              onTap: () => _sendSuggestion(l10n?.chatPromptProgress ?? 'Muéstrame mi reporte de progreso y estadísticas de adherencia'),
            ),
          ],
        ),
      ];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            l10n?.chatBotAskAbout ?? 'Puedes preguntarme sobre:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.secondaryTextColor,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...optionRows,
        const SizedBox(height: 8),
        _buildDisclaimerCard(variant),
      ],
    );
  }

  Widget _buildComposer() {
    final l10n = AppLocalizations.of(context);
    final isEnabled = (_hasText || _isGenerating == false) && !_isGenerating;
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Live speaking indicator pill
          if (_voiceService != null)
            ValueListenableBuilder<bool>(
              valueListenable: _voiceService!.isSpeakingNotifier,
              builder: (context, isSpeaking, _) {
                final palette = AppTheme.of(context);
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeOutCubic,
                  child: !isSpeaking || _isRecording
                      ? const SizedBox.shrink(key: ValueKey('speaking_hidden'))
                      : RepaintBoundary(
                          key: const ValueKey('speaking_pill'),
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: palette.cardColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: palette.primaryColor.withValues(alpha: 0.35),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? 0.40
                                        : 0.12,
                                  ),
                                  blurRadius: 14,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppIcon(
                                  icon: HugeIcons.strokeRoundedAudioWave01,
                                  size: 16,
                                  color: palette.primaryColor,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  l10n?.chatMidiSpeaking ??
                                      'Midi está hablando...',
                                  style: TextStyle(
                                    color: palette.primaryColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () {
                                    HapticFeedback.lightImpact();
                                    _voiceService?.stopSpeaking();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: AppIcon(
                                      icon: HugeIcons.strokeRoundedStopCircle,
                                      size: 20,
                                      color: palette.primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                );
              },
            ),
          // Recording indicator with reactive amplitude bars
          if (_isRecording)
            Builder(
              builder: (context) {
                final pref = context.watch<PreferenceNotifier>();
                final useGlass =
                    pref.interfaceStyle == 'modern' && !pref.highContrast;
                final isDark = Theme.of(context).brightness == Brightness.dark;
                final palette = AppTheme.of(context);
                final pillRadius = BorderRadius.circular(20);
                final pillSurfaceColor = Color.alphaBlend(
                  AppTheme.errorColor.withValues(alpha: isDark ? 0.20 : 0.09),
                  palette.cardColor.withValues(alpha: useGlass ? 0.90 : 1.0),
                );
                return RepaintBoundary(
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    decoration: BoxDecoration(
                      borderRadius: pillRadius,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.42 : 0.12,
                          ),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: GlassSurface(
                      useGlass: useGlass,
                      mode: GlassMode.lightBlur,
                      sigma: 8.0,
                      borderRadius: pillRadius,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: pillSurfaceColor,
                          borderRadius: pillRadius,
                          border: Border.all(
                            color: AppTheme.errorColor.withValues(
                              alpha: pref.highContrast ? 0.80 : 0.35,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            if (_voiceService != null)
                              ValueListenableBuilder<double>(
                                valueListenable:
                                    _voiceService!.recordingAmplitudeNotifier,
                                builder: (_, level, __) {
                                  return _AmplitudeBars(
                                    level: level,
                                    color: AppTheme.errorColor,
                                  );
                                },
                              )
                            else
                              Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: AppTheme.errorColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                l10n?.chatBotRecordingNotice ??
                                    'Grabando... Toca el mic para enviar',
                                style: const TextStyle(
                                  color: AppTheme.errorColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              icon: const AppIcon(
                                icon: HugeIcons.strokeRoundedCancelCircle,
                                color: AppTheme.errorColor,
                              ),
                              onPressed: _cancelVoiceRecording,
                              tooltip: l10n?.chatBotCancelRecording ??
                                  'Cancelar grabación',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Builder(
              builder: (context) {
                final pref = context.watch<PreferenceNotifier>();
                final useGlass = pref.interfaceStyle == 'modern' && !pref.highContrast;
                final isDark = Theme.of(context).brightness == Brightness.dark;

                final showBorder = pref.showCardBorder || pref.highContrast;
                final palette = AppTheme.of(context);
                final composerBorderRadius = BorderRadius.circular(24);
                final cameraButton = Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Tooltip(
                    message: 'Escanear receta o caja',
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: _isGenerating || _isRecording
                            ? null
                            : () {
                                HapticFeedback.lightImpact();
                                _scanPrescription();
                              },
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Center(
                            child: AppIcon(
                              icon: HugeIcons.strokeRoundedCamera01,
                              color: (_isGenerating || _isRecording)
                                  ? palette.secondaryTextColor.withValues(alpha: 0.4)
                                  : palette.primaryColor,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
                final inputField = TextField(
                  controller: _messageController,
                  focusNode: _inputFocusNode,
                  minLines: 1,
                  maxLines: 4,
                  enabled: !_isRecording,
                  textCapitalization: TextCapitalization.sentences,
                  style: TextStyle(color: palette.primaryTextColor),
                  decoration: InputDecoration(
                    hintText: _isRecording
                        ? (l10n?.chatBotListening ?? 'Escuchando...')
                        : (l10n?.chatBotInputHint ?? 'Pregunta lo que necesitas...'),
                    hintStyle: TextStyle(
                      color: _isRecording
                          ? AppTheme.errorColor.withValues(alpha: 0.6)
                          : palette.secondaryTextColor.withValues(alpha: 0.6),
                      fontSize: 16,
                    ),
                    filled: !useGlass,
                    fillColor: useGlass
                        ? Colors.transparent
                        : Theme.of(context).cardColor,
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.fromLTRB(4, 14, 14, 14),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                );

                return Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: composerBorderRadius,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: isDark ? 0.55 : 0.10),
                              blurRadius: 18,
                              spreadRadius: isDark ? 1 : 0,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: AiGlowBorder(
                          borderRadius: composerBorderRadius,
                          triggerCount: _inputGlowTrigger,
                          enabled: !_isRecording && !pref.highContrast,
                          child: GlassSurface(
                            useGlass: useGlass,
                            mode: GlassMode.lightBlur,
                            borderRadius: composerBorderRadius,
                            child: Container(
                              decoration: BoxDecoration(
                                color: useGlass
                                    ? (isDark
                                        ? Theme.of(context).cardColor.withValues(alpha: 0.55)
                                        : Colors.white.withValues(alpha: 0.62))
                                    : Theme.of(context).cardColor,
                                borderRadius: composerBorderRadius,
                                border: Border.all(
                                  color: _isRecording
                                      ? AppTheme.errorColor.withValues(alpha: 0.45)
                                      : (showBorder
                                          ? AppTheme.borderColor
                                          : (isDark
                                              ? Colors.white.withValues(alpha: 0.12)
                                              : Colors.white.withValues(alpha: 0.45))),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  cameraButton,
                                  Expanded(child: inputField),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                const SizedBox(width: 8),
                Builder(
                  builder: (context) {
                    final palette = AppTheme.of(context);
                    BoxDecoration luminousBox(Color baseColor) {
                      final topHighlight =
                          Color.lerp(baseColor, Colors.white, 0.16) ?? baseColor;
                      return BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [topHighlight, baseColor],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: isDark ? 0.20 : 0.28),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isDark
                                ? Colors.black.withValues(alpha: 0.48)
                                : baseColor.withValues(alpha: 0.28),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                          BoxShadow(
                            color: baseColor.withValues(alpha: isDark ? 0.44 : 0.26),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      );
                    }

                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: _isGenerating
                          ? _PressableScale(
                              key: const ValueKey('stop_generation_button'),
                              scaleFactor: 0.94,
                              onTap: _stopGeneration,
                              child: Tooltip(
                                message: 'Detener respuesta',
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: luminousBox(palette.primaryColor),
                                  child: const AppIcon(
                                    icon: HugeIcons.strokeRoundedStop,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),
                              ),
                            )
                          : _isTranscribing
                              ? Container(
                                  key: const ValueKey('loading'),
                                  width: 50,
                                  height: 50,
                                  padding: const EdgeInsets.all(12),
                                  decoration: luminousBox(palette.primaryColor),
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2.8,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : (!isEnabled || !_hasText)
                                  ? _PressableScale(
                                      key: const ValueKey('mic_button'),
                                      scaleFactor: 0.94,
                                      onTap: _isGenerating
                                          ? null
                                          : (_isRecording
                                              ? _stopVoiceRecordingAndSend
                                              : _startVoiceRecording),
                                      child: Container(
                                        width: 50,
                                        height: 50,
                                        decoration: luminousBox(
                                          _isRecording
                                              ? AppTheme.errorColor
                                              : palette.primaryColor,
                                        ),
                                        child: AppIcon(
                                          icon: _isRecording
                                              ? HugeIcons.strokeRoundedStop
                                              : HugeIcons.strokeRoundedMic01,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                      ),
                                    )
                                  : _PressableScale(
                                      key: const ValueKey('send_button'),
                                      scaleFactor: 0.94,
                                      onTap: _sendMessage,
                                      child: Container(
                                        width: 50,
                                        height: 50,
                                        decoration: luminousBox(palette.primaryColor),
                                        child: const AppIcon(
                                          icon: HugeIcons.strokeRoundedSent,
                                          color: Colors.white,
                                          size: 21,
                                        ),
                                      ),
                                    ),
                    );
                  },
                ),
              ],
            );
              },
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildHistoryDrawer(BuildContext context) {
    final authService = context.watch<AuthService>();
    final firestoreService = context.watch<FirestoreService>();
    final prefNotifier = context.watch<PreferenceNotifier>();
    final isModern = prefNotifier.interfaceStyle == 'modern';
    final highContrast = prefNotifier.highContrast;
    final useGlass = isModern && !highContrast;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = authService.currentUser;

    final palette = AppTheme.of(context);
    final drawerContent = Container(
      decoration: BoxDecoration(
        color: useGlass ? Colors.transparent : palette.backgroundColor,
      ),
      child: Stack(
        children: [
          Column(
            children: [
          SafeArea(
            bottom: false,
            child: SizedBox(
              height: kToolbarHeight,
              child: Row(
                children: [
                  IconButton(
                    icon: AppIcon(
                      icon: HugeIcons.strokeRoundedArrowLeft02,
                      color: palette.primaryTextColor,
                    ),
                    tooltip: AppLocalizations.of(context)?.chatHistoryBackTooltip ??
                        'Volver al chat',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)?.chatHistoryTitle ??
                            'Historial de Chats',
                        style: TextStyle(
                          color: palette.primaryTextColor,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: TextField(
              controller: _historySearchController,
              style: TextStyle(color: AppTheme.primaryTextColor, fontSize: 14),
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)?.chatHistorySearchHint ??
                    'Buscar en el historial...',
                hintStyle: TextStyle(
                  color: AppTheme.secondaryTextColor,
                  fontSize: 13.5,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(10),
                  child: AppIcon(
                    icon: HugeIcons.strokeRoundedSearch01,
                    size: 18,
                    color: AppTheme.secondaryTextColor,
                  ),
                ),
                suffixIcon: _historySearchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: AppTheme.secondaryTextColor,
                        ),
                        onPressed: () => _historySearchController.clear(),
                      )
                    : null,
                isDense: true,
                filled: true,
                fillColor: isDark
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.black.withValues(alpha: 0.04),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: user == null
                ? Center(
                    child: Text(
                      AppLocalizations.of(context)?.chatHistoryLoginRequired ??
                          'Inicia sesión para ver tu historial.',
                    ),
                  )
                : StreamBuilder<QuerySnapshot>(
                    stream: _chatSessionsStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return Center(
                          child: Text(
                            AppLocalizations.of(context)?.chatHistoryEmpty ??
                                'No hay chats anteriores.',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        );
                      }

                      final currentVariantName =
                          _effectiveVariant(listen: false).name;
                      final allDocs = snapshot.data!.docs.where((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        final docVariant = data['midiVariant'] as String? ??
                            MidiVariant.personal.name;
                        return docVariant == currentVariantName;
                      }).toList();
                      final docs = _historySearchQuery.isEmpty
                          ? allDocs
                          : allDocs.where((doc) {
                              final data = doc.data() as Map<String, dynamic>;
                              final title =
                                  (data['title'] as String? ?? '').toLowerCase();
                              if (title.contains(_historySearchQuery)) {
                                return true;
                              }
                              final msgs =
                                  data['messages'] as List<dynamic>? ?? [];
                              return msgs.any((m) =>
                                  m is Map &&
                                  (m['text'] as String? ?? '')
                                      .toLowerCase()
                                      .contains(_historySearchQuery));
                            }).toList();

                      if (docs.isEmpty) {
                        return Center(
                          child: Text(
                            AppLocalizations.of(context)?.chatHistoryNoMatches ??
                                'No se encontraron coincidencias.',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        );
                      }

                      return ModernContentFade(
                        child: ListView.builder(
                          padding: const EdgeInsets.only(bottom: 104),
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final data = doc.data() as Map<String, dynamic>;
                          final title = data['title'] as String? ??
                              (AppLocalizations.of(context)
                                      ?.chatHistoryUntitled ??
                                  'Sin título');
                          final messages = data['messages'] as List<dynamic>? ?? [];
                          final isSelected = _currentChatId == doc.id;

                          return ListTile(
                            leading: AppIcon(
icon: HugeIcons.strokeRoundedBubbleChat,
color: isSelected ? AppTheme.primaryColor : Colors.grey,
),
                            title: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color: isSelected ? AppTheme.primaryColor : AppTheme.primaryTextColor,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const AppIcon(icon: HugeIcons.strokeRoundedDelete02, size: 20, color: AppTheme.errorColor),
                              onPressed: () async {
                                final l10n = AppLocalizations.of(context);
                                final confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text(
                                      l10n?.chatHistoryDeleteTitle ??
                                          'Eliminar chat',
                                    ),
                                    content: Text(
                                      l10n?.chatHistoryDeleteConfirm ??
                                          '¿Estás seguro de que quieres eliminar esta conversación?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.of(context).pop(false),
                                        child: Text(
                                          l10n?.commonCancel ?? 'Cancelar',
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.of(context).pop(true),
                                        child: Text(
                                          l10n?.commonDelete ?? 'Eliminar',
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                                if (confirm == true) {
                                  await firestoreService.deleteChatSession(user.uid, doc.id);
                                  if (_currentChatId == doc.id) {
                                    _startNewChat();
                                  }
                                }
                              },
                            ),
                            onTap: () {
                              _loadChatSession(doc.id, title, messages);
                              Navigator.of(context).pop();
                            },
                          );
                        },
                      ),
                    );
                    },
                  ),
          ),
        ],
      ),
          Positioned(
            right: 20,
            bottom: 20,
            child: SafeArea(
              top: false,
              child: _PressableScale(
                scaleFactor: 0.96,
                onTap: () {
                  _startNewChat();
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        Color.lerp(palette.primaryColor, Colors.white, 0.16) ??
                            palette.primaryColor,
                        palette.primaryColor,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: isDark ? 0.20 : 0.28),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black.withValues(alpha: 0.48)
                            : palette.primaryColor.withValues(alpha: 0.28),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                      BoxShadow(
                        color: palette.primaryColor
                            .withValues(alpha: isDark ? 0.44 : 0.26),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppIcon(
                        icon: HugeIcons.strokeRoundedAdd01,
                        size: 22,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        AppLocalizations.of(context)?.chatHistoryNewChat ??
                            'Nuevo Chat',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final tintColor = isDark
        ? AppTheme.backgroundColor.withValues(alpha: 0.70)
        : Colors.white.withValues(alpha: 0.76);
    final fallbackTintColor = isDark
        ? AppTheme.backgroundColor.withValues(alpha: 0.90)
        : Colors.white.withValues(alpha: 0.92);

    return Drawer(
      width: MediaQuery.of(context).size.width,
      shape: const RoundedRectangleBorder(),
      backgroundColor: useGlass ? Colors.transparent : AppTheme.backgroundColor,
      elevation: useGlass ? 0 : 16,
      child: FrostedDrawerBackdrop(
        useGlass: useGlass,
        backdropImage: _chatBackdropImage,
        onRequestCapture: _captureChatBackdrop,
        tintColor: tintColor,
        fallbackTintColor: fallbackTintColor,
        child: drawerContent,
      ),
    );
  }

  TimeOfDay _parseHoraPrimeraDosis(dynamic raw) {
    if (raw is String) {
      final trimmed = raw.trim();
      final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(trimmed);
      if (match != null) {
        final hour = int.tryParse(match.group(1)!);
        final minute = int.tryParse(match.group(2)!);
        if (hour != null &&
            minute != null &&
            hour >= 0 &&
            hour <= 23 &&
            minute >= 0 &&
            minute <= 59) {
          return TimeOfDay(hour: hour, minute: minute);
        }
      }
    }
    return TimeOfDay.now();
  }

  Future<void> _handleConfirmRecipe(
    String name,
    String pres,
    int interval,
    int dosis,
    int duration,
    String notas,
    Map<String, dynamic> prescriptionData, {
    CaregiverProfile? targetProfile,
  }) async {
    final authService = context.read<AuthService>();
    final treatmentRepo = context.read<TreatmentRepository>();
    final geminiService = context.read<GeminiService>();
    final firestoreService = context.read<FirestoreService>();
    final user = authService.currentUser;
    if (user == null) return;

    final canProceed = await SubscriptionGuard.canAddTreatment(context);
    if (!canProceed || !mounted) return;

    final CaregiverProfile? effectiveProfile = targetProfile ??
        _resolveCaregiverProfile(
          name: prescriptionData['targetProfileName']?.toString(),
          id: prescriptionData['targetProfileId']?.toString(),
        ) ??
        _getActiveProfile();

    // Verificar interacciones farmacológicas con IA
    try {
      final result = await treatmentRepo.getTreatments(user.uid);
      if (result.isSuccess && result.data != null && result.data!.isNotEmpty) {
        final profileTreatments = result.data!.where((t) {
          if (effectiveProfile == null) return t.profileId == null;
          return t.profileId == effectiveProfile.id;
        }).toList();

        if (profileTreatments.isNotEmpty) {
          final interactionLang =
              mounted ? Localizations.localeOf(context).languageCode : 'es';
          final interactionResult = await geminiService.checkDrugInteractions(
            newDrugName: name,
            activeTreatments: profileTreatments,
            language: interactionLang,
          );
          if (interactionResult['hasInteraction'] == true && mounted) {
            final warningMessage = interactionResult['warningMessage'] as String? ??
                (AppLocalizations.of(context)?.chatInteractionFallback ??
                    'Se ha detectado una posible interacción medicamentosa.');
            final proceed = await DrugInteractionDialog.show(
              context,
              warningMessage: warningMessage,
            );
            if (!proceed || !mounted) return;
          }
        }
      }
    } catch (e) {
      assert(() { debugPrint('Error comprobando interacciones en chat: $e'); return true; }());
    }

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                AppLocalizations.of(context)?.chatSavingTreatmentDialog ??
                    'Guardando tratamiento en MedDue...',
              ),
            ),
          ],
        ),
      ),
    );

    try {
      final treatmentService = TreatmentService(firestoreService);
      await treatmentService.saveTreatment(
        userId: user.uid,
        profile: effectiveProfile,
        formData: TreatmentFormData(
          nombreMedicamento: name,
          presentacion: pres,
          cantidadActual: 100,
          cantidadTotalCaja: 100,
          dosisPorToma: dosis,
          horaPrimeraDosis: _parseHoraPrimeraDosis(prescriptionData['horaPrimeraDosis']),
          intervaloDosis: interval,
          duracionNumero: duration,
          duracionUnidad: DurationUnit.days,
          esIndefinido: false,
          notas: notas,
        ),
      );

      if (mounted) {
        Navigator.pop(context); // Close loading dialog

        final l10n = AppLocalizations.of(context);
        final prefNotifier = context.read<PreferenceNotifier>();
        final caregiverNotifier = context.read<CaregiverNotifier>();
        final isAnimal = prefNotifier.isAnimalMode;
        final isCaregiver = caregiverNotifier.isCaregiverModeActive;

        String successMsg;
        if (isAnimal && effectiveProfile != null) {
          successMsg = l10n?.chatTreatmentSavedAnimal(
                name,
                effectiveProfile.name,
              ) ??
              '¡Tratamiento de **$name** asignado y registrado para **${effectiveProfile.name}** 🐾! Las alarmas y dosis han quedado programadas.';
        } else if (isCaregiver && effectiveProfile != null) {
          successMsg = l10n?.chatTreatmentSavedCaregiver(
                name,
                effectiveProfile.name,
              ) ??
              '¡Tratamiento de **$name** asignado con éxito a **${effectiveProfile.name}** 🩺! Las alertas de administración están activas.';
        } else {
          successMsg = l10n?.chatTreatmentSavedPersonal(name) ??
              '¡Tratamiento de **$name** agregado con éxito a tu cuenta de MedDue! Las alarmas y notificaciones han sido configuradas.';
        }

        setState(() {
          prescriptionData['isSaved'] = true;
          if (effectiveProfile != null) {
            prescriptionData['targetProfileId'] = effectiveProfile.id;
            prescriptionData['targetProfileName'] = effectiveProfile.name;
          }
          _messages.add(_ChatMessage(
            text: successMsg,
            isUser: false,
          ));
        });
        _scrollToBottom();
        _saveChatToFirestore();
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context); // Close loading dialog
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
          content: Text(
            AppLocalizations.of(context)?.chatSaveError(e.toString()) ??
                'Error al guardar: $e',
          ),
          backgroundColor: AppTheme.errorColor,
        ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isModern = context.select<PreferenceNotifier, bool>(
      (p) => p.interfaceStyle == 'modern',
    );
    final useGlass = context.select<PreferenceNotifier, bool>(
      (p) => p.interfaceStyle == 'modern' && !p.highContrast,
    );
    final effectiveVariant = _effectiveVariant(listen: true);
    final topInset =
        isModern ? MediaQuery.paddingOf(context).top + kToolbarHeight : 0.0;
    final bottomSafe = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      extendBodyBehindAppBar: isModern,
      onEndDrawerChanged: (open) {
        if (!open) {
          _clearChatBackdrop();
        }
      },
      endDrawer: _buildHistoryDrawer(context),
      drawerScrimColor: useGlass
          ? Colors.black.withValues(alpha: 0.35)
          : null,
      appBar: ModernAppBar(
        useGlass: useGlass,
        showGlassBorder: false,
        showFade: true,
        fadeExtension: 32.0,
        child: AppBar(
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: isModern
              ? Colors.transparent
              : AppTheme.of(context).backgroundColor,
          foregroundColor: AppTheme.primaryTextColor,
          titleSpacing: 0,
          leading: IconButton(
            icon: const AppIcon(icon: HugeIcons.strokeRoundedArrowLeft02),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: _buildMidiHeaderTitle(),
          actions: [
            IconButton(
              icon: const AppIcon(icon: HugeIcons.strokeRoundedAdd01),
              tooltip: () {
                final lang = AppLocalizations.of(context)?.localeName ?? 'es';
                if (lang.startsWith('en')) return 'New chat';
                if (lang.startsWith('pt')) return 'Nova conversa';
                return 'Nueva conversación';
              }(),
              onPressed: () {
                HapticFeedback.lightImpact();
                _startNewChat();
              },
            ),
            Builder(
              builder: (context) => IconButton(
                icon: const AppIcon(icon: HugeIcons.strokeRoundedHistory),
                tooltip: AppLocalizations.of(context)?.chatHistoryTooltip ??
                    'Historial',
                onPressed: () async {
                  final scaffoldState = Scaffold.of(context);
                  await _captureChatBackdrop();
                  if (context.mounted) {
                    scaffoldState.openEndDrawer();
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
      body: RepaintBoundary(
        key: _chatBackdropKey,
        child: Stack(
          children: [
            Positioned.fill(
              child: ModernContentFade(
                enableTopFade: !useGlass,
                enableBottomFade: !useGlass,
                height: 28,
                bottomHeight: 24,
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.fromLTRB(
                    18,
                    topInset + 10,
                    18,
                    bottomSafe + 136,
                  ),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    final isFirstGreeting = index == 0 && _messages.length == 1;
                    final isLastAssistant = !message.isUser &&
                        index == _messages.length - 1 &&
                        index > 0 &&
                        !message.isStreaming &&
                        !_isGenerating &&
                        message.text.isNotEmpty;
                    final canReport = !message.isUser && index > 0;

                    final msgId = _messageSpeechId(index, message);
                    final bubbleWidget = _voiceService != null && !message.isUser
                        ? ValueListenableBuilder<String?>(
                            valueListenable:
                                _voiceService!.speakingMessageIdNotifier,
                            builder: (_, speakingId, __) {
                              return _ChatBubble(
                                message: message,
                                isSpeaking: speakingId == msgId,
                                onToggleSpeak: () =>
                                    _toggleSpeakMessage(index, message),
                                onRegenerate: isLastAssistant
                                    ? _regenerateLastResponse
                                    : null,
                                onReport: canReport
                                    ? () => _reportAssistantMessage(index, message)
                                    : null,
                                onConfirmRecipe: (name, pres, interval, dosis,
                                    duration, notas, pData, {targetProfile}) {
                                  _handleConfirmRecipe(
                                    name,
                                    pres,
                                    interval,
                                    dosis,
                                    duration,
                                    notas,
                                    pData,
                                    targetProfile: targetProfile,
                                  );
                                },
                              );
                            },
                          )
                        : _ChatBubble(
                            message: message,
                            onEdit: message.isUser
                                ? () => _editMessageDialog(index, message.text)
                                : null,
                            onToggleSpeak: !message.isUser
                                ? () => _toggleSpeakMessage(index, message)
                                : null,
                            onRegenerate: isLastAssistant
                                ? _regenerateLastResponse
                                : null,
                            onReport: canReport
                                ? () => _reportAssistantMessage(index, message)
                                : null,
                            onConfirmRecipe: (name, pres, interval, dosis,
                                duration, notas, pData, {targetProfile}) {
                              _handleConfirmRecipe(
                                name,
                                pres,
                                interval,
                                dosis,
                                duration,
                                notas,
                                pData,
                                targetProfile: targetProfile,
                              );
                            },
                          );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        bubbleWidget,
                        if (isFirstGreeting)
                          _buildInitialOptions(effectiveVariant),
                        if (isLastAssistant)
                          _buildFollowUpChips(message, effectiveVariant),
                      ],
                    );
                  },
                ),
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              bottom: bottomSafe + (_isRecording ? 140 : 86),
              right: 16,
              child: ValueListenableBuilder<bool>(
                valueListenable: _showScrollToBottomNotifier,
                builder: (context, showScrollToBottom, _) {
                  return IgnorePointer(
                    ignoring: !showScrollToBottom,
                    child: AnimatedOpacity(
                      opacity: showScrollToBottom ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutCubic,
                      child: AnimatedScale(
                        scale: showScrollToBottom ? 1.0 : 0.90,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic,
                        child: Material(
                          color: AppTheme.of(context).cardColor,
                          elevation: 4,
                          shadowColor: Colors.black.withValues(alpha: 0.18),
                          shape: CircleBorder(
                            side: BorderSide(
                              color: AppTheme.of(context)
                                  .borderColor
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () {
                              HapticFeedback.lightImpact();
                              _scrollToBottom();
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: AppIcon(
                                icon: HugeIcons.strokeRoundedArrowDown01,
                                size: 20,
                                color: AppTheme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (context.select<PreferenceNotifier, bool>(
              (p) => p.interfaceStyle == 'modern' && p.enableScrollFade,
            ))
              Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: bottomSafe + 72,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppTheme.of(context)
                            .backgroundColor
                            .withValues(alpha: 0.0),
                        AppTheme.of(context)
                            .backgroundColor
                            .withValues(alpha: 0.72),
                        AppTheme.of(context)
                            .backgroundColor
                            .withValues(alpha: 0.96),
                      ],
                      stops: const [0.0, 0.58, 1.0],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildComposer(),
            ),
          ],
        ),
      ),
    );
  }
}

// Typedefs para mantener compatibilidad interna tras modularización
typedef _ChatMessage = ChatMessage;
typedef _ChatBubble = ChatBubble;

class _MidiQuotaAvatarRing extends StatefulWidget {
  const _MidiQuotaAvatarRing({
    required this.progress,
    required this.isPremium,
    required this.isLow,
    required this.isBlinkingNotifier,
    required this.size,
    required this.avatarSize,
    required this.strokeWidth,
    required this.primaryColor,
    this.variant = MidiVariant.personal,
  });

  final double progress;
  final bool isPremium;
  final bool isLow;
  final ValueNotifier<bool> isBlinkingNotifier;
  final double size;
  final double avatarSize;
  final double strokeWidth;
  final Color primaryColor;
  final MidiVariant variant;

  @override
  State<_MidiQuotaAvatarRing> createState() => _MidiQuotaAvatarRingState();
}

class _MidiQuotaAvatarRingState extends State<_MidiQuotaAvatarRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      if (_shimmerController.isAnimating) {
        _shimmerController.stop();
      }
      _shimmerController.value = 0.0;
    } else if (!_shimmerController.isAnimating) {
      _shimmerController.repeat();
    }
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final trackColor = widget.isLow
        ? const Color(0xFFF59E0B).withValues(alpha: isDark ? 0.22 : 0.16)
        : (widget.isPremium
            ? const Color(0xFF7C3AED).withValues(alpha: isDark ? 0.24 : 0.16)
            : widget.primaryColor.withValues(alpha: isDark ? 0.22 : 0.15));

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          RepaintBoundary(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(end: widget.progress.clamp(0.0, 1.0)),
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              builder: (_, value, __) {
                return AnimatedBuilder(
                  animation: _shimmerController,
                  builder: (_, __) {
                    return CustomPaint(
                      size: Size(widget.size, widget.size),
                      painter: _QuotaRingPainter(
                        progress: value,
                        strokeWidth: widget.strokeWidth,
                        trackColor: trackColor,
                        isPremium: widget.isPremium,
                        isLow: widget.isLow,
                        primaryColor: widget.primaryColor,
                        variant: widget.variant,
                        rotationAngle: _shimmerController.value * 2 * pi,
                      ),
                    );
                  },
                );
              },
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: widget.isBlinkingNotifier,
            builder: (_, isBlinking, __) {
              return TweenAnimationBuilder<double>(
                tween: Tween<double>(end: isBlinking ? 1.0 : 0.0),
                duration: const Duration(milliseconds: 95),
                curve: Curves.easeOutCubic,
                builder: (_, blinkProgress, __) {
                  return MidiFaceAvatar(
                    size: widget.avatarSize,
                    variant: widget.variant,
                    blinkProgress: blinkProgress,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _QuotaRingPainter extends CustomPainter {
  _QuotaRingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    required this.isPremium,
    required this.isLow,
    required this.primaryColor,
    required this.variant,
    required this.rotationAngle,
  });

  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final bool isPremium;
  final bool isLow;
  final Color primaryColor;
  final MidiVariant variant;
  final double rotationAngle;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    final sweepAngle = 2 * pi * progress;
    final List<Color> gradientColors;
    if (isLow) {
      gradientColors = const [
        Color(0xFFF59E0B),
        Color(0xFFFBBF24),
        Color(0xFFFB923C),
        Color(0xFFF59E0B),
      ];
    } else if (isPremium) {
      switch (variant) {
        case MidiVariant.vet:
          gradientColors = const [
            Color(0xFF10B981),
            Color(0xFF14B8A6),
            Color(0xFF5EEAD4),
            Color(0xFF34D399),
            Color(0xFF10B981),
          ];
          break;
        case MidiVariant.family:
          gradientColors = const [
            Color(0xFFEC6B56),
            Color(0xFFFF9A76),
            Color(0xFFFBBF24),
            Color(0xFFE11D48),
            Color(0xFFEC6B56),
          ];
          break;
        case MidiVariant.patients:
          gradientColors = const [
            Color(0xFF6366F1),
            Color(0xFF818CF8),
            Color(0xFFA78BFA),
            Color(0xFF4F46E5),
            Color(0xFF6366F1),
          ];
          break;
        case MidiVariant.personal:
          gradientColors = const [
            Color(0xFF8B5CF6),
            Color(0xFF6366F1),
            Color(0xFF38BDF8),
            Color(0xFFC084FC),
            Color(0xFF8B5CF6),
          ];
          break;
      }
    } else {
      gradientColors = [
        primaryColor,
        Color.lerp(primaryColor, variant.palette.highlight, 0.55)!,
        Color.lerp(primaryColor, Colors.white, 0.25)!,
        primaryColor,
      ];
    }

    final shader = SweepGradient(
      transform: GradientRotation(rotationAngle),
      colors: gradientColors,
    ).createShader(rect);

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 1.4
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.2)
      ..shader = SweepGradient(
        transform: GradientRotation(rotationAngle),
        colors: gradientColors.map((c) => c.withValues(alpha: 0.22)).toList(),
      ).createShader(rect);
    canvas.drawArc(rect, -pi / 2, sweepAngle, false, glowPaint);

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = shader;

    canvas.drawArc(rect, -pi / 2, sweepAngle, false, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _QuotaRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isPremium != isPremium ||
        oldDelegate.isLow != isLow ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.variant != variant ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.rotationAngle != rotationAngle;
  }
}

class _HubStyleChip extends StatelessWidget {
  const _HubStyleChip({
    required this.label,
    required this.isSelected,
    required this.palette,
    required this.onTap,
    this.surfaceColor,
    this.borderColor,
    this.showBorder = false,
  });

  final String label;
  final bool isSelected;
  final AppThemePalette palette;
  final VoidCallback onTap;
  final Color? surfaceColor;
  final Color? borderColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? palette.primaryColor.withValues(alpha: showBorder ? 0.12 : 0.18)
                : (surfaceColor ?? palette.backgroundColor),
            borderRadius: BorderRadius.circular(14),
            border: showBorder
                ? Border.all(
                    color: isSelected
                        ? palette.primaryColor
                        : (borderColor ??
                            palette.borderColor.withValues(alpha: 0.6)),
                    width: isSelected ? 1.5 : 1,
                  )
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: isSelected
                  ? palette.primaryColor
                  : palette.primaryTextColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class _HubSegmentedOption extends StatelessWidget {
  const _HubSegmentedOption({
    required this.label,
    required this.isSelected,
    required this.palette,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final AppThemePalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: isSelected ? palette.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : palette.secondaryTextColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class _AmplitudeBars extends StatelessWidget {
  const _AmplitudeBars({
    required this.level,
    required this.color,
  });

  final double level;
  final Color color;

  @override
  Widget build(BuildContext context) {
    const multipliers = <double>[0.45, 0.85, 1.0, 0.72, 0.40];
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: multipliers.map((m) {
        final height = (4.0 + (level * m * 14.0)).clamp(4.0, 18.0);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOutCubic,
          width: 3,
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 1.5),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }).toList(),
    );
  }
}

/// Micro-interacción física táctil (Apple style & Emil Kowalski craft)
/// Proporciona compresión elástica instantánea al presionar (scale down a 0.97)
/// y rebote suave con curvas físicas (Curves.easeOutCubic).
class _PressableScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scaleFactor;

  const _PressableScale({
    super.key,
    required this.child,
    this.onTap,
    this.scaleFactor = 0.97,
  });

  @override
  State<_PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<_PressableScale> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 160),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: widget.scaleFactor,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeOutCubic,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    if (widget.onTap != null) _controller.forward();
  }

  void _onTapUp(TapUpDetails _) {
    if (widget.onTap != null) _controller.reverse();
  }

  void _onTapCancel() {
    if (widget.onTap != null) _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.onTap == null) return widget.child;
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap?.call();
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}
