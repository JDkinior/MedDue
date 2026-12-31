// lib/screens/subscription/subscription_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:meditime/core/app_icons.dart';
import 'package:meditime/l10n/generated/app_localizations.dart';
import 'package:meditime/models/subscription_plan.dart';
import 'package:meditime/notifiers/caregiver_notifier.dart';
import 'package:meditime/notifiers/preference_notifier.dart';
import 'package:meditime/notifiers/subscription_notifier.dart';
import 'package:meditime/services/auth_service.dart';
import 'package:meditime/services/subscription_service.dart';
import 'package:meditime/theme/app_theme.dart';
import 'package:meditime/widgets/subscription/qr_invite_card.dart';

class SubscriptionPage extends StatefulWidget {
  final String? sourceFeature;
  final PlanSegment? initialSegment;
  final String? initialPlanId;
  final bool openCatalogDirectly;

  const SubscriptionPage({
    super.key,
    this.sourceFeature,
    this.initialSegment,
    this.initialPlanId,
    this.openCatalogDirectly = false,
  });

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  late PlanSegment _selectedSegment;
  String _selectedTier = 'annual'; // 'annual' | 'monthly'
  late String _selectedPlanId;
  late bool _showPlanPickerWhenActive;
  final TextEditingController _orgNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedSegment = widget.initialSegment ?? PlanSegment.personalFamily;
    _selectedPlanId = widget.initialPlanId ??
        (_selectedSegment == PlanSegment.enterprise
            ? SubscriptionPlans.vetClinic.id
            : SubscriptionPlans.proFamily.id);
    _showPlanPickerWhenActive = widget.openCatalogDirectly;
  }

  SubscriptionPlan get _selectedPlan => SubscriptionPlans.byId(_selectedPlanId);

  @override
  void dispose() {
    _orgNameController.dispose();
    super.dispose();
  }

  void _selectSegment(PlanSegment segment) {
    if (_selectedSegment == segment) return;
    HapticFeedback.selectionClick();
    setState(() {
      _selectedSegment = segment;
      _selectedPlanId = segment == PlanSegment.personalFamily
          ? SubscriptionPlans.proFamily.id
          : SubscriptionPlans.vetClinic.id;
    });
  }

  void _selectPlan(SubscriptionPlan plan) {
    if (_selectedPlanId == plan.id) return;
    HapticFeedback.selectionClick();
    setState(() => _selectedPlanId = plan.id);
  }

  void _selectTier(String tier) {
    if (_selectedTier == tier) return;
    HapticFeedback.selectionClick();
    setState(() => _selectedTier = tier);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subNotifier = context.watch<SubscriptionNotifier>();
    final isPremium = subNotifier.isPremium;
    final showActiveView = isPremium && !_showPlanPickerWhenActive;

    final activeAccent = showActiveView
        ? subNotifier.activePlan.accentColor
        : _selectedPlan.accentColor;

    final bgColor =
        isDark ? const Color(0xFF0A0E17) : const Color(0xFFFAFBFD);

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Un solo halo radial muy sutil
          Positioned(
            top: -140,
            left: -40,
            right: -40,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              height: 320,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 0.9,
                  colors: [
                    activeAccent.withValues(alpha: isDark ? 0.14 : 0.09),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: subNotifier.isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      _buildTopBar(context, isDark, showActiveView),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const ClampingScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            20,
                            8,
                            20,
                            showActiveView ? 32 : 24,
                          ),
                          child: showActiveView
                              ? _buildActiveSubscriptionView(
                                  context,
                                  subNotifier,
                                  isDark,
                                )
                              : _buildCatalogView(context, isDark, isPremium),
                        ),
                      ),
                      if (!showActiveView) _buildStickyFooter(context, isDark),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Top Bar limpia: solo cerrar (izquierda) y solo icono QR (derecha)
  // ---------------------------------------------------------------------------
  Widget _buildTopBar(
    BuildContext context,
    bool isDark,
    bool showActiveView,
  ) {
    final btnBg = (isDark ? Colors.white : Colors.black)
        .withValues(alpha: isDark ? 0.07 : 0.045);
    final iconColor = isDark ? Colors.white : const Color(0xFF0F172A);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: btnBg,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: AppIcon(
                icon: HugeIcons.strokeRoundedCancel01,
                size: 19,
                color: iconColor,
              ),
              tooltip: 'Cerrar',
              onPressed: () {
                if (_showPlanPickerWhenActive) {
                  setState(() => _showPlanPickerWhenActive = false);
                } else {
                  Navigator.pop(context);
                }
              },
            ),
          ),
          const Spacer(),
          if (!showActiveView)
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: btnBg,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                key: const Key('redeem_qr_button'),
                tooltip: 'Escanear QR de invitación',
                icon: AppIcon(
                  icon: HugeIcons.strokeRoundedQrCodeScan,
                  size: 19,
                  color: iconColor,
                ),
                onPressed: () => RedeemInviteSheet.show(context),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Vista de catálogo minimalista
  // ---------------------------------------------------------------------------
  Widget _buildCatalogView(
    BuildContext context,
    bool isDark,
    bool isAlreadyPremium,
  ) {
    final l10n = AppLocalizations.of(context);
    final plans = SubscriptionPlans.bySegment(_selectedSegment);
    final selectedPlan = _selectedPlan;
    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),

        // Eyebrow sobrio
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppIcon(
              icon: HugeIcons.strokeRoundedCrown,
              size: 14,
              color: selectedPlan.accentColor,
            ),
            const SizedBox(width: 6),
            Text(
              'MEDDUE PRO',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 2.0,
                color: selectedPlan.accentColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Título limpio
        Text(
          _selectedSegment == PlanSegment.enterprise
              ? (l10n?.subCatalogHeroEnterpriseTitle ?? 'Para equipos de salud')
              : (l10n?.subCatalogHeroPersonalTitle ?? 'Tu salud, sin límites'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            height: 1.12,
            letterSpacing: -0.7,
            color: textPrimary,
          ),
        ),
        const SizedBox(height: 8),

        Text(
          widget.sourceFeature != null && !isAlreadyPremium
              ? (l10n?.subUnlockFeatureSubtitle(widget.sourceFeature!) ??
                  'Desbloquea ${widget.sourceFeature}.')
              : (_selectedSegment == PlanSegment.enterprise
                  ? (l10n?.subCatalogHeroEnterpriseSubtitle ??
                      'Veterinarias, clínicas y hospitales con acceso por QR.')
                  : (l10n?.subCatalogHeroPersonalSubtitle ??
                      'Planes personales y familiares con todo incluido.')),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            height: 1.35,
            color: textSecondary,
          ),
        ),
        const SizedBox(height: 24),

        // Selector de categoría limpio (solo texto)
        _buildSegmentSwitcher(isDark),
        const SizedBox(height: 20),

        // Fila de encabezado + toggle de facturación
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Text(
              l10n?.subChooseYourPlan ?? 'Elige tu plan',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: textPrimary,
              ),
            ),
            _buildBillingToggle(isDark, selectedPlan),
          ],
        ),
        const SizedBox(height: 12),

        // Tarjetas de planes limpias y compactas
        ...plans.map(
          (plan) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildMinimalPlanCard(plan, isDark),
          ),
        ),

        const SizedBox(height: 18),

        // Única sección "Qué incluye" del plan seleccionado
        _buildIncludedBenefitsSection(selectedPlan, isDark),

        // Campo opcional discreto para nombre de familia/institución
        if (selectedPlan.isMultiUser && selectedPlan.supportsOrganizationName) ...[
          const SizedBox(height: 16),
          _buildOrganizationField(selectedPlan, isDark),
        ],
      ],
    );
  }

  Widget _buildSegmentSwitcher(bool isDark) {
    final trackBg =
        isDark ? const Color(0xFF141A28) : const Color(0xFFF0F3F8);
    final activeBg = isDark ? const Color(0xFF232C40) : Colors.white;

    Widget buildTab(PlanSegment segment, String label) {
      final isSelected = _selectedSegment == segment;
      return Expanded(
        child: GestureDetector(
          onTap: () => _selectSegment(segment),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? activeBg : Colors.transparent,
              borderRadius: BorderRadius.circular(11),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: isDark ? 0.28 : 0.06,
                        ),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? (isDark ? Colors.white : const Color(0xFF0F172A))
                    : (isDark
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF64748B)),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: trackBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          buildTab(
            PlanSegment.personalFamily,
            AppLocalizations.of(context)?.subSegmentPersonal ?? 'Personal',
          ),
          buildTab(
            PlanSegment.enterprise,
            AppLocalizations.of(context)?.subSegmentEnterprise ?? 'Empresas',
          ),
        ],
      ),
    );
  }

  Widget _buildBillingToggle(bool isDark, SubscriptionPlan selectedPlan) {
    final isAnnual = _selectedTier == 'annual';
    final muted = isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8);
    final active = isDark ? Colors.white : const Color(0xFF0F172A);

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        GestureDetector(
          onTap: () => _selectTier('monthly'),
          child: Text(
            AppLocalizations.of(context)?.subBillingMonthly ?? 'Mensual',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: !isAnnual ? FontWeight.w700 : FontWeight.w500,
              color: !isAnnual ? active : muted,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text('·', style: TextStyle(color: muted)),
        ),
        GestureDetector(
          onTap: () => _selectTier('annual'),
          child: Text(
            '${AppLocalizations.of(context)?.subBillingAnnual ?? 'Anual'} (-${selectedPlan.savingsPercent}%)',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: isAnnual ? FontWeight.w700 : FontWeight.w500,
              color: isAnnual ? selectedPlan.accentColor : muted,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMinimalPlanCard(SubscriptionPlan plan, bool isDark) {
    final isSelected = _selectedPlanId == plan.id;
    final bg = isDark
        ? (isSelected
            ? plan.accentColor.withValues(alpha: 0.10)
            : const Color(0xFF111622))
        : (isSelected
            ? plan.accentColor.withValues(alpha: 0.045)
            : Colors.white);
    final borderColor = isSelected
        ? plan.accentColor
        : (isDark ? const Color(0xFF1F2739) : const Color(0xFFE6EBF2));
    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    final l10n = AppLocalizations.of(context);
    final shortName = _localizedShortName(plan, l10n);
    final capacity = plan.isMultiUser
        ? (l10n?.subUpToUsers('${plan.maxSeats}') ??
            'Hasta ${plan.maxSeats} usuarios')
        : (l10n?.subSingleUser ?? '1 usuario');

    return GestureDetector(
      onTap: () => _selectPlan(plan),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: borderColor,
            width: isSelected ? 1.6 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        shortName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                          color: textPrimary,
                        ),
                      ),
                      if (plan.id == SubscriptionPlans.proFamily.id)
                        Text(
                          l10n?.subPopularBadge ?? 'Popular',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: plan.accentColor,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    capacity,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  plan.formattedPrice(_selectedTier),
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                    color: isSelected ? plan.accentColor : textPrimary,
                  ),
                ),
                Text(
                  _selectedTier == 'annual'
                      ? (l10n?.subPerMonthEq(
                            plan.monthlyEquivalentFormatted().replaceFirst('/mes', ''),
                          ) ??
                          plan.monthlyEquivalentFormatted())
                      : (l10n?.subPerMonthShort ?? '/ mes'),
                  style: TextStyle(
                    fontSize: 11.2,
                    color: textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _localizedShortName(SubscriptionPlan plan, AppLocalizations? l10n) {
    final fallback = plan.name.replaceFirst('MedDue ', '');
    if (l10n == null) return fallback;
    return switch (plan.id) {
      'pro_personal' => l10n.planShortPersonal,
      'pro_family' => l10n.planShortFamily,
      'vet_clinic' => l10n.planShortVet,
      'clinic_pro' => l10n.planShortClinic,
      'hospital_enterprise' => l10n.planShortHospital,
      _ => fallback,
    };
  }

  List<String> _localizedFeaturesFor(
    SubscriptionPlan plan,
    AppLocalizations? l10n,
  ) {
    if (l10n == null) return plan.features;
    return switch (plan.id) {
      'pro_personal' => [
          l10n.planFeatPersonal1,
          l10n.planFeatPersonal2,
          l10n.planFeatPersonal3,
          l10n.planFeatPersonal4,
          l10n.planFeatPersonal5,
        ],
      'pro_family' => [
          l10n.planFeatFamily1,
          l10n.planFeatFamily2,
          l10n.planFeatFamily3,
          l10n.planFeatFamily4,
        ],
      'vet_clinic' => [
          l10n.planFeatVet1,
          l10n.planFeatVet2,
          l10n.planFeatVet3,
          l10n.planFeatVet4,
        ],
      'clinic_pro' => [
          l10n.planFeatClinic1,
          l10n.planFeatClinic2,
          l10n.planFeatClinic3,
          l10n.planFeatClinic4,
        ],
      'hospital_enterprise' => [
          l10n.planFeatHospital1,
          l10n.planFeatHospital2,
          l10n.planFeatHospital3,
          l10n.planFeatHospital4,
        ],
      _ => plan.features,
    };
  }

  Widget _buildIncludedBenefitsSection(SubscriptionPlan plan, bool isDark) {
    final l10n = AppLocalizations.of(context);
    final shortName = _localizedShortName(plan, l10n);
    final localizedFeatures = _localizedFeaturesFor(plan, l10n);
    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFFCBD5E1) : const Color(0xFF334155);
    final pref = context.watch<PreferenceNotifier>();
    final showBorders = pref.showCardBorder || pref.highContrast;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeIn,
      child: Container(
        key: ValueKey(plan.id),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF111622) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: showBorders
              ? Border.all(
                  color: isDark
                      ? const Color(0xFF1F2739)
                      : const Color(0xFFE6EBF2),
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n?.subWhatsIncluded(shortName) ?? 'Qué incluye $shortName',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ...localizedFeatures.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: AppIcon(
                        icon: HugeIcons.strokeRoundedTick02,
                        size: 15,
                        color: plan.accentColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        feature,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.32,
                          color: textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrganizationField(SubscriptionPlan plan, bool isDark) {
    final l10n = AppLocalizations.of(context);
    final hint = switch (plan.id) {
      'vet_clinic' => l10n?.subOrgHintVet ?? 'Nombre de tu veterinaria (opcional)',
      'clinic_pro' => l10n?.subOrgHintClinic ?? 'Nombre de tu clínica (opcional)',
      'hospital_enterprise' =>
        l10n?.subOrgHintHospital ?? 'Nombre del hospital (opcional)',
      _ => l10n?.subOrgHintFamily ?? 'Nombre de tu familia (opcional)',
    };

    final pref = context.watch<PreferenceNotifier>();
    final showBorders = pref.showCardBorder || pref.highContrast;

    return TextField(
      controller: _orgNameController,
      style: TextStyle(
        fontSize: 13.5,
        color: isDark ? Colors.white : const Color(0xFF0F172A),
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 13,
          color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF111622) : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: showBorders
              ? BorderSide(
                  color: isDark
                      ? const Color(0xFF1F2739)
                      : const Color(0xFFE6EBF2),
                )
              : BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: showBorders
              ? BorderSide(
                  color: isDark
                      ? const Color(0xFF1F2739)
                      : const Color(0xFFE6EBF2),
                )
              : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: plan.accentColor, width: 1.4),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Sticky Footer minimalista
  // ---------------------------------------------------------------------------
  Widget _buildStickyFooter(BuildContext context, bool isDark) {
    final l10n = AppLocalizations.of(context);
    final plan = _selectedPlan;
    final priceText = plan.formattedPrice(_selectedTier);
    final periodText = _selectedTier == 'annual'
        ? (l10n?.subPeriodYear ?? 'año')
        : (l10n?.subPeriodMonth ?? 'mes');
    final btnBg = isDark ? Colors.white : const Color(0xFF0F172A);
    final btnFg = isDark ? const Color(0xFF0F172A) : Colors.white;

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.paddingOf(context).bottom + 14,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0A0E17) : const Color(0xFFFAFBFD),
        border: Border(
          top: BorderSide(
            color: (isDark ? Colors.white : Colors.black)
                .withValues(alpha: isDark ? 0.08 : 0.06),
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: double.infinity,
              minHeight: AppTheme.largeButtonsOf(context) ? 60 : 52,
            ),
            child: ElevatedButton(
              onPressed: () => _handleSubscribe(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: btnBg,
                foregroundColor: btnFg,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                l10n?.subContinueButton(priceText, periodText) ??
                    'Continuar · $priceText / $periodText',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: btnFg,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n?.subPricingDisclaimer ??
                'Precios en COP · Cancela cuando quieras',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.2,
              color: isDark
                  ? const Color(0xFF64748B)
                  : const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Vista de Membresía Activa + Panel Multiusuario (QR y Correo)
  // ---------------------------------------------------------------------------
  Widget _buildActiveSubscriptionView(
    BuildContext context,
    SubscriptionNotifier subNotifier,
    bool isDark,
  ) {
    final l10n = AppLocalizations.of(context);
    final plan = subNotifier.activePlan;
    final expires = subNotifier.subscriptionExpiresAt;
    final formattedDate =
        expires != null ? '${expires.day}/${expires.month}/${expires.year}' : '';
    final expiresText = expires != null
        ? (l10n?.subValidUntil(formattedDate) ?? 'Válida hasta el $formattedDate')
        : (l10n?.subActiveSubscription ?? 'Suscripción activa');
    final usedSeats = 1 + subNotifier.members.length;
    final pref = context.watch<PreferenceNotifier>();
    final showBorders = pref.showCardBorder || pref.highContrast;
    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Membership card
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [plan.accentColor, plan.secondaryColor],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: plan.accentColor.withValues(alpha: 0.28),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      l10n?.subActiveBadge ?? 'ACTIVA',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  AppIcon(
                    icon: plan.icon,
                    color: Colors.white.withValues(alpha: 0.92),
                    size: 26,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                plan.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              if (subNotifier.organizationName != null) ...[
                const SizedBox(height: 4),
                Text(
                  subNotifier.organizationName!,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              Text(
                subNotifier.isSharedMember
                    ? '${l10n?.subSharedAccess ?? 'Acceso compartido'} · $expiresText'
                    : '${subNotifier.subscriptionTier == 'annual' ? (l10n?.subPlanAnnual ?? 'Plan anual') : (l10n?.subPlanMonthly ?? 'Plan mensual')} · $expiresText',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.88),
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Multi-user team & QR management card (only for plan owner)
        if (subNotifier.isMultiUserPlan && !subNotifier.isSharedMember) ...[
          InkWell(
            onTap: () => TeamAccessSheet.show(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF111622) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: showBorders
                    ? Border.all(
                        color: isDark
                            ? const Color(0xFF1F2739)
                            : const Color(0xFFE6EBF2),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: plan.accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: AppIcon(
                      icon: HugeIcons.strokeRoundedQrCode,
                      color: plan.accentColor,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.subMultiUserAccessTitle ??
                              'Acceso Multiusuario (QR y Correo)',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n?.subSeatsUsed(
                                '$usedSeats',
                                '${subNotifier.maxSeats}',
                              ) ??
                              '$usedSeats de ${subNotifier.maxSeats} cupos utilizados',
                          style: TextStyle(
                            fontSize: 12.2,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppIcon(
                    icon: HugeIcons.strokeRoundedArrowRight02,
                    size: 18,
                    color: textSecondary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],

        _buildIncludedBenefitsSection(plan, isDark),
        const SizedBox(height: 18),

        if (subNotifier.isSharedMember) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF111622) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: showBorders
                  ? Border.all(
                      color: isDark
                          ? const Color(0xFF1F2739)
                          : const Color(0xFFE6EBF2),
                    )
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: plan.accentColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: AppIcon(
                        icon: HugeIcons.strokeRoundedUserGroup,
                        color: plan.accentColor,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subNotifier.organizationName ?? plan.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: textPrimary,
                            ),
                          ),
                          Text(
                            l10n?.subGroupMemberLabel ?? 'Miembro del grupo',
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  l10n?.subSharedMemberInfo ??
                      'Tu acceso Pro es compartido por el titular de este plan. Puedes salir en cualquier momento y volver al plan gratuito.',
                  style: TextStyle(
                    fontSize: 12.2,
                    height: 1.35,
                    color: textSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: () => _handleLeaveSharedPlan(context, subNotifier),
                  icon: AppIcon(
                    icon: HugeIcons.strokeRoundedLogout01,
                    size: 17,
                    color: AppTheme.errorColor,
                  ),
                  label: Text(
                    plan.segment == PlanSegment.enterprise
                        ? (l10n?.subLeaveGroupButton ?? 'Salir del grupo')
                        : (l10n?.subLeaveFamilyButton ?? 'Salir de la familia'),
                    style: TextStyle(
                      color: AppTheme.errorColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    backgroundColor: showBorders
                        ? null
                        : AppTheme.errorColor.withValues(alpha: 0.10),
                    side: showBorders
                        ? BorderSide(
                            color: AppTheme.errorColor.withValues(alpha: 0.45),
                          )
                        : BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          OutlinedButton(
            onPressed: () {
              setState(() {
                _selectedPlanId = subNotifier.subscriptionPlanId;
                _selectedSegment = plan.segment;
                _showPlanPickerWhenActive = true;
              });
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: showBorders
                  ? null
                  : (isDark ? const Color(0xFF111622) : Colors.white),
              side: showBorders
                  ? BorderSide(
                      color: isDark
                          ? const Color(0xFF2D384F)
                          : const Color(0xFFD6DEE9),
                    )
                  : BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              l10n?.subChangeOrUpgradeButton ?? 'Cambiar o mejorar de plan',
              style: TextStyle(
                color: textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => _handleCancel(context),
            child: Text(
              l10n?.subBackToFreeButton ?? 'Volver al plan gratuito',
              style: TextStyle(
                color: textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Acciones
  // ---------------------------------------------------------------------------
  Future<void> _handleSubscribe(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final user = context.read<AuthService>().currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n?.subLoginToSubscribe ??
                'Por favor, inicia sesión para suscribirte.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final subNotifier = context.read<SubscriptionNotifier>();
    final subService = context.read<SubscriptionService>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final prefNotifier = context.read<PreferenceNotifier>();
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final plan = _selectedPlan;

    HapticFeedback.mediumImpact();

    try {
      await subNotifier.activateSubscription(
        userId: user.uid,
        tier: _selectedTier,
        service: subService,
        planId: plan.id,
        maxSeats: plan.maxSeats,
        organizationName: plan.supportsOrganizationName
            ? _orgNameController.text.trim()
            : null,
      );

      await caregiverNotifier.activateWorkspaceForPlan(
        plan: plan,
        preferenceNotifier: prefNotifier,
        userId: user.uid,
      );

      if (!mounted) return;

      setState(() => _showPlanPickerWhenActive = false);

      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(
            plan.isMultiUser
                ? (l10n?.subActivatedMultiUser(plan.name) ??
                    '¡${plan.name} activado! Tu espacio de trabajo ya está listo para compartir.')
                : (l10n?.subActivatedSingle(plan.name) ??
                    '¡Bienvenido a ${plan.name}! Tu espacio de trabajo está listo.'),
          ),
          backgroundColor: const Color(0xFF059669),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );

      if (!plan.isMultiUser) {
        navigator.pop(true);
      }
    } catch (e) {
      if (mounted) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text('Error al procesar suscripción: $e'),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _handleLeaveSharedPlan(
    BuildContext context,
    SubscriptionNotifier subNotifier,
  ) async {
    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final l10n = AppLocalizations.of(context);
    final subService = context.read<SubscriptionService>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final prefNotifier = context.read<PreferenceNotifier>();
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final isEnterprise =
        subNotifier.activePlan.segment == PlanSegment.enterprise;
    final groupLabel = isEnterprise ? 'del grupo' : 'de la familia';

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          isEnterprise
              ? (l10n?.subLeaveDialogGroupTitle ?? '¿Salir del grupo?')
              : (l10n?.subLeaveDialogFamilyTitle ?? '¿Salir de la familia?'),
        ),
        content: Text(
          l10n?.subLeaveDialogBody ??
              'Tu cuenta volverá al plan gratuito. Podrás unirte nuevamente en cualquier momento usando un nuevo código o enlace de invitación.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n?.commonCancel ?? 'Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n?.subLeaveAction ?? 'Salir'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;
    HapticFeedback.mediumImpact();

    try {
      await subNotifier.leaveSharedPlan(
        userId: user.uid,
        userEmail: user.email,
        service: subService,
      );
      await caregiverNotifier.deactivateAllSpecializedModes(
        preferenceNotifier: prefNotifier,
      );

      if (mounted) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text(
              isEnterprise
                  ? (l10n?.subLeftGroupSnack ??
                      'Has salido del grupo. Tu cuenta volvió al Plan Gratuito.')
                  : (l10n?.subLeftFamilySnack ??
                      'Has salido de la familia. Tu cuenta volvió al Plan Gratuito.'),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text('Error al salir $groupLabel: $e'),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _handleCancel(BuildContext context) async {
    final user = context.read<AuthService>().currentUser;
    if (user == null) return;

    final l10n = AppLocalizations.of(context);
    final subNotifier = context.read<SubscriptionNotifier>();
    final subService = context.read<SubscriptionService>();
    final caregiverNotifier = context.read<CaregiverNotifier>();
    final prefNotifier = context.read<PreferenceNotifier>();
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n?.subCancelDialogTitle ?? 'Volver al Plan Gratuito'),
        content: Text(
          l10n?.subCancelDialogBody ??
              '¿Estás seguro de que deseas volver al plan gratuito? Las funciones ilimitadas, reportes PDF, voz de IA y el acceso compartido se desactivarán.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n?.subKeepProButton ?? 'Mantener Pro'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n?.commonConfirm ?? 'Confirmar'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    try {
      await subNotifier.cancelSubscription(
        userId: user.uid,
        service: subService,
      );
      await caregiverNotifier.deactivateAllSpecializedModes(
        preferenceNotifier: prefNotifier,
      );

      if (mounted) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n?.subReturnedToFreeSnack ?? 'Has vuelto al Plan Gratuito.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text('Error al cancelar: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
