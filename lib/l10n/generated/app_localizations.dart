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
  /// **'Usuário'**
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
  /// **'Lembretes'**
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
