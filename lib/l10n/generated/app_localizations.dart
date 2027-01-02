import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// Nombre de la aplicación
  ///
  /// In es, this message translates to:
  /// **'MedDue'**
  String get appTitle;

  /// No description provided for @commonAccept.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get commonAccept;

  /// No description provided for @commonCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get commonSave;

  /// No description provided for @commonClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get commonClose;

  /// No description provided for @commonDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get commonEdit;

  /// No description provided for @commonConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get commonConfirm;

  /// No description provided for @commonError.
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get commonError;

  /// No description provided for @commonSuccess.
  ///
  /// In es, this message translates to:
  /// **'Éxito'**
  String get commonSuccess;

  /// No description provided for @commonLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get commonLoading;

  /// No description provided for @commonRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get commonRetry;

  /// No description provided for @commonOptional.
  ///
  /// In es, this message translates to:
  /// **'Opcional'**
  String get commonOptional;

  /// No description provided for @navHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navHome;

  /// No description provided for @navCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get navCalendar;

  /// No description provided for @navMedications.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos'**
  String get navMedications;

  /// No description provided for @navPrescription.
  ///
  /// In es, this message translates to:
  /// **'Receta'**
  String get navPrescription;

  /// No description provided for @navProgress.
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get navProgress;

  /// No description provided for @navProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get navProfile;

  /// No description provided for @navChatBot.
  ///
  /// In es, this message translates to:
  /// **'Midi Chat'**
  String get navChatBot;

  /// No description provided for @appBarProgress.
  ///
  /// In es, this message translates to:
  /// **'Mi Progreso'**
  String get appBarProgress;

  /// No description provided for @appBarCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get appBarCalendar;

  /// No description provided for @appBarMedications.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos'**
  String get appBarMedications;

  /// No description provided for @appBarProfile.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil'**
  String get appBarProfile;

  /// No description provided for @appBarAdherenceReport.
  ///
  /// In es, this message translates to:
  /// **'Reporte de Adherencia'**
  String get appBarAdherenceReport;

  /// No description provided for @appBarHelp.
  ///
  /// In es, this message translates to:
  /// **'Ayuda y Soporte'**
  String get appBarHelp;

  /// No description provided for @drawerCaregiverMode.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador'**
  String get drawerCaregiverMode;

  /// No description provided for @drawerSectionMain.
  ///
  /// In es, this message translates to:
  /// **'PRINCIPAL'**
  String get drawerSectionMain;

  /// No description provided for @drawerProfile.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil'**
  String get drawerProfile;

  /// No description provided for @drawerProfileSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ver y editar tu información'**
  String get drawerProfileSubtitle;

  /// No description provided for @drawerAdherenceReport.
  ///
  /// In es, this message translates to:
  /// **'Reporte de Adherencia'**
  String get drawerAdherenceReport;

  /// No description provided for @drawerAdherenceReportSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas y reportes'**
  String get drawerAdherenceReportSubtitle;

  /// No description provided for @drawerOptions.
  ///
  /// In es, this message translates to:
  /// **'Opciones'**
  String get drawerOptions;

  /// No description provided for @drawerOptionsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de la aplicación'**
  String get drawerOptionsSubtitle;

  /// No description provided for @drawerSectionHelp.
  ///
  /// In es, this message translates to:
  /// **'AYUDA'**
  String get drawerSectionHelp;

  /// No description provided for @drawerHelp.
  ///
  /// In es, this message translates to:
  /// **'Ayuda'**
  String get drawerHelp;

  /// No description provided for @drawerHelpSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Centro de ayuda y soporte'**
  String get drawerHelpSubtitle;

  /// No description provided for @drawerTutorial.
  ///
  /// In es, this message translates to:
  /// **'Tutorial'**
  String get drawerTutorial;

  /// No description provided for @drawerTutorialSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Guías y consejos de uso'**
  String get drawerTutorialSubtitle;

  /// No description provided for @drawerChatbot.
  ///
  /// In es, this message translates to:
  /// **'Chatbot MedDue'**
  String get drawerChatbot;

  /// No description provided for @drawerChatbotSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Asistente inteligente'**
  String get drawerChatbotSubtitle;

  /// No description provided for @drawerSectionManage.
  ///
  /// In es, this message translates to:
  /// **'GESTIÓN'**
  String get drawerSectionManage;

  /// No description provided for @drawerManagePatients.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Pacientes'**
  String get drawerManagePatients;

  /// No description provided for @drawerManagePatientsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Agregar, editar o eliminar'**
  String get drawerManagePatientsSubtitle;

  /// No description provided for @drawerCaregiverSettings.
  ///
  /// In es, this message translates to:
  /// **'Configuración Cuidador'**
  String get drawerCaregiverSettings;

  /// No description provided for @drawerCaregiverSettingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Preferencias del modo cuidador'**
  String get drawerCaregiverSettingsSubtitle;

  /// No description provided for @drawerLogout.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get drawerLogout;

  /// No description provided for @drawerLogoutSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get drawerLogoutSubtitle;

  /// No description provided for @optionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Opciones'**
  String get optionsTitle;

  /// No description provided for @optionsAccessibility.
  ///
  /// In es, this message translates to:
  /// **'Accesibilidad'**
  String get optionsAccessibility;

  /// No description provided for @optionsAccessibilitySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Oculta opciones secundarias y se enfoca solo en lo más importante.'**
  String get optionsAccessibilitySubtitle;

  /// No description provided for @optionsAppearance.
  ///
  /// In es, this message translates to:
  /// **'Diseño y Apariencia'**
  String get optionsAppearance;

  /// No description provided for @optionsAppearanceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Personaliza la apariencia de la app a tu gusto.'**
  String get optionsAppearanceSubtitle;

  /// No description provided for @optionsNotifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones y Alarmas'**
  String get optionsNotifications;

  /// No description provided for @optionsNotificationsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura cómo quieres recibir tus recordatorios.'**
  String get optionsNotificationsSubtitle;

  /// No description provided for @optionsPermissions.
  ///
  /// In es, this message translates to:
  /// **'Permisos'**
  String get optionsPermissions;

  /// No description provided for @optionsPermissionsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones, pantalla completa, alarmas exactas y batería siempre a la mano.'**
  String get optionsPermissionsSubtitle;

  /// No description provided for @voiceAlarmCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Alarma con Voz'**
  String get voiceAlarmCardTitle;

  /// No description provided for @voiceAlarmCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Lee en voz alta el medicamento y la persona al sonar la alarma. Ideal para adultos mayores y familias.'**
  String get voiceAlarmCardSubtitle;

  /// No description provided for @voiceAlarmEnableTitle.
  ///
  /// In es, this message translates to:
  /// **'Activar alarma hablada'**
  String get voiceAlarmEnableTitle;

  /// No description provided for @voiceAlarmIncludeNameTitle.
  ///
  /// In es, this message translates to:
  /// **'Decir nombre de la persona'**
  String get voiceAlarmIncludeNameTitle;

  /// No description provided for @voiceAlarmIncludeDoseTitle.
  ///
  /// In es, this message translates to:
  /// **'Decir dosis a tomar'**
  String get voiceAlarmIncludeDoseTitle;

  /// No description provided for @voiceAlarmSpeakOnBannerTitle.
  ///
  /// In es, this message translates to:
  /// **'Hablar también en notificación flotante'**
  String get voiceAlarmSpeakOnBannerTitle;

  /// No description provided for @voiceAlarmIncludeLocationTitle.
  ///
  /// In es, this message translates to:
  /// **'Decir habitación / ubicación'**
  String get voiceAlarmIncludeLocationTitle;

  /// No description provided for @voiceAlarmRepeatTitle.
  ///
  /// In es, this message translates to:
  /// **'Repetir aviso de voz'**
  String get voiceAlarmRepeatTitle;

  /// No description provided for @voiceAlarmRepeatIntervalTitle.
  ///
  /// In es, this message translates to:
  /// **'Intervalo de repetición'**
  String get voiceAlarmRepeatIntervalTitle;

  /// No description provided for @voiceAlarmVoiceTitle.
  ///
  /// In es, this message translates to:
  /// **'Voz de la alarma'**
  String get voiceAlarmVoiceTitle;

  /// No description provided for @voiceAlarmVoiceSystemDefault.
  ///
  /// In es, this message translates to:
  /// **'Predeterminada del sistema'**
  String get voiceAlarmVoiceSystemDefault;

  /// No description provided for @voiceAlarmPreviewButton.
  ///
  /// In es, this message translates to:
  /// **'Escuchar ejemplo'**
  String get voiceAlarmPreviewButton;

  /// No description provided for @voiceAlarmStopPreviewButton.
  ///
  /// In es, this message translates to:
  /// **'Detener ejemplo'**
  String get voiceAlarmStopPreviewButton;

  /// No description provided for @voiceAlarmProLockedSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Disponible en planes Pro y Familiar. Toca para ver planes.'**
  String get voiceAlarmProLockedSubtitle;

  /// No description provided for @permissionsRefreshTooltip.
  ///
  /// In es, this message translates to:
  /// **'Actualizar estado'**
  String get permissionsRefreshTooltip;

  /// No description provided for @permissionsSummaryReady.
  ///
  /// In es, this message translates to:
  /// **'Todo listo ({count} de 4 activos)'**
  String permissionsSummaryReady(String count);

  /// No description provided for @permissionsSummaryReadySubtitle.
  ///
  /// In es, this message translates to:
  /// **'MedDue puede sonar con pantalla completa y sin interrupciones.'**
  String get permissionsSummaryReadySubtitle;

  /// No description provided for @permissionsSummaryPending.
  ///
  /// In es, this message translates to:
  /// **'{count} de 4 permisos activos'**
  String permissionsSummaryPending(String count);

  /// No description provided for @permissionsSummaryPendingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Activa los permisos pendientes para asegurar tus alarmas.'**
  String get permissionsSummaryPendingSubtitle;

  /// No description provided for @permissionsSectionAlarms.
  ///
  /// In es, this message translates to:
  /// **'Alarmas y Notificaciones'**
  String get permissionsSectionAlarms;

  /// No description provided for @permissionsLiveStatusTitle.
  ///
  /// In es, this message translates to:
  /// **'Estado en tiempo real'**
  String get permissionsLiveStatusTitle;

  /// No description provided for @permissionsLiveStatusSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Toca cualquier permiso para abrir directamente los ajustes de Android.'**
  String get permissionsLiveStatusSubtitle;

  /// No description provided for @permissionsNotificationsTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get permissionsNotificationsTitle;

  /// No description provided for @permissionsNotificationsOn.
  ///
  /// In es, this message translates to:
  /// **'Activas y autorizadas'**
  String get permissionsNotificationsOn;

  /// No description provided for @permissionsNotificationsOff.
  ///
  /// In es, this message translates to:
  /// **'Desactivadas. No recibirás recordatorios.'**
  String get permissionsNotificationsOff;

  /// No description provided for @permissionsExactAlarmsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alarmas exactas'**
  String get permissionsExactAlarmsTitle;

  /// No description provided for @permissionsExactAlarmsOn.
  ///
  /// In es, this message translates to:
  /// **'Permitido. Sonará al minuto exacto.'**
  String get permissionsExactAlarmsOn;

  /// No description provided for @permissionsExactAlarmsOff.
  ///
  /// In es, this message translates to:
  /// **'Restringido. Android puede retrasar avisos.'**
  String get permissionsExactAlarmsOff;

  /// No description provided for @permissionsFullScreenTitle.
  ///
  /// In es, this message translates to:
  /// **'Pantalla completa'**
  String get permissionsFullScreenTitle;

  /// No description provided for @permissionsFullScreenBadge.
  ///
  /// In es, this message translates to:
  /// **'Modo Alarma'**
  String get permissionsFullScreenBadge;

  /// No description provided for @permissionsFullScreenOn.
  ///
  /// In es, this message translates to:
  /// **'Autorizado. La alarma encenderá la pantalla.'**
  String get permissionsFullScreenOn;

  /// No description provided for @permissionsFullScreenOff.
  ///
  /// In es, this message translates to:
  /// **'Desactivado. Solo mostrará una notificación normal.'**
  String get permissionsFullScreenOff;

  /// No description provided for @permissionsBatteryTitle.
  ///
  /// In es, this message translates to:
  /// **'Batería sin restricciones'**
  String get permissionsBatteryTitle;

  /// No description provided for @permissionsBatteryOn.
  ///
  /// In es, this message translates to:
  /// **'Óptimo. Sin ahorro de energía en segundo plano.'**
  String get permissionsBatteryOn;

  /// No description provided for @permissionsBatteryOff.
  ///
  /// In es, this message translates to:
  /// **'Optimizada. El sistema puede suspender alarmas.'**
  String get permissionsBatteryOff;

  /// No description provided for @permissionsStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get permissionsStatusActive;

  /// No description provided for @permissionsStatusEnable.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get permissionsStatusEnable;

  /// No description provided for @permissionsSamsungNoteTitle.
  ///
  /// In es, this message translates to:
  /// **'Nota para Samsung (One UI)'**
  String get permissionsSamsungNoteTitle;

  /// No description provided for @permissionsSamsungNoteBody.
  ///
  /// In es, this message translates to:
  /// **'Samsung One UI puede revocar \"Pantalla completa\" o volver a restringir la batería tras actualizar/reinstalar la app o ponerla en suspensión. En \"Información de la app\" desactiva \"Gestionar app si no se usa\" y añade MedDue a \"Aplicaciones nunca suspendidas\".'**
  String get permissionsSamsungNoteBody;

  /// No description provided for @permissionsSectionOther.
  ///
  /// In es, this message translates to:
  /// **'Otros Permisos y Sistema'**
  String get permissionsSectionOther;

  /// No description provided for @permissionsAutoStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Inicio automático / Batería ({brand})'**
  String permissionsAutoStartTitle(String brand);

  /// No description provided for @permissionsAutoStartSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Permite que MedDue siga activo tras reiniciar o limpiar memoria.'**
  String get permissionsAutoStartSubtitle;

  /// No description provided for @permissionsAppInfoTitle.
  ///
  /// In es, this message translates to:
  /// **'Información de la app y permisos'**
  String get permissionsAppInfoTitle;

  /// No description provided for @permissionsAppInfoSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cámara (QR), micrófono (Midi), ubicación (farmacias) y suspensión.'**
  String get permissionsAppInfoSubtitle;

  /// No description provided for @permissionsGuideTitle.
  ///
  /// In es, this message translates to:
  /// **'Guía de optimización por marca'**
  String get permissionsGuideTitle;

  /// No description provided for @permissionsGuideSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Pasos detallados para evitar que Android silencie tus alarmas.'**
  String get permissionsGuideSubtitle;

  /// No description provided for @fullScreenDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Activa pantalla completa'**
  String get fullScreenDialogTitle;

  /// No description provided for @fullScreenDialogBody.
  ///
  /// In es, this message translates to:
  /// **'Para que el Modo Alarma se abra a pantalla completa al sonar (y no como una notificación normal), autoriza el permiso de pantalla completa en los ajustes de Android.'**
  String get fullScreenDialogBody;

  /// No description provided for @fullScreenDialogLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get fullScreenDialogLater;

  /// No description provided for @fullScreenDialogEnable.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get fullScreenDialogEnable;

  /// No description provided for @alarmStyleCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Apariencia de la Alarma'**
  String get alarmStyleCardTitle;

  /// No description provided for @alarmStyleCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Personaliza el color, la animación del fondo o elige una foto propia.'**
  String get alarmStyleCardSubtitle;

  /// No description provided for @alarmStyleColorLabel.
  ///
  /// In es, this message translates to:
  /// **'Color de acento'**
  String get alarmStyleColorLabel;

  /// No description provided for @alarmStyleAnimatedBgTitle.
  ///
  /// In es, this message translates to:
  /// **'Fondo degradado en movimiento'**
  String get alarmStyleAnimatedBgTitle;

  /// No description provided for @alarmStyleCustomPhotoTitle.
  ///
  /// In es, this message translates to:
  /// **'Foto de fondo personalizada'**
  String get alarmStyleCustomPhotoTitle;

  /// No description provided for @alarmStylePickPhoto.
  ///
  /// In es, this message translates to:
  /// **'Elegir foto'**
  String get alarmStylePickPhoto;

  /// No description provided for @alarmStyleChangePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get alarmStyleChangePhoto;

  /// No description provided for @alarmStyleRemovePhoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar foto'**
  String get alarmStyleRemovePhoto;

  /// No description provided for @optionsPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Datos y Privacidad'**
  String get optionsPrivacy;

  /// No description provided for @optionsPrivacySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gestiona tu historial médico y de chats.'**
  String get optionsPrivacySubtitle;

  /// No description provided for @optionsCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador'**
  String get optionsCaregiver;

  /// No description provided for @optionsCaregiverSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura la gestión multi-perfil para familiares o sector clínico.'**
  String get optionsCaregiverSubtitle;

  /// No description provided for @optionsAnimals.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales (Veterinaria)'**
  String get optionsAnimals;

  /// No description provided for @optionsAnimalsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Adapta la aplicación para veterinarias y mascotas (individual o múltiple).'**
  String get optionsAnimalsSubtitle;

  /// No description provided for @drawerAnimalsMode.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales'**
  String get drawerAnimalsMode;

  /// No description provided for @drawerManageAnimals.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Mascotas / Animales'**
  String get drawerManageAnimals;

  /// No description provided for @drawerManageAnimalsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Agregar, editar o dar de alta'**
  String get drawerManageAnimalsSubtitle;

  /// No description provided for @drawerAnimalsSettings.
  ///
  /// In es, this message translates to:
  /// **'Configuración Modo Animales'**
  String get drawerAnimalsSettings;

  /// No description provided for @drawerAnimalsSettingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Preferencias del modo animales y veterinaria'**
  String get drawerAnimalsSettingsSubtitle;

  /// No description provided for @optionsLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get optionsLanguage;

  /// No description provided for @optionsLanguageSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el idioma de la aplicación.'**
  String get optionsLanguageSubtitle;

  /// No description provided for @languageTitle.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu idioma preferido para la interfaz.'**
  String get languageSubtitle;

  /// No description provided for @languageSystem.
  ///
  /// In es, this message translates to:
  /// **'Automático (Sistema)'**
  String get languageSystem;

  /// No description provided for @languageSystemDesc.
  ///
  /// In es, this message translates to:
  /// **'Seguir la configuración del dispositivo'**
  String get languageSystemDesc;

  /// No description provided for @languageSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageSpanishDesc.
  ///
  /// In es, this message translates to:
  /// **'Español (predeterminado)'**
  String get languageSpanishDesc;

  /// No description provided for @languageEnglish.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageEnglishDesc.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get languageEnglishDesc;

  /// No description provided for @languagePortuguese.
  ///
  /// In es, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// No description provided for @languagePortugueseDesc.
  ///
  /// In es, this message translates to:
  /// **'Portugués'**
  String get languagePortugueseDesc;

  /// No description provided for @languageChangedSnackbar.
  ///
  /// In es, this message translates to:
  /// **'Idioma actualizado correctamente.'**
  String get languageChangedSnackbar;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In es, this message translates to:
  /// **'¡Buenos días!'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In es, this message translates to:
  /// **'¡Buenas tardes!'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In es, this message translates to:
  /// **'¡Buenas noches!'**
  String get homeGreetingEvening;

  /// No description provided for @homeNextDose.
  ///
  /// In es, this message translates to:
  /// **'Próxima toma'**
  String get homeNextDose;

  /// No description provided for @homeTodayDoses.
  ///
  /// In es, this message translates to:
  /// **'Tomas de hoy'**
  String get homeTodayDoses;

  /// No description provided for @homeCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completadas'**
  String get homeCompleted;

  /// No description provided for @homePending.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get homePending;

  /// No description provided for @homeNoPendingDoses.
  ///
  /// In es, this message translates to:
  /// **'No tienes tomas pendientes por ahora.'**
  String get homeNoPendingDoses;

  /// No description provided for @homeAddTreatment.
  ///
  /// In es, this message translates to:
  /// **'Agregar Tratamiento'**
  String get homeAddTreatment;

  /// No description provided for @helloUser.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String helloUser(String name);

  /// No description provided for @planForToday.
  ///
  /// In es, this message translates to:
  /// **'Aquí está tu plan para hoy'**
  String get planForToday;

  /// No description provided for @planForDay.
  ///
  /// In es, this message translates to:
  /// **'Aquí está tu plan para este día'**
  String get planForDay;

  /// No description provided for @summaryToday.
  ///
  /// In es, this message translates to:
  /// **'Resumen de hoy'**
  String get summaryToday;

  /// No description provided for @summaryDay.
  ///
  /// In es, this message translates to:
  /// **'Resumen del día'**
  String get summaryDay;

  /// No description provided for @pendingUppercase.
  ///
  /// In es, this message translates to:
  /// **'PENDIENTES'**
  String get pendingUppercase;

  /// No description provided for @takenUppercase.
  ///
  /// In es, this message translates to:
  /// **'TOMADAS'**
  String get takenUppercase;

  /// No description provided for @adherenceUppercase.
  ///
  /// In es, this message translates to:
  /// **'ADHERENCIA'**
  String get adherenceUppercase;

  /// No description provided for @upcomingDoses.
  ///
  /// In es, this message translates to:
  /// **'Próximas dosis'**
  String get upcomingDoses;

  /// No description provided for @dosesOfTheDay.
  ///
  /// In es, this message translates to:
  /// **'Dosis del día'**
  String get dosesOfTheDay;

  /// No description provided for @noDosesToday.
  ///
  /// In es, this message translates to:
  /// **'No tienes dosis programadas para hoy.'**
  String get noDosesToday;

  /// No description provided for @noDosesDay.
  ///
  /// In es, this message translates to:
  /// **'No tienes dosis programadas para este día.'**
  String get noDosesDay;

  /// No description provided for @everyHours.
  ///
  /// In es, this message translates to:
  /// **'Cada {hours} horas'**
  String everyHours(int hours);

  /// No description provided for @everyHourSingle.
  ///
  /// In es, this message translates to:
  /// **'Cada hora'**
  String get everyHourSingle;

  /// No description provided for @actionTake.
  ///
  /// In es, this message translates to:
  /// **'Tomar'**
  String get actionTake;

  /// No description provided for @actionSkip.
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get actionSkip;

  /// No description provided for @actionSnooze.
  ///
  /// In es, this message translates to:
  /// **'Aplazar'**
  String get actionSnooze;

  /// No description provided for @doseTakenSuccess.
  ///
  /// In es, this message translates to:
  /// **'Toma registrada exitosamente'**
  String get doseTakenSuccess;

  /// No description provided for @doseSkippedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Toma omitida'**
  String get doseSkippedSuccess;

  /// Mensaje cuando se aplaza una toma
  ///
  /// In es, this message translates to:
  /// **'Toma aplazada por {minutes} minutos'**
  String doseSnoozedSuccess(int minutes);

  /// No description provided for @doseStatusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get doseStatusPending;

  /// No description provided for @doseStatusNotified.
  ///
  /// In es, this message translates to:
  /// **'Notificada'**
  String get doseStatusNotified;

  /// No description provided for @doseStatusTaken.
  ///
  /// In es, this message translates to:
  /// **'Tomada'**
  String get doseStatusTaken;

  /// No description provided for @doseStatusSkipped.
  ///
  /// In es, this message translates to:
  /// **'Omitida'**
  String get doseStatusSkipped;

  /// No description provided for @doseStatusSnoozed.
  ///
  /// In es, this message translates to:
  /// **'Aplazada'**
  String get doseStatusSnoozed;

  /// No description provided for @doseStatusScheduled.
  ///
  /// In es, this message translates to:
  /// **'Programada'**
  String get doseStatusScheduled;

  /// No description provided for @presentationComprimidos.
  ///
  /// In es, this message translates to:
  /// **'Comprimidos'**
  String get presentationComprimidos;

  /// No description provided for @presentationGrageas.
  ///
  /// In es, this message translates to:
  /// **'Grageas'**
  String get presentationGrageas;

  /// No description provided for @presentationCapsulas.
  ///
  /// In es, this message translates to:
  /// **'Cápsulas'**
  String get presentationCapsulas;

  /// No description provided for @presentationSobres.
  ///
  /// In es, this message translates to:
  /// **'Sobres'**
  String get presentationSobres;

  /// No description provided for @presentationJarabes.
  ///
  /// In es, this message translates to:
  /// **'Jarabes'**
  String get presentationJarabes;

  /// No description provided for @presentationGotas.
  ///
  /// In es, this message translates to:
  /// **'Gotas'**
  String get presentationGotas;

  /// No description provided for @presentationSuspensiones.
  ///
  /// In es, this message translates to:
  /// **'Suspensiones'**
  String get presentationSuspensiones;

  /// No description provided for @presentationEmulsiones.
  ///
  /// In es, this message translates to:
  /// **'Emulsiones'**
  String get presentationEmulsiones;

  /// No description provided for @daySummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen del día'**
  String get daySummary;

  /// No description provided for @dosesCompletedSummary.
  ///
  /// In es, this message translates to:
  /// **'{taken} de {total} dosis completadas'**
  String dosesCompletedSummary(int taken, int total);

  /// No description provided for @medicationsOfTheDay.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos del día'**
  String get medicationsOfTheDay;

  /// No description provided for @treatmentDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Detalle del Tratamiento'**
  String get treatmentDetailTitle;

  /// No description provided for @treatmentMedicineName.
  ///
  /// In es, this message translates to:
  /// **'Medicamento'**
  String get treatmentMedicineName;

  /// No description provided for @treatmentDose.
  ///
  /// In es, this message translates to:
  /// **'Dosis'**
  String get treatmentDose;

  /// No description provided for @treatmentFrequency.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia'**
  String get treatmentFrequency;

  /// No description provided for @treatmentInstructions.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones'**
  String get treatmentInstructions;

  /// No description provided for @treatmentActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get treatmentActive;

  /// No description provided for @treatmentFinished.
  ///
  /// In es, this message translates to:
  /// **'Finalizado'**
  String get treatmentFinished;

  /// No description provided for @calendarTitle.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get calendarTitle;

  /// No description provided for @calendarToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get calendarToday;

  /// No description provided for @calendarNoEvents.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas para este día.'**
  String get calendarNoEvents;

  /// No description provided for @intervalWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get intervalWeek;

  /// No description provided for @intervalMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get intervalMonth;

  /// No description provided for @intervalYear.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get intervalYear;

  /// No description provided for @intervalAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get intervalAll;

  /// No description provided for @overallPerformance.
  ///
  /// In es, this message translates to:
  /// **'Tu desempeño general'**
  String get overallPerformance;

  /// No description provided for @adherence.
  ///
  /// In es, this message translates to:
  /// **'Adherencia'**
  String get adherence;

  /// No description provided for @taken.
  ///
  /// In es, this message translates to:
  /// **'Tomadas'**
  String get taken;

  /// No description provided for @skipped.
  ///
  /// In es, this message translates to:
  /// **'Omitidas'**
  String get skipped;

  /// No description provided for @activeStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha activa'**
  String get activeStreak;

  /// No description provided for @streakDays.
  ///
  /// In es, this message translates to:
  /// **'{count} {count, plural, =1{día} other{días}}'**
  String streakDays(int count);

  /// No description provided for @insightNoDataTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin datos'**
  String get insightNoDataTitle;

  /// No description provided for @insightNoDataText.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas. Agrega medicamentos para ver tu progreso.'**
  String get insightNoDataText;

  /// No description provided for @insightGoodTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Buen ritmo!'**
  String get insightGoodTitle;

  /// No description provided for @insightGoodText.
  ///
  /// In es, this message translates to:
  /// **'Pequeños hábitos, grandes resultados. ¡Sigue así!'**
  String get insightGoodText;

  /// No description provided for @insightAttentionTitle.
  ///
  /// In es, this message translates to:
  /// **'Atención'**
  String get insightAttentionTitle;

  /// No description provided for @insightAttentionText.
  ///
  /// In es, this message translates to:
  /// **'Buen ritmo, pero has tenido algunas omisiones.'**
  String get insightAttentionText;

  /// No description provided for @insightAlertTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Alerta!'**
  String get insightAlertTitle;

  /// No description provided for @insightAlertText.
  ///
  /// In es, this message translates to:
  /// **'Tu nivel de adherencia actual es bajo. Revisa tus alarmas.'**
  String get insightAlertText;

  /// No description provided for @weekSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen de la semana'**
  String get weekSummary;

  /// No description provided for @monthSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen del mes'**
  String get monthSummary;

  /// No description provided for @yearSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen del año'**
  String get yearSummary;

  /// No description provided for @cumulativeSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen acumulado'**
  String get cumulativeSummary;

  /// No description provided for @dosesInPeriod.
  ///
  /// In es, this message translates to:
  /// **'{count} dosis en periodo'**
  String dosesInPeriod(int count);

  /// No description provided for @mostRecent.
  ///
  /// In es, this message translates to:
  /// **'Más recientes'**
  String get mostRecent;

  /// No description provided for @oldestFirst.
  ///
  /// In es, this message translates to:
  /// **'Más antiguos'**
  String get oldestFirst;

  /// No description provided for @seeMore.
  ///
  /// In es, this message translates to:
  /// **'Ver más ({count} dosis más)'**
  String seeMore(int count);

  /// No description provided for @seeLess.
  ///
  /// In es, this message translates to:
  /// **'Ver menos'**
  String get seeLess;

  /// No description provided for @complianceWeekly.
  ///
  /// In es, this message translates to:
  /// **'Cumplimiento de la semana'**
  String get complianceWeekly;

  /// No description provided for @complianceMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cumplimiento del mes'**
  String get complianceMonthly;

  /// No description provided for @complianceYearly.
  ///
  /// In es, this message translates to:
  /// **'Cumplimiento del año'**
  String get complianceYearly;

  /// No description provided for @complianceHistorical.
  ///
  /// In es, this message translates to:
  /// **'Cumplimiento histórico'**
  String get complianceHistorical;

  /// No description provided for @complianceWeeklySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de tomas por día'**
  String get complianceWeeklySubtitle;

  /// No description provided for @complianceMonthlySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de tomas por bloques de 5 días'**
  String get complianceMonthlySubtitle;

  /// No description provided for @complianceYearlySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de tomas por mes'**
  String get complianceYearlySubtitle;

  /// No description provided for @complianceHistoricalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de tomas en los últimos 6 meses'**
  String get complianceHistoricalSubtitle;

  /// No description provided for @complianceChartTitle.
  ///
  /// In es, this message translates to:
  /// **'Gráfico de cumplimiento'**
  String get complianceChartTitle;

  /// No description provided for @progressByPatient.
  ///
  /// In es, this message translates to:
  /// **'Progreso por paciente'**
  String get progressByPatient;

  /// No description provided for @chatBotGreeting.
  ///
  /// In es, this message translates to:
  /// **'¡Hola! Soy Midi, tu asistente de salud en MedDue.'**
  String get chatBotGreeting;

  /// No description provided for @chatBotPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Escribe un mensaje o haz una pregunta médica...'**
  String get chatBotPlaceholder;

  /// No description provided for @chatBotListening.
  ///
  /// In es, this message translates to:
  /// **'Escuchando...'**
  String get chatBotListening;

  /// No description provided for @chatBotClearHistory.
  ///
  /// In es, this message translates to:
  /// **'Borrar conversación'**
  String get chatBotClearHistory;

  /// No description provided for @loginSlogan.
  ///
  /// In es, this message translates to:
  /// **'Controla tus medicamentos\nMejora tu salud'**
  String get loginSlogan;

  /// No description provided for @loginSignIn.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get loginSignIn;

  /// No description provided for @loginRegister.
  ///
  /// In es, this message translates to:
  /// **'Registrarme'**
  String get loginRegister;

  /// No description provided for @loginEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo Electrónico'**
  String get loginEmailLabel;

  /// No description provided for @loginEmailHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu correo electrónico'**
  String get loginEmailHint;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu contraseña'**
  String get loginPasswordHint;

  /// No description provided for @loginButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión'**
  String get loginButton;

  /// No description provided for @loginOr.
  ///
  /// In es, this message translates to:
  /// **'o'**
  String get loginOr;

  /// No description provided for @loginWithGoogle.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get loginWithGoogle;

  /// No description provided for @loginNoAccount.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Regístrate aquí'**
  String get loginNoAccount;

  /// No description provided for @loginErrorEmptyEmail.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa tu correo'**
  String get loginErrorEmptyEmail;

  /// No description provided for @loginErrorEmptyPassword.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa tu contraseña'**
  String get loginErrorEmptyPassword;

  /// No description provided for @loginErrorGeneral.
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar sesión'**
  String get loginErrorGeneral;

  /// No description provided for @loginErrorUserNotFound.
  ///
  /// In es, this message translates to:
  /// **'Usuario no encontrado'**
  String get loginErrorUserNotFound;

  /// No description provided for @loginErrorWrongPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta'**
  String get loginErrorWrongPassword;

  /// No description provided for @loginErrorInvalidEmail.
  ///
  /// In es, this message translates to:
  /// **'Formato de correo inválido'**
  String get loginErrorInvalidEmail;

  /// No description provided for @loginErrorGoogle.
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar sesión con Google. Inténtalo de nuevo.'**
  String get loginErrorGoogle;

  /// No description provided for @registerTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Comienza a gestionar tus medicamentos'**
  String get registerSubtitle;

  /// No description provided for @registerPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Crea tu contraseña'**
  String get registerPasswordHint;

  /// No description provided for @registerButton.
  ///
  /// In es, this message translates to:
  /// **'Registrarme'**
  String get registerButton;

  /// No description provided for @registerAlreadyHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? Inicia sesión aquí'**
  String get registerAlreadyHaveAccount;

  /// No description provided for @registerErrorInvalidEmail.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa un correo válido'**
  String get registerErrorInvalidEmail;

  /// No description provided for @registerErrorShortPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 6 caracteres'**
  String get registerErrorShortPassword;

  /// No description provided for @registerErrorFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la cuenta'**
  String get registerErrorFailed;

  /// No description provided for @registerErrorEmailInUse.
  ///
  /// In es, this message translates to:
  /// **'El correo ya está en uso'**
  String get registerErrorEmailInUse;

  /// No description provided for @registerErrorWeakPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña es demasiado débil'**
  String get registerErrorWeakPassword;

  /// No description provided for @registerErrorGoogle.
  ///
  /// In es, this message translates to:
  /// **'Error al registrarse con Google. Inténtalo de nuevo.'**
  String get registerErrorGoogle;

  /// No description provided for @doseDetailDoseTime.
  ///
  /// In es, this message translates to:
  /// **'Hora de esta toma'**
  String get doseDetailDoseTime;

  /// No description provided for @doseDetailTreatmentFinished.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento Finalizado'**
  String get doseDetailTreatmentFinished;

  /// No description provided for @doseDetailNoMoreDoses.
  ///
  /// In es, this message translates to:
  /// **'No hay más dosis programadas.'**
  String get doseDetailNoMoreDoses;

  /// No description provided for @doseDetailNextDosePrompt.
  ///
  /// In es, this message translates to:
  /// **'Esta es la próxima dosis'**
  String get doseDetailNextDosePrompt;

  /// No description provided for @doseDetailNextAlarm.
  ///
  /// In es, this message translates to:
  /// **'Próxima Alarma:'**
  String get doseDetailNextAlarm;

  /// No description provided for @doseDetailTimeNow.
  ///
  /// In es, this message translates to:
  /// **'Es momento de tomar la dosis'**
  String get doseDetailTimeNow;

  /// No description provided for @doseDetailInSeconds.
  ///
  /// In es, this message translates to:
  /// **'En {seconds} segundos'**
  String doseDetailInSeconds(int seconds);

  /// No description provided for @doseDetailInDaysHours.
  ///
  /// In es, this message translates to:
  /// **'En {days} días y {hours} horas'**
  String doseDetailInDaysHours(int days, int hours);

  /// No description provided for @doseDetailInHoursMinutes.
  ///
  /// In es, this message translates to:
  /// **'En {hours} horas y {minutes} minutos'**
  String doseDetailInHoursMinutes(int hours, int minutes);

  /// No description provided for @doseDetailInMinutes.
  ///
  /// In es, this message translates to:
  /// **'En {minutes} minutos'**
  String doseDetailInMinutes(int minutes);

  /// No description provided for @doseDetailUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar la dosis'**
  String get doseDetailUpdateError;

  /// No description provided for @treatmentSummaryMedicine.
  ///
  /// In es, this message translates to:
  /// **'Medicamento'**
  String get treatmentSummaryMedicine;

  /// No description provided for @treatmentSummaryPresentation.
  ///
  /// In es, this message translates to:
  /// **'Presentación: {presentation}'**
  String treatmentSummaryPresentation(String presentation);

  /// No description provided for @treatmentSummarySchedules.
  ///
  /// In es, this message translates to:
  /// **'Horarios'**
  String get treatmentSummarySchedules;

  /// No description provided for @treatmentSummaryDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get treatmentSummaryDuration;

  /// No description provided for @treatmentSummaryNotDefined.
  ///
  /// In es, this message translates to:
  /// **'• No definido'**
  String get treatmentSummaryNotDefined;

  /// No description provided for @treatmentSummaryDaysInParentheses.
  ///
  /// In es, this message translates to:
  /// **'({days} días)'**
  String treatmentSummaryDaysInParentheses(int days);

  /// No description provided for @treatmentSummaryEveryHours.
  ///
  /// In es, this message translates to:
  /// **'Cada {hours} horas'**
  String treatmentSummaryEveryHours(int hours);

  /// No description provided for @treatmentSummaryAutoGenerated.
  ///
  /// In es, this message translates to:
  /// **'• Dosis generadas automáticamente'**
  String get treatmentSummaryAutoGenerated;

  /// No description provided for @treatmentSummaryTotalDoses.
  ///
  /// In es, this message translates to:
  /// **'• Total {total} dosis'**
  String treatmentSummaryTotalDoses(String total);

  /// No description provided for @treatmentSummaryUntil.
  ///
  /// In es, this message translates to:
  /// **'• Hasta {date}'**
  String treatmentSummaryUntil(String date);

  /// No description provided for @treatmentSummaryStockTitle.
  ///
  /// In es, this message translates to:
  /// **'Inventario y Stock'**
  String get treatmentSummaryStockTitle;

  /// No description provided for @treatmentSummaryStockAvailable.
  ///
  /// In es, this message translates to:
  /// **'Disponible: {current} de {total}'**
  String treatmentSummaryStockAvailable(int current, int total);

  /// No description provided for @treatmentSummaryDosePerIntake.
  ///
  /// In es, this message translates to:
  /// **'Dosis por toma: {dose}'**
  String treatmentSummaryDosePerIntake(int dose);

  /// No description provided for @treatmentSummaryRemainingIntakes.
  ///
  /// In es, this message translates to:
  /// **'Tomas restantes: {count}'**
  String treatmentSummaryRemainingIntakes(int count);

  /// No description provided for @treatmentSummaryNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get treatmentSummaryNotes;

  /// No description provided for @treatmentSummaryNoNotes.
  ///
  /// In es, this message translates to:
  /// **'• Ninguna'**
  String get treatmentSummaryNoNotes;

  /// No description provided for @treatmentSummaryDownloadPdfTooltip.
  ///
  /// In es, this message translates to:
  /// **'Descargar PDF'**
  String get treatmentSummaryDownloadPdfTooltip;

  /// No description provided for @addPrescriptionTitle.
  ///
  /// In es, this message translates to:
  /// **'Agregar Receta'**
  String get addPrescriptionTitle;

  /// No description provided for @editTreatmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Tratamiento'**
  String get editTreatmentTitle;

  /// No description provided for @addPrescriptionAiScanTooltip.
  ///
  /// In es, this message translates to:
  /// **'Escanear receta con IA'**
  String get addPrescriptionAiScanTooltip;

  /// No description provided for @addPrescriptionStep0Question.
  ///
  /// In es, this message translates to:
  /// **'¿Qué medicamento vas a agregar?'**
  String get addPrescriptionStep0Question;

  /// No description provided for @addPrescriptionStep0QuestionAnimal.
  ///
  /// In es, this message translates to:
  /// **'¿Qué medicamento o tratamiento vas a agregar?'**
  String get addPrescriptionStep0QuestionAnimal;

  /// No description provided for @addPrescriptionStep0Label.
  ///
  /// In es, this message translates to:
  /// **'Nombre del medicamento'**
  String get addPrescriptionStep0Label;

  /// No description provided for @addPrescriptionStep0LabelAnimal.
  ///
  /// In es, this message translates to:
  /// **'Nombre del medicamento / tratamiento'**
  String get addPrescriptionStep0LabelAnimal;

  /// No description provided for @addPrescriptionStep0Hint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del medicamento'**
  String get addPrescriptionStep0Hint;

  /// No description provided for @addPrescriptionStep0HintAnimal.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del fármaco o tratamiento'**
  String get addPrescriptionStep0HintAnimal;

  /// No description provided for @addPrescriptionPetPrefix.
  ///
  /// In es, this message translates to:
  /// **'Mascota: {name}'**
  String addPrescriptionPetPrefix(String name);

  /// No description provided for @addPrescriptionPatientPrefix.
  ///
  /// In es, this message translates to:
  /// **'Paciente: {name}'**
  String addPrescriptionPatientPrefix(String name);

  /// No description provided for @addPrescriptionStep1Question.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál es la presentación del medicamento?'**
  String get addPrescriptionStep1Question;

  /// No description provided for @addPrescriptionStep1Hint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una opción'**
  String get addPrescriptionStep1Hint;

  /// No description provided for @addPrescriptionStep2Question.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo será la primera dosis?'**
  String get addPrescriptionStep2Question;

  /// No description provided for @addPrescriptionStep2SelectedTime.
  ///
  /// In es, this message translates to:
  /// **'Hora seleccionada: {time}'**
  String addPrescriptionStep2SelectedTime(String time);

  /// No description provided for @addPrescriptionStep3Question.
  ///
  /// In es, this message translates to:
  /// **'¿Con qué frecuencia lo tomarás?'**
  String get addPrescriptionStep3Question;

  /// No description provided for @addPrescriptionStep3QuestionAnimal.
  ///
  /// In es, this message translates to:
  /// **'¿Con qué frecuencia se administrará?'**
  String get addPrescriptionStep3QuestionAnimal;

  /// No description provided for @addPrescriptionStep3SelectedHours.
  ///
  /// In es, this message translates to:
  /// **'Cada {hours} horas'**
  String addPrescriptionStep3SelectedHours(int hours);

  /// No description provided for @addPrescriptionStep4Question.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto tiempo durará el tratamiento?'**
  String get addPrescriptionStep4Question;

  /// No description provided for @addPrescriptionStep5Question.
  ///
  /// In es, this message translates to:
  /// **'¿Tienes medicamentos en inventario?'**
  String get addPrescriptionStep5Question;

  /// No description provided for @addPrescriptionStep6Question.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres añadir alguna nota o indicación médica?'**
  String get addPrescriptionStep6Question;

  /// No description provided for @addPrescriptionStep6NotesHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe aquí notas adicionales...'**
  String get addPrescriptionStep6NotesHint;

  /// No description provided for @addPrescriptionStep7Summary.
  ///
  /// In es, this message translates to:
  /// **'Resumen del tratamiento'**
  String get addPrescriptionStep7Summary;

  /// No description provided for @addPrescriptionSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento guardado exitosamente'**
  String get addPrescriptionSavedSuccess;

  /// No description provided for @addPrescriptionUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento actualizado exitosamente'**
  String get addPrescriptionUpdatedSuccess;

  /// No description provided for @addPrescriptionSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar el tratamiento'**
  String get addPrescriptionSaveError;

  /// No description provided for @chatBotWelcome.
  ///
  /// In es, this message translates to:
  /// **'¡Hola! Soy Midi, tu asistente virtual de MedDue. Estoy aquí para ayudarte a organizar tus medicamentos, recordarte tus dosis o responder cualquier duda que tengas sobre la aplicación. ¿En qué te puedo ayudar hoy?'**
  String get chatBotWelcome;

  /// No description provided for @chatBotAskAbout.
  ///
  /// In es, this message translates to:
  /// **'Puedes preguntarme sobre:'**
  String get chatBotAskAbout;

  /// No description provided for @chatBotQuickMeds.
  ///
  /// In es, this message translates to:
  /// **'Mis medicamentos'**
  String get chatBotQuickMeds;

  /// No description provided for @chatBotQuickMedsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Info, dosis y horarios'**
  String get chatBotQuickMedsSubtitle;

  /// No description provided for @chatBotQuickReminders.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios'**
  String get chatBotQuickReminders;

  /// No description provided for @chatBotQuickRemindersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Alarmas y notificaciones'**
  String get chatBotQuickRemindersSubtitle;

  /// No description provided for @chatBotQuickProgress.
  ///
  /// In es, this message translates to:
  /// **'Mi progreso'**
  String get chatBotQuickProgress;

  /// No description provided for @chatBotQuickProgressSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Adherencia y estadísticas'**
  String get chatBotQuickProgressSubtitle;

  /// No description provided for @chatBotQuickFaq.
  ///
  /// In es, this message translates to:
  /// **'Dudas frecuentes'**
  String get chatBotQuickFaq;

  /// No description provided for @chatBotQuickFaqSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Resuelve tus preguntas'**
  String get chatBotQuickFaqSubtitle;

  /// No description provided for @chatBotMedicalDisclaimer.
  ///
  /// In es, this message translates to:
  /// **'Midi no reemplaza la opinión médica profesional. Ante cualquier duda de salud, consulta a tu médico.'**
  String get chatBotMedicalDisclaimer;

  /// No description provided for @chatBotInputHint.
  ///
  /// In es, this message translates to:
  /// **'Pregunta lo que necesitas...'**
  String get chatBotInputHint;

  /// No description provided for @profileTitle.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profileTitle;

  /// No description provided for @profileBirthDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha de nacimiento'**
  String get profileBirthDate;

  /// No description provided for @profileBloodType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de sangre'**
  String get profileBloodType;

  /// No description provided for @profileAllergies.
  ///
  /// In es, this message translates to:
  /// **'Alergias'**
  String get profileAllergies;

  /// No description provided for @profileNotSpecified.
  ///
  /// In es, this message translates to:
  /// **'No especificado'**
  String get profileNotSpecified;

  /// No description provided for @profilePersonalData.
  ///
  /// In es, this message translates to:
  /// **'Datos Personales'**
  String get profilePersonalData;

  /// No description provided for @profileName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get profileName;

  /// No description provided for @profileNameHint.
  ///
  /// In es, this message translates to:
  /// **'Tu nombre completo'**
  String get profileNameHint;

  /// No description provided for @profilePhone.
  ///
  /// In es, this message translates to:
  /// **'Número de Teléfono'**
  String get profilePhone;

  /// No description provided for @profilePhoneHint.
  ///
  /// In es, this message translates to:
  /// **'Tu número de teléfono'**
  String get profilePhoneHint;

  /// No description provided for @profileEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get profileEmail;

  /// No description provided for @profileEmailHint.
  ///
  /// In es, this message translates to:
  /// **'Tu correo electrónico'**
  String get profileEmailHint;

  /// No description provided for @profileDob.
  ///
  /// In es, this message translates to:
  /// **'Fecha de Nacimiento'**
  String get profileDob;

  /// No description provided for @profileMedicalData.
  ///
  /// In es, this message translates to:
  /// **'Datos Médicos'**
  String get profileMedicalData;

  /// No description provided for @profileBloodTypeHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: O+'**
  String get profileBloodTypeHint;

  /// No description provided for @profileAllergiesHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Penicilina'**
  String get profileAllergiesHint;

  /// No description provided for @profileImportantMeds.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos Importantes'**
  String get profileImportantMeds;

  /// No description provided for @profileImportantMedsHint.
  ///
  /// In es, this message translates to:
  /// **'Los que tomas regularmente'**
  String get profileImportantMedsHint;

  /// No description provided for @profileMedicalHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial Médico'**
  String get profileMedicalHistory;

  /// No description provided for @profileMedicalHistoryHint.
  ///
  /// In es, this message translates to:
  /// **'Condiciones médicas relevantes'**
  String get profileMedicalHistoryHint;

  /// No description provided for @profileNearbyPharmacies.
  ///
  /// In es, this message translates to:
  /// **'Farmacias Cercanas'**
  String get profileNearbyPharmacies;

  /// No description provided for @profileNearbyPharmaciesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Buscar farmacias en el mapa'**
  String get profileNearbyPharmaciesSubtitle;

  /// No description provided for @profileInfoBannerTitle.
  ///
  /// In es, this message translates to:
  /// **'Información Importante'**
  String get profileInfoBannerTitle;

  /// No description provided for @profileInfoBannerText.
  ///
  /// In es, this message translates to:
  /// **'Mantener tus datos personales y médicos actualizados permite una mejor asistencia en caso de emergencias médicas.'**
  String get profileInfoBannerText;

  /// No description provided for @profileSaveSuccess.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado exitosamente'**
  String get profileSaveSuccess;

  /// No description provided for @profileSaveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get profileSaveButton;

  /// No description provided for @reportsLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver tus reportes.'**
  String get reportsLoginRequired;

  /// No description provided for @reportsLoadError.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar los datos para el reporte.'**
  String get reportsLoadError;

  /// No description provided for @reportsNoTreatments.
  ///
  /// In es, this message translates to:
  /// **'No hay tratamientos para generar un reporte.'**
  String get reportsNoTreatments;

  /// No description provided for @reportsQuickSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen Rápido'**
  String get reportsQuickSummary;

  /// No description provided for @reportsScheduledDoses.
  ///
  /// In es, this message translates to:
  /// **'Programadas'**
  String get reportsScheduledDoses;

  /// No description provided for @reportsTakenDoses.
  ///
  /// In es, this message translates to:
  /// **'Tomadas'**
  String get reportsTakenDoses;

  /// No description provided for @reportsSkippedDoses.
  ///
  /// In es, this message translates to:
  /// **'Omitidas'**
  String get reportsSkippedDoses;

  /// No description provided for @reportsNotifiedDoses.
  ///
  /// In es, this message translates to:
  /// **'Notificadas'**
  String get reportsNotifiedDoses;

  /// No description provided for @reportsSnoozedDoses.
  ///
  /// In es, this message translates to:
  /// **'Aplazadas'**
  String get reportsSnoozedDoses;

  /// No description provided for @tutorialTapToContinue.
  ///
  /// In es, this message translates to:
  /// **'Toca para continuar'**
  String get tutorialTapToContinue;

  /// No description provided for @tutorialSkip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get tutorialSkip;

  /// No description provided for @tutorialStep1Title.
  ///
  /// In es, this message translates to:
  /// **'Menú Principal'**
  String get tutorialStep1Title;

  /// No description provided for @tutorialStep1Desc.
  ///
  /// In es, this message translates to:
  /// **'Accede al menú lateral para ver tu Perfil, Reportes de Adherencia en PDF, gestionar Pacientes (Modo Cuidador) y ajustar Notificaciones.'**
  String get tutorialStep1Desc;

  /// No description provided for @tutorialStep2Title.
  ///
  /// In es, this message translates to:
  /// **'Midi, tu Asistente Virtual'**
  String get tutorialStep2Title;

  /// No description provided for @tutorialStep2Desc.
  ///
  /// In es, this message translates to:
  /// **'Conoce a Midi, tu asistente inteligente. Chatea con él para resolver dudas sobre medicamentos, dosis, efectos secundarios e interacciones.'**
  String get tutorialStep2Desc;

  /// No description provided for @tutorialStep3Title.
  ///
  /// In es, this message translates to:
  /// **'Resumen Diario'**
  String get tutorialStep3Title;

  /// No description provided for @tutorialStep3Desc.
  ///
  /// In es, this message translates to:
  /// **'Monitorea tu nivel de adherencia hoy y visualiza de un vistazo las dosis pendientes y tomadas del día.'**
  String get tutorialStep3Desc;

  /// No description provided for @tutorialStep4Title.
  ///
  /// In es, this message translates to:
  /// **'Selector de Fechas'**
  String get tutorialStep4Title;

  /// No description provided for @tutorialStep4Desc.
  ///
  /// In es, this message translates to:
  /// **'Navega en el tiempo: toca la fecha para planificar o registrar medicamentos de días anteriores o futuros.'**
  String get tutorialStep4Desc;

  /// No description provided for @tutorialStep5Title.
  ///
  /// In es, this message translates to:
  /// **'Agregar Receta o Tratamiento'**
  String get tutorialStep5Title;

  /// No description provided for @tutorialStep5Desc.
  ///
  /// In es, this message translates to:
  /// **'Toca el botón + para registrar nuevos medicamentos, definir frecuencias de tomas y configurar recordatorios automáticos.'**
  String get tutorialStep5Desc;

  /// No description provided for @tutorialStep6Title.
  ///
  /// In es, this message translates to:
  /// **'Pestaña Calendario'**
  String get tutorialStep6Title;

  /// No description provided for @tutorialStep6Desc.
  ///
  /// In es, this message translates to:
  /// **'Accede al Calendario interactivo para ver tu historial de tomas organizado día por día.'**
  String get tutorialStep6Desc;

  /// No description provided for @tutorialStep7Title.
  ///
  /// In es, this message translates to:
  /// **'Historial y Detalle del Día'**
  String get tutorialStep7Title;

  /// No description provided for @tutorialStep7Desc.
  ///
  /// In es, this message translates to:
  /// **'Revisa cada día según tus dosis:\n🟢 Tomadas  🔴 Omitidas  🟡 Pendientes\n\nToca cualquier día para ver la lista de dosis programadas.'**
  String get tutorialStep7Desc;

  /// No description provided for @tutorialStep8Title.
  ///
  /// In es, this message translates to:
  /// **'Pestaña Mi Progreso'**
  String get tutorialStep8Title;

  /// No description provided for @tutorialStep8Desc.
  ///
  /// In es, this message translates to:
  /// **'Accede a la pestaña Progreso para analizar tus estadísticas de salud, cumplimiento acumulado y rachas.'**
  String get tutorialStep8Desc;

  /// No description provided for @tutorialStep9Title.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas y Modo Cuidador'**
  String get tutorialStep9Title;

  /// No description provided for @tutorialStep9Desc.
  ///
  /// In es, this message translates to:
  /// **'Mide tu porcentaje general de adherencia, dosis tomadas vs omitidas y el cumplimiento por paciente si usas el Modo Cuidador.'**
  String get tutorialStep9Desc;

  /// No description provided for @tutorialStep10Title.
  ///
  /// In es, this message translates to:
  /// **'Filtros y Resumen Desplegable'**
  String get tutorialStep10Title;

  /// No description provided for @tutorialStep10Desc.
  ///
  /// In es, this message translates to:
  /// **'Filtra tu progreso por Semana, Mes o Año. Usa \"Ver más\" para desplegar la lista y cambia el orden entre \"Más recientes\" y \"Más antiguos\".'**
  String get tutorialStep10Desc;

  /// No description provided for @tutorialStep11Title.
  ///
  /// In es, this message translates to:
  /// **'Navegación Principal'**
  String get tutorialStep11Title;

  /// No description provided for @tutorialStep11Desc.
  ///
  /// In es, this message translates to:
  /// **'¡Todo listo! Usa la barra inferior para moverte cómodamente entre Receta, Calendario y Mi Progreso.'**
  String get tutorialStep11Desc;

  /// No description provided for @treatmentSummaryFrequency.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia'**
  String get treatmentSummaryFrequency;

  /// No description provided for @durationDays.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get durationDays;

  /// No description provided for @durationMonths.
  ///
  /// In es, this message translates to:
  /// **'Meses'**
  String get durationMonths;

  /// No description provided for @durationYears.
  ///
  /// In es, this message translates to:
  /// **'Años'**
  String get durationYears;

  /// No description provided for @durationIndefinite.
  ///
  /// In es, this message translates to:
  /// **'Indefinido'**
  String get durationIndefinite;

  /// No description provided for @durationTreatmentDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración del tratamiento'**
  String get durationTreatmentDuration;

  /// No description provided for @durationIndefiniteTitle.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento Indefinido - Optimizado'**
  String get durationIndefiniteTitle;

  /// No description provided for @durationIndefiniteBullet1.
  ///
  /// In es, this message translates to:
  /// **'• Las dosis se generan automáticamente según sea necesario'**
  String get durationIndefiniteBullet1;

  /// No description provided for @durationIndefiniteBullet2.
  ///
  /// In es, this message translates to:
  /// **'• Mejor rendimiento en el calendario y la aplicación'**
  String get durationIndefiniteBullet2;

  /// No description provided for @durationIndefiniteBullet3.
  ///
  /// In es, this message translates to:
  /// **'• Puedes pausar o detener el tratamiento en cualquier momento'**
  String get durationIndefiniteBullet3;

  /// No description provided for @addPrescriptionStep3Label.
  ///
  /// In es, this message translates to:
  /// **'Intervalo entre dosis'**
  String get addPrescriptionStep3Label;

  /// No description provided for @addPrescriptionStep3Hint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 8 (cada 8 horas)'**
  String get addPrescriptionStep3Hint;

  /// No description provided for @addPrescriptionCurrentStock.
  ///
  /// In es, this message translates to:
  /// **'Cantidad actual'**
  String get addPrescriptionCurrentStock;

  /// No description provided for @addPrescriptionBoxStock.
  ///
  /// In es, this message translates to:
  /// **'Cantidad total por caja'**
  String get addPrescriptionBoxStock;

  /// No description provided for @addPrescriptionDosePerTake.
  ///
  /// In es, this message translates to:
  /// **'Dosis por toma'**
  String get addPrescriptionDosePerTake;

  /// No description provided for @addPrescriptionStep6Examples.
  ///
  /// In es, this message translates to:
  /// **'(Ej: \"Tomar con comida\", \"No conducir\")'**
  String get addPrescriptionStep6Examples;

  /// No description provided for @addPrescriptionStep6NotesLabel.
  ///
  /// In es, this message translates to:
  /// **'Notas (Opcional)'**
  String get addPrescriptionStep6NotesLabel;

  /// No description provided for @addPrescriptionStep7Review.
  ///
  /// In es, this message translates to:
  /// **'Revisa los datos antes de confirmar'**
  String get addPrescriptionStep7Review;

  /// No description provided for @addPrescriptionStep7AlarmNotice.
  ///
  /// In es, this message translates to:
  /// **'Al confirmar, se programarán las alarmas automáticamente para recordarte cada dosis'**
  String get addPrescriptionStep7AlarmNotice;

  /// No description provided for @addPrescriptionTreatmentUpdated.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento actualizado para {medicine}'**
  String addPrescriptionTreatmentUpdated(String medicine);

  /// No description provided for @addPrescriptionRemindersConfigured.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios configurados para {medicine}'**
  String addPrescriptionRemindersConfigured(String medicine);

  /// No description provided for @addPrescriptionCurrentStockHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 30'**
  String get addPrescriptionCurrentStockHint;

  /// No description provided for @addPrescriptionBoxStockHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 60'**
  String get addPrescriptionBoxStockHint;

  /// No description provided for @addPrescriptionDoseHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 1'**
  String get addPrescriptionDoseHint;

  /// No description provided for @addPrescriptionDiscardTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Descartar receta?'**
  String get addPrescriptionDiscardTitle;

  /// No description provided for @addPrescriptionDiscardContent.
  ///
  /// In es, this message translates to:
  /// **'Tienes datos ingresados en el formulario. Si sales ahora, se perderán los cambios.'**
  String get addPrescriptionDiscardContent;

  /// No description provided for @addPrescriptionContinueEditing.
  ///
  /// In es, this message translates to:
  /// **'Continuar editando'**
  String get addPrescriptionContinueEditing;

  /// No description provided for @addPrescriptionExitAndDiscard.
  ///
  /// In es, this message translates to:
  /// **'Salir y descartar'**
  String get addPrescriptionExitAndDiscard;

  /// No description provided for @addPrescriptionScanCamera.
  ///
  /// In es, this message translates to:
  /// **'Cámara'**
  String get addPrescriptionScanCamera;

  /// No description provided for @addPrescriptionScanGallery.
  ///
  /// In es, this message translates to:
  /// **'Galería'**
  String get addPrescriptionScanGallery;

  /// No description provided for @addPrescriptionScanAnalyzing.
  ///
  /// In es, this message translates to:
  /// **'Analizando receta con IA...'**
  String get addPrescriptionScanAnalyzing;

  /// No description provided for @addPrescriptionScanSuccess.
  ///
  /// In es, this message translates to:
  /// **'Receta analizada con éxito. Formulario completado.'**
  String get addPrescriptionScanSuccess;

  /// No description provided for @addPrescriptionScanNoData.
  ///
  /// In es, this message translates to:
  /// **'No se pudo extraer información de la receta.'**
  String get addPrescriptionScanNoData;

  /// No description provided for @addPrescriptionScanError.
  ///
  /// In es, this message translates to:
  /// **'Error al analizar la receta: {error}'**
  String addPrescriptionScanError(String error);

  /// No description provided for @addPrescriptionInteractionWarning.
  ///
  /// In es, this message translates to:
  /// **'Se ha detectado una posible interacción medicamentosa.'**
  String get addPrescriptionInteractionWarning;

  /// No description provided for @drugInteractionTitle.
  ///
  /// In es, this message translates to:
  /// **'Interacción Detectada ⚠️'**
  String get drugInteractionTitle;

  /// No description provided for @drugInteractionDisclaimer.
  ///
  /// In es, this message translates to:
  /// **'Te recomendamos consultar con tu médico o farmacéutico antes de iniciar ambos tratamientos de manera simultánea.'**
  String get drugInteractionDisclaimer;

  /// No description provided for @drugInteractionReview.
  ///
  /// In es, this message translates to:
  /// **'Revisar / Modificar'**
  String get drugInteractionReview;

  /// No description provided for @drugInteractionContinueAnyway.
  ///
  /// In es, this message translates to:
  /// **'Continuar de todos modos'**
  String get drugInteractionContinueAnyway;

  /// No description provided for @chatBotRecordingNotice.
  ///
  /// In es, this message translates to:
  /// **'Grabando... Toca el mic para enviar'**
  String get chatBotRecordingNotice;

  /// No description provided for @chatBotCancelRecording.
  ///
  /// In es, this message translates to:
  /// **'Cancelar grabación'**
  String get chatBotCancelRecording;

  /// No description provided for @chatBotTakeRecipePhoto.
  ///
  /// In es, this message translates to:
  /// **'Tomar Foto de la Receta'**
  String get chatBotTakeRecipePhoto;

  /// No description provided for @helpSupport.
  ///
  /// In es, this message translates to:
  /// **'Ayuda y Soporte'**
  String get helpSupport;

  /// No description provided for @helpGuideTitle.
  ///
  /// In es, this message translates to:
  /// **'Guía de Optimización de Recordatorios'**
  String get helpGuideTitle;

  /// No description provided for @helpGuideSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Evita que el ahorro de batería o el sistema silencien tus alarmas. Diagnóstico en vivo y accesos directos a configuraciones.'**
  String get helpGuideSubtitle;

  /// No description provided for @helpHowToUseTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo usar la aplicación?'**
  String get helpHowToUseTitle;

  /// No description provided for @helpHowToUseSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Aprende a registrar tratamientos, horarios e inventario.'**
  String get helpHowToUseSubtitle;

  /// No description provided for @helpTermsTitle.
  ///
  /// In es, this message translates to:
  /// **'Términos de uso'**
  String get helpTermsTitle;

  /// No description provided for @helpTermsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Condiciones de servicio y responsabilidades.'**
  String get helpTermsSubtitle;

  /// No description provided for @helpPrivacyTitle.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get helpPrivacyTitle;

  /// No description provided for @helpPrivacySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo tratamos y protegemos tus datos médicos.'**
  String get helpPrivacySubtitle;

  /// No description provided for @helpAppVersionTitle.
  ///
  /// In es, this message translates to:
  /// **'Versión de la aplicación'**
  String get helpAppVersionTitle;

  /// No description provided for @helpAppVersionSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Información de la versión y compilación actual.'**
  String get helpAppVersionSubtitle;

  /// No description provided for @helpDevelopersTitle.
  ///
  /// In es, this message translates to:
  /// **'Desarrolladores'**
  String get helpDevelopersTitle;

  /// No description provided for @helpDevelopersSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Equipo creador y créditos del proyecto.'**
  String get helpDevelopersSubtitle;

  /// No description provided for @helpUnderstood.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get helpUnderstood;

  /// No description provided for @helpLoadingVersion.
  ///
  /// In es, this message translates to:
  /// **'Cargando versión...'**
  String get helpLoadingVersion;

  /// No description provided for @helpVersionText.
  ///
  /// In es, this message translates to:
  /// **'MedDue versión {version} (Build {buildNumber}).'**
  String helpVersionText(String version, String buildNumber);

  /// No description provided for @helpProgramming.
  ///
  /// In es, this message translates to:
  /// **'Programación:'**
  String get helpProgramming;

  /// No description provided for @helpDesign.
  ///
  /// In es, this message translates to:
  /// **'Diseño:'**
  String get helpDesign;

  /// No description provided for @helpTesting.
  ///
  /// In es, this message translates to:
  /// **'Testing:'**
  String get helpTesting;

  /// No description provided for @helpSpecialThanks.
  ///
  /// In es, this message translates to:
  /// **'Agradecimientos Especiales a la Universidad de Cundinamarca seccional Ubaté por incentivar el desarrollo de proyectos innovadores y el acompañamiento por parte de los docentes y directivos.\n\nUniversidad de Cundinamarca\nIngeniería en Sistemas y Computación\n©Todos los Derechos Reservados\n2022-2026'**
  String get helpSpecialThanks;

  /// No description provided for @reportsEvolutionTitle.
  ///
  /// In es, this message translates to:
  /// **'Evolución de adherencia'**
  String get reportsEvolutionTitle;

  /// No description provided for @reportsSeeMore.
  ///
  /// In es, this message translates to:
  /// **'Ver más'**
  String get reportsSeeMore;

  /// No description provided for @reportsBreakdownTitle.
  ///
  /// In es, this message translates to:
  /// **'Desglose por tratamiento'**
  String get reportsBreakdownTitle;

  /// No description provided for @reportsNoTreatmentsInPeriod.
  ///
  /// In es, this message translates to:
  /// **'No hay tratamientos registrados en este período.'**
  String get reportsNoTreatmentsInPeriod;

  /// No description provided for @reportsSeeLess.
  ///
  /// In es, this message translates to:
  /// **'Ver menos'**
  String get reportsSeeLess;

  /// No description provided for @reportsSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todo'**
  String get reportsSeeAll;

  /// No description provided for @reportsRecentHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial reciente'**
  String get reportsRecentHistoryTitle;

  /// No description provided for @reportsNoRecentRecords.
  ///
  /// In es, this message translates to:
  /// **'No hay registros recientes.'**
  String get reportsNoRecentRecords;

  /// No description provided for @reportsOmissionsPatternTitle.
  ///
  /// In es, this message translates to:
  /// **'Patrón de omisiones'**
  String get reportsOmissionsPatternTitle;

  /// No description provided for @reportsSeeAnalysis.
  ///
  /// In es, this message translates to:
  /// **'Ver análisis'**
  String get reportsSeeAnalysis;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @chatBotSelectFromGallery.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar de la galería'**
  String get chatBotSelectFromGallery;

  /// No description provided for @cardAiHealthTips.
  ///
  /// In es, this message translates to:
  /// **'Consejos de Salud con IA'**
  String get cardAiHealthTips;

  /// No description provided for @cardAiTipsDescription.
  ///
  /// In es, this message translates to:
  /// **'Consejos clínicos inteligentes adaptados a cada medicamento y modo.'**
  String get cardAiTipsDescription;

  /// No description provided for @cardViewPro.
  ///
  /// In es, this message translates to:
  /// **'Ver PRO'**
  String get cardViewPro;

  /// No description provided for @doseOptionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Opciones de la Dosis'**
  String get doseOptionsTitle;

  /// No description provided for @markAsTaken.
  ///
  /// In es, this message translates to:
  /// **'Marcar como tomada'**
  String get markAsTaken;

  /// No description provided for @markAsTakenDesc.
  ///
  /// In es, this message translates to:
  /// **'Descuenta del inventario automáticamente'**
  String get markAsTakenDesc;

  /// No description provided for @doseMarkedTaken.
  ///
  /// In es, this message translates to:
  /// **'Dosis marcada como tomada.'**
  String get doseMarkedTaken;

  /// No description provided for @lowStockWarning.
  ///
  /// In es, this message translates to:
  /// **'Stock bajo: te quedan {count} dosis'**
  String lowStockWarning(int count);

  /// No description provided for @markAsSkipped.
  ///
  /// In es, this message translates to:
  /// **'Marcar como omitida'**
  String get markAsSkipped;

  /// No description provided for @markAsSkippedDesc.
  ///
  /// In es, this message translates to:
  /// **'No descontará inventario pero registrará la omisión'**
  String get markAsSkippedDesc;

  /// No description provided for @doseMarkedSkipped.
  ///
  /// In es, this message translates to:
  /// **'Dosis marcada como omitida.'**
  String get doseMarkedSkipped;

  /// No description provided for @deferDose.
  ///
  /// In es, this message translates to:
  /// **'Aplazar dosis'**
  String get deferDose;

  /// No description provided for @deferDoseDesc.
  ///
  /// In es, this message translates to:
  /// **'Pospone la toma 10, 15, 30 o 60 minutos'**
  String get deferDoseDesc;

  /// No description provided for @deferSelectTime.
  ///
  /// In es, this message translates to:
  /// **'Selecciona cuánto tiempo deseas posponer la toma:'**
  String get deferSelectTime;

  /// No description provided for @deferPlusMinutes.
  ///
  /// In es, this message translates to:
  /// **'+{minutes} min'**
  String deferPlusMinutes(int minutes);

  /// No description provided for @deferPlusOneHour.
  ///
  /// In es, this message translates to:
  /// **'+1 hora'**
  String get deferPlusOneHour;

  /// No description provided for @doseDeferredMinutes.
  ///
  /// In es, this message translates to:
  /// **'Dosis aplazada por {minutes} minutos.'**
  String doseDeferredMinutes(int minutes);

  /// No description provided for @editTreatment.
  ///
  /// In es, this message translates to:
  /// **'Editar tratamiento'**
  String get editTreatment;

  /// No description provided for @editTreatmentDesc.
  ///
  /// In es, this message translates to:
  /// **'Modificar solo esta dosis o el tratamiento completo'**
  String get editTreatmentDesc;

  /// No description provided for @deleteTreatment.
  ///
  /// In es, this message translates to:
  /// **'Eliminar tratamiento'**
  String get deleteTreatment;

  /// No description provided for @deleteTreatmentDesc.
  ///
  /// In es, this message translates to:
  /// **'Remueve este tratamiento y todas sus alarmas'**
  String get deleteTreatmentDesc;

  /// No description provided for @confirmDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirmar eliminación'**
  String get confirmDeleteTitle;

  /// No description provided for @confirmDeleteMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar este tratamiento?'**
  String get confirmDeleteMessage;

  /// No description provided for @treatmentDeleted.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento eliminado.'**
  String get treatmentDeleted;

  /// No description provided for @whatToEdit.
  ///
  /// In es, this message translates to:
  /// **'¿Qué deseas editar?'**
  String get whatToEdit;

  /// No description provided for @editSingleDose.
  ///
  /// In es, this message translates to:
  /// **'Editar solo esta dosis'**
  String get editSingleDose;

  /// No description provided for @editSingleDoseDesc.
  ///
  /// In es, this message translates to:
  /// **'Cambiar la hora programada para esta toma ({time})'**
  String editSingleDoseDesc(String time);

  /// No description provided for @editFullTreatment.
  ///
  /// In es, this message translates to:
  /// **'Editar tratamiento completo'**
  String get editFullTreatment;

  /// No description provided for @editFullTreatmentDesc.
  ///
  /// In es, this message translates to:
  /// **'Modificar medicamento, horarios, duración e inventario'**
  String get editFullTreatmentDesc;

  /// No description provided for @doseTimeChanged.
  ///
  /// In es, this message translates to:
  /// **'Hora de la dosis modificada.'**
  String get doseTimeChanged;

  /// No description provided for @loginToViewPrescriptions.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver tus recetas.'**
  String get loginToViewPrescriptions;

  /// No description provided for @errorLoadingPrescriptions.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al cargar las recetas.'**
  String get errorLoadingPrescriptions;

  /// No description provided for @noPrescriptionsYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no has agregado ninguna receta. ¡Añade una para empezar!'**
  String get noPrescriptionsYet;

  /// No description provided for @generalViewPets.
  ///
  /// In es, this message translates to:
  /// **'Vista General (Mascotas)'**
  String get generalViewPets;

  /// No description provided for @generalViewAll.
  ///
  /// In es, this message translates to:
  /// **'Vista General (Todos)'**
  String get generalViewAll;

  /// No description provided for @selectPet.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Mascota'**
  String get selectPet;

  /// No description provided for @myProfile.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil'**
  String get myProfile;

  /// No description provided for @bannerGeneralAllPets.
  ///
  /// In es, this message translates to:
  /// **'Vista General: Todas las mascotas'**
  String get bannerGeneralAllPets;

  /// No description provided for @bannerGeneralAllPatients.
  ///
  /// In es, this message translates to:
  /// **'Vista General: Todos los pacientes'**
  String get bannerGeneralAllPatients;

  /// No description provided for @bannerViewingPetTreatments.
  ///
  /// In es, this message translates to:
  /// **'Viendo tratamientos de: {name}'**
  String bannerViewingPetTreatments(String name);

  /// No description provided for @bannerViewingPatientSchedule.
  ///
  /// In es, this message translates to:
  /// **'Viendo agenda médica de: {name}'**
  String bannerViewingPatientSchedule(String name);

  /// No description provided for @chatBotPromptMeds.
  ///
  /// In es, this message translates to:
  /// **'Háblame sobre mis medicamentos activos'**
  String get chatBotPromptMeds;

  /// No description provided for @chatBotPromptReminders.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son mis próximos recordatorios para hoy?'**
  String get chatBotPromptReminders;

  /// No description provided for @chatBotPromptProgress.
  ///
  /// In es, this message translates to:
  /// **'Muéstrame mi reporte de progreso y estadísticas de adherencia'**
  String get chatBotPromptProgress;

  /// No description provided for @chatBotPromptFaq.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son las preguntas frecuentes sobre el uso de la aplicación?'**
  String get chatBotPromptFaq;

  /// No description provided for @chatBotNoAudioDetected.
  ///
  /// In es, this message translates to:
  /// **'No se detectó audio. Intenta de nuevo.'**
  String get chatBotNoAudioDetected;

  /// No description provided for @chatBotEditMessageTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar mensaje'**
  String get chatBotEditMessageTitle;

  /// No description provided for @chatBotSaveAndResend.
  ///
  /// In es, this message translates to:
  /// **'Guardar y reenviar'**
  String get chatBotSaveAndResend;

  /// No description provided for @appearanceCalendarSaved.
  ///
  /// In es, this message translates to:
  /// **'Diseño de calendario guardado.'**
  String get appearanceCalendarSaved;

  /// No description provided for @appearanceInterfaceSaved.
  ///
  /// In es, this message translates to:
  /// **'Diseño de interfaz guardado.'**
  String get appearanceInterfaceSaved;

  /// No description provided for @appearanceScreenModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo de pantalla'**
  String get appearanceScreenModeTitle;

  /// No description provided for @appearanceSectionThemeNav.
  ///
  /// In es, this message translates to:
  /// **'Tema y Navegación'**
  String get appearanceSectionThemeNav;

  /// No description provided for @appearanceScreenModeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige cómo se mostrará la aplicación.'**
  String get appearanceScreenModeSubtitle;

  /// No description provided for @appearanceThemeLight.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get appearanceThemeLight;

  /// No description provided for @appearanceThemeLightDesc.
  ///
  /// In es, this message translates to:
  /// **'Modo diurno'**
  String get appearanceThemeLightDesc;

  /// No description provided for @appearanceThemeDark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get appearanceThemeDark;

  /// No description provided for @appearanceThemeDarkDesc.
  ///
  /// In es, this message translates to:
  /// **'Modo nocturno'**
  String get appearanceThemeDarkDesc;

  /// No description provided for @appearanceThemeSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get appearanceThemeSystem;

  /// No description provided for @appearanceThemeSystemDesc.
  ///
  /// In es, this message translates to:
  /// **'Automático (sistema)'**
  String get appearanceThemeSystemDesc;

  /// No description provided for @appearanceNavStyleTitle.
  ///
  /// In es, this message translates to:
  /// **'Estilo de navegación'**
  String get appearanceNavStyleTitle;

  /// No description provided for @appearanceNavStyleSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el estilo de tu barra de navegación.'**
  String get appearanceNavStyleSubtitle;

  /// No description provided for @appearanceNavClassic.
  ///
  /// In es, this message translates to:
  /// **'Clásica'**
  String get appearanceNavClassic;

  /// No description provided for @appearanceNavClassicDesc.
  ///
  /// In es, this message translates to:
  /// **'Barra de navegación tradicional'**
  String get appearanceNavClassicDesc;

  /// No description provided for @appearanceNavModern.
  ///
  /// In es, this message translates to:
  /// **'Moderna'**
  String get appearanceNavModern;

  /// No description provided for @appearanceNavModernDesc.
  ///
  /// In es, this message translates to:
  /// **'Flotante premium'**
  String get appearanceNavModernDesc;

  /// No description provided for @appearanceCalendarViewTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista de calendario'**
  String get appearanceCalendarViewTitle;

  /// No description provided for @appearanceCalendarViewSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige cuántos días visualizar simultáneamente en el Calendario.'**
  String get appearanceCalendarViewSubtitle;

  /// No description provided for @appearanceCalendarWeekly.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get appearanceCalendarWeekly;

  /// No description provided for @appearanceCalendarWeeklyDesc.
  ///
  /// In es, this message translates to:
  /// **'1 fila'**
  String get appearanceCalendarWeeklyDesc;

  /// No description provided for @appearanceCalendarBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Quincenal'**
  String get appearanceCalendarBiweekly;

  /// No description provided for @appearanceCalendarBiweeklyDesc.
  ///
  /// In es, this message translates to:
  /// **'2 filas'**
  String get appearanceCalendarBiweeklyDesc;

  /// No description provided for @appearanceCalendarMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get appearanceCalendarMonthly;

  /// No description provided for @appearanceCalendarMonthlyDesc.
  ///
  /// In es, this message translates to:
  /// **'Completo'**
  String get appearanceCalendarMonthlyDesc;

  /// No description provided for @optionsPersonalizationWizard.
  ///
  /// In es, this message translates to:
  /// **'Asistente de Personalización'**
  String get optionsPersonalizationWizard;

  /// No description provided for @optionsPersonalizationWizardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a ejecutar el recorrido guiado para ajustar tu perfil, propósito y estilo.'**
  String get optionsPersonalizationWizardSubtitle;

  /// No description provided for @optionsSettingsUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Configuración actualizada con éxito.'**
  String get optionsSettingsUpdatedSuccess;

  /// No description provided for @onboardingTakePhoto.
  ///
  /// In es, this message translates to:
  /// **'Tomar foto con la cámara'**
  String get onboardingTakePhoto;

  /// No description provided for @onboardingChooseGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get onboardingChooseGallery;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido a MedDue!'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu asistente inteligente para no olvidar ninguna dosis y cuidar de quienes amas.'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingPunctualityTitle.
  ///
  /// In es, this message translates to:
  /// **'Puntualidad Segura'**
  String get onboardingPunctualityTitle;

  /// No description provided for @onboardingPunctualityDesc.
  ///
  /// In es, this message translates to:
  /// **'Alarmas puntuales que suenan incluso sin internet o señal.'**
  String get onboardingPunctualityDesc;

  /// No description provided for @onboardingPrivacyTitle.
  ///
  /// In es, this message translates to:
  /// **'Privacidad Médica Blindada'**
  String get onboardingPrivacyTitle;

  /// No description provided for @onboardingPrivacyDesc.
  ///
  /// In es, this message translates to:
  /// **'Tus tratamientos y recetas están protegidos y aislados.'**
  String get onboardingPrivacyDesc;

  /// No description provided for @onboardingCaregiverTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador y Pacientes'**
  String get onboardingCaregiverTitle;

  /// No description provided for @onboardingCaregiverDesc.
  ///
  /// In es, this message translates to:
  /// **'Organiza las dosis de tus padres, hijos o pacientes en una sola aplicación.'**
  String get onboardingCaregiverDesc;

  /// No description provided for @onboardingAcceptTerms.
  ///
  /// In es, this message translates to:
  /// **'He leído y acepto los Términos de Servicio y la Política de Privacidad de Datos Médicos.'**
  String get onboardingAcceptTerms;

  /// No description provided for @onboardingIdentityTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo te gustaría que te llamemos?'**
  String get onboardingIdentityTitle;

  /// No description provided for @onboardingIdentitySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Personalizaremos tus recordatorios, reportes y la voz de tu asistente.'**
  String get onboardingIdentitySubtitle;

  /// No description provided for @onboardingChangePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get onboardingChangePhoto;

  /// No description provided for @onboardingUploadPhoto.
  ///
  /// In es, this message translates to:
  /// **'Subir foto'**
  String get onboardingUploadPhoto;

  /// No description provided for @onboardingNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre o apodo'**
  String get onboardingNameLabel;

  /// No description provided for @onboardingNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Juan Pérez'**
  String get onboardingNameHint;

  /// No description provided for @onboardingGoogleNameNote.
  ///
  /// In es, this message translates to:
  /// **'Si iniciaste sesión con Google, tu nombre se cargó automáticamente.'**
  String get onboardingGoogleNameNote;

  /// No description provided for @onboardingPurposeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué usarás MedDue?'**
  String get onboardingPurposeTitle;

  /// No description provided for @onboardingPurposeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Adaptaremos la pantalla de inicio y las opciones a tus necesidades.'**
  String get onboardingPurposeSubtitle;

  /// No description provided for @onboardingPurposePersonalTitle.
  ///
  /// In es, this message translates to:
  /// **'Para mí (Uso Personal)'**
  String get onboardingPurposePersonalTitle;

  /// No description provided for @onboardingPurposePersonalDesc.
  ///
  /// In es, this message translates to:
  /// **'Registrar mis propios medicamentos, recetas y seguir mi adherencia diaria.'**
  String get onboardingPurposePersonalDesc;

  /// No description provided for @onboardingPurposeCaregiverTitle.
  ///
  /// In es, this message translates to:
  /// **'Soy Cuidador / Familiar'**
  String get onboardingPurposeCaregiverTitle;

  /// No description provided for @onboardingPurposeCaregiverDesc.
  ///
  /// In es, this message translates to:
  /// **'Gestionar las dosis de mis padres, hijos, pacientes u otros familiares a mi cargo.'**
  String get onboardingPurposeCaregiverDesc;

  /// No description provided for @onboardingPurposeAnimalTitle.
  ///
  /// In es, this message translates to:
  /// **'Mascotas y Animales (Veterinaria)'**
  String get onboardingPurposeAnimalTitle;

  /// No description provided for @onboardingPurposeAnimalDesc.
  ///
  /// In es, this message translates to:
  /// **'Gestionar tratamientos, dosis y recordatorios para mascotas o clínica veterinaria.'**
  String get onboardingPurposeAnimalDesc;

  /// No description provided for @onboardingStyleTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué estilo visual prefieres?'**
  String get onboardingStyleTitle;

  /// No description provided for @onboardingStyleSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar esto en cualquier momento desde Opciones.'**
  String get onboardingStyleSubtitle;

  /// No description provided for @onboardingStyleModernTitle.
  ///
  /// In es, this message translates to:
  /// **'Moderna (Recomendada)'**
  String get onboardingStyleModernTitle;

  /// No description provided for @onboardingStyleModernDesc.
  ///
  /// In es, this message translates to:
  /// **'Diseño visual con tarjetas flotantes, degradados suaves y barra tipo cápsula.'**
  String get onboardingStyleModernDesc;

  /// No description provided for @onboardingStyleClassicTitle.
  ///
  /// In es, this message translates to:
  /// **'Clásica'**
  String get onboardingStyleClassicTitle;

  /// No description provided for @onboardingStyleClassicDesc.
  ///
  /// In es, this message translates to:
  /// **'Diseño limpio, directo y tradicional enfocado en la máxima simplicidad.'**
  String get onboardingStyleClassicDesc;

  /// No description provided for @onboardingStyleAccessibleTitle.
  ///
  /// In es, this message translates to:
  /// **'Accesible / Simplificada'**
  String get onboardingStyleAccessibleTitle;

  /// No description provided for @onboardingStyleAccessibleDesc.
  ///
  /// In es, this message translates to:
  /// **'Botones grandes, tipografía de alta visibilidad y alto contraste (ideal para adultos mayores).'**
  String get onboardingStyleAccessibleDesc;

  /// No description provided for @onboardingReminderTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo prefieres recibir avisos?'**
  String get onboardingReminderTitle;

  /// No description provided for @onboardingReminderSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige la intensidad del aviso para tus dosis de medicamento.'**
  String get onboardingReminderSubtitle;

  /// No description provided for @onboardingReminderAlarmTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Alarma (Recomendado)'**
  String get onboardingReminderAlarmTitle;

  /// No description provided for @onboardingReminderAlarmDesc.
  ///
  /// In es, this message translates to:
  /// **'Suena continuamente en bucle como un despertador y enciende la pantalla hasta interactuar.'**
  String get onboardingReminderAlarmDesc;

  /// No description provided for @onboardingReminderActiveTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Activo'**
  String get onboardingReminderActiveTitle;

  /// No description provided for @onboardingReminderActiveDesc.
  ///
  /// In es, this message translates to:
  /// **'Notificación interactiva con botones rápidos para Tomar, Omitir o Aplazar.'**
  String get onboardingReminderActiveDesc;

  /// No description provided for @onboardingReminderInfoTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Informativo'**
  String get onboardingReminderInfoTitle;

  /// No description provided for @onboardingReminderInfoDesc.
  ///
  /// In es, this message translates to:
  /// **'Aviso discreto que registra automáticamente la toma.'**
  String get onboardingReminderInfoDesc;

  /// No description provided for @onboardingSummaryTitle.
  ///
  /// In es, this message translates to:
  /// **'Todo listo'**
  String onboardingSummaryTitle(String name);

  /// No description provided for @onboardingSummarySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu configuración antes de empezar.'**
  String get onboardingSummarySubtitle;

  /// No description provided for @onboardingSummaryValPersonal.
  ///
  /// In es, this message translates to:
  /// **'Uso Personal'**
  String get onboardingSummaryValPersonal;

  /// No description provided for @onboardingSummaryValCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador'**
  String get onboardingSummaryValCaregiver;

  /// No description provided for @onboardingSummaryValAnimals.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales'**
  String get onboardingSummaryValAnimals;

  /// No description provided for @onboardingSummaryValModern.
  ///
  /// In es, this message translates to:
  /// **'Moderna'**
  String get onboardingSummaryValModern;

  /// No description provided for @onboardingSummaryValClassic.
  ///
  /// In es, this message translates to:
  /// **'Clásica'**
  String get onboardingSummaryValClassic;

  /// No description provided for @onboardingSummaryValAccessible.
  ///
  /// In es, this message translates to:
  /// **'Accesible / Simplificada'**
  String get onboardingSummaryValAccessible;

  /// No description provided for @onboardingSummaryValAlarm.
  ///
  /// In es, this message translates to:
  /// **'Alarma Despertador'**
  String get onboardingSummaryValAlarm;

  /// No description provided for @onboardingSummaryValActive.
  ///
  /// In es, this message translates to:
  /// **'Modo Activo'**
  String get onboardingSummaryValActive;

  /// No description provided for @onboardingSummaryValInfo.
  ///
  /// In es, this message translates to:
  /// **'Informativo'**
  String get onboardingSummaryValInfo;

  /// No description provided for @onboardingDefaultFriend.
  ///
  /// In es, this message translates to:
  /// **'Amigo'**
  String get onboardingDefaultFriend;

  /// No description provided for @onboardingBtnContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get onboardingBtnContinue;

  /// No description provided for @onboardingBtnStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar a usar MedDue'**
  String get onboardingBtnStart;

  /// No description provided for @onboardingSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar la configuración: {error}'**
  String onboardingSaveError(String error);

  /// No description provided for @drawerProActive.
  ///
  /// In es, this message translates to:
  /// **'MedDue Pro Activo'**
  String get drawerProActive;

  /// No description provided for @drawerGetPro.
  ///
  /// In es, this message translates to:
  /// **'Obtener MedDue Pro'**
  String get drawerGetPro;

  /// No description provided for @drawerAnnualPlanActive.
  ///
  /// In es, this message translates to:
  /// **'Plan Anual Activo'**
  String get drawerAnnualPlanActive;

  /// No description provided for @drawerMonthlyPlanActive.
  ///
  /// In es, this message translates to:
  /// **'Plan Mensual Activo'**
  String get drawerMonthlyPlanActive;

  /// No description provided for @drawerProSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos y reportes ilimitados'**
  String get drawerProSubtitle;

  /// No description provided for @subCloseTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get subCloseTooltip;

  /// No description provided for @subBadgePro.
  ///
  /// In es, this message translates to:
  /// **'MEDDUE PRO'**
  String get subBadgePro;

  /// No description provided for @subTitleMemberPro.
  ///
  /// In es, this message translates to:
  /// **'¡Ya eres Miembro Pro!'**
  String get subTitleMemberPro;

  /// No description provided for @subTitleNoLimits.
  ///
  /// In es, this message translates to:
  /// **'Cuida tu salud y la de tu familia sin límites'**
  String get subTitleNoLimits;

  /// No description provided for @subSubtitleActiveAnnual.
  ///
  /// In es, this message translates to:
  /// **'Tu suscripción está activa (Plan Anual).\nDisfrutas de todos los beneficios Pro.'**
  String get subSubtitleActiveAnnual;

  /// No description provided for @subSubtitleActiveMonthly.
  ///
  /// In es, this message translates to:
  /// **'Tu suscripción está activa (Plan Mensual).\nDisfrutas de todos los beneficios Pro.'**
  String get subSubtitleActiveMonthly;

  /// No description provided for @subSubtitleSourceFeature.
  ///
  /// In es, this message translates to:
  /// **'Para usar {feature}, pásate a MedDue Pro por un precio muy accesible.'**
  String subSubtitleSourceFeature(String feature);

  /// No description provided for @subSubtitleDefault.
  ///
  /// In es, this message translates to:
  /// **'Desbloquea herramientas avanzadas pensadas para tu tranquilidad y la de tu familia.'**
  String get subSubtitleDefault;

  /// No description provided for @subCardMedicationsTitle1.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos y'**
  String get subCardMedicationsTitle1;

  /// No description provided for @subCardMedicationsTitle2.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos ilimitados'**
  String get subCardMedicationsTitle2;

  /// No description provided for @subCardMedicationsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Supera el límite de 3 tratamientos del plan gratuito.'**
  String get subCardMedicationsSubtitle;

  /// No description provided for @subCardMedicationsDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos y Tratamientos Ilimitados'**
  String get subCardMedicationsDialogTitle;

  /// No description provided for @subCardMedicationsDialogDesc.
  ///
  /// In es, this message translates to:
  /// **'En el plan gratuito puedes gestionar hasta 3 tratamientos simultáneos. Con MedDue Pro puedes añadir todos los tratamientos, recetas y recordatorios que necesites sin límite, además de escanear recetas con Visión IA.'**
  String get subCardMedicationsDialogDesc;

  /// No description provided for @subCardCaregiverTitle1.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador &'**
  String get subCardCaregiverTitle1;

  /// No description provided for @subCardCaregiverTitle2.
  ///
  /// In es, this message translates to:
  /// **'Mascotas ilimitado'**
  String get subCardCaregiverTitle2;

  /// No description provided for @subCardCaregiverSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Registra pacientes, familiares o animales sin restricción.'**
  String get subCardCaregiverSubtitle;

  /// No description provided for @subCardCaregiverDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador y Mascotas Ilimitado'**
  String get subCardCaregiverDialogTitle;

  /// No description provided for @subCardCaregiverDialogDesc.
  ///
  /// In es, this message translates to:
  /// **'Crea y gestiona múltiples perfiles independientes para familiares, pacientes o mascotas veterinarias, con dosis y calendarios totalmente separados.'**
  String get subCardCaregiverDialogDesc;

  /// No description provided for @subCardPdfReportsTitle.
  ///
  /// In es, this message translates to:
  /// **'Reportes Médicos en PDF'**
  String get subCardPdfReportsTitle;

  /// No description provided for @subCardPdfReportsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Exporta tu adherencia y dosis para llevar a tu médico.'**
  String get subCardPdfReportsSubtitle;

  /// No description provided for @subCardPdfReportsDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Reportes Médicos en PDF'**
  String get subCardPdfReportsDialogTitle;

  /// No description provided for @subCardPdfReportsDialogDesc.
  ///
  /// In es, this message translates to:
  /// **'Genera documentos clínicos completos con tu porcentaje de adherencia, dosis tomadas y observaciones en PDF para compartir directamente con tu especialista.'**
  String get subCardPdfReportsDialogDesc;

  /// No description provided for @subCardVoiceAiTitle1.
  ///
  /// In es, this message translates to:
  /// **'Asistente Midi con Voz'**
  String get subCardVoiceAiTitle1;

  /// No description provided for @subCardVoiceAiTitle2.
  ///
  /// In es, this message translates to:
  /// **'(IA Pro)'**
  String get subCardVoiceAiTitle2;

  /// No description provided for @subCardVoiceAiSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Habla por mensajes de voz y escucha las respuestas de Midi.'**
  String get subCardVoiceAiSubtitle;

  /// No description provided for @subCardVoiceAiDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Asistente Midi con Voz (IA Pro)'**
  String get subCardVoiceAiDialogTitle;

  /// No description provided for @subCardVoiceAiDialogDesc.
  ///
  /// In es, this message translates to:
  /// **'Resuelve dudas sobre tus medicamentos enviando mensajes de voz y escucha las respuestas de Midi, tu asistente con Inteligencia Artificial.'**
  String get subCardVoiceAiDialogDesc;

  /// No description provided for @subCardHomeWidgetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Widgets en Pantalla de Inicio'**
  String get subCardHomeWidgetsTitle;

  /// No description provided for @subCardHomeWidgetsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Marca tus dosis directamente desde la pantalla de inicio.'**
  String get subCardHomeWidgetsSubtitle;

  /// No description provided for @subCardHomeWidgetsDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Widgets en Pantalla de Inicio'**
  String get subCardHomeWidgetsDialogTitle;

  /// No description provided for @subCardHomeWidgetsDialogDesc.
  ///
  /// In es, this message translates to:
  /// **'Consulta tus próximas dosis del día y registra medicamentos tomados directamente desde los widgets interactivos de tu pantalla de inicio.'**
  String get subCardHomeWidgetsDialogDesc;

  /// No description provided for @subActiveBannerTitle.
  ///
  /// In es, this message translates to:
  /// **'Suscripción Activa'**
  String get subActiveBannerTitle;

  /// No description provided for @subActiveBannerValidUntil.
  ///
  /// In es, this message translates to:
  /// **'Válida hasta: {date}'**
  String subActiveBannerValidUntil(String date);

  /// No description provided for @subActiveBannerPermanent.
  ///
  /// In es, this message translates to:
  /// **'Suscripción Activa y Permanente'**
  String get subActiveBannerPermanent;

  /// No description provided for @subPlanAnnualTitle.
  ///
  /// In es, this message translates to:
  /// **'Plan Anual'**
  String get subPlanAnnualTitle;

  /// No description provided for @subPlanAnnualBadge.
  ///
  /// In es, this message translates to:
  /// **'AHORRA 44%'**
  String get subPlanAnnualBadge;

  /// No description provided for @subPlanAnnualPrice.
  ///
  /// In es, this message translates to:
  /// **'\$ 39.90'**
  String get subPlanAnnualPrice;

  /// No description provided for @subPlanAnnualPeriod.
  ///
  /// In es, this message translates to:
  /// **'/ año'**
  String get subPlanAnnualPeriod;

  /// No description provided for @subPlanAnnualSubtext.
  ///
  /// In es, this message translates to:
  /// **'Equivale a \$ 3.32/mes'**
  String get subPlanAnnualSubtext;

  /// No description provided for @subPlanMonthlyTitle.
  ///
  /// In es, this message translates to:
  /// **'Plan Mensual'**
  String get subPlanMonthlyTitle;

  /// No description provided for @subPlanMonthlyPrice.
  ///
  /// In es, this message translates to:
  /// **'\$ 5.90'**
  String get subPlanMonthlyPrice;

  /// No description provided for @subPlanMonthlyPeriod.
  ///
  /// In es, this message translates to:
  /// **'/ mes'**
  String get subPlanMonthlyPeriod;

  /// No description provided for @subPlanMonthlySubtext.
  ///
  /// In es, this message translates to:
  /// **'Cancela cuando quieras'**
  String get subPlanMonthlySubtext;

  /// No description provided for @subBtnAnnualCta.
  ///
  /// In es, this message translates to:
  /// **'Suscribirse por \$ 39.90 / año'**
  String get subBtnAnnualCta;

  /// No description provided for @subBtnMonthlyCta.
  ///
  /// In es, this message translates to:
  /// **'Suscribirse por \$ 5.90 / mes'**
  String get subBtnMonthlyCta;

  /// No description provided for @subPriceDisclaimer.
  ///
  /// In es, this message translates to:
  /// **'Cancela en cualquier momento sin penalización.'**
  String get subPriceDisclaimer;

  /// No description provided for @subDialogGotIt.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get subDialogGotIt;

  /// No description provided for @subSnackLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Por favor, inicia sesión para suscribirte.'**
  String get subSnackLoginRequired;

  /// No description provided for @subSnackWelcomePro.
  ///
  /// In es, this message translates to:
  /// **'🎉 ¡Bienvenido a MedDue Pro! Todas las funciones están desbloqueadas.'**
  String get subSnackWelcomePro;

  /// No description provided for @subSnackError.
  ///
  /// In es, this message translates to:
  /// **'Error al procesar la suscripción: {error}'**
  String subSnackError(String error);

  /// No description provided for @subModalCancelTitle.
  ///
  /// In es, this message translates to:
  /// **'Volver al Plan Gratuito'**
  String get subModalCancelTitle;

  /// No description provided for @subModalCancelContent.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas volver al plan gratuito? Se desactivarán las funciones ilimitadas, escaneo IA, reportes PDF, voz IA y modos avanzados.'**
  String get subModalCancelContent;

  /// No description provided for @subModalKeepPro.
  ///
  /// In es, this message translates to:
  /// **'Mantener Pro'**
  String get subModalKeepPro;

  /// No description provided for @subModalConfirmCancel.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get subModalConfirmCancel;

  /// No description provided for @subSnackCanceledSuccess.
  ///
  /// In es, this message translates to:
  /// **'Has vuelto al Plan Gratuito.'**
  String get subSnackCanceledSuccess;

  /// No description provided for @subSnackCancelError.
  ///
  /// In es, this message translates to:
  /// **'Error al cancelar: {error}'**
  String subSnackCancelError(String error);

  /// No description provided for @onboardingSummaryUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get onboardingSummaryUser;

  /// No description provided for @onboardingSummaryPurpose.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get onboardingSummaryPurpose;

  /// No description provided for @onboardingSummaryStyle.
  ///
  /// In es, this message translates to:
  /// **'Estilo Visual'**
  String get onboardingSummaryStyle;

  /// No description provided for @onboardingSummaryReminders.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios'**
  String get onboardingSummaryReminders;

  /// No description provided for @optionsSectionGeneral.
  ///
  /// In es, this message translates to:
  /// **'General y Personalización'**
  String get optionsSectionGeneral;

  /// No description provided for @optionsSectionAlerts.
  ///
  /// In es, this message translates to:
  /// **'Alertas y Privacidad'**
  String get optionsSectionAlerts;

  /// No description provided for @optionsSectionModes.
  ///
  /// In es, this message translates to:
  /// **'Modos Especializados'**
  String get optionsSectionModes;

  /// No description provided for @optionsSectionGuided.
  ///
  /// In es, this message translates to:
  /// **'Configuración Guiada'**
  String get optionsSectionGuided;

  /// No description provided for @optionsMidiTitle.
  ///
  /// In es, this message translates to:
  /// **'Asistente IA (Midi)'**
  String get optionsMidiTitle;

  /// No description provided for @optionsMidiSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Voz neuronal, lectura automática, velocidad y estilo de respuesta.'**
  String get optionsMidiSubtitle;

  /// No description provided for @optionsCaregiverClinicalTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Clínico / Hospitalario'**
  String get optionsCaregiverClinicalTitle;

  /// No description provided for @optionsCaregiverClinicalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas, pisos, camas y pacientes del equipo.'**
  String get optionsCaregiverClinicalSubtitle;

  /// No description provided for @optionsCaregiverFamilyTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador Familiar'**
  String get optionsCaregiverFamilyTitle;

  /// No description provided for @optionsCaregiverFamilySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas y seguimiento de familiares o cuidadores.'**
  String get optionsCaregiverFamilySubtitle;

  /// No description provided for @optionsAnimalClinicTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Veterinaria'**
  String get optionsAnimalClinicTitle;

  /// No description provided for @optionsAnimalClinicSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Boxes, microchip y alertas del equipo veterinario.'**
  String get optionsAnimalClinicSubtitle;

  /// No description provided for @optionsAnimalHomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Mascotas en casa'**
  String get optionsAnimalHomeTitle;

  /// No description provided for @optionsAnimalHomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos y alertas para tus mascotas.'**
  String get optionsAnimalHomeSubtitle;

  /// No description provided for @optionsPlanWorkspaceTitle.
  ///
  /// In es, this message translates to:
  /// **'Plan y Espacio de Trabajo'**
  String get optionsPlanWorkspaceTitle;

  /// No description provided for @optionsPlanWorkspaceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'{planName} · Cambiar plan o gestionar equipo'**
  String optionsPlanWorkspaceSubtitle(String planName);

  /// No description provided for @languageSectionInterface.
  ///
  /// In es, this message translates to:
  /// **'Idioma de la interfaz'**
  String get languageSectionInterface;

  /// No description provided for @accessibilityTitle.
  ///
  /// In es, this message translates to:
  /// **'Accesibilidad'**
  String get accessibilityTitle;

  /// No description provided for @accessibilitySeniorEnable.
  ///
  /// In es, this message translates to:
  /// **'Activar todas las ayudas (Modo Adulto Mayor)'**
  String get accessibilitySeniorEnable;

  /// No description provided for @accessibilitySeniorRestore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar vista estándar'**
  String get accessibilitySeniorRestore;

  /// No description provided for @accessibilitySeniorEnabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Adulto Mayor completo activado.'**
  String get accessibilitySeniorEnabledSnack;

  /// No description provided for @accessibilitySeniorRestoredSnack.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de accesibilidad restaurados al modo estándar.'**
  String get accessibilitySeniorRestoredSnack;

  /// No description provided for @accessibilitySectionReadability.
  ///
  /// In es, this message translates to:
  /// **'Legibilidad y Contraste'**
  String get accessibilitySectionReadability;

  /// No description provided for @accessibilityLargeTextTitle.
  ///
  /// In es, this message translates to:
  /// **'Texto Grande'**
  String get accessibilityLargeTextTitle;

  /// No description provided for @accessibilityLargeTextDesc.
  ///
  /// In es, this message translates to:
  /// **'Aumenta el tamaño global de las letras para facilitar la lectura sin forzar la vista.'**
  String get accessibilityLargeTextDesc;

  /// No description provided for @accessibilityHighContrastTitle.
  ///
  /// In es, this message translates to:
  /// **'Alto Contraste'**
  String get accessibilityHighContrastTitle;

  /// No description provided for @accessibilityHighContrastDesc.
  ///
  /// In es, this message translates to:
  /// **'Refuerza el contraste de colores, textos y bordes para máxima claridad visual.'**
  String get accessibilityHighContrastDesc;

  /// No description provided for @accessibilityCardBorderTitle.
  ///
  /// In es, this message translates to:
  /// **'Borde en tarjetas'**
  String get accessibilityCardBorderTitle;

  /// No description provided for @accessibilityCardBorderDesc.
  ///
  /// In es, this message translates to:
  /// **'Dibuja un contorno definido alrededor de todas las tarjetas y bloques de información.'**
  String get accessibilityCardBorderDesc;

  /// No description provided for @accessibilitySectionInteraction.
  ///
  /// In es, this message translates to:
  /// **'Interacción y Simplicidad'**
  String get accessibilitySectionInteraction;

  /// No description provided for @accessibilityLargeButtonsTitle.
  ///
  /// In es, this message translates to:
  /// **'Botones Grandes'**
  String get accessibilityLargeButtonsTitle;

  /// No description provided for @accessibilityLargeButtonsDesc.
  ///
  /// In es, this message translates to:
  /// **'Expande la altura de los botones principales (mín. 56 px) para tocarlos con mayor precisión.'**
  String get accessibilityLargeButtonsDesc;

  /// No description provided for @accessibilitySimplifiedTitle.
  ///
  /// In es, this message translates to:
  /// **'Interfaz Simplificada'**
  String get accessibilitySimplifiedTitle;

  /// No description provided for @accessibilitySimplifiedDesc.
  ///
  /// In es, this message translates to:
  /// **'Oculta detalles secundarios y deja únicamente lo esencial: tus medicamentos y tus tomas.'**
  String get accessibilitySimplifiedDesc;

  /// No description provided for @appearanceTitle.
  ///
  /// In es, this message translates to:
  /// **'Diseño y Apariencia'**
  String get appearanceTitle;

  /// No description provided for @appearanceSectionLayout.
  ///
  /// In es, this message translates to:
  /// **'Distribución y Efectos'**
  String get appearanceSectionLayout;

  /// No description provided for @appearanceScrollFadeTitle.
  ///
  /// In es, this message translates to:
  /// **'Difuminado suave al hacer scroll'**
  String get appearanceScrollFadeTitle;

  /// No description provided for @appearanceScrollFadeDescModern.
  ///
  /// In es, this message translates to:
  /// **'Atenúa suavemente los extremos superior e inferior de las listas para evitar cortes abruptos.'**
  String get appearanceScrollFadeDescModern;

  /// No description provided for @appearanceScrollFadeDescClassic.
  ///
  /// In es, this message translates to:
  /// **'Atenúa los extremos al desplazarse (este efecto es visible cuando usas el estilo de navegación Moderna).'**
  String get appearanceScrollFadeDescClassic;

  /// No description provided for @appearanceScrollFadeEnabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Difuminado de scroll activado.'**
  String get appearanceScrollFadeEnabledSnack;

  /// No description provided for @appearanceScrollFadeDisabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Difuminado de scroll desactivado.'**
  String get appearanceScrollFadeDisabledSnack;

  /// No description provided for @appearanceThemeSaved.
  ///
  /// In es, this message translates to:
  /// **'Tema guardado.'**
  String get appearanceThemeSaved;

  /// No description provided for @privacyTitle.
  ///
  /// In es, this message translates to:
  /// **'Datos y Privacidad'**
  String get privacyTitle;

  /// No description provided for @privacySectionScreen.
  ///
  /// In es, this message translates to:
  /// **'Privacidad en Pantalla'**
  String get privacySectionScreen;

  /// No description provided for @privacySecureScreenTitle.
  ///
  /// In es, this message translates to:
  /// **'Protección contra capturas'**
  String get privacySecureScreenTitle;

  /// No description provided for @privacySecureScreenDesc.
  ///
  /// In es, this message translates to:
  /// **'Bloquea capturas de pantalla y oculta la vista previa de MedDue al cambiar entre aplicaciones.'**
  String get privacySecureScreenDesc;

  /// No description provided for @privacySecureScreenEnabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Protección de pantalla activada (Anti-captura).'**
  String get privacySecureScreenEnabledSnack;

  /// No description provided for @privacySecureScreenDisabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Protección de pantalla desactivada.'**
  String get privacySecureScreenDisabledSnack;

  /// No description provided for @privacySecureScreenFailedSnack.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar la protección de pantalla en este dispositivo.'**
  String get privacySecureScreenFailedSnack;

  /// No description provided for @privacyHideMedTitle.
  ///
  /// In es, this message translates to:
  /// **'Ocultar fármaco en pantalla bloqueada'**
  String get privacyHideMedTitle;

  /// No description provided for @privacyHideMedDesc.
  ///
  /// In es, this message translates to:
  /// **'Oculta el nombre específico del medicamento en las notificaciones mientras el teléfono está bloqueado.'**
  String get privacyHideMedDesc;

  /// No description provided for @privacyHideMedEnabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Nombre de medicamentos oculto en pantalla de bloqueo.'**
  String get privacyHideMedEnabledSnack;

  /// No description provided for @privacyHideMedDisabledSnack.
  ///
  /// In es, this message translates to:
  /// **'Nombre de medicamentos visible en pantalla de bloqueo.'**
  String get privacyHideMedDisabledSnack;

  /// No description provided for @privacySectionLegal.
  ///
  /// In es, this message translates to:
  /// **'Documentación Legal y Transparencia'**
  String get privacySectionLegal;

  /// No description provided for @privacyLegalTitle.
  ///
  /// In es, this message translates to:
  /// **'Términos y Política de Privacidad'**
  String get privacyLegalTitle;

  /// No description provided for @privacyLegalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Documentos vigentes (v{version}). Conforme a Google Play Health Apps y RGPD.'**
  String privacyLegalSubtitle(String version);

  /// No description provided for @privacySectionData.
  ///
  /// In es, this message translates to:
  /// **'Gestión y Eliminación de Datos'**
  String get privacySectionData;

  /// No description provided for @privacyClearHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar historial médico'**
  String get privacyClearHistoryTitle;

  /// No description provided for @privacyClearHistorySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Borra permanentemente todos tus tratamientos registrados y cancela sus alarmas.'**
  String get privacyClearHistorySubtitle;

  /// No description provided for @privacyClearChatsTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar historial de chats con IA'**
  String get privacyClearChatsTitle;

  /// No description provided for @privacyClearChatsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Borra todas las conversaciones guardadas con el asistente Midi.'**
  String get privacyClearChatsSubtitle;

  /// No description provided for @privacyDeleteAccountTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar mi cuenta y datos personales'**
  String get privacyDeleteAccountTitle;

  /// No description provided for @privacyDeleteAccountSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elimina de forma irreversible tu cuenta, perfiles gestionados y toda tu información.'**
  String get privacyDeleteAccountSubtitle;

  /// No description provided for @privacyHiddenMedTitle.
  ///
  /// In es, this message translates to:
  /// **'Medicamento programado'**
  String get privacyHiddenMedTitle;

  /// No description provided for @privacyHiddenMedBody.
  ///
  /// In es, this message translates to:
  /// **'Es hora de tu dosis programada. Desbloquea para ver los detalles.'**
  String get privacyHiddenMedBody;

  /// No description provided for @notificationsTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones y Alarmas'**
  String get notificationsTitle;

  /// No description provided for @notificationsDefaultPhoneAlarm.
  ///
  /// In es, this message translates to:
  /// **'Alarma del teléfono (Predeterminada)'**
  String get notificationsDefaultPhoneAlarm;

  /// No description provided for @notificationsSectionMode.
  ///
  /// In es, this message translates to:
  /// **'Modo de Recordatorio'**
  String get notificationsSectionMode;

  /// No description provided for @notificationsModeAuto.
  ///
  /// In es, this message translates to:
  /// **'Informativo'**
  String get notificationsModeAuto;

  /// No description provided for @notificationsModeActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get notificationsModeActive;

  /// No description provided for @notificationsModeAlarm.
  ///
  /// In es, this message translates to:
  /// **'Alarma'**
  String get notificationsModeAlarm;

  /// No description provided for @notificationsModeUpdatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo de recordatorio actualizado.'**
  String get notificationsModeUpdatedSnack;

  /// No description provided for @notificationsSnoozeTitle.
  ///
  /// In es, this message translates to:
  /// **'Duración de aplazamiento'**
  String get notificationsSnoozeTitle;

  /// No description provided for @notificationsSnoozeSavedSnack.
  ///
  /// In es, this message translates to:
  /// **'Tiempo de aplazamiento guardado ({minutes} min).'**
  String notificationsSnoozeSavedSnack(String minutes);

  /// No description provided for @notificationsSectionSound.
  ///
  /// In es, this message translates to:
  /// **'Sonido de Alarma'**
  String get notificationsSectionSound;

  /// No description provided for @notificationsSectionReliability.
  ///
  /// In es, this message translates to:
  /// **'Fiabilidad en Segundo Plano'**
  String get notificationsSectionReliability;

  /// No description provided for @notificationsTestAlarm.
  ///
  /// In es, this message translates to:
  /// **'Probar Alarma'**
  String get notificationsTestAlarm;

  /// No description provided for @midiOptionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Asistente IA (Midi)'**
  String get midiOptionsTitle;

  /// No description provided for @midiResponseStyleHeader.
  ///
  /// In es, this message translates to:
  /// **'Estilo de respuesta'**
  String get midiResponseStyleHeader;

  /// No description provided for @midiResponseStyleDesc.
  ///
  /// In es, this message translates to:
  /// **'Elige qué tan extensas quieres las respuestas de Midi.'**
  String get midiResponseStyleDesc;

  /// No description provided for @midiStyleConcise.
  ///
  /// In es, this message translates to:
  /// **'Conciso'**
  String get midiStyleConcise;

  /// No description provided for @midiStyleBalanced.
  ///
  /// In es, this message translates to:
  /// **'Equilibrado'**
  String get midiStyleBalanced;

  /// No description provided for @midiStyleDetailed.
  ///
  /// In es, this message translates to:
  /// **'Detallado'**
  String get midiStyleDetailed;

  /// No description provided for @midiVoiceSectionHeader.
  ///
  /// In es, this message translates to:
  /// **'Voz neuronal y lectura'**
  String get midiVoiceSectionHeader;

  /// No description provided for @midiAutoReadLabel.
  ///
  /// In es, this message translates to:
  /// **'Lectura automática'**
  String get midiAutoReadLabel;

  /// No description provided for @midiAutoReadVoiceOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo voz'**
  String get midiAutoReadVoiceOnly;

  /// No description provided for @midiAutoReadAlways.
  ///
  /// In es, this message translates to:
  /// **'Siempre'**
  String get midiAutoReadAlways;

  /// No description provided for @midiAutoReadOff.
  ///
  /// In es, this message translates to:
  /// **'Off'**
  String get midiAutoReadOff;

  /// No description provided for @midiSpeedLabel.
  ///
  /// In es, this message translates to:
  /// **'Velocidad de habla'**
  String get midiSpeedLabel;

  /// No description provided for @midiSpeedCalm.
  ///
  /// In es, this message translates to:
  /// **'Calmado'**
  String get midiSpeedCalm;

  /// No description provided for @midiSpeedNatural.
  ///
  /// In es, this message translates to:
  /// **'Natural'**
  String get midiSpeedNatural;

  /// No description provided for @midiSpeedAgile.
  ///
  /// In es, this message translates to:
  /// **'Ágil'**
  String get midiSpeedAgile;

  /// No description provided for @midiPreferredVoiceHeader.
  ///
  /// In es, this message translates to:
  /// **'Voz neuronal preferida'**
  String get midiPreferredVoiceHeader;

  /// No description provided for @midiVoiceAutoTitle.
  ///
  /// In es, this message translates to:
  /// **'Automática (Recomendada)'**
  String get midiVoiceAutoTitle;

  /// No description provided for @midiVoiceAutoSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Prioriza la mejor voz neuronal disponible'**
  String get midiVoiceAutoSubtitle;

  /// No description provided for @midiVoiceAutoBadge.
  ///
  /// In es, this message translates to:
  /// **'Auto'**
  String get midiVoiceAutoBadge;

  /// No description provided for @midiVoiceEmpty.
  ///
  /// In es, this message translates to:
  /// **'No se detectaron voces adicionales en este dispositivo. Midi usará la voz predeterminada del sistema.'**
  String get midiVoiceEmpty;

  /// No description provided for @midiVoiceNeuralBadge.
  ///
  /// In es, this message translates to:
  /// **'Neuronal HD'**
  String get midiVoiceNeuralBadge;

  /// No description provided for @midiVoiceLocalBadge.
  ///
  /// In es, this message translates to:
  /// **'Local'**
  String get midiVoiceLocalBadge;

  /// No description provided for @caregiverModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador'**
  String get caregiverModeTitle;

  /// No description provided for @caregiverModeToggleTitle.
  ///
  /// In es, this message translates to:
  /// **'Activar Modo Cuidador'**
  String get caregiverModeToggleTitle;

  /// No description provided for @caregiverModeToggleDesc.
  ///
  /// In es, this message translates to:
  /// **'Habilita la gestión multi-perfil y recordatorios consolidados para familiares o pacientes.'**
  String get caregiverModeToggleDesc;

  /// No description provided for @caregiverModeActivatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador activado.'**
  String get caregiverModeActivatedSnack;

  /// No description provided for @caregiverModeActivatedReplacedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador activado (Modo Animales desactivado).'**
  String get caregiverModeActivatedReplacedSnack;

  /// No description provided for @caregiverModeDeactivatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador desactivado.'**
  String get caregiverModeDeactivatedSnack;

  /// No description provided for @animalModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales (Veterinaria)'**
  String get animalModeTitle;

  /// No description provided for @animalModeToggleTitle.
  ///
  /// In es, this message translates to:
  /// **'Activar Modo Animales (Veterinaria)'**
  String get animalModeToggleTitle;

  /// No description provided for @animalModeToggleDesc.
  ///
  /// In es, this message translates to:
  /// **'Adapta la interfaz, recordatorios y fichas para mascotas del hogar o pacientes veterinarios.'**
  String get animalModeToggleDesc;

  /// No description provided for @animalModeActivatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales activado.'**
  String get animalModeActivatedSnack;

  /// No description provided for @animalModeActivatedReplacedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales activado (Modo Cuidador desactivado).'**
  String get animalModeActivatedReplacedSnack;

  /// No description provided for @animalModeDeactivatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales desactivado.'**
  String get animalModeDeactivatedSnack;

  /// No description provided for @emptyHiddenPersonalAnimals.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil personal está oculto. Agrega una mascota para comenzar.'**
  String get emptyHiddenPersonalAnimals;

  /// No description provided for @emptyHiddenPersonalCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil personal está oculto. Agrega un paciente o familiar para comenzar.'**
  String get emptyHiddenPersonalCaregiver;

  /// No description provided for @alarmNotificationTitle.
  ///
  /// In es, this message translates to:
  /// **'Hora de tomar: {med}'**
  String alarmNotificationTitle(String med);

  /// No description provided for @alarmNotificationTitlePatient.
  ///
  /// In es, this message translates to:
  /// **'Suministrar {med} a {patient}'**
  String alarmNotificationTitlePatient(String med, String patient);

  /// No description provided for @alarmNotificationBodySelf.
  ///
  /// In es, this message translates to:
  /// **'Por favor, confirma si tomaste tu dosis.'**
  String get alarmNotificationBodySelf;

  /// No description provided for @alarmNotificationBodyDose.
  ///
  /// In es, this message translates to:
  /// **'Es momento de darle {dose} {unit}.'**
  String alarmNotificationBodyDose(String dose, String unit);

  /// No description provided for @alarmNotificationBodyAuto.
  ///
  /// In es, this message translates to:
  /// **'Dosis registrada automáticamente. Próxima dosis en {hours} horas.'**
  String alarmNotificationBodyAuto(String hours);

  /// No description provided for @alarmLocationRoom.
  ///
  /// In es, this message translates to:
  /// **'Se encuentra en la Hab. {room}'**
  String alarmLocationRoom(String room);

  /// No description provided for @alarmLocationBox.
  ///
  /// In es, this message translates to:
  /// **'Se encuentra en Box/Jaula {box}'**
  String alarmLocationBox(String box);

  /// No description provided for @alarmLocationRoomShort.
  ///
  /// In es, this message translates to:
  /// **'Hab. {room}'**
  String alarmLocationRoomShort(String room);

  /// No description provided for @alarmLocationBoxShort.
  ///
  /// In es, this message translates to:
  /// **'Box {box}'**
  String alarmLocationBoxShort(String box);

  /// No description provided for @alarmLocationCategory.
  ///
  /// In es, this message translates to:
  /// **'Ubicación: {category}'**
  String alarmLocationCategory(String category);

  /// No description provided for @alarmRingingBadge.
  ///
  /// In es, this message translates to:
  /// **'MEDDUE • HORA DE MEDICAMENTO'**
  String get alarmRingingBadge;

  /// No description provided for @alarmRingingTestBadge.
  ///
  /// In es, this message translates to:
  /// **'PRUEBA DE MODO ALARMA'**
  String get alarmRingingTestBadge;

  /// No description provided for @alarmDoseBadge.
  ///
  /// In es, this message translates to:
  /// **'Dosis: {dose} {unit}'**
  String alarmDoseBadge(String dose, String unit);

  /// No description provided for @alarmActionTake.
  ///
  /// In es, this message translates to:
  /// **'Tomar Dosis'**
  String get alarmActionTake;

  /// No description provided for @alarmActionSnooze.
  ///
  /// In es, this message translates to:
  /// **'Aplazar ({minutes} min)'**
  String alarmActionSnooze(String minutes);

  /// No description provided for @alarmActionSkip.
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get alarmActionSkip;

  /// No description provided for @alarmRevealMedName.
  ///
  /// In es, this message translates to:
  /// **'Mostrar nombre'**
  String get alarmRevealMedName;

  /// No description provided for @alarmHideMedName.
  ///
  /// In es, this message translates to:
  /// **'Ocultar nombre'**
  String get alarmHideMedName;

  /// No description provided for @commonDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get commonDone;

  /// No description provided for @commonNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get commonNext;

  /// No description provided for @widgetAllCaughtUp.
  ///
  /// In es, this message translates to:
  /// **'Todo al día'**
  String get widgetAllCaughtUp;

  /// No description provided for @widgetLoginToSeeDoses.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver tus dosis'**
  String get widgetLoginToSeeDoses;

  /// No description provided for @widgetNoPendingToday.
  ///
  /// In es, this message translates to:
  /// **'Sin dosis pendientes hoy'**
  String get widgetNoPendingToday;

  /// No description provided for @widgetTodaySummary.
  ///
  /// In es, this message translates to:
  /// **'Hoy: {taken}/{total} tomadas'**
  String widgetTodaySummary(String taken, String total);

  /// No description provided for @widgetTodayShort.
  ///
  /// In es, this message translates to:
  /// **'{taken}/{total} hoy'**
  String widgetTodayShort(String taken, String total);

  /// No description provided for @widgetScheduledMedication.
  ///
  /// In es, this message translates to:
  /// **'Medicamento programado'**
  String get widgetScheduledMedication;

  /// No description provided for @widgetDoseTakenTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Dosis marcada como tomada!'**
  String get widgetDoseTakenTitle;

  /// No description provided for @widgetDoseTakenBody.
  ///
  /// In es, this message translates to:
  /// **'Se ha registrado la toma desde el Widget de MedDue.'**
  String get widgetDoseTakenBody;

  /// No description provided for @widgetDoseSnoozedTitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis aplazada'**
  String get widgetDoseSnoozedTitle;

  /// No description provided for @widgetDoseSnoozedBody.
  ///
  /// In es, this message translates to:
  /// **'Se ha aplazado la dosis por {minutes} minutos.'**
  String widgetDoseSnoozedBody(String minutes);

  /// No description provided for @widgetDoseSkippedTitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis omitida'**
  String get widgetDoseSkippedTitle;

  /// No description provided for @widgetDoseSkippedBody.
  ///
  /// In es, this message translates to:
  /// **'Has omitido esta dosis.'**
  String get widgetDoseSkippedBody;

  /// No description provided for @notificationsCardManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de tomas'**
  String get notificationsCardManagementTitle;

  /// No description provided for @notificationsCardManagementSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona entre aviso discreto, notificación interactiva o despertador.'**
  String get notificationsCardManagementSubtitle;

  /// No description provided for @notificationsModeAutoSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Toma automática'**
  String get notificationsModeAutoSubtitle;

  /// No description provided for @notificationsModeActiveSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Con botones'**
  String get notificationsModeActiveSubtitle;

  /// No description provided for @notificationsModeAlarmSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Pantalla completa'**
  String get notificationsModeAlarmSubtitle;

  /// No description provided for @notificationsModeAlarmDesc.
  ///
  /// In es, this message translates to:
  /// **'Modo Alarma (Recomendado): Suena en bucle continuo y enciende la pantalla completa como un despertador hasta que confirmes o aplaces la toma.'**
  String get notificationsModeAlarmDesc;

  /// No description provided for @notificationsModeActiveDesc.
  ///
  /// In es, this message translates to:
  /// **'Modo Activo: Muestra una notificación interactiva con sonido y botones rápidos para marcar la toma como Tomada, Omitida o Aplazada.'**
  String get notificationsModeActiveDesc;

  /// No description provided for @notificationsModeAutoDesc.
  ///
  /// In es, this message translates to:
  /// **'Modo Informativo: Envía un aviso discreto a la hora programada y registra la toma automáticamente en tu agenda.'**
  String get notificationsModeAutoDesc;

  /// No description provided for @notificationsSectionSoundSnoozeTest.
  ///
  /// In es, this message translates to:
  /// **'Sonido, Aplazamiento y Prueba'**
  String get notificationsSectionSoundSnoozeTest;

  /// No description provided for @notificationsLiveSimTitle.
  ///
  /// In es, this message translates to:
  /// **'Simulación en Vivo'**
  String get notificationsLiveSimTitle;

  /// No description provided for @notificationsLiveSimSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Comprueba cómo se verá y sonará la pantalla completa del Modo Alarma en tu teléfono.'**
  String get notificationsLiveSimSubtitle;

  /// No description provided for @notificationsTestAlarmButton.
  ///
  /// In es, this message translates to:
  /// **'Probar Modo Alarma Ahora'**
  String get notificationsTestAlarmButton;

  /// No description provided for @notificationsSectionReliabilityPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Fiabilidad del Sistema y Privacidad'**
  String get notificationsSectionReliabilityPrivacy;

  /// No description provided for @notificationsReliabilityCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Fiabilidad de Alarmas y Batería'**
  String get notificationsReliabilityCardTitle;

  /// No description provided for @notificationsReliabilityCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Verifica que Android autorice a MedDue a sonar puntualmente en segundo plano.'**
  String get notificationsReliabilityCardSubtitle;

  /// No description provided for @notificationsStatusOptimal.
  ///
  /// In es, this message translates to:
  /// **'Óptimo'**
  String get notificationsStatusOptimal;

  /// No description provided for @notificationsStatusReview.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get notificationsStatusReview;

  /// No description provided for @notificationsPermissionsOk.
  ///
  /// In es, this message translates to:
  /// **'Batería, notificaciones y alarmas exactas están correctamente autorizadas.'**
  String get notificationsPermissionsOk;

  /// No description provided for @notificationsPermissionsMissing.
  ///
  /// In es, this message translates to:
  /// **'Faltan permisos clave o el ahorro de batería está activo, lo que podría retrasar o silenciar alarmas.'**
  String get notificationsPermissionsMissing;

  /// No description provided for @notificationsOpenOptimizationGuide.
  ///
  /// In es, this message translates to:
  /// **'Abrir Guía de Optimización del Dispositivo'**
  String get notificationsOpenOptimizationGuide;

  /// No description provided for @notificationsHideMedTitle.
  ///
  /// In es, this message translates to:
  /// **'Ocultar fármaco en pantalla bloqueada'**
  String get notificationsHideMedTitle;

  /// No description provided for @notificationsHideMedSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Oculta el nombre específico del medicamento en las notificaciones mientras el teléfono está bloqueado.'**
  String get notificationsHideMedSubtitle;

  /// No description provided for @notificationsHideMedOnSnack.
  ///
  /// In es, this message translates to:
  /// **'Nombre de medicamentos oculto en pantalla de bloqueo.'**
  String get notificationsHideMedOnSnack;

  /// No description provided for @notificationsHideMedOffSnack.
  ///
  /// In es, this message translates to:
  /// **'Nombre de medicamentos visible en pantalla de bloqueo.'**
  String get notificationsHideMedOffSnack;

  /// No description provided for @notificationsSnoozeCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiempo de aplazamiento'**
  String get notificationsSnoozeCardTitle;

  /// No description provided for @notificationsSnoozeCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Minutos que esperará la alarma al pulsar \"Posponer\".'**
  String get notificationsSnoozeCardSubtitle;

  /// No description provided for @notificationsSnoozeCustomOption.
  ///
  /// In es, this message translates to:
  /// **'Personalizado...'**
  String get notificationsSnoozeCustomOption;

  /// No description provided for @notificationsSnoozeCustomTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiempo personalizado'**
  String get notificationsSnoozeCustomTitle;

  /// No description provided for @notificationsSnoozeCustomPrompt.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el tiempo de aplazamiento en minutos (1 a 120):'**
  String get notificationsSnoozeCustomPrompt;

  /// No description provided for @notificationsSnoozeCustomHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. 8'**
  String get notificationsSnoozeCustomHint;

  /// No description provided for @notificationsSnoozeInvalidSnack.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un número válido entre 1 y 120 minutos.'**
  String get notificationsSnoozeInvalidSnack;

  /// No description provided for @notificationsAlarmSoundTitle.
  ///
  /// In es, this message translates to:
  /// **'Tono y Sonido de Alarma'**
  String get notificationsAlarmSoundTitle;

  /// No description provided for @notificationsAlarmSoundSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura el sonido del Modo Alarma con tonos de tu teléfono o personalizados de MedDue.'**
  String get notificationsAlarmSoundSubtitle;

  /// No description provided for @notificationsAlarmToneCustomBadge.
  ///
  /// In es, this message translates to:
  /// **'Personalizado MedDue'**
  String get notificationsAlarmToneCustomBadge;

  /// No description provided for @notificationsAlarmTonePhoneBadge.
  ///
  /// In es, this message translates to:
  /// **'Tono del Teléfono'**
  String get notificationsAlarmTonePhoneBadge;

  /// No description provided for @notificationsStopPreviewTooltip.
  ///
  /// In es, this message translates to:
  /// **'Detener vista previa'**
  String get notificationsStopPreviewTooltip;

  /// No description provided for @notificationsPlayPreviewTooltip.
  ///
  /// In es, this message translates to:
  /// **'Escuchar tono'**
  String get notificationsPlayPreviewTooltip;

  /// No description provided for @notificationsChangeToneButton.
  ///
  /// In es, this message translates to:
  /// **'Cambiar Tono de Alarma'**
  String get notificationsChangeToneButton;

  /// No description provided for @notificationsToneSelectedSnack.
  ///
  /// In es, this message translates to:
  /// **'Tono de alarma seleccionado: {title}'**
  String notificationsToneSelectedSnack(String title);

  /// No description provided for @notificationsModeReactivateError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron reactivar las alarmas. Intenta de nuevo.'**
  String get notificationsModeReactivateError;

  /// No description provided for @calendarLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver el calendario.'**
  String get calendarLoginRequired;

  /// No description provided for @calendarLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los datos.'**
  String get calendarLoadError;

  /// No description provided for @legalPageTitle.
  ///
  /// In es, this message translates to:
  /// **'Marco Legal y Privacidad'**
  String get legalPageTitle;

  /// No description provided for @legalTabTerms.
  ///
  /// In es, this message translates to:
  /// **'Términos de Uso'**
  String get legalTabTerms;

  /// No description provided for @legalTabPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get legalTabPrivacy;

  /// No description provided for @legalVersionBanner.
  ///
  /// In es, this message translates to:
  /// **'Versión {version} • Actualizado: {updated}'**
  String legalVersionBanner(String version, String updated);

  /// No description provided for @legalAcceptButton.
  ///
  /// In es, this message translates to:
  /// **'Entendido y Acepto los Términos'**
  String get legalAcceptButton;

  /// No description provided for @tutorialHubTitle.
  ///
  /// In es, this message translates to:
  /// **'Tutoriales y Guías'**
  String get tutorialHubTitle;

  /// No description provided for @tutorialGuidePrevious.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get tutorialGuidePrevious;

  /// No description provided for @tutorialGuideGotIt.
  ///
  /// In es, this message translates to:
  /// **'¡Entendido!'**
  String get tutorialGuideGotIt;

  /// No description provided for @pdfReportTitle.
  ///
  /// In es, this message translates to:
  /// **'Reporte de Adherencia'**
  String get pdfReportTitle;

  /// No description provided for @pdfReportPeriod.
  ///
  /// In es, this message translates to:
  /// **'Periodo del Reporte: {interval}'**
  String pdfReportPeriod(String interval);

  /// No description provided for @pdfAdherenceRate.
  ///
  /// In es, this message translates to:
  /// **'Tasa de Adherencia'**
  String get pdfAdherenceRate;

  /// No description provided for @pdfDosesTaken.
  ///
  /// In es, this message translates to:
  /// **'Dosis Tomadas: {count}'**
  String pdfDosesTaken(String count);

  /// No description provided for @pdfDosesSkipped.
  ///
  /// In es, this message translates to:
  /// **'Dosis Omitidas: {count}'**
  String pdfDosesSkipped(String count);

  /// No description provided for @pdfDosesNotified.
  ///
  /// In es, this message translates to:
  /// **'Dosis Notificadas: {count}'**
  String pdfDosesNotified(String count);

  /// No description provided for @pdfDosesSnoozed.
  ///
  /// In es, this message translates to:
  /// **'Dosis Aplazadas: {count}'**
  String pdfDosesSnoozed(String count);

  /// No description provided for @pdfBreakdownTitle.
  ///
  /// In es, this message translates to:
  /// **'Desglose por Tratamiento'**
  String get pdfBreakdownTitle;

  /// No description provided for @pdfColMedication.
  ///
  /// In es, this message translates to:
  /// **'Medicamento'**
  String get pdfColMedication;

  /// No description provided for @pdfColCompliance.
  ///
  /// In es, this message translates to:
  /// **'Cumplimiento'**
  String get pdfColCompliance;

  /// No description provided for @pdfColTaken.
  ///
  /// In es, this message translates to:
  /// **'Tomadas'**
  String get pdfColTaken;

  /// No description provided for @pdfColScheduled.
  ///
  /// In es, this message translates to:
  /// **'Programadas'**
  String get pdfColScheduled;

  /// No description provided for @pdfIntervalWeek.
  ///
  /// In es, this message translates to:
  /// **'SEMANA'**
  String get pdfIntervalWeek;

  /// No description provided for @pdfIntervalMonth.
  ///
  /// In es, this message translates to:
  /// **'MES'**
  String get pdfIntervalMonth;

  /// No description provided for @pdfIntervalYear.
  ///
  /// In es, this message translates to:
  /// **'AÑO'**
  String get pdfIntervalYear;

  /// No description provided for @pdfIntervalAll.
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL COMPLETO'**
  String get pdfIntervalAll;

  /// No description provided for @alarmToneSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Tono de Alarma'**
  String get alarmToneSheetTitle;

  /// No description provided for @alarmToneSheetSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige cómo sonará tu teléfono en el Modo Alarma'**
  String get alarmToneSheetSubtitle;

  /// No description provided for @alarmToneTabCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizados ({count})'**
  String alarmToneTabCustom(String count);

  /// No description provided for @alarmToneTabPhone.
  ///
  /// In es, this message translates to:
  /// **'Del Teléfono'**
  String get alarmToneTabPhone;

  /// No description provided for @alarmToneDoneButton.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get alarmToneDoneButton;

  /// No description provided for @alarmToneBadgeSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get alarmToneBadgeSystem;

  /// No description provided for @alarmToneBadgeDevice.
  ///
  /// In es, this message translates to:
  /// **'Dispositivo'**
  String get alarmToneBadgeDevice;

  /// No description provided for @alarmToneDefaultSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tono oficial de la alarma de tu reloj del sistema'**
  String get alarmToneDefaultSubtitle;

  /// No description provided for @alarmToneRingtoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Tono de llamada del teléfono'**
  String get alarmToneRingtoneTitle;

  /// No description provided for @alarmToneRingtoneSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tono asignado a las llamadas entrantes'**
  String get alarmToneRingtoneSubtitle;

  /// No description provided for @alarmToneSystemPickerTitle.
  ///
  /// In es, this message translates to:
  /// **'Elegir en selector del teléfono...'**
  String get alarmToneSystemPickerTitle;

  /// No description provided for @alarmToneSystemPickerSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Explora todos los tonos y sonidos almacenados en tu dispositivo'**
  String get alarmToneSystemPickerSubtitle;

  /// No description provided for @alarmToneDetectedHeader.
  ///
  /// In es, this message translates to:
  /// **'TONOS DETECTADOS EN TU DISPOSITIVO'**
  String get alarmToneDetectedHeader;

  /// No description provided for @alarmToneInstalledSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tono instalado en el teléfono'**
  String get alarmToneInstalledSubtitle;

  /// No description provided for @alarmToneStopTooltip.
  ///
  /// In es, this message translates to:
  /// **'Detener'**
  String get alarmToneStopTooltip;

  /// No description provided for @alarmTonePlayTooltip.
  ///
  /// In es, this message translates to:
  /// **'Probar'**
  String get alarmTonePlayTooltip;

  /// No description provided for @subSegmentPersonal.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get subSegmentPersonal;

  /// No description provided for @subSegmentEnterprise.
  ///
  /// In es, this message translates to:
  /// **'Empresas'**
  String get subSegmentEnterprise;

  /// No description provided for @subBillingAnnual.
  ///
  /// In es, this message translates to:
  /// **'Anual'**
  String get subBillingAnnual;

  /// No description provided for @subBillingMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get subBillingMonthly;

  /// No description provided for @subPeriodYear.
  ///
  /// In es, this message translates to:
  /// **'año'**
  String get subPeriodYear;

  /// No description provided for @subPeriodMonth.
  ///
  /// In es, this message translates to:
  /// **'mes'**
  String get subPeriodMonth;

  /// No description provided for @subContinueButton.
  ///
  /// In es, this message translates to:
  /// **'Continuar · {price} / {period}'**
  String subContinueButton(String price, String period);

  /// No description provided for @qrJoinWithCodeTitle.
  ///
  /// In es, this message translates to:
  /// **'Únete con un código QR'**
  String get qrJoinWithCodeTitle;

  /// No description provided for @qrScanCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Escanear código QR'**
  String get qrScanCodeButton;

  /// No description provided for @qrCodeCopiedSnack.
  ///
  /// In es, this message translates to:
  /// **'Código {code} copiado al portapapeles'**
  String qrCodeCopiedSnack(String code);

  /// No description provided for @qrLinkCopiedSnack.
  ///
  /// In es, this message translates to:
  /// **'Enlace de invitación copiado al portapapeles'**
  String get qrLinkCopiedSnack;

  /// No description provided for @qrShareCopiedSnack.
  ///
  /// In es, this message translates to:
  /// **'Enlace de invitación copiado para compartir'**
  String get qrShareCopiedSnack;

  /// No description provided for @onbNameTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo te gustaría que te llamemos?'**
  String get onbNameTitle;

  /// No description provided for @onbNameSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Personalizaremos tus recordatorios, reportes y los saludos de tu asistente.'**
  String get onbNameSubtitle;

  /// No description provided for @onbNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre o apodo'**
  String get onbNameLabel;

  /// No description provided for @onbNameGoogleHint.
  ///
  /// In es, this message translates to:
  /// **'Si iniciaste con Google, precargamos tu nombre automáticamente.'**
  String get onbNameGoogleHint;

  /// No description provided for @onbProfileGreeting.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String onbProfileGreeting(String name);

  /// No description provided for @onbProfileEmpty.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil en MedDue'**
  String get onbProfileEmpty;

  /// No description provided for @onbContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get onbContinue;

  /// No description provided for @onbSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get onbSaveChanges;

  /// No description provided for @onbStartUsing.
  ///
  /// In es, this message translates to:
  /// **'Comenzar a usar MedDue'**
  String get onbStartUsing;

  /// No description provided for @chatQuickWhenEndsTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo termina?'**
  String get chatQuickWhenEndsTitle;

  /// No description provided for @chatQuickWhenEndsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Fechas y días restantes'**
  String get chatQuickWhenEndsSubtitle;

  /// No description provided for @chatPromptMyMeds.
  ///
  /// In es, this message translates to:
  /// **'Háblame de mis medicamentos activos'**
  String get chatPromptMyMeds;

  /// No description provided for @chatPromptWhenEnds.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo va a terminar mi tratamiento y cuántos días me faltan?'**
  String get chatPromptWhenEnds;

  /// No description provided for @chatPromptReminders.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son mis próximos recordatorios para hoy?'**
  String get chatPromptReminders;

  /// No description provided for @chatPromptProgress.
  ///
  /// In es, this message translates to:
  /// **'Muéstrame mi reporte de progreso y estadísticas de adherencia'**
  String get chatPromptProgress;

  /// No description provided for @tutorialFreePlanBadge.
  ///
  /// In es, this message translates to:
  /// **'Plan Gratuito'**
  String get tutorialFreePlanBadge;

  /// No description provided for @tutorialGuidesCompleted.
  ///
  /// In es, this message translates to:
  /// **'{completed} de {total} guías completadas'**
  String tutorialGuidesCompleted(String completed, String total);

  /// No description provided for @tutorialHeroTitle.
  ///
  /// In es, this message translates to:
  /// **'Aprende a sacar el máximo provecho de MedDue'**
  String get tutorialHeroTitle;

  /// No description provided for @tutorialStartTourButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar recorrido en pantalla'**
  String get tutorialStartTourButton;

  /// No description provided for @tutorialGuidesByFeature.
  ///
  /// In es, this message translates to:
  /// **'Guías por funcionalidad'**
  String get tutorialGuidesByFeature;

  /// No description provided for @tutorialBadgeCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get tutorialBadgeCompleted;

  /// No description provided for @tutorialBadgeActiveInPlan.
  ///
  /// In es, this message translates to:
  /// **'Activo en tu plan'**
  String get tutorialBadgeActiveInPlan;

  /// No description provided for @tutorialStepsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} pasos'**
  String tutorialStepsCount(String count);

  /// No description provided for @subActiveBadge.
  ///
  /// In es, this message translates to:
  /// **'ACTIVA'**
  String get subActiveBadge;

  /// No description provided for @subValidUntil.
  ///
  /// In es, this message translates to:
  /// **'Válida hasta el {date}'**
  String subValidUntil(String date);

  /// No description provided for @subActiveSubscription.
  ///
  /// In es, this message translates to:
  /// **'Suscripción activa'**
  String get subActiveSubscription;

  /// No description provided for @subSharedAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso compartido'**
  String get subSharedAccess;

  /// No description provided for @subPlanAnnual.
  ///
  /// In es, this message translates to:
  /// **'Plan anual'**
  String get subPlanAnnual;

  /// No description provided for @subPlanMonthly.
  ///
  /// In es, this message translates to:
  /// **'Plan mensual'**
  String get subPlanMonthly;

  /// No description provided for @subCatalogHeroPersonalTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu salud, sin límites'**
  String get subCatalogHeroPersonalTitle;

  /// No description provided for @subCatalogHeroEnterpriseTitle.
  ///
  /// In es, this message translates to:
  /// **'Para equipos de salud'**
  String get subCatalogHeroEnterpriseTitle;

  /// No description provided for @subCatalogHeroPersonalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Planes personales y familiares con todo incluido.'**
  String get subCatalogHeroPersonalSubtitle;

  /// No description provided for @subCatalogHeroEnterpriseSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Veterinarias, clínicas y hospitales con acceso por QR.'**
  String get subCatalogHeroEnterpriseSubtitle;

  /// No description provided for @subUnlockFeatureSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Desbloquea {feature}.'**
  String subUnlockFeatureSubtitle(String feature);

  /// No description provided for @subChooseYourPlan.
  ///
  /// In es, this message translates to:
  /// **'Elige tu plan'**
  String get subChooseYourPlan;

  /// No description provided for @subSingleUser.
  ///
  /// In es, this message translates to:
  /// **'1 usuario'**
  String get subSingleUser;

  /// No description provided for @subUpToUsers.
  ///
  /// In es, this message translates to:
  /// **'Hasta {count} usuarios'**
  String subUpToUsers(String count);

  /// No description provided for @subPopularBadge.
  ///
  /// In es, this message translates to:
  /// **'Popular'**
  String get subPopularBadge;

  /// No description provided for @subPerMonthShort.
  ///
  /// In es, this message translates to:
  /// **'/ mes'**
  String get subPerMonthShort;

  /// No description provided for @subPerMonthEq.
  ///
  /// In es, this message translates to:
  /// **'{price}/mes'**
  String subPerMonthEq(String price);

  /// No description provided for @subWhatsIncluded.
  ///
  /// In es, this message translates to:
  /// **'Qué incluye {planName}'**
  String subWhatsIncluded(String planName);

  /// No description provided for @subPricingDisclaimer.
  ///
  /// In es, this message translates to:
  /// **'Precios en COP · Cancela cuando quieras'**
  String get subPricingDisclaimer;

  /// No description provided for @subChangeOrUpgradeButton.
  ///
  /// In es, this message translates to:
  /// **'Cambiar o mejorar de plan'**
  String get subChangeOrUpgradeButton;

  /// No description provided for @subBackToFreeButton.
  ///
  /// In es, this message translates to:
  /// **'Volver al plan gratuito'**
  String get subBackToFreeButton;

  /// No description provided for @subMultiUserAccessTitle.
  ///
  /// In es, this message translates to:
  /// **'Acceso Multiusuario (QR y Correo)'**
  String get subMultiUserAccessTitle;

  /// No description provided for @subSeatsUsed.
  ///
  /// In es, this message translates to:
  /// **'{used} de {total} cupos utilizados'**
  String subSeatsUsed(String used, String total);

  /// No description provided for @subGroupMemberLabel.
  ///
  /// In es, this message translates to:
  /// **'Miembro del grupo'**
  String get subGroupMemberLabel;

  /// No description provided for @subSharedMemberInfo.
  ///
  /// In es, this message translates to:
  /// **'Tu acceso Pro es compartido por el titular de este plan. Puedes salir en cualquier momento y volver al plan gratuito.'**
  String get subSharedMemberInfo;

  /// No description provided for @subLeaveGroupButton.
  ///
  /// In es, this message translates to:
  /// **'Salir del grupo'**
  String get subLeaveGroupButton;

  /// No description provided for @subLeaveFamilyButton.
  ///
  /// In es, this message translates to:
  /// **'Salir de la familia'**
  String get subLeaveFamilyButton;

  /// No description provided for @subOrgHintVet.
  ///
  /// In es, this message translates to:
  /// **'Nombre de tu veterinaria (opcional)'**
  String get subOrgHintVet;

  /// No description provided for @subOrgHintClinic.
  ///
  /// In es, this message translates to:
  /// **'Nombre de tu clínica (opcional)'**
  String get subOrgHintClinic;

  /// No description provided for @subOrgHintHospital.
  ///
  /// In es, this message translates to:
  /// **'Nombre del hospital (opcional)'**
  String get subOrgHintHospital;

  /// No description provided for @subOrgHintFamily.
  ///
  /// In es, this message translates to:
  /// **'Nombre de tu familia (opcional)'**
  String get subOrgHintFamily;

  /// No description provided for @subLoginToSubscribe.
  ///
  /// In es, this message translates to:
  /// **'Por favor, inicia sesión para suscribirte.'**
  String get subLoginToSubscribe;

  /// No description provided for @subActivatedMultiUser.
  ///
  /// In es, this message translates to:
  /// **'¡{planName} activado! Tu espacio de trabajo ya está listo para compartir.'**
  String subActivatedMultiUser(String planName);

  /// No description provided for @subActivatedSingle.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido a {planName}! Tu espacio de trabajo está listo.'**
  String subActivatedSingle(String planName);

  /// No description provided for @subCancelDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Volver al Plan Gratuito'**
  String get subCancelDialogTitle;

  /// No description provided for @subCancelDialogBody.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas volver al plan gratuito? Las funciones ilimitadas, reportes PDF, voz de IA y el acceso compartido se desactivarán.'**
  String get subCancelDialogBody;

  /// No description provided for @subKeepProButton.
  ///
  /// In es, this message translates to:
  /// **'Mantener Pro'**
  String get subKeepProButton;

  /// No description provided for @subReturnedToFreeSnack.
  ///
  /// In es, this message translates to:
  /// **'Has vuelto al Plan Gratuito.'**
  String get subReturnedToFreeSnack;

  /// No description provided for @subLeaveDialogGroupTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Salir del grupo?'**
  String get subLeaveDialogGroupTitle;

  /// No description provided for @subLeaveDialogFamilyTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Salir de la familia?'**
  String get subLeaveDialogFamilyTitle;

  /// No description provided for @subLeaveDialogBody.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta volverá al plan gratuito. Podrás unirte nuevamente en cualquier momento usando un nuevo código o enlace de invitación.'**
  String get subLeaveDialogBody;

  /// No description provided for @subLeaveAction.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get subLeaveAction;

  /// No description provided for @subLeftGroupSnack.
  ///
  /// In es, this message translates to:
  /// **'Has salido del grupo. Tu cuenta volvió al Plan Gratuito.'**
  String get subLeftGroupSnack;

  /// No description provided for @subLeftFamilySnack.
  ///
  /// In es, this message translates to:
  /// **'Has salido de la familia. Tu cuenta volvió al Plan Gratuito.'**
  String get subLeftFamilySnack;

  /// No description provided for @planFeatPersonal1.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos y medicamentos ilimitados'**
  String get planFeatPersonal1;

  /// No description provided for @planFeatPersonal2.
  ///
  /// In es, this message translates to:
  /// **'Asistente Midi con voz e IA Pro'**
  String get planFeatPersonal2;

  /// No description provided for @planFeatPersonal3.
  ///
  /// In es, this message translates to:
  /// **'Reportes clínicos de adherencia en PDF'**
  String get planFeatPersonal3;

  /// No description provided for @planFeatPersonal4.
  ///
  /// In es, this message translates to:
  /// **'Modo Mascota en casa (uso individual)'**
  String get planFeatPersonal4;

  /// No description provided for @planFeatPersonal5.
  ///
  /// In es, this message translates to:
  /// **'Widgets interactivos en pantalla de inicio'**
  String get planFeatPersonal5;

  /// No description provided for @planFeatFamily1.
  ///
  /// In es, this message translates to:
  /// **'Hasta 5 usuarios vinculados por QR, enlace o correo'**
  String get planFeatFamily1;

  /// No description provided for @planFeatFamily2.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador Familiar y Mascotas en casa con alertas si olvidan una dosis'**
  String get planFeatFamily2;

  /// No description provided for @planFeatFamily3.
  ///
  /// In es, this message translates to:
  /// **'Calendarios, dosis y alertas sincronizadas'**
  String get planFeatFamily3;

  /// No description provided for @planFeatFamily4.
  ///
  /// In es, this message translates to:
  /// **'Reportes médicos en PDF e IA Midi con voz'**
  String get planFeatFamily4;

  /// No description provided for @planFeatVet1.
  ///
  /// In es, this message translates to:
  /// **'Hasta 10 veterinarios/auxiliares vía QR o correo'**
  String get planFeatVet1;

  /// No description provided for @planFeatVet2.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales avanzado multi-especie ilimitado'**
  String get planFeatVet2;

  /// No description provided for @planFeatVet3.
  ///
  /// In es, this message translates to:
  /// **'Protocolos y alertas farmacológicas con IA'**
  String get planFeatVet3;

  /// No description provided for @planFeatVet4.
  ///
  /// In es, this message translates to:
  /// **'Exportación PDF de seguimiento para tutores'**
  String get planFeatVet4;

  /// No description provided for @planFeatClinic1.
  ///
  /// In es, this message translates to:
  /// **'Hasta 15 profesionales conectados con QR o correo'**
  String get planFeatClinic1;

  /// No description provided for @planFeatClinic2.
  ///
  /// In es, this message translates to:
  /// **'Gestión multi-paciente con perfiles y alertas'**
  String get planFeatClinic2;

  /// No description provided for @planFeatClinic3.
  ///
  /// In es, this message translates to:
  /// **'Asistente clínico Midi IA Pro con voz'**
  String get planFeatClinic3;

  /// No description provided for @planFeatClinic4.
  ///
  /// In es, this message translates to:
  /// **'Reportes PDF estructurados de adherencia'**
  String get planFeatClinic4;

  /// No description provided for @planFeatHospital1.
  ///
  /// In es, this message translates to:
  /// **'Hasta 50 usuarios con código QR y gestión de roles'**
  String get planFeatHospital1;

  /// No description provided for @planFeatHospital2.
  ///
  /// In es, this message translates to:
  /// **'Panel de equipo centralizado y revocación rápida'**
  String get planFeatHospital2;

  /// No description provided for @planFeatHospital3.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos, pacientes y reportes PDF sin límite'**
  String get planFeatHospital3;

  /// No description provided for @planFeatHospital4.
  ///
  /// In es, this message translates to:
  /// **'Soporte prioritario y acompañamiento institucional'**
  String get planFeatHospital4;

  /// No description provided for @reportsOverallTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu adherencia general'**
  String get reportsOverallTitle;

  /// No description provided for @reportsSuggestionEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin tomas en este período'**
  String get reportsSuggestionEmptyTitle;

  /// No description provided for @reportsSuggestionEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas para el rango de fechas seleccionado.'**
  String get reportsSuggestionEmptyBody;

  /// No description provided for @reportsSuggestionExcellentTitle.
  ///
  /// In es, this message translates to:
  /// **'Excelente adherencia'**
  String get reportsSuggestionExcellentTitle;

  /// No description provided for @reportsSuggestionExcellentBody.
  ///
  /// In es, this message translates to:
  /// **'Mantienes una constancia óptima en tus tomas. ¡Sigue así!'**
  String get reportsSuggestionExcellentBody;

  /// No description provided for @reportsSuggestionGoodTitle.
  ///
  /// In es, this message translates to:
  /// **'Buen progreso'**
  String get reportsSuggestionGoodTitle;

  /// No description provided for @reportsSuggestionGoodBody.
  ///
  /// In es, this message translates to:
  /// **'Vas por buen camino. Asocia tus tomas a hábitos diarios para no olvidar ninguna.'**
  String get reportsSuggestionGoodBody;

  /// No description provided for @reportsSuggestionWatchTitle.
  ///
  /// In es, this message translates to:
  /// **'Atención con los horarios'**
  String get reportsSuggestionWatchTitle;

  /// No description provided for @reportsSuggestionWatchSnoozeBody.
  ///
  /// In es, this message translates to:
  /// **'Has aplazado varias dosis. Evalúa ajustar los horarios en tu receta.'**
  String get reportsSuggestionWatchSnoozeBody;

  /// No description provided for @reportsSuggestionWatchReminderBody.
  ///
  /// In es, this message translates to:
  /// **'Activa recordatorios 15 minutos antes de cada toma para tener tu medicamento listo.'**
  String get reportsSuggestionWatchReminderBody;

  /// No description provided for @reportsSuggestionMissedTitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis omitidas frecuentes'**
  String get reportsSuggestionMissedTitle;

  /// No description provided for @reportsSuggestionMissedBody.
  ///
  /// In es, this message translates to:
  /// **'Has omitido varias tomas. Sube el volumen de tus alarmas para no perder efectividad.'**
  String get reportsSuggestionMissedBody;

  /// No description provided for @reportsSuggestionLowTitle.
  ///
  /// In es, this message translates to:
  /// **'Baja adherencia'**
  String get reportsSuggestionLowTitle;

  /// No description provided for @reportsSuggestionLowBody.
  ///
  /// In es, this message translates to:
  /// **'La mayoría de las dosis no se han registrado. Consulta a tu médico si tienes dificultades con el tratamiento.'**
  String get reportsSuggestionLowBody;

  /// No description provided for @drawerSectionHomePet.
  ///
  /// In es, this message translates to:
  /// **'MASCOTA EN CASA'**
  String get drawerSectionHomePet;

  /// No description provided for @drawerMyPetTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi Mascota'**
  String get drawerMyPetTitle;

  /// No description provided for @drawerMyPetSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Activa o configura tu mascota en casa'**
  String get drawerMyPetSubtitle;

  /// No description provided for @drawerSectionMyFamily.
  ///
  /// In es, this message translates to:
  /// **'MI FAMILIA'**
  String get drawerSectionMyFamily;

  /// No description provided for @drawerSectionMyClinic.
  ///
  /// In es, this message translates to:
  /// **'MI CLÍNICA'**
  String get drawerSectionMyClinic;

  /// No description provided for @drawerSectionMyHospital.
  ///
  /// In es, this message translates to:
  /// **'MI HOSPITAL'**
  String get drawerSectionMyHospital;

  /// No description provided for @drawerFamilyAccessTitle.
  ///
  /// In es, this message translates to:
  /// **'Familia y Acceso (QR / Enlace)'**
  String get drawerFamilyAccessTitle;

  /// No description provided for @drawerFamilyAccessSubMember.
  ///
  /// In es, this message translates to:
  /// **'Ver grupo familiar y salir'**
  String get drawerFamilyAccessSubMember;

  /// No description provided for @drawerFamilyAccessSubOwner.
  ///
  /// In es, this message translates to:
  /// **'Invita familiares o edita alertas'**
  String get drawerFamilyAccessSubOwner;

  /// No description provided for @drawerManageFamilyTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Familiares'**
  String get drawerManageFamilyTitle;

  /// No description provided for @drawerManageFamilySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Pacientes, cuidadores y vínculos'**
  String get drawerManageFamilySubtitle;

  /// No description provided for @drawerHomePetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Mascotas en casa'**
  String get drawerHomePetsTitle;

  /// No description provided for @drawerHomePetsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cambiar a fichas de mascotas'**
  String get drawerHomePetsSubtitle;

  /// No description provided for @drawerFamilyAlertsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas de Familia'**
  String get drawerFamilyAlertsTitle;

  /// No description provided for @drawerFamilyAlertsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Seguimiento si olvidan una dosis'**
  String get drawerFamilyAlertsSubtitle;

  /// No description provided for @drawerMedicalTeamTitle.
  ///
  /// In es, this message translates to:
  /// **'Equipo Médico (QR / Enlace)'**
  String get drawerMedicalTeamTitle;

  /// No description provided for @drawerMedicalTeamSubMember.
  ///
  /// In es, this message translates to:
  /// **'Ver equipo compartido y salir'**
  String get drawerMedicalTeamSubMember;

  /// No description provided for @drawerMedicalTeamSubOwner.
  ///
  /// In es, this message translates to:
  /// **'Invita médicos o enfermeros/as'**
  String get drawerMedicalTeamSubOwner;

  /// No description provided for @drawerClinicalAlertsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas y Ajustes Clínicos'**
  String get drawerClinicalAlertsTitle;

  /// No description provided for @drawerClinicalAlertsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos de dosis pendientes y pisos'**
  String get drawerClinicalAlertsSubtitle;

  /// No description provided for @drawerVetPatientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Pacientes Veterinarios'**
  String get drawerVetPatientsTitle;

  /// No description provided for @drawerVetAlertsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas y Ajustes Veterinarios'**
  String get drawerVetAlertsTitle;

  /// No description provided for @drawerVetAlertsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos de dosis pendientes y boxes'**
  String get drawerVetAlertsSubtitle;

  /// No description provided for @drawerTutorialGuidedSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Recorrido guiado, modos y funciones Pro'**
  String get drawerTutorialGuidedSubtitle;

  /// No description provided for @animalGuideTooltip.
  ///
  /// In es, this message translates to:
  /// **'Guía de Modo Animales'**
  String get animalGuideTooltip;

  /// No description provided for @animalOverviewTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué incluye el Modo Animales?'**
  String get animalOverviewTitle;

  /// No description provided for @animalOverviewSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Pensado tanto para tutores de mascotas en casa como para clínicas veterinarias.'**
  String get animalOverviewSubtitle;

  /// No description provided for @animalBullet1Title.
  ///
  /// In es, this message translates to:
  /// **'Fichas adaptadas por especie, raza y peso'**
  String get animalBullet1Title;

  /// No description provided for @animalBullet1Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Registra perros, gatos, aves, exóticos y lleva el control exacto de sus dosis por peso.'**
  String get animalBullet1Subtitle;

  /// No description provided for @animalBullet2Title.
  ///
  /// In es, this message translates to:
  /// **'Tema visual verde veterinario'**
  String get animalBullet2Title;

  /// No description provided for @animalBullet2Subtitle.
  ///
  /// In es, this message translates to:
  /// **'La interfaz se transforma con iconografía y acentos verdes para distinguirla al instante.'**
  String get animalBullet2Subtitle;

  /// No description provided for @animalBullet3Title.
  ///
  /// In es, this message translates to:
  /// **'Modo Hogar o Clínica Veterinaria'**
  String get animalBullet3Title;

  /// No description provided for @animalBullet3Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige entre una vista simple para tu mascota o gestión multi-animal con jaulas y boxes.'**
  String get animalBullet3Subtitle;

  /// No description provided for @animalActivateButton.
  ///
  /// In es, this message translates to:
  /// **'Activar Modo Animales'**
  String get animalActivateButton;

  /// No description provided for @animalSectionType.
  ///
  /// In es, this message translates to:
  /// **'Modalidad de Cuidado Animal'**
  String get animalSectionType;

  /// No description provided for @animalTypeHomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Mascota Individual / Hogar'**
  String get animalTypeHomeTitle;

  /// No description provided for @animalTypeHomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Para tutores de mascotas en tratamiento doméstico (ficha simplificada con especie, raza y peso).'**
  String get animalTypeHomeSubtitle;

  /// No description provided for @animalTypeClinicTitle.
  ///
  /// In es, this message translates to:
  /// **'Clínica Veterinaria / Multi-Animales'**
  String get animalTypeClinicTitle;

  /// No description provided for @animalTypeClinicSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Para veterinarias, hospitalización o refugios con múltiples animales, jaulas/boxes y microchip.'**
  String get animalTypeClinicSubtitle;

  /// No description provided for @animalVetPlanBadge.
  ///
  /// In es, this message translates to:
  /// **'Plan Veterinarias'**
  String get animalVetPlanBadge;

  /// No description provided for @animalSectionAlerts.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones y Alertas Veterinarias'**
  String get animalSectionAlerts;

  /// No description provided for @animalAlertDosesTitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas de medicamentos de animales'**
  String get animalAlertDosesTitle;

  /// No description provided for @animalAlertDosesDesc.
  ///
  /// In es, this message translates to:
  /// **'Recibir alarmas y recordatorios programados para las tomas de tus mascotas o pacientes veterinarios.'**
  String get animalAlertDosesDesc;

  /// No description provided for @animalIncludeLocationTitle.
  ///
  /// In es, this message translates to:
  /// **'Incluir jaula, box o especie en la alerta'**
  String get animalIncludeLocationTitle;

  /// No description provided for @animalIncludeLocationDesc.
  ///
  /// In es, this message translates to:
  /// **'Muestra la ubicación (jaula, canil, box) o la especie del animal directamente en la notificación.'**
  String get animalIncludeLocationDesc;

  /// No description provided for @animalMissedDoseTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisarme si no se administró la dosis'**
  String get animalMissedDoseTitle;

  /// No description provided for @animalMissedDoseDesc.
  ///
  /// In es, this message translates to:
  /// **'Si nadie marca la toma de una mascota o paciente a tiempo, recibirás una alerta para confirmar o aplicarla.'**
  String get animalMissedDoseDesc;

  /// No description provided for @animalNotifyAfterLabel.
  ///
  /// In es, this message translates to:
  /// **'Avisarme después de:'**
  String get animalNotifyAfterLabel;

  /// No description provided for @animalSectionRecords.
  ///
  /// In es, this message translates to:
  /// **'Fichas de Mascotas y Pacientes'**
  String get animalSectionRecords;

  /// No description provided for @animalHidePersonalTitle.
  ///
  /// In es, this message translates to:
  /// **'Ocultar \"Mi Perfil\" (solo mascotas/pacientes)'**
  String get animalHidePersonalTitle;

  /// No description provided for @animalHidePersonalDesc.
  ///
  /// In es, this message translates to:
  /// **'Desactivado por defecto para mantener siempre tus recetas personales accesibles. Actívalo si prefieres usar la app exclusivamente en modo veterinario.'**
  String get animalHidePersonalDesc;

  /// No description provided for @animalYourPetRecordTitle.
  ///
  /// In es, this message translates to:
  /// **'Ficha de tu Mascota'**
  String get animalYourPetRecordTitle;

  /// No description provided for @animalManageRecordsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Mascotas y Pacientes'**
  String get animalManageRecordsTitle;

  /// No description provided for @animalPetsConfiguredCount.
  ///
  /// In es, this message translates to:
  /// **'{count} mascota(s) configurada(s) en tu cuenta.'**
  String animalPetsConfiguredCount(String count);

  /// No description provided for @animalCreatePetPrompt.
  ///
  /// In es, this message translates to:
  /// **'Crea la ficha de tu mascota para registrar sus medicamentos.'**
  String get animalCreatePetPrompt;

  /// No description provided for @animalVetCountOne.
  ///
  /// In es, this message translates to:
  /// **'1 animal registrado en tu directorio veterinario.'**
  String get animalVetCountOne;

  /// No description provided for @animalVetCountMany.
  ///
  /// In es, this message translates to:
  /// **'{count} animales registrados en tu directorio veterinario.'**
  String animalVetCountMany(String count);

  /// No description provided for @caregiverGuideTooltip.
  ///
  /// In es, this message translates to:
  /// **'Guía de Modo Cuidador'**
  String get caregiverGuideTooltip;

  /// No description provided for @caregiverOverviewTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué incluye el Modo Cuidador?'**
  String get caregiverOverviewTitle;

  /// No description provided for @caregiverOverviewSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Diseñado para familiares y profesionales de enfermería o geriatría.'**
  String get caregiverOverviewSubtitle;

  /// No description provided for @caregiverBullet1Title.
  ///
  /// In es, this message translates to:
  /// **'Selector rápido de paciente en Inicio'**
  String get caregiverBullet1Title;

  /// No description provided for @caregiverBullet1Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Cambia entre los tratamientos de cada familiar o paciente con un solo toque.'**
  String get caregiverBullet1Subtitle;

  /// No description provided for @caregiverBullet2Title.
  ///
  /// In es, this message translates to:
  /// **'Alarmas identificadas por paciente'**
  String get caregiverBullet2Title;

  /// No description provided for @caregiverBullet2Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Cada recordatorio indica claramente a quién corresponde la dosis y su habitación.'**
  String get caregiverBullet2Subtitle;

  /// No description provided for @caregiverBullet3Title.
  ///
  /// In es, this message translates to:
  /// **'Perfiles locales o vinculados por invitación'**
  String get caregiverBullet3Title;

  /// No description provided for @caregiverBullet3Subtitle.
  ///
  /// In es, this message translates to:
  /// **'Crea fichas en tu teléfono o sincroniza en tiempo real con la cuenta del paciente.'**
  String get caregiverBullet3Subtitle;

  /// No description provided for @caregiverActivateButton.
  ///
  /// In es, this message translates to:
  /// **'Activar Modo Cuidador'**
  String get caregiverActivateButton;

  /// No description provided for @caregiverSectionType.
  ///
  /// In es, this message translates to:
  /// **'Modalidad de Cuidado'**
  String get caregiverSectionType;

  /// No description provided for @caregiverTypeFamilyTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuidador Familiar'**
  String get caregiverTypeFamilyTitle;

  /// No description provided for @caregiverTypeFamilySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ideal para organizar las tomas de padres, hijos, abuelos u otros familiares en casa.'**
  String get caregiverTypeFamilySubtitle;

  /// No description provided for @caregiverTypeClinicalTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuidador Clínico / Hospitalario'**
  String get caregiverTypeClinicalTitle;

  /// No description provided for @caregiverTypeClinicalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Habilita campos clínicos adicionales como piso, número de habitación/cama y grupo sanguíneo.'**
  String get caregiverTypeClinicalSubtitle;

  /// No description provided for @caregiverClinicPlanBadge.
  ///
  /// In es, this message translates to:
  /// **'Clínicas / Hospitales'**
  String get caregiverClinicPlanBadge;

  /// No description provided for @caregiverSectionAlerts.
  ///
  /// In es, this message translates to:
  /// **'Alertas y Notificaciones de Pacientes'**
  String get caregiverSectionAlerts;

  /// No description provided for @caregiverAlertDosesTitle.
  ///
  /// In es, this message translates to:
  /// **'Recibir alertas de tomas de pacientes'**
  String get caregiverAlertDosesTitle;

  /// No description provided for @caregiverAlertDosesDesc.
  ///
  /// In es, this message translates to:
  /// **'Activa las alarmas y notificaciones programadas para los tratamientos de todos tus pacientes gestionados.'**
  String get caregiverAlertDosesDesc;

  /// No description provided for @caregiverIncludeLocationTitle.
  ///
  /// In es, this message translates to:
  /// **'Mostrar habitación y ubicación en avisos'**
  String get caregiverIncludeLocationTitle;

  /// No description provided for @caregiverIncludeLocationDesc.
  ///
  /// In es, this message translates to:
  /// **'Incluye el número de habitación, cama o piso del paciente directamente en el texto de la alerta.'**
  String get caregiverIncludeLocationDesc;

  /// No description provided for @caregiverMissedDoseTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisarme si no toma su dosis'**
  String get caregiverMissedDoseTitle;

  /// No description provided for @caregiverMissedDoseDesc.
  ///
  /// In es, this message translates to:
  /// **'Si tu familiar no marca su toma a tiempo, te enviaremos una notificación para que puedas marcarla o recordarle.'**
  String get caregiverMissedDoseDesc;

  /// No description provided for @caregiverSectionDirectory.
  ///
  /// In es, this message translates to:
  /// **'Directorio de Pacientes'**
  String get caregiverSectionDirectory;

  /// No description provided for @caregiverHidePersonalTitle.
  ///
  /// In es, this message translates to:
  /// **'Ocultar \"Mi Perfil\" (solo pacientes)'**
  String get caregiverHidePersonalTitle;

  /// No description provided for @caregiverHidePersonalDesc.
  ///
  /// In es, this message translates to:
  /// **'Desactivado por defecto para mantener siempre tus recetas personales accesibles. Actívalo si prefieres usar la app solo para pacientes.'**
  String get caregiverHidePersonalDesc;

  /// No description provided for @caregiverPatientsCountOne.
  ///
  /// In es, this message translates to:
  /// **'1 paciente registrado en tu directorio.'**
  String get caregiverPatientsCountOne;

  /// No description provided for @caregiverPatientsCountMany.
  ///
  /// In es, this message translates to:
  /// **'{count} pacientes registrados en tu directorio.'**
  String caregiverPatientsCountMany(String count);

  /// No description provided for @drawerSectionMyVet.
  ///
  /// In es, this message translates to:
  /// **'MI VETERINARIA'**
  String get drawerSectionMyVet;

  /// No description provided for @drawerVetTeamTitle.
  ///
  /// In es, this message translates to:
  /// **'Equipo Veterinario (QR / Enlace)'**
  String get drawerVetTeamTitle;

  /// No description provided for @drawerVetTeamSubMember.
  ///
  /// In es, this message translates to:
  /// **'Ver plan compartido y salir'**
  String get drawerVetTeamSubMember;

  /// No description provided for @drawerVetTeamSubOwner.
  ///
  /// In es, this message translates to:
  /// **'Invita veterinarios o auxiliares'**
  String get drawerVetTeamSubOwner;

  /// No description provided for @qrJoinWithCodeDesc.
  ///
  /// In es, this message translates to:
  /// **'Escanea el QR o ingresa el código de invitación para activar tu acceso dentro de un grupo familiar o una empresa (hospital, clínica o veterinaria).'**
  String get qrJoinWithCodeDesc;

  /// No description provided for @qrOrEnterManually.
  ///
  /// In es, this message translates to:
  /// **'o ingresa el código manualmente'**
  String get qrOrEnterManually;

  /// No description provided for @qrActivateAccessButton.
  ///
  /// In es, this message translates to:
  /// **'Activar acceso'**
  String get qrActivateAccessButton;

  /// No description provided for @qrCodeEmptySnack.
  ///
  /// In es, this message translates to:
  /// **'Escanea un QR o ingresa el código de invitación.'**
  String get qrCodeEmptySnack;

  /// No description provided for @qrLoginRequiredSnack.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para activar tu acceso compartido.'**
  String get qrLoginRequiredSnack;

  /// No description provided for @qrAccessActivatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Acceso activado en {name}'**
  String qrAccessActivatedSnack(String name);

  /// No description provided for @planShortPersonal.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get planShortPersonal;

  /// No description provided for @planShortFamily.
  ///
  /// In es, this message translates to:
  /// **'Familiar'**
  String get planShortFamily;

  /// No description provided for @planShortVet.
  ///
  /// In es, this message translates to:
  /// **'Veterinarias'**
  String get planShortVet;

  /// No description provided for @planShortClinic.
  ///
  /// In es, this message translates to:
  /// **'Clínicas'**
  String get planShortClinic;

  /// No description provided for @planShortHospital.
  ///
  /// In es, this message translates to:
  /// **'Hospitales'**
  String get planShortHospital;

  /// No description provided for @reportsChartErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al generar el gráfico del reporte.'**
  String get reportsChartErrorSnack;

  /// No description provided for @reportsIntervalThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta Semana'**
  String get reportsIntervalThisWeek;

  /// No description provided for @reportsIntervalThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Este Mes'**
  String get reportsIntervalThisMonth;

  /// No description provided for @reportsIntervalThisYear.
  ///
  /// In es, this message translates to:
  /// **'Este Año'**
  String get reportsIntervalThisYear;

  /// No description provided for @reportsIntervalHistory.
  ///
  /// In es, this message translates to:
  /// **'Histórico'**
  String get reportsIntervalHistory;

  /// No description provided for @reportsImprovementTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Sigue mejorando!'**
  String get reportsImprovementTitle;

  /// No description provided for @reportsImprovementBody.
  ///
  /// In es, this message translates to:
  /// **'Tu adherencia ha mejorado un {percent}% respecto al período anterior.'**
  String reportsImprovementBody(int percent);

  /// No description provided for @reportsOmissionNoneTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Gran constancia!'**
  String get reportsOmissionNoneTitle;

  /// No description provided for @reportsOmissionNoneSubtitle.
  ///
  /// In es, this message translates to:
  /// **'No presentas omisiones de dosis registradas.'**
  String get reportsOmissionNoneSubtitle;

  /// No description provided for @reportsOmissionNoneRec.
  ///
  /// In es, this message translates to:
  /// **'Sigue con esta excelente disciplina de toma.'**
  String get reportsOmissionNoneRec;

  /// No description provided for @reportsOmissionMorningTitle.
  ///
  /// In es, this message translates to:
  /// **'Sueles omitir más dosis en la mañana'**
  String get reportsOmissionMorningTitle;

  /// No description provided for @reportsOmissionMorningRange.
  ///
  /// In es, this message translates to:
  /// **'Entre 6:00 a. m. y 12:00 p. m.'**
  String get reportsOmissionMorningRange;

  /// No description provided for @reportsOmissionMorningRec.
  ///
  /// In es, this message translates to:
  /// **'Recomendación: Deja tu pastillero cerca del desayuno para no olvidarlo.'**
  String get reportsOmissionMorningRec;

  /// No description provided for @reportsOmissionAfternoonTitle.
  ///
  /// In es, this message translates to:
  /// **'Sueles omitir más dosis en la tarde'**
  String get reportsOmissionAfternoonTitle;

  /// No description provided for @reportsOmissionAfternoonRange.
  ///
  /// In es, this message translates to:
  /// **'Entre 12:00 p. m. y 6:00 p. m.'**
  String get reportsOmissionAfternoonRange;

  /// No description provided for @reportsOmissionAfternoonRec.
  ///
  /// In es, this message translates to:
  /// **'Recomendación: Activa recordatorios en ese horario para mejorar tu adherencia.'**
  String get reportsOmissionAfternoonRec;

  /// No description provided for @reportsOmissionNightTitle.
  ///
  /// In es, this message translates to:
  /// **'Sueles omitir más dosis en la noche'**
  String get reportsOmissionNightTitle;

  /// No description provided for @reportsOmissionNightRange.
  ///
  /// In es, this message translates to:
  /// **'Entre 6:00 p. m. y 12:00 a. m.'**
  String get reportsOmissionNightRange;

  /// No description provided for @reportsOmissionNightRec.
  ///
  /// In es, this message translates to:
  /// **'Recomendación: Configura una alarma de soporte 15 minutos antes de dormir.'**
  String get reportsOmissionNightRec;

  /// No description provided for @reportsOmissionEarlyTitle.
  ///
  /// In es, this message translates to:
  /// **'Sueles omitir más dosis de madrugada'**
  String get reportsOmissionEarlyTitle;

  /// No description provided for @reportsOmissionEarlyRange.
  ///
  /// In es, this message translates to:
  /// **'Entre 12:00 a. m. y 6:00 a. m.'**
  String get reportsOmissionEarlyRange;

  /// No description provided for @reportsOmissionEarlyRec.
  ///
  /// In es, this message translates to:
  /// **'Recomendación: Ajusta las horas de tus tomas para evitar interrumpir tu sueño.'**
  String get reportsOmissionEarlyRec;

  /// No description provided for @omissionAnalysisTitle.
  ///
  /// In es, this message translates to:
  /// **'Análisis de omisiones'**
  String get omissionAnalysisTitle;

  /// No description provided for @omissionAnalysisSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Patrones y momentos críticos detectados'**
  String get omissionAnalysisSubtitle;

  /// No description provided for @omissionTimeDistributionTitle.
  ///
  /// In es, this message translates to:
  /// **'Distribución por franja horaria'**
  String get omissionTimeDistributionTitle;

  /// No description provided for @omissionSlotMorning.
  ///
  /// In es, this message translates to:
  /// **'Mañana (6:00 - 12:00)'**
  String get omissionSlotMorning;

  /// No description provided for @omissionSlotAfternoon.
  ///
  /// In es, this message translates to:
  /// **'Tarde (12:00 - 18:00)'**
  String get omissionSlotAfternoon;

  /// No description provided for @omissionSlotNight.
  ///
  /// In es, this message translates to:
  /// **'Noche (18:00 - 24:00)'**
  String get omissionSlotNight;

  /// No description provided for @omissionSlotEarly.
  ///
  /// In es, this message translates to:
  /// **'Madrugada (0:00 - 6:00)'**
  String get omissionSlotEarly;

  /// No description provided for @omissionMostMissedTitle.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos más omitidos'**
  String get omissionMostMissedTitle;

  /// No description provided for @omissionTimesCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 vez ({percent}%)} other{{count} veces ({percent}%)}}'**
  String omissionTimesCount(int count, int percent);

  /// No description provided for @omissionRecommendationHeader.
  ///
  /// In es, this message translates to:
  /// **'Recomendación personalizada'**
  String get omissionRecommendationHeader;

  /// No description provided for @omissionRecMorning.
  ///
  /// In es, this message translates to:
  /// **'La mayoría de tus omisiones ocurren por la mañana. Intenta vincular la toma de tus medicamentos con tu rutina de desayuno o coloca los medicamentos cerca de tu cafetera o cepillo de dientes.'**
  String get omissionRecMorning;

  /// No description provided for @omissionRecAfternoon.
  ///
  /// In es, this message translates to:
  /// **'Sueles olvidar dosis durante la tarde, probablemente por actividades laborales o salidas. Configura alarmas audibles o lleva un pastillero de bolsillo contigo.'**
  String get omissionRecAfternoon;

  /// No description provided for @omissionRecNight.
  ///
  /// In es, this message translates to:
  /// **'El horario nocturno concentra más olvidos. Vincula tu medicación con el momento de ir a la cama o activa el recordatorio inteligente antes de acostarte.'**
  String get omissionRecNight;

  /// No description provided for @omissionRecEarly.
  ///
  /// In es, this message translates to:
  /// **'Tienes omisiones en horario de madrugada. Si tu tratamiento no requiere tomas nocturnas estrictas, consulta con tu médico la posibilidad de ajustar los horarios para no interrumpir tu descanso.'**
  String get omissionRecEarly;

  /// No description provided for @treatmentEveryHoursCompact.
  ///
  /// In es, this message translates to:
  /// **'Cada {hours}h'**
  String treatmentEveryHoursCompact(int hours);

  /// No description provided for @treatmentEveryHoursSpaced.
  ///
  /// In es, this message translates to:
  /// **'Cada {hours} h'**
  String treatmentEveryHoursSpaced(int hours);

  /// No description provided for @treatmentStartLabel.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get treatmentStartLabel;

  /// No description provided for @treatmentEndLabel.
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get treatmentEndLabel;

  /// No description provided for @treatmentDoseLabel.
  ///
  /// In es, this message translates to:
  /// **'Dosis'**
  String get treatmentDoseLabel;

  /// No description provided for @treatmentViewFullDetail.
  ///
  /// In es, this message translates to:
  /// **'Ver detalle completo del medicamento'**
  String get treatmentViewFullDetail;

  /// No description provided for @midiStyleConciseSub.
  ///
  /// In es, this message translates to:
  /// **'Ideal para voz'**
  String get midiStyleConciseSub;

  /// No description provided for @midiStyleBalancedSub.
  ///
  /// In es, this message translates to:
  /// **'Claro y natural'**
  String get midiStyleBalancedSub;

  /// No description provided for @midiStyleDetailedSub.
  ///
  /// In es, this message translates to:
  /// **'Más clínico'**
  String get midiStyleDetailedSub;

  /// No description provided for @midiVoicePreviewStop.
  ///
  /// In es, this message translates to:
  /// **'Detener'**
  String get midiVoicePreviewStop;

  /// No description provided for @midiVoicePreviewPlay.
  ///
  /// In es, this message translates to:
  /// **'Probar voz'**
  String get midiVoicePreviewPlay;

  /// No description provided for @alarmCustomCampanaTitle.
  ///
  /// In es, this message translates to:
  /// **'Campana Médica'**
  String get alarmCustomCampanaTitle;

  /// No description provided for @alarmCustomCampanaSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Acordes armónicos suaves de doble campana'**
  String get alarmCustomCampanaSubtitle;

  /// No description provided for @alarmCustomClasicaTitle.
  ///
  /// In es, this message translates to:
  /// **'Alarma Clásica'**
  String get alarmCustomClasicaTitle;

  /// No description provided for @alarmCustomClasicaSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Timbre rítmico tradicional estilo despertador'**
  String get alarmCustomClasicaSubtitle;

  /// No description provided for @alarmCustomDigitalTitle.
  ///
  /// In es, this message translates to:
  /// **'Pulso Digital'**
  String get alarmCustomDigitalTitle;

  /// No description provided for @alarmCustomDigitalSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Secuencia electrónica moderna y nítida'**
  String get alarmCustomDigitalSubtitle;

  /// No description provided for @alarmCustomSuaveTitle.
  ///
  /// In es, this message translates to:
  /// **'Melodía Suave'**
  String get alarmCustomSuaveTitle;

  /// No description provided for @alarmCustomSuaveSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Arpegio tranquilo y cálido tipo marimba'**
  String get alarmCustomSuaveSubtitle;

  /// No description provided for @optTitle.
  ///
  /// In es, this message translates to:
  /// **'Optimización de Alarmas'**
  String get optTitle;

  /// No description provided for @optRefreshTooltip.
  ///
  /// In es, this message translates to:
  /// **'Actualizar estado'**
  String get optRefreshTooltip;

  /// No description provided for @optSectionDiagnosis.
  ///
  /// In es, this message translates to:
  /// **'Diagnóstico y Permisos'**
  String get optSectionDiagnosis;

  /// No description provided for @optStatusCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Estado de Permisos y Batería'**
  String get optStatusCardTitle;

  /// No description provided for @optStatusCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Verifica si el sistema operativo permite que MedDue suene en segundo plano.'**
  String get optStatusCardSubtitle;

  /// No description provided for @optBadgeNeedsSetup.
  ///
  /// In es, this message translates to:
  /// **'Requiere Ajustes'**
  String get optBadgeNeedsSetup;

  /// No description provided for @optBatteryTitle.
  ///
  /// In es, this message translates to:
  /// **'Optimización de Batería'**
  String get optBatteryTitle;

  /// No description provided for @optBatteryOk.
  ///
  /// In es, this message translates to:
  /// **'Sin restricciones (Óptimo)'**
  String get optBatteryOk;

  /// No description provided for @optBatteryWarn.
  ///
  /// In es, this message translates to:
  /// **'Optimizada (Android puede demorar alarmas)'**
  String get optBatteryWarn;

  /// No description provided for @optActionReview.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get optActionReview;

  /// No description provided for @optActionDisable.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get optActionDisable;

  /// No description provided for @optActionConfigured.
  ///
  /// In es, this message translates to:
  /// **'Configurado'**
  String get optActionConfigured;

  /// No description provided for @optActionAllow.
  ///
  /// In es, this message translates to:
  /// **'Permitir'**
  String get optActionAllow;

  /// No description provided for @optActionView.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get optActionView;

  /// No description provided for @optActionEnable.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get optActionEnable;

  /// No description provided for @optExactTitle.
  ///
  /// In es, this message translates to:
  /// **'Alarmas Exactas'**
  String get optExactTitle;

  /// No description provided for @optExactOk.
  ///
  /// In es, this message translates to:
  /// **'Permitido (Sonará a la hora programada)'**
  String get optExactOk;

  /// No description provided for @optExactWarn.
  ///
  /// In es, this message translates to:
  /// **'Restringido (El sistema agrupa avisos)'**
  String get optExactWarn;

  /// No description provided for @optNotifTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones del Sistema'**
  String get optNotifTitle;

  /// No description provided for @optNotifOk.
  ///
  /// In es, this message translates to:
  /// **'Activas y autorizadas'**
  String get optNotifOk;

  /// No description provided for @optNotifWarn.
  ///
  /// In es, this message translates to:
  /// **'Desactivadas (No recibirás avisos)'**
  String get optNotifWarn;

  /// No description provided for @optFullScreenTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos en Pantalla Completa (Android 14+)'**
  String get optFullScreenTitle;

  /// No description provided for @optFullScreenOk.
  ///
  /// In es, this message translates to:
  /// **'Autorizado (Enciende y muestra alarma al sonar)'**
  String get optFullScreenOk;

  /// No description provided for @optFullScreenWarn.
  ///
  /// In es, this message translates to:
  /// **'Restringido (Solo mostrará banner flotante)'**
  String get optFullScreenWarn;

  /// No description provided for @optShortcutsTitle.
  ///
  /// In es, this message translates to:
  /// **'Accesos Directos del Sistema'**
  String get optShortcutsTitle;

  /// No description provided for @optShortcutsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Abre directamente las pantallas de configuración de tu teléfono.'**
  String get optShortcutsSubtitle;

  /// No description provided for @optShortcutBatteryTitle.
  ///
  /// In es, this message translates to:
  /// **'Ahorro de Batería'**
  String get optShortcutBatteryTitle;

  /// No description provided for @optShortcutBatterySub.
  ///
  /// In es, this message translates to:
  /// **'Selecciona \"Sin restricciones\" o \"No optimizar\"'**
  String get optShortcutBatterySub;

  /// No description provided for @optShortcutExactTitle.
  ///
  /// In es, this message translates to:
  /// **'Alarmas y Recordatorios Exactos'**
  String get optShortcutExactTitle;

  /// No description provided for @optShortcutExactSub.
  ///
  /// In es, this message translates to:
  /// **'Permitir programación de alarmas al minuto exacto'**
  String get optShortcutExactSub;

  /// No description provided for @optShortcutAutoStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Inicio Automático (Autostart)'**
  String get optShortcutAutoStartTitle;

  /// No description provided for @optShortcutAutoStartSub.
  ///
  /// In es, this message translates to:
  /// **'Permitir ejecución tras reiniciar o limpiar memoria'**
  String get optShortcutAutoStartSub;

  /// No description provided for @optShortcutNotifTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de Notificaciones'**
  String get optShortcutNotifTitle;

  /// No description provided for @optShortcutNotifSub.
  ///
  /// In es, this message translates to:
  /// **'Gestionar canales, sonido y prioridad en pantalla'**
  String get optShortcutNotifSub;

  /// No description provided for @optShortcutFullScreenTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos en Pantalla Completa'**
  String get optShortcutFullScreenTitle;

  /// No description provided for @optShortcutFullScreenSub.
  ///
  /// In es, this message translates to:
  /// **'Permitir encendido directo de la alarma (Android 14+)'**
  String get optShortcutFullScreenSub;

  /// No description provided for @optShortcutAppInfoTitle.
  ///
  /// In es, this message translates to:
  /// **'Información de la App'**
  String get optShortcutAppInfoTitle;

  /// No description provided for @optShortcutAppInfoSub.
  ///
  /// In es, this message translates to:
  /// **'Permisos del sistema, almacenamiento y pantalla completa'**
  String get optShortcutAppInfoSub;

  /// No description provided for @optSectionGuides.
  ///
  /// In es, this message translates to:
  /// **'Guías por Marca y Ayuda Técnica'**
  String get optSectionGuides;

  /// No description provided for @optReasonsTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Por qué ocurre esto en Android?'**
  String get optReasonsTitle;

  /// No description provided for @optReasonsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Conoce los motivos técnicos por los que el sistema puede silenciar recordatorios.'**
  String get optReasonsSubtitle;

  /// No description provided for @optReason1Title.
  ///
  /// In es, this message translates to:
  /// **'1. Suspensión y \"Doze Mode\" de Android'**
  String get optReason1Title;

  /// No description provided for @optReason1Desc.
  ///
  /// In es, this message translates to:
  /// **'Cuando la pantalla se apaga, Android suspende procesos en segundo plano. Si MedDue no tiene el permiso \"Sin restricciones\", las alarmas se silencian hasta que vuelvas a encender la pantalla.'**
  String get optReason1Desc;

  /// No description provided for @optReason2Title.
  ///
  /// In es, this message translates to:
  /// **'2. Gestión estricta de memoria (Xiaomi, Samsung, Huawei)'**
  String get optReason2Title;

  /// No description provided for @optReason2Desc.
  ///
  /// In es, this message translates to:
  /// **'Las capas de personalización cierran apps de la memoria RAM automáticamente. Para evitarlo, es necesario activar \"Inicio Automático\" y fijar MedDue con candado en las aplicaciones recientes.'**
  String get optReason2Desc;

  /// No description provided for @optReason3Title.
  ///
  /// In es, this message translates to:
  /// **'3. Restricción de Alarmas Exactas (Android 12+)'**
  String get optReason3Title;

  /// No description provided for @optReason3Desc.
  ///
  /// In es, this message translates to:
  /// **'En versiones modernas de Android, las apps requieren autorización explícita para programar alarmas al minuto exacto. Sin este permiso, Android puede demorarlas entre 10 y 30 minutos.'**
  String get optReason3Desc;

  /// No description provided for @optReason4Title.
  ///
  /// In es, this message translates to:
  /// **'4. Pantalla de Bloqueo y Alarma Completa'**
  String get optReason4Title;

  /// No description provided for @optReason4Desc.
  ///
  /// In es, this message translates to:
  /// **'Para que la alarma despierte y encienda la pantalla completa con botones de toma y aplazamiento, la app requiere permisos de visualización sobre pantalla de bloqueo.'**
  String get optReason4Desc;

  /// No description provided for @optBrandGuideTitle.
  ///
  /// In es, this message translates to:
  /// **'Guía por Fabricante'**
  String get optBrandGuideTitle;

  /// No description provided for @optBrandGuideSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Dispositivo detectado: {manufacturer}. Pasos específicos según la marca:'**
  String optBrandGuideSubtitle(String manufacturer);

  /// No description provided for @optBrandXiaomiStep1.
  ///
  /// In es, this message translates to:
  /// **'1. Toca en \"Inicio Automático\" arriba y activa MedDue.'**
  String get optBrandXiaomiStep1;

  /// No description provided for @optBrandXiaomiStep2.
  ///
  /// In es, this message translates to:
  /// **'2. En Ajustes > Apps > Administrar apps > MedDue > Ahorro de batería, elige \"Sin restricciones\".'**
  String get optBrandXiaomiStep2;

  /// No description provided for @optBrandXiaomiStep3.
  ///
  /// In es, this message translates to:
  /// **'3. En \"Otros permisos\", activa \"Mostrar en pantalla de bloqueo\" y \"Ventanas emergentes\".'**
  String get optBrandXiaomiStep3;

  /// No description provided for @optBrandXiaomiStep4.
  ///
  /// In es, this message translates to:
  /// **'4. En apps recientes, mantén pulsada la tarjeta de MedDue y toca el candado 🔒.'**
  String get optBrandXiaomiStep4;

  /// No description provided for @optBrandSamsungStep1.
  ///
  /// In es, this message translates to:
  /// **'1. En \"Ahorro de Batería\", busca MedDue y selecciona \"No restringida\".'**
  String get optBrandSamsungStep1;

  /// No description provided for @optBrandSamsungStep2.
  ///
  /// In es, this message translates to:
  /// **'2. Ve a Ajustes > Cuidado del dispositivo > Batería > Límites de uso en segundo plano.'**
  String get optBrandSamsungStep2;

  /// No description provided for @optBrandSamsungStep3.
  ///
  /// In es, this message translates to:
  /// **'3. En \"Aplicaciones nunca suspendidas\", toca \"+\" y añade MedDue.'**
  String get optBrandSamsungStep3;

  /// No description provided for @optBrandHuaweiStep1.
  ///
  /// In es, this message translates to:
  /// **'1. Ve a Ajustes > Batería > Inicio de aplicaciones > MedDue.'**
  String get optBrandHuaweiStep1;

  /// No description provided for @optBrandHuaweiStep2.
  ///
  /// In es, this message translates to:
  /// **'2. Desactiva \"Gestionar automáticamente\".'**
  String get optBrandHuaweiStep2;

  /// No description provided for @optBrandHuaweiStep3.
  ///
  /// In es, this message translates to:
  /// **'3. Activa las 3 casillas: Inicio automático, Inicio secundario y Ejecutar en 2do plano.'**
  String get optBrandHuaweiStep3;

  /// No description provided for @optBrandOppoStep1.
  ///
  /// In es, this message translates to:
  /// **'1. Ve a Ajustes > Batería > Más ajustes > Uso de batería de la app > MedDue.'**
  String get optBrandOppoStep1;

  /// No description provided for @optBrandOppoStep2.
  ///
  /// In es, this message translates to:
  /// **'2. Activa \"Permitir actividad en segundo plano\" e \"Inicio automático\".'**
  String get optBrandOppoStep2;

  /// No description provided for @optBrandOppoStep3.
  ///
  /// In es, this message translates to:
  /// **'3. Bloquea la app con candado en Aplicaciones recientes.'**
  String get optBrandOppoStep3;

  /// No description provided for @optBrandGenericTitle.
  ///
  /// In es, this message translates to:
  /// **'Motorola / Google Pixel / Genérico'**
  String get optBrandGenericTitle;

  /// No description provided for @optBrandGenericStep1.
  ///
  /// In es, this message translates to:
  /// **'1. Ve a Información de la App > Uso de batería > \"Sin restricciones\".'**
  String get optBrandGenericStep1;

  /// No description provided for @optBrandGenericStep2.
  ///
  /// In es, this message translates to:
  /// **'2. Ve a Información de la App > Alarmas y recordatorios > \"Permitido\".'**
  String get optBrandGenericStep2;

  /// No description provided for @optBrandGenericStep3.
  ///
  /// In es, this message translates to:
  /// **'3. Desactiva \"Pausar actividad de la app si no se usa\".'**
  String get optBrandGenericStep3;

  /// No description provided for @optDontKillTitle.
  ///
  /// In es, this message translates to:
  /// **'Base de Datos DontKillMyApp'**
  String get optDontKillTitle;

  /// No description provided for @optDontKillSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Consulta trucos adicionales para cualquier modelo.'**
  String get optDontKillSubtitle;

  /// No description provided for @optDontKillVisit.
  ///
  /// In es, this message translates to:
  /// **'Visitar'**
  String get optDontKillVisit;

  /// No description provided for @optDoneButton.
  ///
  /// In es, this message translates to:
  /// **'Entendido y Configurado'**
  String get optDoneButton;

  /// No description provided for @privacyHistoryDeletedSnack.
  ///
  /// In es, this message translates to:
  /// **'Historial de medicamentos eliminado con éxito.'**
  String get privacyHistoryDeletedSnack;

  /// No description provided for @privacyHistoryDeleteErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar historial: {error}'**
  String privacyHistoryDeleteErrorSnack(String error);

  /// No description provided for @privacyClearHistoryDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar historial médico?'**
  String get privacyClearHistoryDialogTitle;

  /// No description provided for @privacyClearHistoryDialogBody.
  ///
  /// In es, this message translates to:
  /// **'Esta acción eliminará de forma permanente todos tus medicamentos registrados y sus recordatorios programados. Esta acción no se puede deshacer.\n\n¿Deseas continuar?'**
  String get privacyClearHistoryDialogBody;

  /// No description provided for @privacyDeleteAllButton.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Todo'**
  String get privacyDeleteAllButton;

  /// No description provided for @privacyChatsDeletedSnack.
  ///
  /// In es, this message translates to:
  /// **'Historial de chats con Midi eliminado con éxito.'**
  String get privacyChatsDeletedSnack;

  /// No description provided for @privacyChatsDeleteErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar chats: {error}'**
  String privacyChatsDeleteErrorSnack(String error);

  /// No description provided for @privacyClearChatsDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar chats con Midi?'**
  String get privacyClearChatsDialogTitle;

  /// No description provided for @privacyClearChatsDialogBody.
  ///
  /// In es, this message translates to:
  /// **'Esta acción eliminará de forma permanente todo tu historial de conversaciones con el asistente Midi. Esta acción no se puede deshacer.\n\n¿Deseas continuar?'**
  String get privacyClearChatsDialogBody;

  /// No description provided for @privacyAccountDeletedSnack.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta y todos tus datos fueron eliminados correctamente.'**
  String get privacyAccountDeletedSnack;

  /// No description provided for @privacyAccountDeleteErrorFallback.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la cuenta.'**
  String get privacyAccountDeleteErrorFallback;

  /// No description provided for @privacyGoogleReauthErrorFallback.
  ///
  /// In es, this message translates to:
  /// **'Error al reautenticar con Google.'**
  String get privacyGoogleReauthErrorFallback;

  /// No description provided for @privacyReauthTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirma tu contraseña'**
  String get privacyReauthTitle;

  /// No description provided for @privacyReauthBody.
  ///
  /// In es, this message translates to:
  /// **'Por motivos de seguridad, introduce tu contraseña actual para confirmar la eliminación definitiva de tu cuenta:'**
  String get privacyReauthBody;

  /// No description provided for @privacyReauthPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get privacyReauthPasswordLabel;

  /// No description provided for @privacyReauthConfirmButton.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Eliminación'**
  String get privacyReauthConfirmButton;

  /// No description provided for @privacyDeleteAccountDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar cuenta permanentemente?'**
  String get privacyDeleteAccountDialogTitle;

  /// No description provided for @privacyDeleteAccountDialogBody.
  ///
  /// In es, this message translates to:
  /// **'Esta acción es definitiva e IRREVERSIBLE.\n\nSe eliminarán permanentemente de la base de datos de MedDue:\n• Tu cuenta y credenciales de acceso\n• Todos tus tratamientos y recordatorios\n• Tus perfiles de cuidadores o mascotas gestionados\n• Tu historial médico y de consultas con Midi\n\n¿Estás seguro de que deseas continuar?'**
  String get privacyDeleteAccountDialogBody;

  /// No description provided for @privacyDeleteMyAccountButton.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Mi Cuenta'**
  String get privacyDeleteMyAccountButton;

  /// No description provided for @tutorialGuideCloseTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar guía'**
  String get tutorialGuideCloseTooltip;

  /// No description provided for @tutorialIllusCoreLosartan.
  ///
  /// In es, this message translates to:
  /// **'Losartán 50 mg'**
  String get tutorialIllusCoreLosartan;

  /// No description provided for @tutorialIllusCoreVitaminD.
  ///
  /// In es, this message translates to:
  /// **'Vitamina D3'**
  String get tutorialIllusCoreVitaminD;

  /// No description provided for @tutorialIllusCoreCalendarSync.
  ///
  /// In es, this message translates to:
  /// **'Vista semanal y mensual sincronizada'**
  String get tutorialIllusCoreCalendarSync;

  /// No description provided for @tutorialIllusCoreOptimalAdh.
  ///
  /// In es, this message translates to:
  /// **'Adherencia óptima'**
  String get tutorialIllusCoreOptimalAdh;

  /// No description provided for @tutorialIllusCoreStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha de 14 días sin olvidar tus tomas.'**
  String get tutorialIllusCoreStreak;

  /// No description provided for @tutorialIllusCoreMidiQ.
  ///
  /// In es, this message translates to:
  /// **'“¿Puedo tomar este medicamento con el desayuno?”'**
  String get tutorialIllusCoreMidiQ;

  /// No description provided for @tutorialIllusCaregiverGrandpa.
  ///
  /// In es, this message translates to:
  /// **'Abuelo Carlos'**
  String get tutorialIllusCaregiverGrandpa;

  /// No description provided for @tutorialIllusCaregiverMyProfile.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil'**
  String get tutorialIllusCaregiverMyProfile;

  /// No description provided for @tutorialIllusCaregiverAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get tutorialIllusCaregiverAll;

  /// No description provided for @tutorialIllusCaregiverShortName.
  ///
  /// In es, this message translates to:
  /// **'Abuelo'**
  String get tutorialIllusCaregiverShortName;

  /// No description provided for @tutorialIllusCaregiverLinked.
  ///
  /// In es, this message translates to:
  /// **'Abuelo Carlos · Familiar vinculado'**
  String get tutorialIllusCaregiverLinked;

  /// No description provided for @tutorialIllusCaregiverLiveQr.
  ///
  /// In es, this message translates to:
  /// **'Vinculado en vivo por QR o enlace'**
  String get tutorialIllusCaregiverLiveQr;

  /// No description provided for @tutorialIllusAnimalAlert.
  ///
  /// In es, this message translates to:
  /// **'⚠️ Dosis pendiente para Michi'**
  String get tutorialIllusAnimalAlert;

  /// No description provided for @tutorialIllusCaregiverAlert.
  ///
  /// In es, this message translates to:
  /// **'⚠️ Abuelo Carlos aún no marcó su dosis'**
  String get tutorialIllusCaregiverAlert;

  /// No description provided for @tutorialIllusAlertDelay.
  ///
  /// In es, this message translates to:
  /// **'Pasaron 5 min. Puedes marcarla o avisarle.'**
  String get tutorialIllusAlertDelay;

  /// No description provided for @tutorialIllusActionTake.
  ///
  /// In es, this message translates to:
  /// **'Tomar'**
  String get tutorialIllusActionTake;

  /// No description provided for @tutorialIllusActionSkip.
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get tutorialIllusActionSkip;

  /// No description provided for @tutorialIllusActionSnooze.
  ///
  /// In es, this message translates to:
  /// **'Aplazar'**
  String get tutorialIllusActionSnooze;

  /// No description provided for @tutorialIllusHideMyProfile.
  ///
  /// In es, this message translates to:
  /// **'Ocultar \"Mi Perfil\": Desactivado (tus recetas siguen visibles)'**
  String get tutorialIllusHideMyProfile;

  /// No description provided for @tutorialIllusAnimalCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Michi · Felino'**
  String get tutorialIllusAnimalCardTitle;

  /// No description provided for @tutorialIllusAnimalCardSub.
  ///
  /// In es, this message translates to:
  /// **'4.2 kg · Box 3 · Chip activo'**
  String get tutorialIllusAnimalCardSub;

  /// No description provided for @tutorialIllusFamilyChip.
  ///
  /// In es, this message translates to:
  /// **'Familia'**
  String get tutorialIllusFamilyChip;

  /// No description provided for @tutorialIllusPetsChip.
  ///
  /// In es, this message translates to:
  /// **'Mascotas'**
  String get tutorialIllusPetsChip;

  /// No description provided for @tutorialIllusVetTeamSync.
  ///
  /// In es, this message translates to:
  /// **'Equipo Veterinario sincronizado en tiempo real'**
  String get tutorialIllusVetTeamSync;

  /// No description provided for @tutorialIllusProUnlimited.
  ///
  /// In es, this message translates to:
  /// **'Recetas y perfiles ilimitados'**
  String get tutorialIllusProUnlimited;

  /// No description provided for @tutorialIllusProWidgets.
  ///
  /// In es, this message translates to:
  /// **'Widgets interactivos en inicio'**
  String get tutorialIllusProWidgets;

  /// No description provided for @tutorialIllusProMidiVoice.
  ///
  /// In es, this message translates to:
  /// **'Asistente Midi IA con voz en tiempo real'**
  String get tutorialIllusProMidiVoice;

  /// No description provided for @tutorialIllusProPdfReady.
  ///
  /// In es, this message translates to:
  /// **'Informe clínico de adherencia listo en PDF'**
  String get tutorialIllusProPdfReady;

  /// No description provided for @tutorialIllusProShareTitle.
  ///
  /// In es, this message translates to:
  /// **'Comparte por QR o enlace'**
  String get tutorialIllusProShareTitle;

  /// No description provided for @tutorialIllusProShareSub.
  ///
  /// In es, this message translates to:
  /// **'Hasta 5 familiares o 50 miembros de equipo.'**
  String get tutorialIllusProShareSub;

  /// No description provided for @qrTeamSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Equipo y acceso compartido'**
  String get qrTeamSheetTitle;

  /// No description provided for @qrPlanSeatsTitle.
  ///
  /// In es, this message translates to:
  /// **'Cupos del plan'**
  String get qrPlanSeatsTitle;

  /// No description provided for @qrPlanSeatsCount.
  ///
  /// In es, this message translates to:
  /// **'{used} de {total} usuarios'**
  String qrPlanSeatsCount(int used, int total);

  /// No description provided for @qrLinkedMembersTitle.
  ///
  /// In es, this message translates to:
  /// **'Miembros vinculados ({count})'**
  String qrLinkedMembersTitle(int count);

  /// No description provided for @qrEmptyMembersCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay miembros unidos. Cuando escaneen tu QR aparecerán aquí y en Modo Cuidador automáticamente.'**
  String get qrEmptyMembersCaregiver;

  /// No description provided for @qrEmptyMembersSimple.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay miembros unidos. Cuando escaneen tu QR aparecerán aquí.'**
  String get qrEmptyMembersSimple;

  /// No description provided for @qrMemberStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get qrMemberStatusActive;

  /// No description provided for @qrMemberStatusInvited.
  ///
  /// In es, this message translates to:
  /// **'Invitado'**
  String get qrMemberStatusInvited;

  /// No description provided for @qrCaregiverModeBadge.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador'**
  String get qrCaregiverModeBadge;

  /// No description provided for @qrAlertDelayBadge.
  ///
  /// In es, this message translates to:
  /// **'Alerta +{minutes}m'**
  String qrAlertDelayBadge(int minutes);

  /// No description provided for @qrEditMemberTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar miembro'**
  String get qrEditMemberTooltip;

  /// No description provided for @qrRemoveAccessTooltip.
  ///
  /// In es, this message translates to:
  /// **'Quitar acceso'**
  String get qrRemoveAccessTooltip;

  /// No description provided for @qrScanInstruction.
  ///
  /// In es, this message translates to:
  /// **'Pide a tu equipo o familia escanear este QR o ingresar el código en MedDue Pro.'**
  String get qrScanInstruction;

  /// No description provided for @qrRegenerateTooltip.
  ///
  /// In es, this message translates to:
  /// **'Regenerar código QR'**
  String get qrRegenerateTooltip;

  /// No description provided for @qrCopyCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Copiar código'**
  String get qrCopyCodeButton;

  /// No description provided for @qrCopyLinkButton.
  ///
  /// In es, this message translates to:
  /// **'Copiar enlace'**
  String get qrCopyLinkButton;

  /// No description provided for @qrShareInviteButton.
  ///
  /// In es, this message translates to:
  /// **'Compartir invitación'**
  String get qrShareInviteButton;

  /// No description provided for @qrInviteByEmailHeader.
  ///
  /// In es, this message translates to:
  /// **'Invitar por correo electrónico'**
  String get qrInviteByEmailHeader;

  /// No description provided for @qrEmailHint.
  ///
  /// In es, this message translates to:
  /// **'correo@clinica.com'**
  String get qrEmailHint;

  /// No description provided for @qrAddMemberButton.
  ///
  /// In es, this message translates to:
  /// **'Agregar'**
  String get qrAddMemberButton;

  /// No description provided for @qrShareMessageBody.
  ///
  /// In es, this message translates to:
  /// **'¡Únete a mi plan {groupName} en MedDue! 🎉\n\nAbre o copia este enlace en MedDue Pro:\n{inviteLink}\n\nO ingresa el código: {code}'**
  String qrShareMessageBody(String groupName, String inviteLink, String code);

  /// No description provided for @qrShareSubject.
  ///
  /// In es, this message translates to:
  /// **'Invitación a {groupName} en MedDue'**
  String qrShareSubject(String groupName);

  /// No description provided for @qrFamilyNameDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la familia'**
  String get qrFamilyNameDialogTitle;

  /// No description provided for @qrOrgNameDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Nombre del equipo / organización'**
  String get qrOrgNameDialogTitle;

  /// No description provided for @qrFamilyNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Familia Pérez'**
  String get qrFamilyNameHint;

  /// No description provided for @qrOrgNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Clínica San Rafael'**
  String get qrOrgNameHint;

  /// No description provided for @qrOrgNameResetSnack.
  ///
  /// In es, this message translates to:
  /// **'Nombre restablecido al predeterminado del plan'**
  String get qrOrgNameResetSnack;

  /// No description provided for @qrOrgNameUpdatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Nombre actualizado a \"{name}\"'**
  String qrOrgNameUpdatedSnack(String name);

  /// No description provided for @qrOrgNameErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar el nombre: {error}'**
  String qrOrgNameErrorSnack(String error);

  /// No description provided for @qrEditMemberTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar miembro'**
  String get qrEditMemberTitle;

  /// No description provided for @qrMemberNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre o apodo'**
  String get qrMemberNameLabel;

  /// No description provided for @qrMemberNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Abuelo Carlos'**
  String get qrMemberNameHint;

  /// No description provided for @qrMemberRoleLabel.
  ///
  /// In es, this message translates to:
  /// **'Rol en el grupo'**
  String get qrMemberRoleLabel;

  /// No description provided for @qrMissedAlertTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisarme si no toma su dosis'**
  String get qrMissedAlertTitle;

  /// No description provided for @qrMissedAlertDesc.
  ///
  /// In es, this message translates to:
  /// **'Recibe una notificación si pasa el tiempo y no marca su toma, para recordarle o marcarla tú.'**
  String get qrMissedAlertDesc;

  /// No description provided for @qrMemberUpdatedSnack.
  ///
  /// In es, this message translates to:
  /// **'Miembro actualizado correctamente'**
  String get qrMemberUpdatedSnack;

  /// No description provided for @qrMemberUpdateErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar el miembro: {error}'**
  String qrMemberUpdateErrorSnack(String error);

  /// No description provided for @qrInvalidEmailSnack.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un correo electrónico válido.'**
  String get qrInvalidEmailSnack;

  /// No description provided for @qrInviteRegisteredSnack.
  ///
  /// In es, this message translates to:
  /// **'Invitación registrada para {email}'**
  String qrInviteRegisteredSnack(String email);

  /// No description provided for @qrRemoveMemberTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar a {name} del grupo?'**
  String qrRemoveMemberTitle(String name);

  /// No description provided for @qrRemoveMemberBody.
  ///
  /// In es, this message translates to:
  /// **'Esta persona perderá el acceso compartido a MedDue Pro hasta que vuelva a ser invitada.'**
  String get qrRemoveMemberBody;

  /// No description provided for @qrRemoveButton.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get qrRemoveButton;

  /// No description provided for @qrMemberRemovedSnack.
  ///
  /// In es, this message translates to:
  /// **'{name} fue removido del grupo'**
  String qrMemberRemovedSnack(String name);

  /// No description provided for @qrMemberRemoveErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'No se pudo quitar al usuario: {error}'**
  String qrMemberRemoveErrorSnack(String error);

  /// No description provided for @qrRegeneratedSnack.
  ///
  /// In es, this message translates to:
  /// **'Nuevo código QR generado. El anterior fue desactivado.'**
  String get qrRegeneratedSnack;

  /// No description provided for @qrRegenerateErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al regenerar código: {error}'**
  String qrRegenerateErrorSnack(String error);

  /// No description provided for @qrScannerCloseTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar escáner'**
  String get qrScannerCloseTooltip;

  /// No description provided for @qrScannerTorchTooltip.
  ///
  /// In es, this message translates to:
  /// **'Linterna'**
  String get qrScannerTorchTooltip;

  /// No description provided for @qrScannerHint.
  ///
  /// In es, this message translates to:
  /// **'Apunta al código QR de tu familia, clínica, veterinaria u hospital para activar tu acceso.'**
  String get qrScannerHint;

  /// No description provided for @planFullPersonal.
  ///
  /// In es, this message translates to:
  /// **'MedDue Pro Personal'**
  String get planFullPersonal;

  /// No description provided for @planFullFamily.
  ///
  /// In es, this message translates to:
  /// **'MedDue Pro Familiar'**
  String get planFullFamily;

  /// No description provided for @planFullVet.
  ///
  /// In es, this message translates to:
  /// **'MedDue Veterinarias'**
  String get planFullVet;

  /// No description provided for @planFullClinic.
  ///
  /// In es, this message translates to:
  /// **'MedDue Clínicas'**
  String get planFullClinic;

  /// No description provided for @planFullHospital.
  ///
  /// In es, this message translates to:
  /// **'MedDue Hospitales'**
  String get planFullHospital;

  /// No description provided for @cgManagePatientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de Pacientes'**
  String get cgManagePatientsTitle;

  /// No description provided for @cgManagePetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de Mascotas / Pacientes'**
  String get cgManagePetsTitle;

  /// No description provided for @cgAddPatientButton.
  ///
  /// In es, this message translates to:
  /// **'Agregar Paciente'**
  String get cgAddPatientButton;

  /// No description provided for @cgAddPetButton.
  ///
  /// In es, this message translates to:
  /// **'Agregar Mascota'**
  String get cgAddPetButton;

  /// No description provided for @cgSummaryPatientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Resumen de Pacientes'**
  String get cgSummaryPatientsTitle;

  /// No description provided for @cgSummaryPetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Resumen de Mascotas'**
  String get cgSummaryPetsTitle;

  /// No description provided for @cgModeBadgeAnimals.
  ///
  /// In es, this message translates to:
  /// **'Modo Animales'**
  String get cgModeBadgeAnimals;

  /// No description provided for @cgModeBadgeClinical.
  ///
  /// In es, this message translates to:
  /// **'Modo Clínico'**
  String get cgModeBadgeClinical;

  /// No description provided for @cgModeBadgeFamily.
  ///
  /// In es, this message translates to:
  /// **'Modo Familiar'**
  String get cgModeBadgeFamily;

  /// No description provided for @cgStatTotal.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get cgStatTotal;

  /// No description provided for @cgStatMicrochip.
  ///
  /// In es, this message translates to:
  /// **'Con Microchip'**
  String get cgStatMicrochip;

  /// No description provided for @cgStatInRoom.
  ///
  /// In es, this message translates to:
  /// **'En Habitación'**
  String get cgStatInRoom;

  /// No description provided for @cgStatLinked.
  ///
  /// In es, this message translates to:
  /// **'Vinculados'**
  String get cgStatLinked;

  /// No description provided for @cgListPatientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Listado de Pacientes'**
  String get cgListPatientsTitle;

  /// No description provided for @cgListPetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Listado de Mascotas'**
  String get cgListPetsTitle;

  /// No description provided for @cgEmptyPatientsTitle.
  ///
  /// In es, this message translates to:
  /// **'No tienes pacientes registrados'**
  String get cgEmptyPatientsTitle;

  /// No description provided for @cgEmptyPetsTitle.
  ///
  /// In es, this message translates to:
  /// **'No tienes mascotas registradas'**
  String get cgEmptyPetsTitle;

  /// No description provided for @cgEmptyPatientsDesc.
  ///
  /// In es, this message translates to:
  /// **'Agrega pacientes familiares o de hospital para gestionar sus medicamentos.'**
  String get cgEmptyPatientsDesc;

  /// No description provided for @cgEmptyPetsDesc.
  ///
  /// In es, this message translates to:
  /// **'Agrega a tus mascotas o pacientes veterinarios para gestionar sus medicamentos y dosis.'**
  String get cgEmptyPetsDesc;

  /// No description provided for @cgAddFirstPatient.
  ///
  /// In es, this message translates to:
  /// **'Agregar Primer Paciente'**
  String get cgAddFirstPatient;

  /// No description provided for @cgAddFirstPet.
  ///
  /// In es, this message translates to:
  /// **'Agregar Primera Mascota'**
  String get cgAddFirstPet;

  /// No description provided for @cgBadgeRoom.
  ///
  /// In es, this message translates to:
  /// **'Hab: {room}'**
  String cgBadgeRoom(String room);

  /// No description provided for @cgBadgeBox.
  ///
  /// In es, this message translates to:
  /// **'Box: {box}'**
  String cgBadgeBox(String box);

  /// No description provided for @cgBadgeChip.
  ///
  /// In es, this message translates to:
  /// **'Chip: {chip}'**
  String cgBadgeChip(String chip);

  /// No description provided for @cgBadgeLinked.
  ///
  /// In es, this message translates to:
  /// **'Vinculado'**
  String get cgBadgeLinked;

  /// No description provided for @cgBadgeAllergies.
  ///
  /// In es, this message translates to:
  /// **'Alergias: {allergies}'**
  String cgBadgeAllergies(String allergies);

  /// No description provided for @cgBadgeHasNotes.
  ///
  /// In es, this message translates to:
  /// **'Con notas'**
  String get cgBadgeHasNotes;

  /// No description provided for @cgDeletePatientTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Paciente'**
  String get cgDeletePatientTitle;

  /// No description provided for @cgDeletePetTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Mascota'**
  String get cgDeletePetTitle;

  /// No description provided for @cgDeletePatientBody.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar a \"{name}\"?\n\nEsta acción borrará permanentemente sus medicamentos e historial asociados.'**
  String cgDeletePatientBody(String name);

  /// No description provided for @cgDeletePetBody.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar a \"{name}\"?\n\nEsta acción borrará permanentemente sus medicamentos y tratamientos asociados.'**
  String cgDeletePetBody(String name);

  /// No description provided for @cgDeletedPatientSnack.
  ///
  /// In es, this message translates to:
  /// **'Paciente eliminado exitosamente.'**
  String get cgDeletedPatientSnack;

  /// No description provided for @cgDeletedPetSnack.
  ///
  /// In es, this message translates to:
  /// **'Mascota eliminada exitosamente.'**
  String get cgDeletedPetSnack;

  /// No description provided for @cgDeleteErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar: {error}'**
  String cgDeleteErrorSnack(String error);

  /// No description provided for @cgEditPatientTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Paciente'**
  String get cgEditPatientTitle;

  /// No description provided for @cgEditPetTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Mascota / Animal'**
  String get cgEditPetTitle;

  /// No description provided for @cgAddPetPageTitle.
  ///
  /// In es, this message translates to:
  /// **'Agregar Mascota / Animal'**
  String get cgAddPetPageTitle;

  /// No description provided for @cgTabManagedProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil Gestionado'**
  String get cgTabManagedProfile;

  /// No description provided for @cgTabPetProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil de Mascota'**
  String get cgTabPetProfile;

  /// No description provided for @cgTabLinkEmail.
  ///
  /// In es, this message translates to:
  /// **'Vincular por Correo'**
  String get cgTabLinkEmail;

  /// No description provided for @cgTabLinkTutor.
  ///
  /// In es, this message translates to:
  /// **'Vincular Tutor'**
  String get cgTabLinkTutor;

  /// No description provided for @cgLinkExistingTitle.
  ///
  /// In es, this message translates to:
  /// **'Vincular Cuenta Existente'**
  String get cgLinkExistingTitle;

  /// No description provided for @cgLinkExistingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'El usuario debe tener una cuenta registrada en MedDue'**
  String get cgLinkExistingSubtitle;

  /// No description provided for @cgLinkEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico del usuario'**
  String get cgLinkEmailLabel;

  /// No description provided for @cgLinkEmailHint.
  ///
  /// In es, this message translates to:
  /// **'ejemplo@correo.com'**
  String get cgLinkEmailHint;

  /// No description provided for @cgLinkUserButton.
  ///
  /// In es, this message translates to:
  /// **'Vincular Usuario'**
  String get cgLinkUserButton;

  /// No description provided for @cgSectionMainInfo.
  ///
  /// In es, this message translates to:
  /// **'Información Principal'**
  String get cgSectionMainInfo;

  /// No description provided for @cgSectionPetInfo.
  ///
  /// In es, this message translates to:
  /// **'Información de la Mascota'**
  String get cgSectionPetInfo;

  /// No description provided for @cgPatientNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre / Alias del Paciente'**
  String get cgPatientNameLabel;

  /// No description provided for @cgPetNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la Mascota / Animal'**
  String get cgPetNameLabel;

  /// No description provided for @cgPatientNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Juan David'**
  String get cgPatientNameHint;

  /// No description provided for @cgPetNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Max, Luna, Toby'**
  String get cgPetNameHint;

  /// No description provided for @cgSpeciesLabel.
  ///
  /// In es, this message translates to:
  /// **'Especie'**
  String get cgSpeciesLabel;

  /// No description provided for @cgSpecifySpeciesLabel.
  ///
  /// In es, this message translates to:
  /// **'Especificar Especie'**
  String get cgSpecifySpeciesLabel;

  /// No description provided for @cgSpecifySpeciesHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Hurón, Loro, Erizo'**
  String get cgSpecifySpeciesHint;

  /// No description provided for @cgBreedLabel.
  ///
  /// In es, this message translates to:
  /// **'Raza / Cruce (Opcional)'**
  String get cgBreedLabel;

  /// No description provided for @cgBreedHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Golden Retriever, Siamés, Mestizo'**
  String get cgBreedHint;

  /// No description provided for @cgWeightLabel.
  ///
  /// In es, this message translates to:
  /// **'Peso en kg (Opcional)'**
  String get cgWeightLabel;

  /// No description provided for @cgWeightHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 14.5'**
  String get cgWeightHint;

  /// No description provided for @cgMicrochipLabel.
  ///
  /// In es, this message translates to:
  /// **'Microchip / ID (Opcional)'**
  String get cgMicrochipLabel;

  /// No description provided for @cgMicrochipHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 981098...'**
  String get cgMicrochipHint;

  /// No description provided for @cgRoleStatusLabel.
  ///
  /// In es, this message translates to:
  /// **'Rol / Estado'**
  String get cgRoleStatusLabel;

  /// No description provided for @cgRelationshipRoleLabel.
  ///
  /// In es, this message translates to:
  /// **'Relación / Rol'**
  String get cgRelationshipRoleLabel;

  /// No description provided for @cgFamilyRelationLabel.
  ///
  /// In es, this message translates to:
  /// **'Relación Familiar'**
  String get cgFamilyRelationLabel;

  /// No description provided for @cgSpecifyRelLabel.
  ///
  /// In es, this message translates to:
  /// **'Especificar Relación / Rol'**
  String get cgSpecifyRelLabel;

  /// No description provided for @cgSpecifyRelHintAnimal.
  ///
  /// In es, this message translates to:
  /// **'Ej: En acogida temporal'**
  String get cgSpecifyRelHintAnimal;

  /// No description provided for @cgSpecifyRelHintHuman.
  ///
  /// In es, this message translates to:
  /// **'Ej: Tío, Cuidador'**
  String get cgSpecifyRelHintHuman;

  /// No description provided for @cgVetAreaLabel.
  ///
  /// In es, this message translates to:
  /// **'Área / Sala Veterinaria'**
  String get cgVetAreaLabel;

  /// No description provided for @cgCategoryFloorLabel.
  ///
  /// In es, this message translates to:
  /// **'Categoría / Piso'**
  String get cgCategoryFloorLabel;

  /// No description provided for @cgSpecifyAreaLabel.
  ///
  /// In es, this message translates to:
  /// **'Especificar Área/Sala'**
  String get cgSpecifyAreaLabel;

  /// No description provided for @cgSpecifyCategoryLabel.
  ///
  /// In es, this message translates to:
  /// **'Especificar Categoría/Piso'**
  String get cgSpecifyCategoryLabel;

  /// No description provided for @cgSpecifyAreaHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Quirófano, Hospitalización'**
  String get cgSpecifyAreaHint;

  /// No description provided for @cgSpecifyCategoryHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Pabellón Sur, Terapia Intensiva'**
  String get cgSpecifyCategoryHint;

  /// No description provided for @cgCageBoxLabel.
  ///
  /// In es, this message translates to:
  /// **'Jaula / Box / Canil (Opcional)'**
  String get cgCageBoxLabel;

  /// No description provided for @cgRoomBedLabel.
  ///
  /// In es, this message translates to:
  /// **'Habitación / Cama'**
  String get cgRoomBedLabel;

  /// No description provided for @cgCageBoxHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Box 3, Jaula B'**
  String get cgCageBoxHint;

  /// No description provided for @cgRoomBedHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 204B'**
  String get cgRoomBedHint;

  /// No description provided for @cgSectionMedInfo.
  ///
  /// In es, this message translates to:
  /// **'Información Médica (Opcional)'**
  String get cgSectionMedInfo;

  /// No description provided for @cgSectionVetInfo.
  ///
  /// In es, this message translates to:
  /// **'Información Veterinaria (Opcional)'**
  String get cgSectionVetInfo;

  /// No description provided for @cgBloodTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Sangre'**
  String get cgBloodTypeLabel;

  /// No description provided for @cgSpecifyBloodLabel.
  ///
  /// In es, this message translates to:
  /// **'Especificar Tipo de Sangre'**
  String get cgSpecifyBloodLabel;

  /// No description provided for @cgAllergiesLabelHuman.
  ///
  /// In es, this message translates to:
  /// **'Alergias o Observaciones'**
  String get cgAllergiesLabelHuman;

  /// No description provided for @cgAllergiesLabelAnimal.
  ///
  /// In es, this message translates to:
  /// **'Alergias o Contraindicaciones'**
  String get cgAllergiesLabelAnimal;

  /// No description provided for @cgAllergiesHintHuman.
  ///
  /// In es, this message translates to:
  /// **'Ej: Penicilina, Intolerancia a la lactosa'**
  String get cgAllergiesHintHuman;

  /// No description provided for @cgAllergiesHintAnimal.
  ///
  /// In es, this message translates to:
  /// **'Ej: Ivermectina, Alergia al pollo'**
  String get cgAllergiesHintAnimal;

  /// No description provided for @cgVetNotesLabel.
  ///
  /// In es, this message translates to:
  /// **'Notas Clínicas / Indicaciones del Veterinario'**
  String get cgVetNotesLabel;

  /// No description provided for @cgVetNotesHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: No bañar por 10 días, suministrar pastillas con paté...'**
  String get cgVetNotesHint;

  /// No description provided for @cgColorIdentifier.
  ///
  /// In es, this message translates to:
  /// **'Color Identificador'**
  String get cgColorIdentifier;

  /// No description provided for @cgSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get cgSaveChanges;

  /// No description provided for @cgSavePatient.
  ///
  /// In es, this message translates to:
  /// **'Guardar Paciente'**
  String get cgSavePatient;

  /// No description provided for @cgSavePet.
  ///
  /// In es, this message translates to:
  /// **'Guardar Mascota'**
  String get cgSavePet;

  /// No description provided for @cgEmailRequiredSnack.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa un correo electrónico.'**
  String get cgEmailRequiredSnack;

  /// No description provided for @cgUserNotFoundSnack.
  ///
  /// In es, this message translates to:
  /// **'No se encontró ningún usuario con ese correo.'**
  String get cgUserNotFoundSnack;

  /// No description provided for @cgCannotLinkSelfSnack.
  ///
  /// In es, this message translates to:
  /// **'No puedes vincularte a ti mismo.'**
  String get cgCannotLinkSelfSnack;

  /// No description provided for @cgUserLinkedSnack.
  ///
  /// In es, this message translates to:
  /// **'¡Usuario {name} vinculado con éxito!'**
  String cgUserLinkedSnack(String name);

  /// No description provided for @cgLinkErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al vincular: {error}'**
  String cgLinkErrorSnack(String error);

  /// No description provided for @cgPatientNameRequiredSnack.
  ///
  /// In es, this message translates to:
  /// **'El nombre del paciente es obligatorio.'**
  String get cgPatientNameRequiredSnack;

  /// No description provided for @cgPetNameRequiredSnack.
  ///
  /// In es, this message translates to:
  /// **'El nombre de la mascota es obligatorio.'**
  String get cgPetNameRequiredSnack;

  /// No description provided for @cgPatientUpdatedSnack.
  ///
  /// In es, this message translates to:
  /// **'¡Paciente actualizado con éxito!'**
  String get cgPatientUpdatedSnack;

  /// No description provided for @cgPetUpdatedSnack.
  ///
  /// In es, this message translates to:
  /// **'¡Mascota/Animal actualizada con éxito!'**
  String get cgPetUpdatedSnack;

  /// No description provided for @cgPatientAddedSnack.
  ///
  /// In es, this message translates to:
  /// **'¡Paciente agregado con éxito!'**
  String get cgPatientAddedSnack;

  /// No description provided for @cgPetAddedSnack.
  ///
  /// In es, this message translates to:
  /// **'¡Mascota/Animal agregada con éxito!'**
  String get cgPetAddedSnack;

  /// No description provided for @cgSaveErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar: {error}'**
  String cgSaveErrorSnack(String error);

  /// No description provided for @cgOptUnknown.
  ///
  /// In es, this message translates to:
  /// **'No lo sé'**
  String get cgOptUnknown;

  /// No description provided for @cgOptCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get cgOptCustom;

  /// No description provided for @cgRelChild.
  ///
  /// In es, this message translates to:
  /// **'Hijo/a'**
  String get cgRelChild;

  /// No description provided for @cgRelParent.
  ///
  /// In es, this message translates to:
  /// **'Padre/Madre'**
  String get cgRelParent;

  /// No description provided for @cgRelGrandparent.
  ///
  /// In es, this message translates to:
  /// **'Abuelo/a'**
  String get cgRelGrandparent;

  /// No description provided for @cgRelPartner.
  ///
  /// In es, this message translates to:
  /// **'Pareja'**
  String get cgRelPartner;

  /// No description provided for @cgRelSibling.
  ///
  /// In es, this message translates to:
  /// **'Hermano/a'**
  String get cgRelSibling;

  /// No description provided for @cgRelPatient.
  ///
  /// In es, this message translates to:
  /// **'Paciente'**
  String get cgRelPatient;

  /// No description provided for @cgRelResident.
  ///
  /// In es, this message translates to:
  /// **'Residente'**
  String get cgRelResident;

  /// No description provided for @cgRelLinkedFamily.
  ///
  /// In es, this message translates to:
  /// **'Familiar Vinculado'**
  String get cgRelLinkedFamily;

  /// No description provided for @cgRelLinkedTutor.
  ///
  /// In es, this message translates to:
  /// **'Tutor Vinculado'**
  String get cgRelLinkedTutor;

  /// No description provided for @cgRelOwnPet.
  ///
  /// In es, this message translates to:
  /// **'Mascota propia'**
  String get cgRelOwnPet;

  /// No description provided for @cgRelClinicPet.
  ///
  /// In es, this message translates to:
  /// **'Paciente en clínica'**
  String get cgRelClinicPet;

  /// No description provided for @cgRelObservation.
  ///
  /// In es, this message translates to:
  /// **'En observación'**
  String get cgRelObservation;

  /// No description provided for @cgRelAdoption.
  ///
  /// In es, this message translates to:
  /// **'En adopción'**
  String get cgRelAdoption;

  /// No description provided for @cgCatFloor.
  ///
  /// In es, this message translates to:
  /// **'Piso {num}'**
  String cgCatFloor(String num);

  /// No description provided for @cgCatWing.
  ///
  /// In es, this message translates to:
  /// **'Pabellón {wing}'**
  String cgCatWing(String wing);

  /// No description provided for @cgSpecDog.
  ///
  /// In es, this message translates to:
  /// **'Canino (Perro)'**
  String get cgSpecDog;

  /// No description provided for @cgSpecCat.
  ///
  /// In es, this message translates to:
  /// **'Felino (Gato)'**
  String get cgSpecCat;

  /// No description provided for @cgSpecHorse.
  ///
  /// In es, this message translates to:
  /// **'Equino (Caballo)'**
  String get cgSpecHorse;

  /// No description provided for @cgSpecBovine.
  ///
  /// In es, this message translates to:
  /// **'Bovino'**
  String get cgSpecBovine;

  /// No description provided for @cgSpecBird.
  ///
  /// In es, this message translates to:
  /// **'Ave'**
  String get cgSpecBird;

  /// No description provided for @cgSpecRodent.
  ///
  /// In es, this message translates to:
  /// **'Roedor / Conejo'**
  String get cgSpecRodent;

  /// No description provided for @cgSpecPorcine.
  ///
  /// In es, this message translates to:
  /// **'Porcino'**
  String get cgSpecPorcine;

  /// No description provided for @cgSpecExotic.
  ///
  /// In es, this message translates to:
  /// **'Exótico'**
  String get cgSpecExotic;

  /// No description provided for @cgDialogEditPerson.
  ///
  /// In es, this message translates to:
  /// **'Editar Persona'**
  String get cgDialogEditPerson;

  /// No description provided for @cgDialogAddPerson.
  ///
  /// In es, this message translates to:
  /// **'Agregar Persona'**
  String get cgDialogAddPerson;

  /// No description provided for @cgDialogTabLinkEmail.
  ///
  /// In es, this message translates to:
  /// **'Vincular (Correo)'**
  String get cgDialogTabLinkEmail;

  /// No description provided for @cgDialogTabCreateLocal.
  ///
  /// In es, this message translates to:
  /// **'Crear Local'**
  String get cgDialogTabCreateLocal;

  /// No description provided for @cgDialogSaveProfile.
  ///
  /// In es, this message translates to:
  /// **'Guardar Perfil'**
  String get cgDialogSaveProfile;

  /// No description provided for @cgDialogLinkDesc.
  ///
  /// In es, this message translates to:
  /// **'Vincular con un usuario existente de MedDue.'**
  String get cgDialogLinkDesc;

  /// No description provided for @cgDialogLocalDesc.
  ///
  /// In es, this message translates to:
  /// **'Crear un perfil gestionado enteramente por ti.'**
  String get cgDialogLocalDesc;

  /// No description provided for @cgDialogEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get cgDialogEmailLabel;

  /// No description provided for @cgDialogNameAliasLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre / Alias'**
  String get cgDialogNameAliasLabel;

  /// No description provided for @cgDialogNameAliasHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Mamá, Juan'**
  String get cgDialogNameAliasHint;

  /// No description provided for @cgDialogRelIdLabel.
  ///
  /// In es, this message translates to:
  /// **'Relación / Identificador'**
  String get cgDialogRelIdLabel;

  /// No description provided for @cgDialogKinshipLabel.
  ///
  /// In es, this message translates to:
  /// **'Parentesco'**
  String get cgDialogKinshipLabel;

  /// No description provided for @cgDialogSpecifyRelLabel.
  ///
  /// In es, this message translates to:
  /// **'Especificar Relación'**
  String get cgDialogSpecifyRelLabel;

  /// No description provided for @cgDialogBloodOptLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Sangre (Opcional)'**
  String get cgDialogBloodOptLabel;

  /// No description provided for @cgDialogAllergiesOptLabel.
  ///
  /// In es, this message translates to:
  /// **'Alergias (Opcional)'**
  String get cgDialogAllergiesOptLabel;

  /// No description provided for @cgDialogAllergiesShortHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Penicilina'**
  String get cgDialogAllergiesShortHint;

  /// No description provided for @cgDialogLinkedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Perfil vinculado exitosamente'**
  String get cgDialogLinkedSuccess;

  /// No description provided for @cgDialogUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado exitosamente'**
  String get cgDialogUpdatedSuccess;

  /// No description provided for @cgDialogCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Perfil creado exitosamente'**
  String get cgDialogCreatedSuccess;

  /// No description provided for @cgDialogUserNotFound.
  ///
  /// In es, this message translates to:
  /// **'Usuario no encontrado.'**
  String get cgDialogUserNotFound;

  /// No description provided for @cgDialogCannotLinkOwn.
  ///
  /// In es, this message translates to:
  /// **'No puedes vincular tu propia cuenta.'**
  String get cgDialogCannotLinkOwn;

  /// No description provided for @onbPrevStepTooltip.
  ///
  /// In es, this message translates to:
  /// **'Paso anterior'**
  String get onbPrevStepTooltip;

  /// No description provided for @onbCloseTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar asistente'**
  String get onbCloseTooltip;

  /// No description provided for @onbRemovePhoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar foto'**
  String get onbRemovePhoto;

  /// No description provided for @onbWelcomeHeading.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a MedDue'**
  String get onbWelcomeHeading;

  /// No description provided for @onbWelcomeSub.
  ///
  /// In es, this message translates to:
  /// **'Tu asistente inteligente para no olvidar ninguna toma y cuidar de los tuyos.'**
  String get onbWelcomeSub;

  /// No description provided for @onbPillar1Title.
  ///
  /// In es, this message translates to:
  /// **'Puntualidad sin internet'**
  String get onbPillar1Title;

  /// No description provided for @onbPillar1Sub.
  ///
  /// In es, this message translates to:
  /// **'Alarmas exactas incluso sin señal o en modo avión.'**
  String get onbPillar1Sub;

  /// No description provided for @onbPillar2Title.
  ///
  /// In es, this message translates to:
  /// **'Privacidad médica blindada'**
  String get onbPillar2Title;

  /// No description provided for @onbPillar2Sub.
  ///
  /// In es, this message translates to:
  /// **'Tus tratamientos y recetas están protegidos y aislados.'**
  String get onbPillar2Sub;

  /// No description provided for @onbPillar3Title.
  ///
  /// In es, this message translates to:
  /// **'Personal, cuidador y mascotas'**
  String get onbPillar3Title;

  /// No description provided for @onbPillar3Sub.
  ///
  /// In es, this message translates to:
  /// **'Gestiona tus tomas o las de tus seres queridos en un solo lugar.'**
  String get onbPillar3Sub;

  /// No description provided for @onbMedicalNotice.
  ///
  /// In es, this message translates to:
  /// **'Aviso médico: MedDue es una herramienta de recordatorio y registro. No es un dispositivo médico ni sustituye el criterio de tu médico tratante.'**
  String get onbMedicalNotice;

  /// No description provided for @onbTermsPill.
  ///
  /// In es, this message translates to:
  /// **'Términos de Uso'**
  String get onbTermsPill;

  /// No description provided for @onbPrivacyPill.
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get onbPrivacyPill;

  /// No description provided for @onbAcceptPrefix.
  ///
  /// In es, this message translates to:
  /// **'He leído y acepto los '**
  String get onbAcceptPrefix;

  /// No description provided for @onbAcceptTermsLink.
  ///
  /// In es, this message translates to:
  /// **'Términos de Servicio'**
  String get onbAcceptTermsLink;

  /// No description provided for @onbAcceptAnd.
  ///
  /// In es, this message translates to:
  /// **' y la '**
  String get onbAcceptAnd;

  /// No description provided for @onbAcceptPrivacyLink.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get onbAcceptPrivacyLink;

  /// No description provided for @onbAcceptSuffix.
  ///
  /// In es, this message translates to:
  /// **' de MedDue.'**
  String get onbAcceptSuffix;

  /// No description provided for @onbTrustFooter.
  ///
  /// In es, this message translates to:
  /// **'Google Play • RGPD • Sin venta de datos médicos'**
  String get onbTrustFooter;

  /// No description provided for @onbPurposeHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué usarás MedDue?'**
  String get onbPurposeHeaderTitle;

  /// No description provided for @onbPurposeHeaderSub.
  ///
  /// In es, this message translates to:
  /// **'Adaptaremos los colores, la pantalla principal y las funciones a tu día a día.'**
  String get onbPurposeHeaderSub;

  /// No description provided for @onbPurposePersonalTitle.
  ///
  /// In es, this message translates to:
  /// **'Para mí (Uso Personal)'**
  String get onbPurposePersonalTitle;

  /// No description provided for @onbPurposePersonalSub.
  ///
  /// In es, this message translates to:
  /// **'Registra tus propios medicamentos, recetas y sigue tu adherencia diaria.'**
  String get onbPurposePersonalSub;

  /// No description provided for @onbPurposeCaregiverTitle.
  ///
  /// In es, this message translates to:
  /// **'Soy Cuidador / Familiar'**
  String get onbPurposeCaregiverTitle;

  /// No description provided for @onbPurposeCaregiverSub.
  ///
  /// In es, this message translates to:
  /// **'Gestiona las tomas de tus padres, hijos o pacientes en perfiles separados.'**
  String get onbPurposeCaregiverSub;

  /// No description provided for @onbCareTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de cuidado'**
  String get onbCareTypeLabel;

  /// No description provided for @onbCareTypeFamily.
  ///
  /// In es, this message translates to:
  /// **'Familiar'**
  String get onbCareTypeFamily;

  /// No description provided for @onbCareTypeClinical.
  ///
  /// In es, this message translates to:
  /// **'Clínico'**
  String get onbCareTypeClinical;

  /// No description provided for @onbPurposeAnimalTitle.
  ///
  /// In es, this message translates to:
  /// **'Mascotas y Animales'**
  String get onbPurposeAnimalTitle;

  /// No description provided for @onbPurposeAnimalSub.
  ///
  /// In es, this message translates to:
  /// **'Controla dosis, vacunas y tratamientos veterinarios de forma dedicada.'**
  String get onbPurposeAnimalSub;

  /// No description provided for @onbAnimalModeLabel.
  ///
  /// In es, this message translates to:
  /// **'Modalidad'**
  String get onbAnimalModeLabel;

  /// No description provided for @onbAnimalModeHome.
  ///
  /// In es, this message translates to:
  /// **'Hogar'**
  String get onbAnimalModeHome;

  /// No description provided for @onbAnimalModeVet.
  ///
  /// In es, this message translates to:
  /// **'Veterinaria'**
  String get onbAnimalModeVet;

  /// No description provided for @onbStyleHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'Elige tu estilo visual'**
  String get onbStyleHeaderTitle;

  /// No description provided for @onbStyleHeaderSub.
  ///
  /// In es, this message translates to:
  /// **'Así se verá tu pantalla de Recetas y la barra de navegación.'**
  String get onbStyleHeaderSub;

  /// No description provided for @onbStyleModern.
  ///
  /// In es, this message translates to:
  /// **'Moderna'**
  String get onbStyleModern;

  /// No description provided for @onbStyleClassic.
  ///
  /// In es, this message translates to:
  /// **'Clásica'**
  String get onbStyleClassic;

  /// No description provided for @onbStyleAccessible.
  ///
  /// In es, this message translates to:
  /// **'Accesible'**
  String get onbStyleAccessible;

  /// No description provided for @onbStyleModernDesc.
  ///
  /// In es, this message translates to:
  /// **'Barra flotante tipo cápsula y botón + integrado.'**
  String get onbStyleModernDesc;

  /// No description provided for @onbStyleClassicDesc.
  ///
  /// In es, this message translates to:
  /// **'Barra inferior sólida y botón + sobre la derecha.'**
  String get onbStyleClassicDesc;

  /// No description provided for @onbStyleAccessibleDesc.
  ///
  /// In es, this message translates to:
  /// **'Máxima legibilidad y confort táctil para uso diario sencillo.'**
  String get onbStyleAccessibleDesc;

  /// No description provided for @onbTagLargeText.
  ///
  /// In es, this message translates to:
  /// **'Texto grande'**
  String get onbTagLargeText;

  /// No description provided for @onbTagLargeButtons.
  ///
  /// In es, this message translates to:
  /// **'Botones amplios'**
  String get onbTagLargeButtons;

  /// No description provided for @onbTagHighContrast.
  ///
  /// In es, this message translates to:
  /// **'Alto contraste'**
  String get onbTagHighContrast;

  /// No description provided for @onbCalHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista de calendario'**
  String get onbCalHeaderTitle;

  /// No description provided for @onbCalHeaderSub.
  ///
  /// In es, this message translates to:
  /// **'Elige cuántos días ver a la vez en tu calendario de tomas.'**
  String get onbCalHeaderSub;

  /// No description provided for @onbCalWeekly.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get onbCalWeekly;

  /// No description provided for @onbCalBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Quincenal'**
  String get onbCalBiweekly;

  /// No description provided for @onbCalMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get onbCalMonthly;

  /// No description provided for @onbCalWeeklyDesc.
  ///
  /// In es, this message translates to:
  /// **'Muestra 1 semana y deja más espacio para tus dosis.'**
  String get onbCalWeeklyDesc;

  /// No description provided for @onbCalBiweeklyDesc.
  ///
  /// In es, this message translates to:
  /// **'Muestra 2 semanas seguidas para planificar mejor.'**
  String get onbCalBiweeklyDesc;

  /// No description provided for @onbCalMonthlyDesc.
  ///
  /// In es, this message translates to:
  /// **'Vista completa del mes con estados por cada día.'**
  String get onbCalMonthlyDesc;

  /// No description provided for @onbThemeHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'Tema de pantalla'**
  String get onbThemeHeaderTitle;

  /// No description provided for @onbThemeHeaderSub.
  ///
  /// In es, this message translates to:
  /// **'Ajusta el brillo de MedDue según tu preferencia o la hora del día.'**
  String get onbThemeHeaderSub;

  /// No description provided for @onbThemeLight.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get onbThemeLight;

  /// No description provided for @onbThemeDark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get onbThemeDark;

  /// No description provided for @onbThemeSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get onbThemeSystem;

  /// No description provided for @onbThemeLightDesc.
  ///
  /// In es, this message translates to:
  /// **'Superficies luminosas y frescas para usar de día.'**
  String get onbThemeLightDesc;

  /// No description provided for @onbThemeDarkDesc.
  ///
  /// In es, this message translates to:
  /// **'Descansa la vista en ambientes con poca luz.'**
  String get onbThemeDarkDesc;

  /// No description provided for @onbThemeSystemDesc.
  ///
  /// In es, this message translates to:
  /// **'Sigue el modo claro u oscuro configurado en tu móvil.'**
  String get onbThemeSystemDesc;

  /// No description provided for @onbRemHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo quieres tus avisos?'**
  String get onbRemHeaderTitle;

  /// No description provided for @onbRemHeaderSub.
  ///
  /// In es, this message translates to:
  /// **'Elige la intensidad de alerta para tus tomas.'**
  String get onbRemHeaderSub;

  /// No description provided for @onbRemAlarm.
  ///
  /// In es, this message translates to:
  /// **'Alarma'**
  String get onbRemAlarm;

  /// No description provided for @onbRemActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get onbRemActive;

  /// No description provided for @onbRemInfo.
  ///
  /// In es, this message translates to:
  /// **'Informativo'**
  String get onbRemInfo;

  /// No description provided for @onbRemAlarmDesc.
  ///
  /// In es, this message translates to:
  /// **'Suena en bucle como despertador y enciende la pantalla.'**
  String get onbRemAlarmDesc;

  /// No description provided for @onbRemActiveDesc.
  ///
  /// In es, this message translates to:
  /// **'Notificación interactiva para Tomar, Omitir o Aplazar.'**
  String get onbRemActiveDesc;

  /// No description provided for @onbRemInfoDesc.
  ///
  /// In es, this message translates to:
  /// **'Aviso discreto ideal si ya tienes una rutina fija diaria.'**
  String get onbRemInfoDesc;

  /// No description provided for @onbSnoozeLabel.
  ///
  /// In es, this message translates to:
  /// **'Aplazar:'**
  String get onbSnoozeLabel;

  /// No description provided for @onbHideNamesOnLock.
  ///
  /// In es, this message translates to:
  /// **'Ocultar nombres en bloqueo'**
  String get onbHideNamesOnLock;

  /// No description provided for @onbPermHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'Activa los permisos clave'**
  String get onbPermHeaderTitle;

  /// No description provided for @onbPermHeaderSub.
  ///
  /// In es, this message translates to:
  /// **'Para que tus recordatorios suenen puntuales incluso con el teléfono bloqueado.'**
  String get onbPermHeaderSub;

  /// No description provided for @onbPermAllReadyTitle.
  ///
  /// In es, this message translates to:
  /// **'Todo listo para avisarte a tiempo'**
  String get onbPermAllReadyTitle;

  /// No description provided for @onbPermAllReadySub.
  ///
  /// In es, this message translates to:
  /// **'Tus notificaciones y alarmas están configuradas correctamente.'**
  String get onbPermAllReadySub;

  /// No description provided for @onbPermQuickTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración rápida'**
  String get onbPermQuickTitle;

  /// No description provided for @onbPermQuickSub.
  ///
  /// In es, this message translates to:
  /// **'Concede los avisos básicos en un toque antes de ajustar opciones del sistema.'**
  String get onbPermQuickSub;

  /// No description provided for @onbPermRequestBtn.
  ///
  /// In es, this message translates to:
  /// **'Solicitar permisos del sistema'**
  String get onbPermRequestBtn;

  /// No description provided for @onbPermNotifTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get onbPermNotifTitle;

  /// No description provided for @onbPermNotifSub.
  ///
  /// In es, this message translates to:
  /// **'Recibe avisos puntuales y botones rápidos para tus tomas.'**
  String get onbPermNotifSub;

  /// No description provided for @onbPermNotifSubIos.
  ///
  /// In es, this message translates to:
  /// **'Recibe avisos puntuales y recordatorios de tus medicamentos.'**
  String get onbPermNotifSubIos;

  /// No description provided for @onbPermExactTitle.
  ///
  /// In es, this message translates to:
  /// **'Alarmas exactas'**
  String get onbPermExactTitle;

  /// No description provided for @onbPermExactSub.
  ///
  /// In es, this message translates to:
  /// **'Suena en el minuto exacto sin retrasos del sistema.'**
  String get onbPermExactSub;

  /// No description provided for @onbPermBatteryTitle.
  ///
  /// In es, this message translates to:
  /// **'Batería sin restricciones'**
  String get onbPermBatteryTitle;

  /// No description provided for @onbPermBatterySub.
  ///
  /// In es, this message translates to:
  /// **'Evita que el teléfono silencie MedDue en segundo plano.'**
  String get onbPermBatterySub;

  /// No description provided for @onbPermFullTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos a pantalla completa'**
  String get onbPermFullTitle;

  /// No description provided for @onbPermFullSub.
  ///
  /// In es, this message translates to:
  /// **'Enciende la pantalla como un despertador cuando llega una toma.'**
  String get onbPermFullSub;

  /// No description provided for @onbPermLaterHint.
  ///
  /// In es, this message translates to:
  /// **'Puedes continuar y ajustarlos más tarde desde Opciones.'**
  String get onbPermLaterHint;

  /// No description provided for @onbPermPillReady.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get onbPermPillReady;

  /// No description provided for @onbPermPillEnable.
  ///
  /// In es, this message translates to:
  /// **'Activar'**
  String get onbPermPillEnable;

  /// No description provided for @onbSummaryGreeting.
  ///
  /// In es, this message translates to:
  /// **'¡Todo listo, {name}!'**
  String onbSummaryGreeting(String name);

  /// No description provided for @onbSummarySub.
  ///
  /// In es, this message translates to:
  /// **'Toca cualquier fila si quieres ajustar un detalle antes de guardar.'**
  String get onbSummarySub;

  /// No description provided for @onbSummaryRowProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get onbSummaryRowProfile;

  /// No description provided for @onbSummaryRowPurpose.
  ///
  /// In es, this message translates to:
  /// **'Propósito'**
  String get onbSummaryRowPurpose;

  /// No description provided for @onbSummaryRowStyle.
  ///
  /// In es, this message translates to:
  /// **'Estilo'**
  String get onbSummaryRowStyle;

  /// No description provided for @onbSummaryRowCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get onbSummaryRowCalendar;

  /// No description provided for @onbSummaryRowTheme.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get onbSummaryRowTheme;

  /// No description provided for @onbSummaryRowAlerts.
  ///
  /// In es, this message translates to:
  /// **'Alertas'**
  String get onbSummaryRowAlerts;

  /// No description provided for @onbSummaryRowPerms.
  ///
  /// In es, this message translates to:
  /// **'Permisos'**
  String get onbSummaryRowPerms;

  /// No description provided for @onbSummaryPrivate.
  ///
  /// In es, this message translates to:
  /// **'Privado'**
  String get onbSummaryPrivate;

  /// No description provided for @onbSummaryVisible.
  ///
  /// In es, this message translates to:
  /// **'Visible'**
  String get onbSummaryVisible;

  /// No description provided for @onbSummaryPermsPending.
  ///
  /// In es, this message translates to:
  /// **'Pendientes por activar'**
  String get onbSummaryPermsPending;

  /// No description provided for @onbSummaryPermsActive.
  ///
  /// In es, this message translates to:
  /// **'Todos activos'**
  String get onbSummaryPermsActive;

  /// No description provided for @onbSummaryPermWarn.
  ///
  /// In es, this message translates to:
  /// **'Hay permisos de alerta pendientes. Toca aquí para activarlos cuando quieras.'**
  String get onbSummaryPermWarn;

  /// No description provided for @onbSummaryAnimalsPrefix.
  ///
  /// In es, this message translates to:
  /// **'Animales'**
  String get onbSummaryAnimalsPrefix;

  /// No description provided for @onbSummaryCaregiverPrefix.
  ///
  /// In es, this message translates to:
  /// **'Cuidador'**
  String get onbSummaryCaregiverPrefix;

  /// No description provided for @onbMockPlanToday.
  ///
  /// In es, this message translates to:
  /// **'Aquí está tu plan para este día'**
  String get onbMockPlanToday;

  /// No description provided for @onbMockSampleDate.
  ///
  /// In es, this message translates to:
  /// **'Jueves, 22 de oct'**
  String get onbMockSampleDate;

  /// No description provided for @onbMockSampleDateShort.
  ///
  /// In es, this message translates to:
  /// **'Jue, 22 de octubre'**
  String get onbMockSampleDateShort;

  /// No description provided for @onbMockSampleMonth.
  ///
  /// In es, this message translates to:
  /// **'octubre de 2026'**
  String get onbMockSampleMonth;

  /// No description provided for @onbMockDaySummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen del día'**
  String get onbMockDaySummary;

  /// No description provided for @onbMockStatPend.
  ///
  /// In es, this message translates to:
  /// **'PEND.'**
  String get onbMockStatPend;

  /// No description provided for @onbMockStatTaken.
  ///
  /// In es, this message translates to:
  /// **'TOMADAS'**
  String get onbMockStatTaken;

  /// No description provided for @onbMockStatAdh.
  ///
  /// In es, this message translates to:
  /// **'ADHER.'**
  String get onbMockStatAdh;

  /// No description provided for @onbMockDosesOfDay.
  ///
  /// In es, this message translates to:
  /// **'Dosis del día'**
  String get onbMockDosesOfDay;

  /// No description provided for @onbMockMedsOfDay.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos del día'**
  String get onbMockMedsOfDay;

  /// No description provided for @onbMockDoseProgress.
  ///
  /// In es, this message translates to:
  /// **'3 de 5 dosis'**
  String get onbMockDoseProgress;

  /// No description provided for @onbMockDoseDetail1.
  ///
  /// In es, this message translates to:
  /// **'Cada 8h • 1 Emulsión'**
  String get onbMockDoseDetail1;

  /// No description provided for @onbMockDoseDetail2.
  ///
  /// In es, this message translates to:
  /// **'Cada 8h • 1 Sobre'**
  String get onbMockDoseDetail2;

  /// No description provided for @onbMockOverallPerf.
  ///
  /// In es, this message translates to:
  /// **'Tu desempeño general'**
  String get onbMockOverallPerf;

  /// No description provided for @onbMockDoseRatio.
  ///
  /// In es, this message translates to:
  /// **'211 / 337 dosis'**
  String get onbMockDoseRatio;

  /// No description provided for @onbMockOnTimeDesc.
  ///
  /// In es, this message translates to:
  /// **'Dosis tomadas a tiempo'**
  String get onbMockOnTimeDesc;

  /// No description provided for @onbMockClinicalGoal.
  ///
  /// In es, this message translates to:
  /// **'Meta clínica: 80%'**
  String get onbMockClinicalGoal;

  /// No description provided for @onbMockCapTaken.
  ///
  /// In es, this message translates to:
  /// **'63% a tiempo'**
  String get onbMockCapTaken;

  /// No description provided for @onbMockCapMissed.
  ///
  /// In es, this message translates to:
  /// **'33% sin tomar'**
  String get onbMockCapMissed;

  /// No description provided for @onbMockCapSnoozed.
  ///
  /// In es, this message translates to:
  /// **'Pospuestas'**
  String get onbMockCapSnoozed;

  /// No description provided for @onbMockCapNotified.
  ///
  /// In es, this message translates to:
  /// **'Por confirmar'**
  String get onbMockCapNotified;

  /// No description provided for @onbMockZeroDays.
  ///
  /// In es, this message translates to:
  /// **'0 días'**
  String get onbMockZeroDays;

  /// No description provided for @onbMockNoStreak.
  ///
  /// In es, this message translates to:
  /// **'Sin racha'**
  String get onbMockNoStreak;

  /// No description provided for @onbMockMorningMiss.
  ///
  /// In es, this message translates to:
  /// **'Olvidos matutinos'**
  String get onbMockMorningMiss;

  /// No description provided for @onbMockViewAnalysis.
  ///
  /// In es, this message translates to:
  /// **'Ver análisis →'**
  String get onbMockViewAnalysis;

  /// No description provided for @onbMockIntWeek.
  ///
  /// In es, this message translates to:
  /// **'Sem'**
  String get onbMockIntWeek;

  /// No description provided for @onbMockIntMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get onbMockIntMonth;

  /// No description provided for @onbMockIntYear.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get onbMockIntYear;

  /// No description provided for @onbMockIntAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get onbMockIntAll;

  /// No description provided for @onbMockNavRx.
  ///
  /// In es, this message translates to:
  /// **'Receta'**
  String get onbMockNavRx;

  /// No description provided for @onbMockNavCal.
  ///
  /// In es, this message translates to:
  /// **'Cal.'**
  String get onbMockNavCal;

  /// No description provided for @onbMockNavProg.
  ///
  /// In es, this message translates to:
  /// **'Prog.'**
  String get onbMockNavProg;

  /// No description provided for @onbMockAlarmBanner.
  ///
  /// In es, this message translates to:
  /// **'ALARMA DE MEDICAMENTO'**
  String get onbMockAlarmBanner;

  /// No description provided for @onbMockHiddenTitle.
  ///
  /// In es, this message translates to:
  /// **'Medicamento programado'**
  String get onbMockHiddenTitle;

  /// No description provided for @onbMockHiddenSub.
  ///
  /// In es, this message translates to:
  /// **'Oculto por privacidad'**
  String get onbMockHiddenSub;

  /// No description provided for @onbMockMedDetail.
  ///
  /// In es, this message translates to:
  /// **'1 tableta • Hora de tu toma'**
  String get onbMockMedDetail;

  /// No description provided for @onbMockTakeDose.
  ///
  /// In es, this message translates to:
  /// **'Tomar Dosis'**
  String get onbMockTakeDose;

  /// No description provided for @onbMockSnoozeBtn.
  ///
  /// In es, this message translates to:
  /// **'Aplazar {minutes}m'**
  String onbMockSnoozeBtn(int minutes);

  /// No description provided for @onbMockNow.
  ///
  /// In es, this message translates to:
  /// **'ahora'**
  String get onbMockNow;

  /// No description provided for @loadingUserData.
  ///
  /// In es, this message translates to:
  /// **'Cargando datos del usuario...'**
  String get loadingUserData;

  /// No description provided for @registerTermsPrefix.
  ///
  /// In es, this message translates to:
  /// **'Al registrarte, podrás personalizar tu experiencia y aceptar los '**
  String get registerTermsPrefix;

  /// No description provided for @registerTermsAnd.
  ///
  /// In es, this message translates to:
  /// **' y la '**
  String get registerTermsAnd;

  /// No description provided for @registerGoogleUnexpectedError.
  ///
  /// In es, this message translates to:
  /// **'Error inesperado al registrarse con Google: {error}'**
  String registerGoogleUnexpectedError(String error);

  /// No description provided for @authNoActiveSession.
  ///
  /// In es, this message translates to:
  /// **'No hay ninguna sesión activa.'**
  String get authNoActiveSession;

  /// No description provided for @authSignInError.
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar sesión: {error}'**
  String authSignInError(String error);

  /// No description provided for @authSignUpError.
  ///
  /// In es, this message translates to:
  /// **'Error al crear la cuenta: {error}'**
  String authSignUpError(String error);

  /// No description provided for @authSignOutError.
  ///
  /// In es, this message translates to:
  /// **'Error al cerrar sesión: {error}'**
  String authSignOutError(String error);

  /// No description provided for @authGoogleCancelled.
  ///
  /// In es, this message translates to:
  /// **'Inicio de sesión con Google cancelado o sin respuesta.'**
  String get authGoogleCancelled;

  /// No description provided for @authGoogleReauthCancelled.
  ///
  /// In es, this message translates to:
  /// **'Reautenticación con Google cancelada.'**
  String get authGoogleReauthCancelled;

  /// No description provided for @authGoogleReauthError.
  ///
  /// In es, this message translates to:
  /// **'Error de reautenticación con Google: {error}'**
  String authGoogleReauthError(String error);

  /// No description provided for @authGoogleNoToken.
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener el token de Google. Verifica Play Services y configuración OAuth/SHA-1 en Firebase.'**
  String get authGoogleNoToken;

  /// No description provided for @authGoogleDevError.
  ///
  /// In es, this message translates to:
  /// **'Google Sign-In rechazado (Error 10 / DEVELOPER_ERROR). Falta registrar la huella SHA-1 o SHA-256 en Firebase Console para com.meditime.app.'**
  String get authGoogleDevError;

  /// No description provided for @authGoogleUnexpectedError.
  ///
  /// In es, this message translates to:
  /// **'Error inesperado al iniciar sesión con Google: {error}'**
  String authGoogleUnexpectedError(String error);

  /// No description provided for @authGoogleSignInError.
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar sesión con Google: {error}'**
  String authGoogleSignInError(String error);

  /// No description provided for @authGoogleAuthError.
  ///
  /// In es, this message translates to:
  /// **'Error de autenticación con Google'**
  String get authGoogleAuthError;

  /// No description provided for @authWrongPasswordReauth.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta. Por favor, verifica tus credenciales.'**
  String get authWrongPasswordReauth;

  /// No description provided for @authDeleteAccountError.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la cuenta: {error}'**
  String authDeleteAccountError(String error);

  /// No description provided for @authDeleteAccountCodeError.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la cuenta ({code}): {message}'**
  String authDeleteAccountCodeError(String code, String message);

  /// No description provided for @authGenericPlatformError.
  ///
  /// In es, this message translates to:
  /// **'Error de plataforma'**
  String get authGenericPlatformError;

  /// No description provided for @authGenericFailure.
  ///
  /// In es, this message translates to:
  /// **'Fallo de autenticación'**
  String get authGenericFailure;

  /// No description provided for @midiReportTitle.
  ///
  /// In es, this message translates to:
  /// **'Reportar error en Midi'**
  String get midiReportTitle;

  /// No description provided for @midiReportSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu reporte nos ayuda a mejorar la precisión y seguridad.'**
  String get midiReportSubtitle;

  /// No description provided for @midiReportQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Qué salió mal?'**
  String get midiReportQuestion;

  /// No description provided for @midiReportDetailsLabel.
  ///
  /// In es, this message translates to:
  /// **'Detalles adicionales (opcional)'**
  String get midiReportDetailsLabel;

  /// No description provided for @midiReportDetailsHint.
  ///
  /// In es, this message translates to:
  /// **'Describe brevemente qué ocurrió o qué esperabas...'**
  String get midiReportDetailsHint;

  /// No description provided for @midiReportSubmitButton.
  ///
  /// In es, this message translates to:
  /// **'Enviar reporte'**
  String get midiReportSubmitButton;

  /// No description provided for @midiReportErrorSnack.
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar el reporte. Verifica tu conexión e inténtalo de nuevo.'**
  String get midiReportErrorSnack;

  /// No description provided for @midiReportSuccessSnack.
  ///
  /// In es, this message translates to:
  /// **'¡Gracias! Recibimos tu reporte sobre Midi.'**
  String get midiReportSuccessSnack;

  /// No description provided for @midiCatIncorrectInfo.
  ///
  /// In es, this message translates to:
  /// **'Información incorrecta'**
  String get midiCatIncorrectInfo;

  /// No description provided for @midiCatDoseError.
  ///
  /// In es, this message translates to:
  /// **'Error de dosis / horario'**
  String get midiCatDoseError;

  /// No description provided for @midiCatVoiceIssue.
  ///
  /// In es, this message translates to:
  /// **'Problema de voz'**
  String get midiCatVoiceIssue;

  /// No description provided for @midiCatAppBug.
  ///
  /// In es, this message translates to:
  /// **'Falla de la app'**
  String get midiCatAppBug;

  /// No description provided for @midiCatOther.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get midiCatOther;

  /// No description provided for @chatBubbleStopTooltip.
  ///
  /// In es, this message translates to:
  /// **'Detener'**
  String get chatBubbleStopTooltip;

  /// No description provided for @chatBubbleListenTooltip.
  ///
  /// In es, this message translates to:
  /// **'Escuchar'**
  String get chatBubbleListenTooltip;

  /// No description provided for @chatBubbleStopLabel.
  ///
  /// In es, this message translates to:
  /// **'Detener lectura de voz'**
  String get chatBubbleStopLabel;

  /// No description provided for @chatBubbleListenLabel.
  ///
  /// In es, this message translates to:
  /// **'Escuchar respuesta'**
  String get chatBubbleListenLabel;

  /// No description provided for @chatBubbleRegenerateTooltip.
  ///
  /// In es, this message translates to:
  /// **'Regenerar'**
  String get chatBubbleRegenerateTooltip;

  /// No description provided for @chatBubbleRegenerateLabel.
  ///
  /// In es, this message translates to:
  /// **'Regenerar respuesta'**
  String get chatBubbleRegenerateLabel;

  /// No description provided for @chatBubbleReportTooltip.
  ///
  /// In es, this message translates to:
  /// **'Reportar error'**
  String get chatBubbleReportTooltip;

  /// No description provided for @chatBubbleReportLabel.
  ///
  /// In es, this message translates to:
  /// **'Reportar error en respuesta'**
  String get chatBubbleReportLabel;

  /// No description provided for @chatBubbleCopiedTooltip.
  ///
  /// In es, this message translates to:
  /// **'Copiado'**
  String get chatBubbleCopiedTooltip;

  /// No description provided for @chatBubbleCopyTooltip.
  ///
  /// In es, this message translates to:
  /// **'Copiar'**
  String get chatBubbleCopyTooltip;

  /// No description provided for @chatBubbleCopyLabel.
  ///
  /// In es, this message translates to:
  /// **'Copiar mensaje'**
  String get chatBubbleCopyLabel;

  /// No description provided for @chatHistoryBackTooltip.
  ///
  /// In es, this message translates to:
  /// **'Volver al chat'**
  String get chatHistoryBackTooltip;

  /// No description provided for @chatHistoryTooltip.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get chatHistoryTooltip;

  /// No description provided for @chatHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial de Chats'**
  String get chatHistoryTitle;

  /// No description provided for @chatHistorySearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar en el historial...'**
  String get chatHistorySearchHint;

  /// No description provided for @chatHistoryLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver tu historial.'**
  String get chatHistoryLoginRequired;

  /// No description provided for @chatHistoryEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay chats anteriores.'**
  String get chatHistoryEmpty;

  /// No description provided for @chatHistoryNoMatches.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron coincidencias.'**
  String get chatHistoryNoMatches;

  /// No description provided for @chatHistoryUntitled.
  ///
  /// In es, this message translates to:
  /// **'Sin título'**
  String get chatHistoryUntitled;

  /// No description provided for @chatHistoryDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar chat'**
  String get chatHistoryDeleteTitle;

  /// No description provided for @chatHistoryDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres eliminar esta conversación?'**
  String get chatHistoryDeleteConfirm;

  /// No description provided for @chatHistoryNewChat.
  ///
  /// In es, this message translates to:
  /// **'Nuevo Chat'**
  String get chatHistoryNewChat;

  /// No description provided for @chatMidiSpeaking.
  ///
  /// In es, this message translates to:
  /// **'Midi está hablando...'**
  String get chatMidiSpeaking;

  /// No description provided for @chatRecordingStartError.
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar grabación: {error}'**
  String chatRecordingStartError(String error);

  /// No description provided for @chatTranscribeError.
  ///
  /// In es, this message translates to:
  /// **'Error al transcribir: {error}'**
  String chatTranscribeError(String error);

  /// No description provided for @chatSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar: {error}'**
  String chatSaveError(String error);

  /// No description provided for @chatErrMissingGroqKey.
  ///
  /// In es, this message translates to:
  /// **'Falta configurar la clave de Groq API (--dart-define=GROQ_API_KEY=tu_clave).'**
  String get chatErrMissingGroqKey;

  /// No description provided for @chatErrInvalidGroqKey.
  ///
  /// In es, this message translates to:
  /// **'La clave de Groq no es válida o expiró (Error 401). Verifica tu clave en console.groq.com.'**
  String get chatErrInvalidGroqKey;

  /// No description provided for @chatErrTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El mensaje fue demasiado extenso (Error 413). Intenta con una pregunta más corta o inicia una nueva conversación para limpiar el contexto.'**
  String get chatErrTooLarge;

  /// No description provided for @chatErrRateLimit.
  ///
  /// In es, this message translates to:
  /// **'Se alcanzó el límite gratuito temporal de Groq (Error 429). Espera un minuto e inténtalo nuevamente.'**
  String get chatErrRateLimit;

  /// No description provided for @chatErrModelNotFound.
  ///
  /// In es, this message translates to:
  /// **'El modelo de IA solicitado no está disponible temporalmente en tu cuenta de Groq (Error 404).'**
  String get chatErrModelNotFound;

  /// No description provided for @chatErrTimeout.
  ///
  /// In es, this message translates to:
  /// **'La respuesta tardó demasiado. Verifica tu conexión a internet e inténtalo de nuevo.'**
  String get chatErrTimeout;

  /// No description provided for @chatErrGeneric.
  ///
  /// In es, this message translates to:
  /// **'No fue posible generar una respuesta. Detalle técnico: {error}'**
  String chatErrGeneric(String error);

  /// No description provided for @chatQuotaExceededTitle.
  ///
  /// In es, this message translates to:
  /// **'Límite diario alcanzado'**
  String get chatQuotaExceededTitle;

  /// No description provided for @chatQuotaExceededPremium.
  ///
  /// In es, this message translates to:
  /// **'Has alcanzado el límite de seguridad de {limit} consultas diarias con Midi. Tu cuota se reiniciará automáticamente a las 00:00.'**
  String chatQuotaExceededPremium(int limit);

  /// No description provided for @chatQuotaExceededFree.
  ///
  /// In es, this message translates to:
  /// **'Has completado tus {freeLimit} consultas diarias gratuitas con Midi. Tu cuota se renovará automáticamente a medianoche.\n\nPuedes actualizar a MedDue Premium para disfrutar de hasta {premiumLimit} consultas diarias y respuestas prioritarias.'**
  String chatQuotaExceededFree(int freeLimit, int premiumLimit);

  /// No description provided for @chatQuotaUnderstood.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get chatQuotaUnderstood;

  /// No description provided for @chatQuotaViewPremium.
  ///
  /// In es, this message translates to:
  /// **'Ver Planes Premium'**
  String get chatQuotaViewPremium;

  /// No description provided for @chatQuotaSourceExpanded.
  ///
  /// In es, this message translates to:
  /// **'consultas ampliadas con el asistente de IA Midi'**
  String get chatQuotaSourceExpanded;

  /// No description provided for @chatQuotaSourceUpTo.
  ///
  /// In es, this message translates to:
  /// **'hasta {limit} consultas diarias con el asistente Midi'**
  String chatQuotaSourceUpTo(int limit);

  /// No description provided for @chatLimitsBadgeFree.
  ///
  /// In es, this message translates to:
  /// **'Gratuito'**
  String get chatLimitsBadgeFree;

  /// No description provided for @chatLimitsTitle.
  ///
  /// In es, this message translates to:
  /// **'Límites de uso y configuración rápida'**
  String get chatLimitsTitle;

  /// No description provided for @chatLimitsUsedToday.
  ///
  /// In es, this message translates to:
  /// **'Consultas utilizadas hoy'**
  String get chatLimitsUsedToday;

  /// No description provided for @chatLimitsAvailable.
  ///
  /// In es, this message translates to:
  /// **'{count} consultas disponibles'**
  String chatLimitsAvailable(int count);

  /// No description provided for @chatLimitsResetAt.
  ///
  /// In es, this message translates to:
  /// **'Reinicia a las 00:00'**
  String get chatLimitsResetAt;

  /// No description provided for @chatLimitsUpgradeButton.
  ///
  /// In es, this message translates to:
  /// **'Ampliar límite con Premium'**
  String get chatLimitsUpgradeButton;

  /// No description provided for @chatLimitsStyleLabel.
  ///
  /// In es, this message translates to:
  /// **'Estilo de respuesta'**
  String get chatLimitsStyleLabel;

  /// No description provided for @chatLimitsVoiceTitle.
  ///
  /// In es, this message translates to:
  /// **'Voz neuronal y velocidad'**
  String get chatLimitsVoiceTitle;

  /// No description provided for @chatLimitsVoiceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige y prueba las voces disponibles'**
  String get chatLimitsVoiceSubtitle;

  /// No description provided for @chatLimitsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Límites y configuración de Midi ({remaining}/{limit} disponibles)'**
  String chatLimitsTooltip(int remaining, int limit);

  /// No description provided for @chatBannerPetAssisting.
  ///
  /// In es, this message translates to:
  /// **'Modo Mascotas • Asistiendo a {name} ({species}{weight})'**
  String chatBannerPetAssisting(String name, String species, String weight);

  /// No description provided for @chatBannerPetDefaultSpecies.
  ///
  /// In es, this message translates to:
  /// **'Mascota'**
  String get chatBannerPetDefaultSpecies;

  /// No description provided for @chatBannerPetGeneral.
  ///
  /// In es, this message translates to:
  /// **'Modo Mascotas • Vista General ({count} mascotas registradas)'**
  String chatBannerPetGeneral(int count);

  /// No description provided for @chatBannerModeClinical.
  ///
  /// In es, this message translates to:
  /// **'Modo Clínico'**
  String get chatBannerModeClinical;

  /// No description provided for @chatBannerModeCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Modo Cuidador'**
  String get chatBannerModeCaregiver;

  /// No description provided for @chatBannerPatient.
  ///
  /// In es, this message translates to:
  /// **'{mode} • Paciente: {name}{extra}'**
  String chatBannerPatient(String mode, String name, String extra);

  /// No description provided for @chatBannerRoomShort.
  ///
  /// In es, this message translates to:
  /// **'Hab. {room}'**
  String chatBannerRoomShort(String room);

  /// No description provided for @chatBannerCaregiverGeneral.
  ///
  /// In es, this message translates to:
  /// **'{mode} • Vista General ({count} pacientes a cargo)'**
  String chatBannerCaregiverGeneral(String mode, int count);

  /// No description provided for @chatWelcomeAnimalProfile.
  ///
  /// In es, this message translates to:
  /// **'¡Hola! Soy Midi, tu asistente veterinario de MedDue 🐾. Te ayudo a organizar los tratamientos de **{name}**{species}, consultar cuándo finaliza cada medicación, recordar las dosis prescritas por su veterinario y prevenir intoxicaciones con alimentos o fármacos humanos peligrosos. ¿En qué te ayudo hoy?'**
  String chatWelcomeAnimalProfile(String name, String species);

  /// No description provided for @chatWelcomeAnimalGeneral.
  ///
  /// In es, this message translates to:
  /// **'¡Hola! Soy Midi, tu asistente veterinario en la **vista general** 🐾{countText}. Te ayudo a supervisar los tratamientos de todas tus mascotas, saber cuándo termina el tratamiento de cada una y cuidar su salud sin confusiones. ¿Sobre qué mascota o dosis deseas consultar?'**
  String chatWelcomeAnimalGeneral(String countText);

  /// No description provided for @chatWelcomeAnimalCount.
  ///
  /// In es, this message translates to:
  /// **' ({count} mascotas registradas)'**
  String chatWelcomeAnimalCount(int count);

  /// No description provided for @chatWelcomeCaregiverProfile.
  ///
  /// In es, this message translates to:
  /// **'¡Hola! Soy Midi, tu asistente de cuidado de MedDue 🩺. Estoy enfocado en los tratamientos y seguridad de **{name}**{room}. Te asisto verificando dosis según los 5 correctos, alertándote de alergias y consultando cuándo termina cada tratamiento. ¿En qué te colaboro hoy?'**
  String chatWelcomeCaregiverProfile(String name, String room);

  /// No description provided for @chatWelcomeCaregiverGeneral.
  ///
  /// In es, this message translates to:
  /// **'¡Hola! Soy Midi, tu asistente de cuidado en la **vista general de pacientes** 🩺{countText}. Supervisas múltiples pacientes y te ayudo a organizar sus tomas, revisar qué dosis tocan hoy por paciente y saber cuándo finalizan sus tratamientos. ¿En qué te asisto hoy?'**
  String chatWelcomeCaregiverGeneral(String countText);

  /// No description provided for @chatWelcomeCaregiverCount.
  ///
  /// In es, this message translates to:
  /// **' ({count} pacientes asignados)'**
  String chatWelcomeCaregiverCount(int count);

  /// No description provided for @chatDisclaimerAnimal.
  ///
  /// In es, this message translates to:
  /// **'Midi no reemplaza la consulta con un médico veterinario colegiado. Ante sospecha de intoxicación por fármacos humanos o emergencias, acude de inmediato a una clínica veterinaria.'**
  String get chatDisclaimerAnimal;

  /// No description provided for @chatDisclaimerCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Midi es un asistente de apoyo al cuidado. La administración de medicamentos debe ser verificada según las prescripciones médicas y la regla de los 5 correctos.'**
  String get chatDisclaimerCaregiver;

  /// No description provided for @chatQuickPlanOf.
  ///
  /// In es, this message translates to:
  /// **'Plan de {name}'**
  String chatQuickPlanOf(String name);

  /// No description provided for @chatQuickDosesSchedules.
  ///
  /// In es, this message translates to:
  /// **'Dosis y horarios'**
  String get chatQuickDosesSchedules;

  /// No description provided for @chatPromptPetActive.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son los tratamientos activos de {name}?'**
  String chatPromptPetActive(String name);

  /// No description provided for @chatQuickWhenEndsShort.
  ///
  /// In es, this message translates to:
  /// **'Días restantes y fin'**
  String get chatQuickWhenEndsShort;

  /// No description provided for @chatPromptPetWhenEnds.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo va a terminar el tratamiento de {name} y cuántos días faltan?'**
  String chatPromptPetWhenEnds(String name);

  /// No description provided for @chatQuickDoseByWeightTitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis por peso'**
  String get chatQuickDoseByWeightTitle;

  /// No description provided for @chatQuickDoseByWeightSub.
  ///
  /// In es, this message translates to:
  /// **'Cálculo para {name}'**
  String chatQuickDoseByWeightSub(String name);

  /// No description provided for @chatPromptPetDoseWeight.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo se calculan las dosis por peso para {name} y por qué es peligroso asumir dosis humanas?'**
  String chatPromptPetDoseWeight(String name);

  /// No description provided for @chatQuickToxicDrugsTitle.
  ///
  /// In es, this message translates to:
  /// **'Fármacos tóxicos'**
  String get chatQuickToxicDrugsTitle;

  /// No description provided for @chatQuickToxicDrugsSub.
  ///
  /// In es, this message translates to:
  /// **'Peligros para mascotas'**
  String get chatQuickToxicDrugsSub;

  /// No description provided for @chatPromptToxicDrugs.
  ///
  /// In es, this message translates to:
  /// **'¿Qué medicamentos humanos comunes son tóxicos o mortales para perros y gatos?'**
  String get chatPromptToxicDrugs;

  /// No description provided for @chatQuickTreatmentsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos'**
  String get chatQuickTreatmentsTitle;

  /// No description provided for @chatQuickAllPetsSub.
  ///
  /// In es, this message translates to:
  /// **'Ver todas las mascotas'**
  String get chatQuickAllPetsSub;

  /// No description provided for @chatPromptAllPetsActive.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son los tratamientos activos de cada una de mis mascotas?'**
  String get chatPromptAllPetsActive;

  /// No description provided for @chatQuickWhenTheyEndTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo terminan?'**
  String get chatQuickWhenTheyEndTitle;

  /// No description provided for @chatQuickEndPerPetSub.
  ///
  /// In es, this message translates to:
  /// **'Fin por mascota'**
  String get chatQuickEndPerPetSub;

  /// No description provided for @chatPromptAllPetsWhenEnds.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo finaliza el tratamiento de cada una de mis mascotas y cuántos días le quedan a cada una?'**
  String get chatPromptAllPetsWhenEnds;

  /// No description provided for @chatQuickToxicDrugsDeadlySub.
  ///
  /// In es, this message translates to:
  /// **'Peligros mortales'**
  String get chatQuickToxicDrugsDeadlySub;

  /// No description provided for @chatQuickForbiddenFoodsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alimentos prohibidos'**
  String get chatQuickForbiddenFoodsTitle;

  /// No description provided for @chatQuickForbiddenFoodsSub.
  ///
  /// In es, this message translates to:
  /// **'Comidas y plantas tóxicas'**
  String get chatQuickForbiddenFoodsSub;

  /// No description provided for @chatPromptForbiddenFoods.
  ///
  /// In es, this message translates to:
  /// **'¿Qué alimentos y plantas habituales en el hogar son tóxicos para perros y gatos?'**
  String get chatPromptForbiddenFoods;

  /// No description provided for @chatQuickMedsSchedulesSub.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos y horarios'**
  String get chatQuickMedsSchedulesSub;

  /// No description provided for @chatPromptPatientActive.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son los tratamientos y horarios programados para {name}?'**
  String chatPromptPatientActive(String name);

  /// No description provided for @chatPromptPatientWhenEnds.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo finaliza el tratamiento de {name} y cuántos días le faltan?'**
  String chatPromptPatientWhenEnds(String name);

  /// No description provided for @chatQuickFiveRightsTitle.
  ///
  /// In es, this message translates to:
  /// **'Los 5 correctos'**
  String get chatQuickFiveRightsTitle;

  /// No description provided for @chatQuickFiveRightsSub.
  ///
  /// In es, this message translates to:
  /// **'Seguridad en administración'**
  String get chatQuickFiveRightsSub;

  /// No description provided for @chatPromptFiveRightsPatient.
  ///
  /// In es, this message translates to:
  /// **'Recuérdame la regla de los 5 correctos para la administración segura de medicamentos a {name}.'**
  String chatPromptFiveRightsPatient(String name);

  /// No description provided for @chatQuickAlertsCareTitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas y cuidados'**
  String get chatQuickAlertsCareTitle;

  /// No description provided for @chatQuickAlertsCareSub.
  ///
  /// In es, this message translates to:
  /// **'Alergias y notas'**
  String get chatQuickAlertsCareSub;

  /// No description provided for @chatPromptPatientAlerts.
  ///
  /// In es, this message translates to:
  /// **'¿Qué precauciones y posibles alergias debo vigilar con los tratamientos de {name}?'**
  String chatPromptPatientAlerts(String name);

  /// No description provided for @chatQuickPatientDosesTitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis de pacientes'**
  String get chatQuickPatientDosesTitle;

  /// No description provided for @chatQuickTodaySummarySub.
  ///
  /// In es, this message translates to:
  /// **'Resumen de hoy'**
  String get chatQuickTodaySummarySub;

  /// No description provided for @chatPromptPatientsDosesToday.
  ///
  /// In es, this message translates to:
  /// **'¿Cuáles son las dosis programadas para hoy agrupadas por paciente?'**
  String get chatPromptPatientsDosesToday;

  /// No description provided for @chatQuickEndPerPatientSub.
  ///
  /// In es, this message translates to:
  /// **'Fin de tratamiento por paciente'**
  String get chatQuickEndPerPatientSub;

  /// No description provided for @chatPromptPatientsWhenEnds.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo termina el tratamiento de cada paciente y cuántos días restan para cada uno?'**
  String get chatPromptPatientsWhenEnds;

  /// No description provided for @chatQuickClinicalSafetySub.
  ///
  /// In es, this message translates to:
  /// **'Seguridad clínica'**
  String get chatQuickClinicalSafetySub;

  /// No description provided for @chatPromptFiveRightsGeneral.
  ///
  /// In es, this message translates to:
  /// **'Recuérdame la regla de los 5 correctos para la administración segura de medicamentos.'**
  String get chatPromptFiveRightsGeneral;

  /// No description provided for @chatQuickDoseLogTitle.
  ///
  /// In es, this message translates to:
  /// **'Registro de tomas'**
  String get chatQuickDoseLogTitle;

  /// No description provided for @chatQuickPendingPerPatientSub.
  ///
  /// In es, this message translates to:
  /// **'Pendientes por paciente'**
  String get chatQuickPendingPerPatientSub;

  /// No description provided for @chatPromptPatientsPending.
  ///
  /// In es, this message translates to:
  /// **'¿Qué dosis de hoy están marcadas como tomadas o pendientes según cada paciente?'**
  String get chatPromptPatientsPending;

  /// No description provided for @editTreatScheduleAdjusted.
  ///
  /// In es, this message translates to:
  /// **'Horario ajustado. Primera toma programada a las {time}.'**
  String editTreatScheduleAdjusted(String time);

  /// No description provided for @editTreatUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar el tratamiento: {error}'**
  String editTreatUpdateError(String error);

  /// No description provided for @editTreatSectionMed.
  ///
  /// In es, this message translates to:
  /// **'Medicamento'**
  String get editTreatSectionMed;

  /// No description provided for @editTreatMedNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre del medicamento'**
  String get editTreatMedNameLabel;

  /// No description provided for @editTreatPresentationLabel.
  ///
  /// In es, this message translates to:
  /// **'Presentación'**
  String get editTreatPresentationLabel;

  /// No description provided for @editTreatSectionDoses.
  ///
  /// In es, this message translates to:
  /// **'Dosis y Horarios'**
  String get editTreatSectionDoses;

  /// No description provided for @editTreatDosesPerDay.
  ///
  /// In es, this message translates to:
  /// **'{count} dosis al día'**
  String editTreatDosesPerDay(int count);

  /// No description provided for @editTreatDosePerIntakeTitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis por toma'**
  String get editTreatDosePerIntakeTitle;

  /// No description provided for @editTreatDosePerIntakeSub.
  ///
  /// In es, this message translates to:
  /// **'Cantidad administrada en cada horario'**
  String get editTreatDosePerIntakeSub;

  /// No description provided for @editTreatFrequencyLabel.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia entre tomas'**
  String get editTreatFrequencyLabel;

  /// No description provided for @editTreatEveryHours.
  ///
  /// In es, this message translates to:
  /// **'Cada {hours} h'**
  String editTreatEveryHours(int hours);

  /// No description provided for @editTreatOther.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get editTreatOther;

  /// No description provided for @editTreatCustomIntervalLabel.
  ///
  /// In es, this message translates to:
  /// **'Intervalo en horas'**
  String get editTreatCustomIntervalLabel;

  /// No description provided for @editTreatCustomIntervalHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 5'**
  String get editTreatCustomIntervalHint;

  /// No description provided for @editTreatCustomIntervalSuffix.
  ///
  /// In es, this message translates to:
  /// **'horas'**
  String get editTreatCustomIntervalSuffix;

  /// No description provided for @editTreatScheduledHeader.
  ///
  /// In es, this message translates to:
  /// **'Horario de dosis programadas'**
  String get editTreatScheduledHeader;

  /// No description provided for @editTreatTapToAdjust.
  ///
  /// In es, this message translates to:
  /// **'Toca para ajustar'**
  String get editTreatTapToAdjust;

  /// No description provided for @editTreatDoseNumber.
  ///
  /// In es, this message translates to:
  /// **'Dosis {number}'**
  String editTreatDoseNumber(int number);

  /// No description provided for @editTreatSectionDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración del Tratamiento'**
  String get editTreatSectionDuration;

  /// No description provided for @editTreatContinuousTitle.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento continuo / indefinido'**
  String get editTreatContinuousTitle;

  /// No description provided for @editTreatContinuousSub.
  ///
  /// In es, this message translates to:
  /// **'Para medicamentos crónicos o sin fecha de término fija'**
  String get editTreatContinuousSub;

  /// No description provided for @editTreatQuantityLabel.
  ///
  /// In es, this message translates to:
  /// **'Cantidad'**
  String get editTreatQuantityLabel;

  /// No description provided for @editTreatUnitLabel.
  ///
  /// In es, this message translates to:
  /// **'Unidad'**
  String get editTreatUnitLabel;

  /// No description provided for @editTreatUnitDays.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get editTreatUnitDays;

  /// No description provided for @editTreatUnitMonths.
  ///
  /// In es, this message translates to:
  /// **'Meses'**
  String get editTreatUnitMonths;

  /// No description provided for @editTreatUnitYears.
  ///
  /// In es, this message translates to:
  /// **'Años'**
  String get editTreatUnitYears;

  /// No description provided for @editTreatEndsOn.
  ///
  /// In es, this message translates to:
  /// **'Finaliza el: {date}'**
  String editTreatEndsOn(String date);

  /// No description provided for @editTreatDateToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get editTreatDateToday;

  /// No description provided for @editTreatDateYesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get editTreatDateYesterday;

  /// No description provided for @editTreatDateTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get editTreatDateTomorrow;

  /// No description provided for @editTreatSectionInventory.
  ///
  /// In es, this message translates to:
  /// **'Control de Inventario'**
  String get editTreatSectionInventory;

  /// No description provided for @editTreatInventoryToggleTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestionar inventario de este medicamento'**
  String get editTreatInventoryToggleTitle;

  /// No description provided for @editTreatInventoryToggleSub.
  ///
  /// In es, this message translates to:
  /// **'Descuenta dosis automáticamente y te alerta si el stock es bajo'**
  String get editTreatInventoryToggleSub;

  /// No description provided for @editTreatInventoryCurrentLabel.
  ///
  /// In es, this message translates to:
  /// **'Cantidad actual'**
  String get editTreatInventoryCurrentLabel;

  /// No description provided for @editTreatInventoryCurrentHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 30'**
  String get editTreatInventoryCurrentHint;

  /// No description provided for @editTreatInventoryTotalLabel.
  ///
  /// In es, this message translates to:
  /// **'Total por caja'**
  String get editTreatInventoryTotalLabel;

  /// No description provided for @editTreatInventoryTotalHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 60'**
  String get editTreatInventoryTotalHint;

  /// No description provided for @editTreatSectionNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas e Indicaciones Médicas'**
  String get editTreatSectionNotes;

  /// No description provided for @editTreatNotesHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Tomar con las comidas, evitar tomar junto con antiácidos...'**
  String get editTreatNotesHint;

  /// No description provided for @editTreatSavingButton.
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get editTreatSavingButton;

  /// No description provided for @editTreatSaveChangesButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get editTreatSaveChangesButton;

  /// No description provided for @instrStep1Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 1: Ingresa los datos del usuario'**
  String get instrStep1Title;

  /// No description provided for @instrStep1Body.
  ///
  /// In es, this message translates to:
  /// **'En la pantalla principal, ingresa el nombre del usuario que recibirá la receta. Asegúrate de escribir el nombre completo y correcto del paciente.'**
  String get instrStep1Body;

  /// No description provided for @instrStep2Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 2: Agrega el medicamento'**
  String get instrStep2Title;

  /// No description provided for @instrStep2Body.
  ///
  /// In es, this message translates to:
  /// **'En el campo \"Nombre del medicamento\", escribe el nombre del medicamento que se recetará. Puedes ingresar el nombre comercial o el nombre genérico del medicamento.'**
  String get instrStep2Body;

  /// No description provided for @instrStep3Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 3: Selecciona la hora de toma'**
  String get instrStep3Title;

  /// No description provided for @instrStep3Body.
  ///
  /// In es, this message translates to:
  /// **'Toca el campo \"Hora de tomar el medicamento\". Se abrirá un selector de tiempo. Ajusta la hora y los minutos en que el paciente debe tomar el medicamento.'**
  String get instrStep3Body;

  /// No description provided for @instrStep4Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 4: Elige el número de dosis'**
  String get instrStep4Title;

  /// No description provided for @instrStep4Body.
  ///
  /// In es, this message translates to:
  /// **'En el menú desplegable \"Número de dosis\", selecciona la cantidad de veces al día que el paciente debe tomar el medicamento. Las opciones disponibles generalmente van desde 1 hasta 10 dosis.'**
  String get instrStep4Body;

  /// No description provided for @instrStep5Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 5: Revisa y confirma'**
  String get instrStep5Title;

  /// No description provided for @instrStep5Body.
  ///
  /// In es, this message translates to:
  /// **'Revisa cuidadosamente todos los datos ingresados: nombre del usuario, nombre del medicamento, hora de toma y número de dosis. Asegúrate de que toda la información sea correcta y completa.'**
  String get instrStep5Body;

  /// No description provided for @instrStep6Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 6: Agrega la receta'**
  String get instrStep6Title;

  /// No description provided for @instrStep6Body.
  ///
  /// In es, this message translates to:
  /// **'Presiona el botón \"Agregar\". La aplicación validará la información ingresada. Si todo está correcto, se mostrará un mensaje de confirmación indicando que la receta se ha agregado correctamente. La nueva receta se guardará y estará disponible para su consulta en la sección de recetas de la aplicación.'**
  String get instrStep6Body;

  /// No description provided for @helpTutorialsInteractiveTitle.
  ///
  /// In es, this message translates to:
  /// **'Tutoriales y Guías Interactivas'**
  String get helpTutorialsInteractiveTitle;

  /// No description provided for @helpTutorialsInteractiveSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Aprende a usar recetas, Modo Cuidador, Veterinaria y funciones Pro.'**
  String get helpTutorialsInteractiveSubtitle;

  /// No description provided for @homeTipCatVet.
  ///
  /// In es, this message translates to:
  /// **'VETERINARIA'**
  String get homeTipCatVet;

  /// No description provided for @homeTipCatCaregiver.
  ///
  /// In es, this message translates to:
  /// **'MODO CUIDADOR'**
  String get homeTipCatCaregiver;

  /// No description provided for @homeTipPetsSelectorTitle.
  ///
  /// In es, this message translates to:
  /// **'Selector de Mascotas y Mi Perfil'**
  String get homeTipPetsSelectorTitle;

  /// No description provided for @homeTipPatientsSelectorTitle.
  ///
  /// In es, this message translates to:
  /// **'Selector de Perfil y Pacientes'**
  String get homeTipPatientsSelectorTitle;

  /// No description provided for @homeTipPetsSelectorDesc.
  ///
  /// In es, this message translates to:
  /// **'Alterna con un toque entre tus mascotas, Vista General o Mi Perfil (Mis Recetas).'**
  String get homeTipPetsSelectorDesc;

  /// No description provided for @homeTipPatientsSelectorDesc.
  ///
  /// In es, this message translates to:
  /// **'Alterna con un toque entre Mi Perfil (Mis Recetas), Vista General o cada familiar/paciente.'**
  String get homeTipPatientsSelectorDesc;

  /// No description provided for @selectPatient.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Paciente'**
  String get selectPatient;

  /// No description provided for @tutorialCtaStartTour.
  ///
  /// In es, this message translates to:
  /// **'Iniciar recorrido en pantalla'**
  String get tutorialCtaStartTour;

  /// No description provided for @tutorialCtaManagePatients.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Pacientes'**
  String get tutorialCtaManagePatients;

  /// No description provided for @tutorialCtaViewProFamily.
  ///
  /// In es, this message translates to:
  /// **'Ver MedDue Pro Familiar'**
  String get tutorialCtaViewProFamily;

  /// No description provided for @tutorialCtaSourceCaregiver.
  ///
  /// In es, this message translates to:
  /// **'el Modo Cuidador Familiar y alertas'**
  String get tutorialCtaSourceCaregiver;

  /// No description provided for @tutorialCtaManagePets.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Mascotas'**
  String get tutorialCtaManagePets;

  /// No description provided for @tutorialCtaViewPetPlans.
  ///
  /// In es, this message translates to:
  /// **'Ver Planes con Mascotas'**
  String get tutorialCtaViewPetPlans;

  /// No description provided for @tutorialCtaSourceAnimal.
  ///
  /// In es, this message translates to:
  /// **'el Modo Mascotas y Veterinaria'**
  String get tutorialCtaSourceAnimal;

  /// No description provided for @tutorialCtaManageMyPlan.
  ///
  /// In es, this message translates to:
  /// **'Gestionar mi plan'**
  String get tutorialCtaManageMyPlan;

  /// No description provided for @tutorialCtaExplorePro.
  ///
  /// In es, this message translates to:
  /// **'Explorar MedDue Pro'**
  String get tutorialCtaExplorePro;

  /// No description provided for @selectorTabFamily.
  ///
  /// In es, this message translates to:
  /// **'Familia'**
  String get selectorTabFamily;

  /// No description provided for @selectorTabPets.
  ///
  /// In es, this message translates to:
  /// **'Mascotas'**
  String get selectorTabPets;

  /// No description provided for @selectorSearchPetHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar mascota, especie o box...'**
  String get selectorSearchPetHint;

  /// No description provided for @selectorSearchPatientHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar paciente o habitación...'**
  String get selectorSearchPatientHint;

  /// No description provided for @selectorMyProfileTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil (Mis Recetas)'**
  String get selectorMyProfileTitle;

  /// No description provided for @selectorMyProfileSub.
  ///
  /// In es, this message translates to:
  /// **'Mis medicamentos y recordatorios personales'**
  String get selectorMyProfileSub;

  /// No description provided for @selectorAllPetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Todas las mascotas'**
  String get selectorAllPetsTitle;

  /// No description provided for @selectorAllPetsSub.
  ///
  /// In es, this message translates to:
  /// **'Ver el plan de todas tus mascotas'**
  String get selectorAllPetsSub;

  /// No description provided for @selectorAllPatientsSub.
  ///
  /// In es, this message translates to:
  /// **'Ver el plan de todos tus pacientes'**
  String get selectorAllPatientsSub;

  /// No description provided for @selectorSectionPets.
  ///
  /// In es, this message translates to:
  /// **'MASCOTAS Y ANIMALES'**
  String get selectorSectionPets;

  /// No description provided for @selectorSectionPatients.
  ///
  /// In es, this message translates to:
  /// **'PACIENTES'**
  String get selectorSectionPatients;

  /// No description provided for @selectorSortAZ.
  ///
  /// In es, this message translates to:
  /// **'Nombre (A-Z)'**
  String get selectorSortAZ;

  /// No description provided for @selectorSortZA.
  ///
  /// In es, this message translates to:
  /// **'Nombre (Z-A)'**
  String get selectorSortZA;

  /// No description provided for @selectorNoPetsFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron mascotas'**
  String get selectorNoPetsFound;

  /// No description provided for @selectorNoPatientsFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron pacientes'**
  String get selectorNoPatientsFound;

  /// No description provided for @selectorDosesToday.
  ///
  /// In es, this message translates to:
  /// **'Dosis hoy'**
  String get selectorDosesToday;

  /// No description provided for @selectorManagePetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestionar mascotas y animales'**
  String get selectorManagePetsTitle;

  /// No description provided for @selectorManagePatientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestionar pacientes'**
  String get selectorManagePatientsTitle;

  /// No description provided for @selectorManagePetsSub.
  ///
  /// In es, this message translates to:
  /// **'Agregar, editar o dar de alta mascotas'**
  String get selectorManagePetsSub;

  /// No description provided for @selectorManagePatientsSub.
  ///
  /// In es, this message translates to:
  /// **'Agregar, editar o eliminar pacientes'**
  String get selectorManagePatientsSub;

  /// No description provided for @pharmTitle.
  ///
  /// In es, this message translates to:
  /// **'Localizador de Farmacias'**
  String get pharmTitle;

  /// No description provided for @pharmLocDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Uso de Ubicación'**
  String get pharmLocDialogTitle;

  /// No description provided for @pharmLocDialogIntro.
  ///
  /// In es, this message translates to:
  /// **'MedDue solicita acceso a la ubicación de tu dispositivo mientras usas el Localizador de Farmacias para:'**
  String get pharmLocDialogIntro;

  /// No description provided for @pharmLocDialogBullets.
  ///
  /// In es, this message translates to:
  /// **'• Detectar tu posición actual y posicionarte en el mapa.\n• Buscar y calcular la distancia hacia farmacias, boticas y centros de salud cercanos.'**
  String get pharmLocDialogBullets;

  /// No description provided for @pharmLocDialogPrivacyTitle.
  ///
  /// In es, this message translates to:
  /// **'🔒 Compromiso de Privacidad:'**
  String get pharmLocDialogPrivacyTitle;

  /// No description provided for @pharmLocDialogPrivacyBullets.
  ///
  /// In es, this message translates to:
  /// **'• Tu ubicación no se almacena en nuestros servidores ni en bases de datos externas.\n• No se recopila ubicación en segundo plano.\n• No se comparte con redes publicitarias ni terceros.'**
  String get pharmLocDialogPrivacyBullets;

  /// No description provided for @pharmLocNotNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get pharmLocNotNow;

  /// No description provided for @pharmLocContinue.
  ///
  /// In es, this message translates to:
  /// **'Entendido y Continuar'**
  String get pharmLocContinue;

  /// No description provided for @pharmErrGpsOff.
  ///
  /// In es, this message translates to:
  /// **'Los servicios de ubicación (GPS) están desactivados en tu dispositivo. Por favor actívalos.'**
  String get pharmErrGpsOff;

  /// No description provided for @pharmErrPermRequired.
  ///
  /// In es, this message translates to:
  /// **'Se requiere permiso de ubicación para mostrarte farmacias cercanas.'**
  String get pharmErrPermRequired;

  /// No description provided for @pharmErrPermDenied.
  ///
  /// In es, this message translates to:
  /// **'Activa el permiso de ubicación para buscar farmacias cercanas.'**
  String get pharmErrPermDenied;

  /// No description provided for @pharmErrPermForever.
  ///
  /// In es, this message translates to:
  /// **'El permiso de ubicación fue denegado permanentemente. Actívalo desde ajustes.'**
  String get pharmErrPermForever;

  /// No description provided for @pharmErrNoLocation.
  ///
  /// In es, this message translates to:
  /// **'No fue posible obtener tu ubicación actual.'**
  String get pharmErrNoLocation;

  /// No description provided for @pharmErrLoadFailed.
  ///
  /// In es, this message translates to:
  /// **'No fue posible cargar el localizador: {error}'**
  String pharmErrLoadFailed(String error);

  /// No description provided for @pharmErrOpenMaps.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la aplicación de mapas.'**
  String get pharmErrOpenMaps;

  /// No description provided for @pharmErrMapLoad.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el mapa.'**
  String get pharmErrMapLoad;

  /// No description provided for @pharmRadiusLabel.
  ///
  /// In es, this message translates to:
  /// **'Radio:'**
  String get pharmRadiusLabel;

  /// No description provided for @pharmRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get pharmRetry;

  /// No description provided for @pharmOpenSettings.
  ///
  /// In es, this message translates to:
  /// **'Abrir ajustes'**
  String get pharmOpenSettings;

  /// No description provided for @pharmEmptyRadius.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron farmacias dentro del radio seleccionado.'**
  String get pharmEmptyRadius;

  /// No description provided for @pharmFoundTitle.
  ///
  /// In es, this message translates to:
  /// **'Farmacias encontradas'**
  String get pharmFoundTitle;

  /// No description provided for @rxCardSavedTitle.
  ///
  /// In es, this message translates to:
  /// **'Receta Guardada'**
  String get rxCardSavedTitle;

  /// No description provided for @rxCardExtractedTitle.
  ///
  /// In es, this message translates to:
  /// **'Datos Extraídos de la Receta'**
  String get rxCardExtractedTitle;

  /// No description provided for @rxCardPetPatientLabel.
  ///
  /// In es, this message translates to:
  /// **'Mascota / Paciente'**
  String get rxCardPetPatientLabel;

  /// No description provided for @rxCardPetToTreatLabel.
  ///
  /// In es, this message translates to:
  /// **'Paciente / Mascota a tratar'**
  String get rxCardPetToTreatLabel;

  /// No description provided for @rxCardAssignedPatientLabel.
  ///
  /// In es, this message translates to:
  /// **'Paciente asignado'**
  String get rxCardAssignedPatientLabel;

  /// No description provided for @rxCardPersonalMe.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil Personal (Yo)'**
  String get rxCardPersonalMe;

  /// No description provided for @rxCardMedNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre del Medicamento'**
  String get rxCardMedNameLabel;

  /// No description provided for @rxCardDosePerIntake.
  ///
  /// In es, this message translates to:
  /// **'Dosis por toma'**
  String get rxCardDosePerIntake;

  /// No description provided for @rxCardIntervalHours.
  ///
  /// In es, this message translates to:
  /// **'Intervalo (horas)'**
  String get rxCardIntervalHours;

  /// No description provided for @rxCardDurationDays.
  ///
  /// In es, this message translates to:
  /// **'Duración (días)'**
  String get rxCardDurationDays;

  /// No description provided for @rxCardExtraNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas adicionales'**
  String get rxCardExtraNotes;

  /// No description provided for @rxCardValidationName.
  ///
  /// In es, this message translates to:
  /// **'El nombre del medicamento es requerido.'**
  String get rxCardValidationName;

  /// No description provided for @rxCardValidationPositive.
  ///
  /// In es, this message translates to:
  /// **'La dosis, el intervalo y la duración deben ser mayores a 0.'**
  String get rxCardValidationPositive;

  /// No description provided for @rxCardConfirmSave.
  ///
  /// In es, this message translates to:
  /// **'Confirmar y Guardar'**
  String get rxCardConfirmSave;

  /// No description provided for @adhCardPeriodToday.
  ///
  /// In es, this message translates to:
  /// **'{date} (Hoy)'**
  String adhCardPeriodToday(String date);

  /// No description provided for @adhCardPeriodThisMonth.
  ///
  /// In es, this message translates to:
  /// **'{range} (Mes en curso)'**
  String adhCardPeriodThisMonth(String range);

  /// No description provided for @adhCardPeriodThisYear.
  ///
  /// In es, this message translates to:
  /// **'{year} (Año en curso)'**
  String adhCardPeriodThisYear(String year);

  /// No description provided for @adhCardPeriodLastDays.
  ///
  /// In es, this message translates to:
  /// **'{range} (Últimos {days} días)'**
  String adhCardPeriodLastDays(String range, int days);

  /// No description provided for @adhCardGreatConsistency.
  ///
  /// In es, this message translates to:
  /// **'¡Gran constancia!'**
  String get adhCardGreatConsistency;

  /// No description provided for @adhCardNoOmissions.
  ///
  /// In es, this message translates to:
  /// **'No presentas omisiones registradas en el período evaluado.'**
  String get adhCardNoOmissions;

  /// No description provided for @adhCardMostMissedMorning.
  ///
  /// In es, this message translates to:
  /// **'Mayor omisión: Mañana'**
  String get adhCardMostMissedMorning;

  /// No description provided for @adhCardTipMorning.
  ///
  /// In es, this message translates to:
  /// **'Tip: Deja tu pastillero cerca del desayuno.'**
  String get adhCardTipMorning;

  /// No description provided for @adhCardMostMissedAfternoon.
  ///
  /// In es, this message translates to:
  /// **'Mayor omisión: Tarde'**
  String get adhCardMostMissedAfternoon;

  /// No description provided for @adhCardTipAfternoon.
  ///
  /// In es, this message translates to:
  /// **'Tip: Activa recordatorios extra en ese horario.'**
  String get adhCardTipAfternoon;

  /// No description provided for @adhCardMostMissedNight.
  ///
  /// In es, this message translates to:
  /// **'Mayor omisión: Noche'**
  String get adhCardMostMissedNight;

  /// No description provided for @adhCardTipNight.
  ///
  /// In es, this message translates to:
  /// **'Tip: Alarma 15 min antes de dormir.'**
  String get adhCardTipNight;

  /// No description provided for @adhCardMostMissedEarly.
  ///
  /// In es, this message translates to:
  /// **'Mayor omisión: Madrugada'**
  String get adhCardMostMissedEarly;

  /// No description provided for @adhCardTipEarly.
  ///
  /// In es, this message translates to:
  /// **'Tip: Ajusta horarios para no interrumpir el sueño.'**
  String get adhCardTipEarly;

  /// No description provided for @adhCardRoomToImprove.
  ///
  /// In es, this message translates to:
  /// **'Oportunidad de mejora'**
  String get adhCardRoomToImprove;

  /// No description provided for @adhCardPendingCount.
  ///
  /// In es, this message translates to:
  /// **'Registras {count} dosis pendientes o no confirmadas en este período.'**
  String adhCardPendingCount(int count);

  /// No description provided for @adhCardLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver tu progreso.'**
  String get adhCardLoginRequired;

  /// No description provided for @adhCardEmptyActive.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes medicamentos activos registrados para calcular tu progreso de adherencia.'**
  String get adhCardEmptyActive;

  /// No description provided for @adhCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Reporte de Adherencia'**
  String get adhCardTitle;

  /// No description provided for @adhCardBadgeGood.
  ///
  /// In es, this message translates to:
  /// **'✓ Buena'**
  String get adhCardBadgeGood;

  /// No description provided for @adhCardBadgeFair.
  ///
  /// In es, this message translates to:
  /// **'⚠ Mejorable'**
  String get adhCardBadgeFair;

  /// No description provided for @adhCardTaken.
  ///
  /// In es, this message translates to:
  /// **'Tomadas'**
  String get adhCardTaken;

  /// No description provided for @adhCardMissed.
  ///
  /// In es, this message translates to:
  /// **'Omitidas'**
  String get adhCardMissed;

  /// No description provided for @adhCardNotified.
  ///
  /// In es, this message translates to:
  /// **'Notificadas'**
  String get adhCardNotified;

  /// No description provided for @adhCardScheduled.
  ///
  /// In es, this message translates to:
  /// **'Programadas'**
  String get adhCardScheduled;

  /// No description provided for @adhCardBreakdownTitle.
  ///
  /// In es, this message translates to:
  /// **'Desglose por tratamiento'**
  String get adhCardBreakdownTitle;

  /// No description provided for @adhCardBreakdownStats.
  ///
  /// In es, this message translates to:
  /// **'Tomadas {taken} · Omitidas {missed} · Notif. {notified}'**
  String adhCardBreakdownStats(int taken, int missed, int notified);

  /// No description provided for @adhCardRecentHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial reciente'**
  String get adhCardRecentHistory;

  /// No description provided for @adhCardStatusTaken.
  ///
  /// In es, this message translates to:
  /// **'Tomada'**
  String get adhCardStatusTaken;

  /// No description provided for @adhCardStatusMissed.
  ///
  /// In es, this message translates to:
  /// **'Omitida'**
  String get adhCardStatusMissed;

  /// No description provided for @adhCardStatusNotified.
  ///
  /// In es, this message translates to:
  /// **'Notificada'**
  String get adhCardStatusNotified;

  /// No description provided for @adhCardStatusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get adhCardStatusPending;

  /// No description provided for @adhCardBannerGood.
  ///
  /// In es, this message translates to:
  /// **'¡Excelente trabajo! Mantén esta constancia con tus medicamentos.'**
  String get adhCardBannerGood;

  /// No description provided for @adhCardBannerFair.
  ///
  /// In es, this message translates to:
  /// **'Tu adherencia puede mejorar. Intenta activar recordatorios 15 min antes de cada dosis.'**
  String get adhCardBannerFair;

  /// No description provided for @adhCardTapFooter.
  ///
  /// In es, this message translates to:
  /// **'Toca para ver el reporte completo y tendencias'**
  String get adhCardTapFooter;

  /// No description provided for @chatRxAnalyzedPrompt.
  ///
  /// In es, this message translates to:
  /// **'He analizado tu receta. Por favor, confirma los datos extraídos para poder guardarla:'**
  String get chatRxAnalyzedPrompt;

  /// No description provided for @chatRxExtractFailed.
  ///
  /// In es, this message translates to:
  /// **'No logré extraer la información de la receta. Por favor, asegúrate de que la foto sea clara e inténtalo de nuevo, o escribe los datos.'**
  String get chatRxExtractFailed;

  /// No description provided for @chatAdhIntroToday.
  ///
  /// In es, this message translates to:
  /// **'del día de hoy'**
  String get chatAdhIntroToday;

  /// No description provided for @chatAdhIntroMonth.
  ///
  /// In es, this message translates to:
  /// **'del mes en curso'**
  String get chatAdhIntroMonth;

  /// No description provided for @chatAdhIntroYear.
  ///
  /// In es, this message translates to:
  /// **'del año en curso'**
  String get chatAdhIntroYear;

  /// No description provided for @chatAdhIntroPeriod.
  ///
  /// In es, this message translates to:
  /// **'del período consultado'**
  String get chatAdhIntroPeriod;

  /// No description provided for @chatAdhIntroMessage.
  ///
  /// In es, this message translates to:
  /// **'Aquí tienes tu reporte de adherencia {period} con el progreso de tus tratamientos y dosis:'**
  String chatAdhIntroMessage(String period);

  /// No description provided for @chatReportLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para poder enviar reportes.'**
  String get chatReportLoginRequired;

  /// No description provided for @chatDoseBulkUpdated.
  ///
  /// In es, this message translates to:
  /// **'¡Se actualizaron **{count}** dosis de tus medicamentos activos{profile} a **{status}** con éxito!'**
  String chatDoseBulkUpdated(int count, String profile, String status);

  /// No description provided for @chatDoseNoneFound.
  ///
  /// In es, this message translates to:
  /// **'No encontré ninguna dosis programada o pendiente cercana para actualizar.'**
  String get chatDoseNoneFound;

  /// No description provided for @chatDoseMedNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontró el medicamento \"{med}\".'**
  String chatDoseMedNotFound(String med);

  /// No description provided for @chatDoseNoneForMed.
  ///
  /// In es, this message translates to:
  /// **'No encontré ninguna dosis pendiente o programada cercana para **{med}**{profile}.'**
  String chatDoseNoneForMed(String med, String profile);

  /// No description provided for @chatDoseBulkUpdatedMed.
  ///
  /// In es, this message translates to:
  /// **'¡Se actualizaron **{count}** dosis de **{med}**{profile} a **{status}** con éxito!'**
  String chatDoseBulkUpdatedMed(
    int count,
    String med,
    String profile,
    String status,
  );

  /// No description provided for @chatDoseSnoozed.
  ///
  /// In es, this message translates to:
  /// **'¡Dosis de **{med}**{profile} aplazada por **{minutes} minutos** con éxito!'**
  String chatDoseSnoozed(String med, String profile, int minutes);

  /// No description provided for @chatDoseMarked.
  ///
  /// In es, this message translates to:
  /// **'¡Dosis de **{med}**{profile} marcada como **{status}** con éxito!'**
  String chatDoseMarked(String med, String profile, String status);

  /// No description provided for @chatDoseLowStockWarn.
  ///
  /// In es, this message translates to:
  /// **'\n⚠️ *Advertencia: Stock bajo de este medicamento. Te quedan {remaining} dosis.*'**
  String chatDoseLowStockWarn(int remaining);

  /// No description provided for @chatDoseUpdateError.
  ///
  /// In es, this message translates to:
  /// **'No pude realizar la acción de actualización: {error}'**
  String chatDoseUpdateError(String error);

  /// No description provided for @chatInteractionFallback.
  ///
  /// In es, this message translates to:
  /// **'Se ha detectado una posible interacción medicamentosa.'**
  String get chatInteractionFallback;

  /// No description provided for @chatSavingTreatmentDialog.
  ///
  /// In es, this message translates to:
  /// **'Guardando tratamiento en MedDue...'**
  String get chatSavingTreatmentDialog;

  /// No description provided for @chatTreatmentSavedAnimal.
  ///
  /// In es, this message translates to:
  /// **'¡Tratamiento de **{med}** asignado y registrado para **{name}** 🐾! Las alarmas y dosis han quedado programadas.'**
  String chatTreatmentSavedAnimal(String med, String name);

  /// No description provided for @chatTreatmentSavedCaregiver.
  ///
  /// In es, this message translates to:
  /// **'¡Tratamiento de **{med}** asignado con éxito a **{name}** 🩺! Las alertas de administración están activas.'**
  String chatTreatmentSavedCaregiver(String med, String name);

  /// No description provided for @chatTreatmentSavedPersonal.
  ///
  /// In es, this message translates to:
  /// **'¡Tratamiento de **{med}** agregado con éxito a tu cuenta de MedDue! Las alarmas y notificaciones han sido configuradas.'**
  String chatTreatmentSavedPersonal(String med);

  /// No description provided for @evoDetailsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Detalle de cumplimiento por periodo'**
  String get evoDetailsSubtitle;

  /// No description provided for @evoKpiAverage.
  ///
  /// In es, this message translates to:
  /// **'Promedio'**
  String get evoKpiAverage;

  /// No description provided for @evoKpiHighest.
  ///
  /// In es, this message translates to:
  /// **'Mayor'**
  String get evoKpiHighest;

  /// No description provided for @evoKpiLowest.
  ///
  /// In es, this message translates to:
  /// **'Menor'**
  String get evoKpiLowest;

  /// No description provided for @evoBreakdownTitle.
  ///
  /// In es, this message translates to:
  /// **'Desglose por fecha / periodo'**
  String get evoBreakdownTitle;

  /// No description provided for @evoEmptyPeriod.
  ///
  /// In es, this message translates to:
  /// **'No hay datos registrados en este periodo.'**
  String get evoEmptyPeriod;

  /// No description provided for @evoNoDoses.
  ///
  /// In es, this message translates to:
  /// **'Sin dosis'**
  String get evoNoDoses;

  /// No description provided for @evoDosesTakenRatio.
  ///
  /// In es, this message translates to:
  /// **'{taken} de {total} dosis tomadas'**
  String evoDosesTakenRatio(int taken, int total);

  /// No description provided for @evoZeroScheduled.
  ///
  /// In es, this message translates to:
  /// **'0 dosis programadas'**
  String get evoZeroScheduled;

  /// No description provided for @evoMissedShort.
  ///
  /// In es, this message translates to:
  /// **'{count} omitidas '**
  String evoMissedShort(int count);

  /// No description provided for @evoNotifiedShort.
  ///
  /// In es, this message translates to:
  /// **'{count} notif. '**
  String evoNotifiedShort(int count);

  /// No description provided for @evoSnoozedShort.
  ///
  /// In es, this message translates to:
  /// **'{count} aplaz.'**
  String evoSnoozedShort(int count);

  /// No description provided for @histSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial de tomas'**
  String get histSheetTitle;

  /// No description provided for @histDosesRecorded.
  ///
  /// In es, this message translates to:
  /// **'{count} dosis registradas'**
  String histDosesRecorded(int count);

  /// No description provided for @histFilterAllF.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get histFilterAllF;

  /// No description provided for @histFilterAllM.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get histFilterAllM;

  /// No description provided for @histFilterTaken.
  ///
  /// In es, this message translates to:
  /// **'Tomadas'**
  String get histFilterTaken;

  /// No description provided for @histFilterMissed.
  ///
  /// In es, this message translates to:
  /// **'Omitidas'**
  String get histFilterMissed;

  /// No description provided for @histFilterNotified.
  ///
  /// In es, this message translates to:
  /// **'Notificadas'**
  String get histFilterNotified;

  /// No description provided for @histFilterSnoozed.
  ///
  /// In es, this message translates to:
  /// **'Aplazadas'**
  String get histFilterSnoozed;

  /// No description provided for @histEmptyFilter.
  ///
  /// In es, this message translates to:
  /// **'No hay tomas registradas con este filtro.'**
  String get histEmptyFilter;

  /// No description provided for @histStatusSnoozed.
  ///
  /// In es, this message translates to:
  /// **'Aplazada'**
  String get histStatusSnoozed;

  /// No description provided for @breakdownCountPeriod.
  ///
  /// In es, this message translates to:
  /// **'{count} tratamientos en este período'**
  String breakdownCountPeriod(int count);

  /// No description provided for @breakdownTierHigh.
  ///
  /// In es, this message translates to:
  /// **'Alta (≥80%)'**
  String get breakdownTierHigh;

  /// No description provided for @breakdownTierMedium.
  ///
  /// In es, this message translates to:
  /// **'Media (50-79%)'**
  String get breakdownTierMedium;

  /// No description provided for @breakdownTierLow.
  ///
  /// In es, this message translates to:
  /// **'Baja (<50%)'**
  String get breakdownTierLow;

  /// No description provided for @breakdownSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar medicamento...'**
  String get breakdownSearchHint;

  /// No description provided for @breakdownEmptyFilter.
  ///
  /// In es, this message translates to:
  /// **'No hay tratamientos registrados con este filtro.'**
  String get breakdownEmptyFilter;

  /// No description provided for @streakMilestone7.
  ///
  /// In es, this message translates to:
  /// **'Semana Impecable'**
  String get streakMilestone7;

  /// No description provided for @streakMilestone14.
  ///
  /// In es, this message translates to:
  /// **'Hábito de Hierro'**
  String get streakMilestone14;

  /// No description provided for @streakMilestone30.
  ///
  /// In es, this message translates to:
  /// **'Mes Perfecto'**
  String get streakMilestone30;

  /// No description provided for @streakMilestoneMastery.
  ///
  /// In es, this message translates to:
  /// **'Maestría Clínica'**
  String get streakMilestoneMastery;

  /// No description provided for @streakBadgeActive.
  ///
  /// In es, this message translates to:
  /// **'RACHA ACTIVA'**
  String get streakBadgeActive;

  /// No description provided for @streakBadgeNone.
  ///
  /// In es, this message translates to:
  /// **'SIN RACHA'**
  String get streakBadgeNone;

  /// No description provided for @streakDaysHeadline.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 DÍA} other{{count} DÍAS}}'**
  String streakDaysHeadline(int count);

  /// No description provided for @streakMsgOnFire.
  ///
  /// In es, this message translates to:
  /// **'¡Tu racha está que arde!'**
  String get streakMsgOnFire;

  /// No description provided for @streakMsgStarted.
  ///
  /// In es, this message translates to:
  /// **'¡Constancia encendida!'**
  String get streakMsgStarted;

  /// No description provided for @streakMsgZero.
  ///
  /// In es, this message translates to:
  /// **'¡Hoy es el día ideal para iniciar tu racha!'**
  String get streakMsgZero;

  /// No description provided for @streakBodyMotivation.
  ///
  /// In es, this message translates to:
  /// **'Tomar cada medicamento a tiempo fortalece tu salud y crea una disciplina de bienestar duradera.'**
  String get streakBodyMotivation;

  /// No description provided for @streakWeekChainTitle.
  ///
  /// In es, this message translates to:
  /// **'Cadena de esta semana'**
  String get streakWeekChainTitle;

  /// No description provided for @streakWeekCompleted.
  ///
  /// In es, this message translates to:
  /// **'{done}/7 completados'**
  String streakWeekCompleted(int done);

  /// No description provided for @streakNextMilestone.
  ///
  /// In es, this message translates to:
  /// **'Próxima meta: {name} ({days} días)'**
  String streakNextMilestone(String name, int days);

  /// No description provided for @streakDaysRemaining.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =1{Falta 1 día consecutivo para desbloquearlo} other{Faltan {days} días consecutivos para desbloquearlo}}'**
  String streakDaysRemaining(int days);

  /// No description provided for @streakGoalAchieved.
  ///
  /// In es, this message translates to:
  /// **'¡Meta superada con honores!'**
  String get streakGoalAchieved;

  /// No description provided for @streakContinueBtn.
  ///
  /// In es, this message translates to:
  /// **'¡CONTINUAR!'**
  String get streakContinueBtn;

  /// No description provided for @rolePersonal.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get rolePersonal;

  /// No description provided for @roleFamily.
  ///
  /// In es, this message translates to:
  /// **'Familiar'**
  String get roleFamily;

  /// No description provided for @roleCaregiver.
  ///
  /// In es, this message translates to:
  /// **'Cuidador'**
  String get roleCaregiver;

  /// No description provided for @rolePets.
  ///
  /// In es, this message translates to:
  /// **'Mascotas'**
  String get rolePets;

  /// No description provided for @roleVeterinarian.
  ///
  /// In es, this message translates to:
  /// **'Veterinario'**
  String get roleVeterinarian;

  /// No description provided for @roleAssistant.
  ///
  /// In es, this message translates to:
  /// **'Auxiliar'**
  String get roleAssistant;

  /// No description provided for @roleReception.
  ///
  /// In es, this message translates to:
  /// **'Recepción'**
  String get roleReception;

  /// No description provided for @roleDoctor.
  ///
  /// In es, this message translates to:
  /// **'Médico'**
  String get roleDoctor;

  /// No description provided for @roleNurse.
  ///
  /// In es, this message translates to:
  /// **'Enfermero/a'**
  String get roleNurse;

  /// No description provided for @roleCoordinator.
  ///
  /// In es, this message translates to:
  /// **'Coordinador'**
  String get roleCoordinator;

  /// No description provided for @genCgLoginRequired.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para ver las recetas.'**
  String get genCgLoginRequired;

  /// No description provided for @genCgEmptyPets.
  ///
  /// In es, this message translates to:
  /// **'No tienes mascotas registradas. Agrega una desde el selector.'**
  String get genCgEmptyPets;

  /// No description provided for @genCgEmptyPatients.
  ///
  /// In es, this message translates to:
  /// **'No tienes pacientes asignados. Agrega uno desde el menú desplegable.'**
  String get genCgEmptyPatients;

  /// No description provided for @genCgLoadError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al cargar las recetas.'**
  String get genCgLoadError;

  /// No description provided for @genCgNoData.
  ///
  /// In es, this message translates to:
  /// **'No hay datos disponibles.'**
  String get genCgNoData;

  /// No description provided for @genCgTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista General'**
  String get genCgTitle;

  /// No description provided for @genCgSubtitlePets.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos de todas las mascotas'**
  String get genCgSubtitlePets;

  /// No description provided for @genCgSubtitlePatients.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos de todos los pacientes'**
  String get genCgSubtitlePatients;

  /// No description provided for @genCgUpcomingPets.
  ///
  /// In es, this message translates to:
  /// **'Próximas dosis (Todas las mascotas)'**
  String get genCgUpcomingPets;

  /// No description provided for @genCgUpcomingAll.
  ///
  /// In es, this message translates to:
  /// **'Próximas dosis (Todos)'**
  String get genCgUpcomingAll;

  /// No description provided for @genCgDayPets.
  ///
  /// In es, this message translates to:
  /// **'Dosis del día (Todas las mascotas)'**
  String get genCgDayPets;

  /// No description provided for @genCgDayAll.
  ///
  /// In es, this message translates to:
  /// **'Dosis del día (Todos)'**
  String get genCgDayAll;

  /// No description provided for @genCgNoDosesTodayPets.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas para hoy en ninguna mascota.'**
  String get genCgNoDosesTodayPets;

  /// No description provided for @genCgNoDosesTodayPatients.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas para hoy en ningún paciente.'**
  String get genCgNoDosesTodayPatients;

  /// No description provided for @genCgNoDosesDayPets.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas para este día en ninguna mascota.'**
  String get genCgNoDosesDayPets;

  /// No description provided for @genCgNoDosesDayPatients.
  ///
  /// In es, this message translates to:
  /// **'No hay dosis programadas para este día en ningún paciente.'**
  String get genCgNoDosesDayPatients;

  /// No description provided for @genCgDoseLine.
  ///
  /// In es, this message translates to:
  /// **'Dosis: {amount} {form}'**
  String genCgDoseLine(int amount, String form);

  /// No description provided for @genCgConfirmDoseTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirmar dosis'**
  String get genCgConfirmDoseTitle;

  /// No description provided for @genCgConfirmDoseBody.
  ///
  /// In es, this message translates to:
  /// **'¿Marcar la dosis de {med} de {name} como tomada?'**
  String genCgConfirmDoseBody(String med, String name);

  /// No description provided for @genCgDoseMarkedTaken.
  ///
  /// In es, this message translates to:
  /// **'Dosis marcada como tomada.'**
  String get genCgDoseMarkedTaken;

  /// No description provided for @genCgMarkAsTakenBtn.
  ///
  /// In es, this message translates to:
  /// **'Marcar como tomada'**
  String get genCgMarkAsTakenBtn;

  /// No description provided for @calDoseOptionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Opciones de la Dosis'**
  String get calDoseOptionsTitle;

  /// No description provided for @calLowStockSnack.
  ///
  /// In es, this message translates to:
  /// **'Stock bajo: te quedan {count} dosis'**
  String calLowStockSnack(int count);

  /// No description provided for @calMarkTakenSub.
  ///
  /// In es, this message translates to:
  /// **'Descuenta del inventario automáticamente'**
  String get calMarkTakenSub;

  /// No description provided for @calMarkMissedTitle.
  ///
  /// In es, this message translates to:
  /// **'Marcar como omitida'**
  String get calMarkMissedTitle;

  /// No description provided for @calMarkMissedSub.
  ///
  /// In es, this message translates to:
  /// **'No descontará inventario pero registrará la omisión'**
  String get calMarkMissedSub;

  /// No description provided for @calDoseMarkedMissed.
  ///
  /// In es, this message translates to:
  /// **'Dosis marcada como omitida.'**
  String get calDoseMarkedMissed;

  /// No description provided for @calSnoozeTitle.
  ///
  /// In es, this message translates to:
  /// **'Aplazar dosis'**
  String get calSnoozeTitle;

  /// No description provided for @calSnoozeSub.
  ///
  /// In es, this message translates to:
  /// **'Pospone la toma 10, 15, 30 o 60 minutos'**
  String get calSnoozeSub;

  /// No description provided for @calSnoozePrompt.
  ///
  /// In es, this message translates to:
  /// **'Selecciona cuánto tiempo deseas posponer la toma:'**
  String get calSnoozePrompt;

  /// No description provided for @calSnoozeOneHour.
  ///
  /// In es, this message translates to:
  /// **'+1 hora'**
  String get calSnoozeOneHour;

  /// No description provided for @calDoseSnoozedSnack.
  ///
  /// In es, this message translates to:
  /// **'Dosis aplazada por {minutes} minutos.'**
  String calDoseSnoozedSnack(int minutes);

  /// No description provided for @calEditTreatmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar tratamiento'**
  String get calEditTreatmentTitle;

  /// No description provided for @calEditTreatmentSub.
  ///
  /// In es, this message translates to:
  /// **'Modificar solo esta dosis o el tratamiento completo'**
  String get calEditTreatmentSub;

  /// No description provided for @calDeleteTreatmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar tratamiento'**
  String get calDeleteTreatmentTitle;

  /// No description provided for @calDeleteTreatmentSub.
  ///
  /// In es, this message translates to:
  /// **'Remueve este tratamiento y todas sus alarmas'**
  String get calDeleteTreatmentSub;

  /// No description provided for @calConfirmDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirmar eliminación'**
  String get calConfirmDeleteTitle;

  /// No description provided for @calConfirmDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar este tratamiento?'**
  String get calConfirmDeleteBody;

  /// No description provided for @calTreatmentDeletedSnack.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento eliminado.'**
  String get calTreatmentDeletedSnack;

  /// No description provided for @calWhatToEditTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué deseas editar?'**
  String get calWhatToEditTitle;

  /// No description provided for @calEditOnlyThisDoseTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar solo esta dosis'**
  String get calEditOnlyThisDoseTitle;

  /// No description provided for @calEditOnlyThisDoseSub.
  ///
  /// In es, this message translates to:
  /// **'Cambiar la hora programada para esta toma ({time})'**
  String calEditOnlyThisDoseSub(String time);

  /// No description provided for @calEditFullTreatmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar tratamiento completo'**
  String get calEditFullTreatmentTitle;

  /// No description provided for @calEditFullTreatmentSub.
  ///
  /// In es, this message translates to:
  /// **'Modificar medicamento, horarios, duración e inventario'**
  String get calEditFullTreatmentSub;

  /// No description provided for @indefInfoTitle.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento Indefinido'**
  String get indefInfoTitle;

  /// No description provided for @indefInfoBody.
  ///
  /// In es, this message translates to:
  /// **'Este tratamiento se ejecutará de forma continua hasta que lo marques como completado o lo elimines.'**
  String get indefInfoBody;

  /// No description provided for @indefInfoBullets.
  ///
  /// In es, this message translates to:
  /// **'• Las dosis se generan automáticamente según sea necesario\n• Puedes pausar o detener el tratamiento en cualquier momento\n• El calendario mostrará las dosis mes a mes para mejor rendimiento'**
  String get indefInfoBullets;

  /// No description provided for @stateErrorGeneric.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado. Por favor, intenta de nuevo.'**
  String get stateErrorGeneric;

  /// No description provided for @stateEmptyGeneric.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron datos.'**
  String get stateEmptyGeneric;

  /// No description provided for @patientRxTitle.
  ///
  /// In es, this message translates to:
  /// **'Recetas de {email}'**
  String patientRxTitle(String email);

  /// No description provided for @patientRxLoadError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al cargar las recetas del paciente.'**
  String get patientRxLoadError;

  /// No description provided for @patientRxEmptyMeds.
  ///
  /// In es, this message translates to:
  /// **'El paciente aún no tiene medicamentos registrados.'**
  String get patientRxEmptyMeds;

  /// No description provided for @patientRxEmptyFuture.
  ///
  /// In es, this message translates to:
  /// **'El paciente no tiene dosis futuras programadas.'**
  String get patientRxEmptyFuture;

  /// No description provided for @patientRxSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Dosis: {amount} {form}\nPróxima toma: {time}'**
  String patientRxSubtitle(int amount, String form, String time);

  /// No description provided for @guardMoreTreatments.
  ///
  /// In es, this message translates to:
  /// **'más de 3 tratamientos a la vez'**
  String get guardMoreTreatments;

  /// No description provided for @guardPetProfiles.
  ///
  /// In es, this message translates to:
  /// **'perfiles de mascotas (Pro Personal, Familiar o Veterinarias)'**
  String get guardPetProfiles;

  /// No description provided for @guardPatientProfiles.
  ///
  /// In es, this message translates to:
  /// **'perfiles de pacientes (Pro Familiar, Clínicas u Hospitales)'**
  String get guardPatientProfiles;

  /// No description provided for @guardExportPdf.
  ///
  /// In es, this message translates to:
  /// **'la exportación de reportes en PDF para el médico'**
  String get guardExportPdf;

  /// No description provided for @guardVoiceAssistant.
  ///
  /// In es, this message translates to:
  /// **'el asistente por voz con Inteligencia Artificial'**
  String get guardVoiceAssistant;

  /// No description provided for @guardCaregiverMode.
  ///
  /// In es, this message translates to:
  /// **'el Modo Cuidador (planes Familiar, Clínicas u Hospitales)'**
  String get guardCaregiverMode;

  /// No description provided for @guardCaregiverClinical.
  ///
  /// In es, this message translates to:
  /// **'el Modo Cuidador Clínico / Hospitalario'**
  String get guardCaregiverClinical;

  /// No description provided for @guardAnimalMode.
  ///
  /// In es, this message translates to:
  /// **'el Modo Animales (Pro Personal, Familiar o Veterinarias)'**
  String get guardAnimalMode;

  /// No description provided for @guardAnimalClinic.
  ///
  /// In es, this message translates to:
  /// **'el Modo Clínica Veterinaria'**
  String get guardAnimalClinic;

  /// No description provided for @reportsDaysRangeShort.
  ///
  /// In es, this message translates to:
  /// **'Días {start}-{end}'**
  String reportsDaysRangeShort(int start, int end);

  /// No description provided for @reportsDaysRangeFull.
  ///
  /// In es, this message translates to:
  /// **'Días {start} al {end} de {month}'**
  String reportsDaysRangeFull(int start, int end, String month);

  /// No description provided for @chatRateLimitWait.
  ///
  /// In es, this message translates to:
  /// **'Por favor, espera un momento antes de enviar otra consulta.'**
  String get chatRateLimitWait;

  /// No description provided for @alarmDoseRecorded.
  ///
  /// In es, this message translates to:
  /// **'¡Dosis registrada!'**
  String get alarmDoseRecorded;

  /// No description provided for @chatMidiNamePersonal.
  ///
  /// In es, this message translates to:
  /// **'Midi'**
  String get chatMidiNamePersonal;

  /// No description provided for @chatMidiNamePatients.
  ///
  /// In es, this message translates to:
  /// **'Midi Pacientes'**
  String get chatMidiNamePatients;

  /// No description provided for @chatMidiNameVet.
  ///
  /// In es, this message translates to:
  /// **'Midi Veterinario'**
  String get chatMidiNameVet;

  /// No description provided for @chatHeaderOverviewPatients.
  ///
  /// In es, this message translates to:
  /// **'Vista general • {count} pacientes'**
  String chatHeaderOverviewPatients(int count);

  /// No description provided for @chatHeaderOverviewPets.
  ///
  /// In es, this message translates to:
  /// **'Vista general • {count} mascotas'**
  String chatHeaderOverviewPets(int count);

  /// No description provided for @notifChannelDosesName.
  ///
  /// In es, this message translates to:
  /// **'MedDue Recordatorios de Dosis'**
  String get notifChannelDosesName;

  /// No description provided for @notifChannelDosesDesc.
  ///
  /// In es, this message translates to:
  /// **'Canal para recordatorios de dosis de medicamentos.'**
  String get notifChannelDosesDesc;

  /// No description provided for @notifChannelActiveName.
  ///
  /// In es, this message translates to:
  /// **'MedDue Dosis Activas'**
  String get notifChannelActiveName;

  /// No description provided for @notifChannelActiveDesc.
  ///
  /// In es, this message translates to:
  /// **'Canal para notificaciones de dosis que requieren acción del usuario.'**
  String get notifChannelActiveDesc;

  /// No description provided for @notifChannelSnoozeName.
  ///
  /// In es, this message translates to:
  /// **'MedDue Dosis Aplazadas'**
  String get notifChannelSnoozeName;

  /// No description provided for @notifChannelSnoozeDesc.
  ///
  /// In es, this message translates to:
  /// **'Canal para recordatorios aplazados.'**
  String get notifChannelSnoozeDesc;

  /// No description provided for @notifChannelAlarmName.
  ///
  /// In es, this message translates to:
  /// **'MedDue Alarma Despertador'**
  String get notifChannelAlarmName;

  /// No description provided for @notifChannelAlarmDesc.
  ///
  /// In es, this message translates to:
  /// **'Canal de máxima prioridad para alarmas sonoras continuas de medicamentos.'**
  String get notifChannelAlarmDesc;

  /// No description provided for @notifSummaryDoses.
  ///
  /// In es, this message translates to:
  /// **'MedDue Dosis'**
  String get notifSummaryDoses;

  /// No description provided for @notifSummaryAlarm.
  ///
  /// In es, this message translates to:
  /// **'MedDue Alarma'**
  String get notifSummaryAlarm;

  /// No description provided for @notifSummarySnoozed.
  ///
  /// In es, this message translates to:
  /// **'MedDue Aplazado'**
  String get notifSummarySnoozed;

  /// No description provided for @notifMissedDefaultPet.
  ///
  /// In es, this message translates to:
  /// **'tu mascota'**
  String get notifMissedDefaultPet;

  /// No description provided for @notifMissedDefaultFamily.
  ///
  /// In es, this message translates to:
  /// **'Tu familiar'**
  String get notifMissedDefaultFamily;

  /// No description provided for @notifMissedAnimalTitle.
  ///
  /// In es, this message translates to:
  /// **'⚠️ Dosis pendiente para {name}'**
  String notifMissedAnimalTitle(String name);

  /// No description provided for @notifMissedHumanTitle.
  ///
  /// In es, this message translates to:
  /// **'⚠️ {name} aún no ha marcado su dosis'**
  String notifMissedHumanTitle(String name);

  /// No description provided for @notifMissedAnimalBody.
  ///
  /// In es, this message translates to:
  /// **'Pasaron {minutes} min desde las {time} ({med} • {dose} {presentation}). Confirma si ya se le administró.'**
  String notifMissedAnimalBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  );

  /// No description provided for @notifMissedHumanBody.
  ///
  /// In es, this message translates to:
  /// **'Pasaron {minutes} min desde las {time} ({med} • {dose} {presentation}). Puedes marcarla o avisarle.'**
  String notifMissedHumanBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  );

  /// No description provided for @notifMissedFallbackTitle.
  ///
  /// In es, this message translates to:
  /// **'⚠️ Dosis pendiente: {med}'**
  String notifMissedFallbackTitle(String med);

  /// No description provided for @notifMissedFallbackBody.
  ///
  /// In es, this message translates to:
  /// **'Confirma si ya se administró la dosis.'**
  String get notifMissedFallbackBody;

  /// No description provided for @notifMissedFallbackProfileBody.
  ///
  /// In es, this message translates to:
  /// **'Revisa si ya se administró {med}.'**
  String notifMissedFallbackProfileBody(String med);

  /// No description provided for @notifFallbackMedName.
  ///
  /// In es, this message translates to:
  /// **'Medicamento'**
  String get notifFallbackMedName;

  /// No description provided for @notifEmergencyBody.
  ///
  /// In es, this message translates to:
  /// **'Confirma tu dosis en la aplicación.'**
  String get notifEmergencyBody;

  /// No description provided for @notifSnoozeAlarmTitle.
  ///
  /// In es, this message translates to:
  /// **'¡ALARMA APLAZADA!'**
  String get notifSnoozeAlarmTitle;

  /// No description provided for @notifSnoozeReminderTitle.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio Aplazado'**
  String get notifSnoozeReminderTitle;

  /// No description provided for @notifSnoozeBody.
  ///
  /// In es, this message translates to:
  /// **'Es hora de tomar tu dosis de las {time}'**
  String notifSnoozeBody(String time);

  /// No description provided for @notifFallbackTakeMed.
  ///
  /// In es, this message translates to:
  /// **'Hora de tomar tu medicamento.'**
  String get notifFallbackTakeMed;

  /// No description provided for @notifFallbackGiveDoseTo.
  ///
  /// In es, this message translates to:
  /// **'Suministrar dosis a {name}.'**
  String notifFallbackGiveDoseTo(String name);

  /// No description provided for @notifFallbackGiveDoseDetail.
  ///
  /// In es, this message translates to:
  /// **'Suministrar {dose} {presentation} a {name}.'**
  String notifFallbackGiveDoseDetail(
    String dose,
    String presentation,
    String name,
  );

  /// No description provided for @notifFallbackConfirmDose.
  ///
  /// In es, this message translates to:
  /// **'Por favor, confirma si tomaste tu dosis.'**
  String get notifFallbackConfirmDose;

  /// No description provided for @notifOfflineTitle.
  ///
  /// In es, this message translates to:
  /// **'Acción registrada'**
  String get notifOfflineTitle;

  /// No description provided for @notifOfflineTaken.
  ///
  /// In es, this message translates to:
  /// **'Dosis marcada como tomada (sin conexión)'**
  String get notifOfflineTaken;

  /// No description provided for @notifOfflineSkipped.
  ///
  /// In es, this message translates to:
  /// **'Dosis omitida (sin conexión)'**
  String get notifOfflineSkipped;

  /// No description provided for @notifOfflineSnoozed.
  ///
  /// In es, this message translates to:
  /// **'Dosis aplazada (sin conexión)'**
  String get notifOfflineSnoozed;

  /// No description provided for @notifOfflineProcessed.
  ///
  /// In es, this message translates to:
  /// **'Acción procesada (sin conexión)'**
  String get notifOfflineProcessed;

  /// No description provided for @notifOfflineSyncLater.
  ///
  /// In es, this message translates to:
  /// **'{message}. Se sincronizará cuando tengas conexión.'**
  String notifOfflineSyncLater(String message);

  /// No description provided for @notifTestTitle.
  ///
  /// In es, this message translates to:
  /// **'PRUEBA: Notificación de Prueba'**
  String get notifTestTitle;

  /// No description provided for @notifTestBody.
  ///
  /// In es, this message translates to:
  /// **'Presiona un botón para probar el callback'**
  String get notifTestBody;

  /// No description provided for @notifTestCallbackTitle.
  ///
  /// In es, this message translates to:
  /// **'Test Callback'**
  String get notifTestCallbackTitle;

  /// No description provided for @notifTestCallbackBody.
  ///
  /// In es, this message translates to:
  /// **'Toca esta notificación para probar'**
  String get notifTestCallbackBody;

  /// No description provided for @notifTestAction.
  ///
  /// In es, this message translates to:
  /// **'Probar'**
  String get notifTestAction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
