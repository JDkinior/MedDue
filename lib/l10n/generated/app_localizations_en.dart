// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MedDue';

  @override
  String get commonAccept => 'Accept';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonError => 'Error';

  @override
  String get commonSuccess => 'Success';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonOptional => 'Optional';

  @override
  String get navHome => 'Home';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navMedications => 'Medications';

  @override
  String get navPrescription => 'Prescriptions';

  @override
  String get navProgress => 'Progress';

  @override
  String get navProfile => 'Profile';

  @override
  String get navChatBot => 'Midi Chat';

  @override
  String get appBarProgress => 'My Progress';

  @override
  String get appBarCalendar => 'Calendar';

  @override
  String get appBarMedications => 'Medications';

  @override
  String get appBarProfile => 'My Profile';

  @override
  String get appBarAdherenceReport => 'Adherence Report';

  @override
  String get appBarHelp => 'Help & Support';

  @override
  String get drawerCaregiverMode => 'Caregiver Mode';

  @override
  String get drawerSectionMain => 'MAIN';

  @override
  String get drawerProfile => 'My Profile';

  @override
  String get drawerProfileSubtitle => 'View and edit your info';

  @override
  String get drawerAdherenceReport => 'Adherence Report';

  @override
  String get drawerAdherenceReportSubtitle => 'Statistics and reports';

  @override
  String get drawerOptions => 'Settings';

  @override
  String get drawerOptionsSubtitle => 'App settings';

  @override
  String get drawerSectionHelp => 'HELP';

  @override
  String get drawerHelp => 'Help';

  @override
  String get drawerHelpSubtitle => 'Help and support center';

  @override
  String get drawerTutorial => 'Tutorial';

  @override
  String get drawerTutorialSubtitle => 'Guides and usage tips';

  @override
  String get drawerChatbot => 'MedDue Chatbot';

  @override
  String get drawerChatbotSubtitle => 'Smart assistant';

  @override
  String get drawerSectionManage => 'MANAGEMENT';

  @override
  String get drawerManagePatients => 'Manage Patients';

  @override
  String get drawerManagePatientsSubtitle => 'Add, edit or delete';

  @override
  String get drawerCaregiverSettings => 'Caregiver Settings';

  @override
  String get drawerCaregiverSettingsSubtitle => 'Caregiver mode preferences';

  @override
  String get drawerLogout => 'Log Out';

  @override
  String get drawerLogoutSubtitle => 'Sign out of your account';

  @override
  String get optionsTitle => 'Settings';

  @override
  String get optionsAccessibility => 'Accessibility';

  @override
  String get optionsAccessibilitySubtitle =>
      'Hide secondary options and focus on what matters most.';

  @override
  String get optionsAppearance => 'Design & Appearance';

  @override
  String get optionsAppearanceSubtitle =>
      'Customize the app appearance to your liking.';

  @override
  String get optionsNotifications => 'Notifications & Alarms';

  @override
  String get optionsNotificationsSubtitle =>
      'Configure how you want to receive your reminders.';

  @override
  String get optionsPermissions => 'Permissions';

  @override
  String get optionsPermissionsSubtitle =>
      'Notifications, full screen, exact alarms, and battery always at hand.';

  @override
  String get voiceAlarmCardTitle => 'Voice Alarm';

  @override
  String get voiceAlarmCardSubtitle =>
      'Reads aloud the medication and person when the alarm rings. Ideal for seniors and families.';

  @override
  String get voiceAlarmEnableTitle => 'Enable spoken alarm';

  @override
  String get voiceAlarmIncludeNameTitle => 'Speak person\'s name';

  @override
  String get voiceAlarmIncludeDoseTitle => 'Speak dose to take';

  @override
  String get voiceAlarmSpeakOnBannerTitle => 'Also speak on floating banner';

  @override
  String get voiceAlarmIncludeLocationTitle => 'Speak room / location';

  @override
  String get voiceAlarmRepeatTitle => 'Repeat voice alert';

  @override
  String get voiceAlarmRepeatIntervalTitle => 'Repeat interval';

  @override
  String get voiceAlarmVoiceTitle => 'Alarm voice';

  @override
  String get voiceAlarmVoiceSystemDefault => 'System default';

  @override
  String get voiceAlarmPreviewButton => 'Listen to sample';

  @override
  String get voiceAlarmStopPreviewButton => 'Stop sample';

  @override
  String get voiceAlarmProLockedSubtitle =>
      'Available on Pro and Family plans. Tap to view plans.';

  @override
  String get permissionsRefreshTooltip => 'Refresh status';

  @override
  String permissionsSummaryReady(String count) {
    return 'All set ($count of 4 active)';
  }

  @override
  String get permissionsSummaryReadySubtitle =>
      'MedDue can ring full screen without interruptions.';

  @override
  String permissionsSummaryPending(String count) {
    return '$count of 4 permissions active';
  }

  @override
  String get permissionsSummaryPendingSubtitle =>
      'Enable pending permissions to keep your alarms reliable.';

  @override
  String get permissionsSectionAlarms => 'Alarms & Notifications';

  @override
  String get permissionsLiveStatusTitle => 'Real-time status';

  @override
  String get permissionsLiveStatusSubtitle =>
      'Tap any permission to open Android settings directly.';

  @override
  String get permissionsNotificationsTitle => 'Notifications';

  @override
  String get permissionsNotificationsOn => 'Active and authorized';

  @override
  String get permissionsNotificationsOff =>
      'Disabled. You will not receive reminders.';

  @override
  String get permissionsExactAlarmsTitle => 'Exact alarms';

  @override
  String get permissionsExactAlarmsOn => 'Allowed. Rings at the exact minute.';

  @override
  String get permissionsExactAlarmsOff =>
      'Restricted. Android may delay alerts.';

  @override
  String get permissionsFullScreenTitle => 'Full screen';

  @override
  String get permissionsFullScreenBadge => 'Alarm Mode';

  @override
  String get permissionsFullScreenOn =>
      'Authorized. Alarm will turn on the screen.';

  @override
  String get permissionsFullScreenOff =>
      'Disabled. Will only show a standard notification.';

  @override
  String get permissionsBatteryTitle => 'Unrestricted battery';

  @override
  String get permissionsBatteryOn => 'Optimal. No background power saving.';

  @override
  String get permissionsBatteryOff => 'Optimized. The system may pause alarms.';

  @override
  String get permissionsStatusActive => 'Active';

  @override
  String get permissionsStatusEnable => 'Enable';

  @override
  String get permissionsSamsungNoteTitle => 'Note for Samsung (One UI)';

  @override
  String get permissionsSamsungNoteBody =>
      'Samsung One UI may revoke \"Full screen\" or re-restrict battery after updating/reinstalling the app or putting it to sleep. In \"App info\", disable \"Manage app if unused\" and add MedDue to \"Never sleeping apps\".';

  @override
  String get permissionsSectionOther => 'Other Permissions & System';

  @override
  String permissionsAutoStartTitle(String brand) {
    return 'Autostart / Battery ($brand)';
  }

  @override
  String get permissionsAutoStartSubtitle =>
      'Allows MedDue to stay active after restarting or clearing memory.';

  @override
  String get permissionsAppInfoTitle => 'App info & permissions';

  @override
  String get permissionsAppInfoSubtitle =>
      'Camera (QR), microphone (Midi), location (pharmacies), and sleep.';

  @override
  String get permissionsGuideTitle => 'Optimization guide by brand';

  @override
  String get permissionsGuideSubtitle =>
      'Detailed steps to prevent Android from silencing your alarms.';

  @override
  String get fullScreenDialogTitle => 'Enable full screen';

  @override
  String get fullScreenDialogBody =>
      'So that Alarm Mode opens full screen when ringing (instead of as a regular notification), allow the full-screen permission in Android settings.';

  @override
  String get fullScreenDialogLater => 'Later';

  @override
  String get fullScreenDialogEnable => 'Enable';

  @override
  String get alarmStyleCardTitle => 'Alarm Appearance';

  @override
  String get alarmStyleCardSubtitle =>
      'Customize the accent color, animated background, or pick a custom photo.';

  @override
  String get alarmStyleColorLabel => 'Accent color';

  @override
  String get alarmStyleAnimatedBgTitle => 'Animated gradient background';

  @override
  String get alarmStyleCustomPhotoTitle => 'Custom background photo';

  @override
  String get alarmStylePickPhoto => 'Pick photo';

  @override
  String get alarmStyleChangePhoto => 'Change photo';

  @override
  String get alarmStyleRemovePhoto => 'Remove photo';

  @override
  String get optionsPrivacy => 'Data & Privacy';

  @override
  String get optionsPrivacySubtitle => 'Manage your medical and chat history.';

  @override
  String get optionsCaregiver => 'Caregiver Mode';

  @override
  String get optionsCaregiverSubtitle =>
      'Configure multi-profile management for family or clinical care.';

  @override
  String get optionsAnimals => 'Animal Mode (Veterinary)';

  @override
  String get optionsAnimalsSubtitle =>
      'Adapt the app for veterinary clinics and pets (single or multiple).';

  @override
  String get drawerAnimalsMode => 'Animal Mode';

  @override
  String get drawerManageAnimals => 'Manage Pets / Animals';

  @override
  String get drawerManageAnimalsSubtitle => 'Add, edit or dismiss';

  @override
  String get drawerAnimalsSettings => 'Animal Mode Settings';

  @override
  String get drawerAnimalsSettingsSubtitle => 'Veterinary and pet preferences';

  @override
  String get optionsLanguage => 'Language';

  @override
  String get optionsLanguageSubtitle => 'Select the application language.';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle => 'Select your preferred interface language.';

  @override
  String get languageSystem => 'Automatic (System)';

  @override
  String get languageSystemDesc => 'Follow device settings';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageSpanishDesc => 'Spanish (default)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishDesc => 'English';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languagePortugueseDesc => 'Portuguese';

  @override
  String get languageChangedSnackbar => 'Language updated successfully.';

  @override
  String get homeGreetingMorning => 'Good morning!';

  @override
  String get homeGreetingAfternoon => 'Good afternoon!';

  @override
  String get homeGreetingEvening => 'Good evening!';

  @override
  String get homeNextDose => 'Next dose';

  @override
  String get homeTodayDoses => 'Today\'s doses';

  @override
  String get homeCompleted => 'Completed';

  @override
  String get homePending => 'Pending';

  @override
  String get homeNoPendingDoses => 'You have no pending doses for now.';

  @override
  String get homeAddTreatment => 'Add Treatment';

  @override
  String helloUser(String name) {
    return 'Hello, $name';
  }

  @override
  String get planForToday => 'Here is your plan for today';

  @override
  String get planForDay => 'Here is your plan for this day';

  @override
  String get summaryToday => 'Today\'s summary';

  @override
  String get summaryDay => 'Day\'s summary';

  @override
  String get pendingUppercase => 'PENDING';

  @override
  String get takenUppercase => 'TAKEN';

  @override
  String get adherenceUppercase => 'ADHERENCE';

  @override
  String get upcomingDoses => 'Upcoming doses';

  @override
  String get dosesOfTheDay => 'Doses of the day';

  @override
  String get noDosesToday => 'You have no doses scheduled for today.';

  @override
  String get noDosesDay => 'You have no doses scheduled for this day.';

  @override
  String everyHours(int hours) {
    return 'Every $hours hours';
  }

  @override
  String get everyHourSingle => 'Every hour';

  @override
  String get actionTake => 'Take';

  @override
  String get actionSkip => 'Skip';

  @override
  String get actionSnooze => 'Snooze';

  @override
  String get doseTakenSuccess => 'Dose marked as taken successfully';

  @override
  String get doseSkippedSuccess => 'Dose skipped';

  @override
  String doseSnoozedSuccess(int minutes) {
    return 'Dose snoozed for $minutes minutes';
  }

  @override
  String get doseStatusPending => 'Pending';

  @override
  String get doseStatusNotified => 'Notified';

  @override
  String get doseStatusTaken => 'Taken';

  @override
  String get doseStatusSkipped => 'Skipped';

  @override
  String get doseStatusSnoozed => 'Snoozed';

  @override
  String get doseStatusScheduled => 'Scheduled';

  @override
  String get presentationComprimidos => 'Tablets';

  @override
  String get presentationGrageas => 'Dragees';

  @override
  String get presentationCapsulas => 'Capsules';

  @override
  String get presentationSobres => 'Sachets';

  @override
  String get presentationJarabes => 'Syrups';

  @override
  String get presentationGotas => 'Drops';

  @override
  String get presentationSuspensiones => 'Suspensions';

  @override
  String get presentationEmulsiones => 'Emulsions';

  @override
  String get daySummary => 'Day summary';

  @override
  String dosesCompletedSummary(int taken, int total) {
    return '$taken of $total doses completed';
  }

  @override
  String get medicationsOfTheDay => 'Today\'s medications';

  @override
  String get treatmentDetailTitle => 'Treatment Details';

  @override
  String get treatmentMedicineName => 'Medication';

  @override
  String get treatmentDose => 'Dose';

  @override
  String get treatmentFrequency => 'Frequency';

  @override
  String get treatmentInstructions => 'Instructions';

  @override
  String get treatmentActive => 'Active';

  @override
  String get treatmentFinished => 'Finished';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarNoEvents => 'No doses scheduled for this day.';

  @override
  String get intervalWeek => 'Week';

  @override
  String get intervalMonth => 'Month';

  @override
  String get intervalYear => 'Year';

  @override
  String get intervalAll => 'All';

  @override
  String get overallPerformance => 'Your overall performance';

  @override
  String get adherence => 'Adherence';

  @override
  String get taken => 'Taken';

  @override
  String get skipped => 'Skipped';

  @override
  String get activeStreak => 'Active streak';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$count $_temp0';
  }

  @override
  String get insightNoDataTitle => 'No data';

  @override
  String get insightNoDataText =>
      'No doses scheduled. Add medications to track your progress.';

  @override
  String get insightGoodTitle => 'Good pace!';

  @override
  String get insightGoodText => 'Small habits, big results. Keep it up!';

  @override
  String get insightAttentionTitle => 'Attention';

  @override
  String get insightAttentionText =>
      'Good pace, but you have had some missed doses.';

  @override
  String get insightAlertTitle => 'Alert!';

  @override
  String get insightAlertText =>
      'Your current adherence level is low. Check your alarms.';

  @override
  String get weekSummary => 'Week summary';

  @override
  String get monthSummary => 'Month summary';

  @override
  String get yearSummary => 'Year summary';

  @override
  String get cumulativeSummary => 'Cumulative summary';

  @override
  String dosesInPeriod(int count) {
    return '$count doses in period';
  }

  @override
  String get mostRecent => 'Most recent';

  @override
  String get oldestFirst => 'Oldest first';

  @override
  String seeMore(int count) {
    return 'See more ($count more doses)';
  }

  @override
  String get seeLess => 'See less';

  @override
  String get complianceWeekly => 'Weekly compliance';

  @override
  String get complianceMonthly => 'Monthly compliance';

  @override
  String get complianceYearly => 'Yearly compliance';

  @override
  String get complianceHistorical => 'Historical compliance';

  @override
  String get complianceWeeklySubtitle => 'Percentage of doses per day';

  @override
  String get complianceMonthlySubtitle => 'Percentage of doses in 5-day blocks';

  @override
  String get complianceYearlySubtitle => 'Percentage of doses per month';

  @override
  String get complianceHistoricalSubtitle =>
      'Percentage of doses in the last 6 months';

  @override
  String get complianceChartTitle => 'Compliance chart';

  @override
  String get progressByPatient => 'Progress by patient';

  @override
  String get chatBotGreeting =>
      'Hello! I am Midi, your health assistant in MedDue.';

  @override
  String get chatBotPlaceholder =>
      'Type a message or ask a medical question...';

  @override
  String get chatBotListening => 'Listening...';

  @override
  String get chatBotClearHistory => 'Clear conversation';

  @override
  String get loginSlogan => 'Manage your medications\nImprove your health';

  @override
  String get loginSignIn => 'Log in';

  @override
  String get loginRegister => 'Sign up';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailHint => 'Enter your email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get loginButton => 'Log In';

  @override
  String get loginOr => 'or';

  @override
  String get loginWithGoogle => 'Continue with Google';

  @override
  String get loginNoAccount => 'Don\'t have an account? Sign up here';

  @override
  String get loginErrorEmptyEmail => 'Please enter your email';

  @override
  String get loginErrorEmptyPassword => 'Please enter your password';

  @override
  String get loginErrorGeneral => 'Error signing in';

  @override
  String get loginErrorUserNotFound => 'User not found';

  @override
  String get loginErrorWrongPassword => 'Incorrect password';

  @override
  String get loginErrorInvalidEmail => 'Invalid email format';

  @override
  String get loginErrorGoogle =>
      'Error signing in with Google. Please try again.';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerSubtitle => 'Start managing your medications';

  @override
  String get registerPasswordHint => 'Create your password';

  @override
  String get registerButton => 'Sign Up';

  @override
  String get registerAlreadyHaveAccount =>
      'Already have an account? Log in here';

  @override
  String get registerErrorInvalidEmail => 'Please enter a valid email';

  @override
  String get registerErrorShortPassword =>
      'Password must be at least 6 characters';

  @override
  String get registerErrorFailed => 'Could not create account';

  @override
  String get registerErrorEmailInUse => 'Email is already in use';

  @override
  String get registerErrorWeakPassword => 'Password is too weak';

  @override
  String get registerErrorGoogle =>
      'Error registering with Google. Please try again.';

  @override
  String get doseDetailDoseTime => 'Dose time';

  @override
  String get doseDetailTreatmentFinished => 'Treatment Completed';

  @override
  String get doseDetailNoMoreDoses => 'No more doses scheduled.';

  @override
  String get doseDetailNextDosePrompt => 'This is the next dose';

  @override
  String get doseDetailNextAlarm => 'Next Alarm:';

  @override
  String get doseDetailTimeNow => 'It is time to take the dose';

  @override
  String doseDetailInSeconds(int seconds) {
    return 'In $seconds seconds';
  }

  @override
  String doseDetailInDaysHours(int days, int hours) {
    return 'In $days days and $hours hours';
  }

  @override
  String doseDetailInHoursMinutes(int hours, int minutes) {
    return 'In $hours hours and $minutes minutes';
  }

  @override
  String doseDetailInMinutes(int minutes) {
    return 'In $minutes minutes';
  }

  @override
  String get doseDetailUpdateError => 'Error updating dose';

  @override
  String get treatmentSummaryMedicine => 'Medication';

  @override
  String treatmentSummaryPresentation(String presentation) {
    return 'Presentation: $presentation';
  }

  @override
  String get treatmentSummarySchedules => 'Schedules';

  @override
  String get treatmentSummaryDuration => 'Duration';

  @override
  String get treatmentSummaryNotDefined => '• Not defined';

  @override
  String treatmentSummaryDaysInParentheses(int days) {
    return '($days days)';
  }

  @override
  String treatmentSummaryEveryHours(int hours) {
    return 'Every $hours hours';
  }

  @override
  String get treatmentSummaryAutoGenerated => '• Doses generated automatically';

  @override
  String treatmentSummaryTotalDoses(String total) {
    return '• Total $total doses';
  }

  @override
  String treatmentSummaryUntil(String date) {
    return '• Until $date';
  }

  @override
  String get treatmentSummaryStockTitle => 'Inventory & Stock';

  @override
  String treatmentSummaryStockAvailable(int current, int total) {
    return 'Available: $current of $total';
  }

  @override
  String treatmentSummaryDosePerIntake(int dose) {
    return 'Dose per intake: $dose';
  }

  @override
  String treatmentSummaryRemainingIntakes(int count) {
    return 'Remaining intakes: $count';
  }

  @override
  String get treatmentSummaryNotes => 'Notes';

  @override
  String get treatmentSummaryNoNotes => '• None';

  @override
  String get treatmentSummaryDownloadPdfTooltip => 'Download PDF';

  @override
  String get addPrescriptionTitle => 'Add Prescription';

  @override
  String get editTreatmentTitle => 'Edit Treatment';

  @override
  String get addPrescriptionAiScanTooltip => 'Scan prescription with AI';

  @override
  String get addPrescriptionStep0Question => 'What medication will you add?';

  @override
  String get addPrescriptionStep0QuestionAnimal =>
      'What medication or treatment will you add?';

  @override
  String get addPrescriptionStep0Label => 'Medication name';

  @override
  String get addPrescriptionStep0LabelAnimal => 'Medication / treatment name';

  @override
  String get addPrescriptionStep0Hint => 'Enter the medication name';

  @override
  String get addPrescriptionStep0HintAnimal =>
      'Enter the drug or treatment name';

  @override
  String addPrescriptionPetPrefix(String name) {
    return 'Pet: $name';
  }

  @override
  String addPrescriptionPatientPrefix(String name) {
    return 'Patient: $name';
  }

  @override
  String get addPrescriptionStep1Question =>
      'What is the presentation of the medication?';

  @override
  String get addPrescriptionStep1Hint => 'Select an option';

  @override
  String get addPrescriptionStep2Question => 'When will the first dose be?';

  @override
  String addPrescriptionStep2SelectedTime(String time) {
    return 'Selected time: $time';
  }

  @override
  String get addPrescriptionStep3Question => 'How often will you take it?';

  @override
  String get addPrescriptionStep3QuestionAnimal =>
      'How often will it be administered?';

  @override
  String addPrescriptionStep3SelectedHours(int hours) {
    return 'Every $hours hours';
  }

  @override
  String get addPrescriptionStep4Question =>
      'How long will the treatment last?';

  @override
  String get addPrescriptionStep5Question =>
      'Do you have medications in stock?';

  @override
  String get addPrescriptionStep6Question =>
      'Want to add any notes or medical instructions?';

  @override
  String get addPrescriptionStep6NotesHint => 'Enter additional notes here...';

  @override
  String get addPrescriptionStep7Summary => 'Treatment summary';

  @override
  String get addPrescriptionSavedSuccess => 'Treatment saved successfully';

  @override
  String get addPrescriptionUpdatedSuccess => 'Treatment updated successfully';

  @override
  String get addPrescriptionSaveError => 'Error saving treatment';

  @override
  String get chatBotWelcome =>
      'Hello! I am Midi, your MedDue virtual assistant. I\'m here to help you organize your medications, remind you of your doses, or answer any questions you have about the app. How can I help you today?';

  @override
  String get chatBotAskAbout => 'You can ask me about:';

  @override
  String get chatBotQuickMeds => 'My medications';

  @override
  String get chatBotQuickMedsSubtitle => 'Info, doses & schedules';

  @override
  String get chatBotQuickReminders => 'Reminders';

  @override
  String get chatBotQuickRemindersSubtitle => 'Alarms & notifications';

  @override
  String get chatBotQuickProgress => 'My progress';

  @override
  String get chatBotQuickProgressSubtitle => 'Adherence & statistics';

  @override
  String get chatBotQuickFaq => 'FAQ';

  @override
  String get chatBotQuickFaqSubtitle => 'Answer your questions';

  @override
  String get chatBotMedicalDisclaimer =>
      'Midi does not replace professional medical advice. For any health concerns, consult your doctor.';

  @override
  String get chatBotInputHint => 'Ask anything you need...';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileBirthDate => 'Date of birth';

  @override
  String get profileBloodType => 'Blood type';

  @override
  String get profileAllergies => 'Allergies';

  @override
  String get profileNotSpecified => 'Not specified';

  @override
  String get profilePersonalData => 'Personal Information';

  @override
  String get profileName => 'Name';

  @override
  String get profileNameHint => 'Your full name';

  @override
  String get profilePhone => 'Phone Number';

  @override
  String get profilePhoneHint => 'Your phone number';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileEmailHint => 'Your email';

  @override
  String get profileDob => 'Date of Birth';

  @override
  String get profileMedicalData => 'Medical Information';

  @override
  String get profileBloodTypeHint => 'E.g. O+';

  @override
  String get profileAllergiesHint => 'E.g. Penicillin';

  @override
  String get profileImportantMeds => 'Important Medications';

  @override
  String get profileImportantMedsHint => 'The ones you take regularly';

  @override
  String get profileMedicalHistory => 'Medical History';

  @override
  String get profileMedicalHistoryHint => 'Relevant medical conditions';

  @override
  String get profileNearbyPharmacies => 'Nearby Pharmacies';

  @override
  String get profileNearbyPharmaciesSubtitle => 'Search pharmacies on the map';

  @override
  String get profileInfoBannerTitle => 'Important Information';

  @override
  String get profileInfoBannerText =>
      'Keeping your personal and medical data updated helps ensure better assistance during medical emergencies.';

  @override
  String get profileSaveSuccess => 'Profile updated successfully';

  @override
  String get profileSaveButton => 'Save Changes';

  @override
  String get reportsLoginRequired => 'Log in to view your reports.';

  @override
  String get reportsLoadError => 'Error loading report data.';

  @override
  String get reportsNoTreatments => 'No treatments to generate a report.';

  @override
  String get reportsQuickSummary => 'Quick Summary';

  @override
  String get reportsScheduledDoses => 'Scheduled';

  @override
  String get reportsTakenDoses => 'Taken';

  @override
  String get reportsSkippedDoses => 'Skipped';

  @override
  String get reportsNotifiedDoses => 'Notified';

  @override
  String get reportsSnoozedDoses => 'Snoozed';

  @override
  String get tutorialTapToContinue => 'Tap to continue';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialStep1Title => 'Main Menu';

  @override
  String get tutorialStep1Desc =>
      'Access the side menu to view your Profile, PDF Adherence Reports, manage Patients (Caregiver Mode), and adjust Notifications.';

  @override
  String get tutorialStep2Title => 'Midi, your Virtual Assistant';

  @override
  String get tutorialStep2Desc =>
      'Meet Midi, your smart assistant. Chat with him to resolve doubts about medications, doses, side effects, and interactions.';

  @override
  String get tutorialStep3Title => 'Daily Summary';

  @override
  String get tutorialStep3Desc =>
      'Monitor your adherence level today and view pending and taken doses of the day at a glance.';

  @override
  String get tutorialStep4Title => 'Date Selector';

  @override
  String get tutorialStep4Desc =>
      'Navigate through time: tap the date to plan or register medications for past or future days.';

  @override
  String get tutorialStep5Title => 'Add Prescription or Treatment';

  @override
  String get tutorialStep5Desc =>
      'Tap the + button to register new medications, define intake frequencies, and set automatic reminders.';

  @override
  String get tutorialStep6Title => 'Calendar Tab';

  @override
  String get tutorialStep6Desc =>
      'Access the interactive Calendar to view your intake history organized day by day.';

  @override
  String get tutorialStep7Title => 'Day History & Details';

  @override
  String get tutorialStep7Desc =>
      'Review each day by your doses:\n🟢 Taken  🔴 Skipped  🟡 Pending\n\nTap any day to see scheduled doses.';

  @override
  String get tutorialStep8Title => 'My Progress Tab';

  @override
  String get tutorialStep8Desc =>
      'Access the Progress tab to analyze your health statistics, cumulative compliance, and streaks.';

  @override
  String get tutorialStep9Title => 'Statistics & Caregiver Mode';

  @override
  String get tutorialStep9Desc =>
      'Measure your overall adherence percentage, taken vs skipped doses, and compliance per patient if using Caregiver Mode.';

  @override
  String get tutorialStep10Title => 'Filters & Collapsible Summary';

  @override
  String get tutorialStep10Desc =>
      'Filter your progress by Week, Month, or Year. Use \"See more\" to expand the list and toggle order between \"Most recent\" and \"Oldest\".';

  @override
  String get tutorialStep11Title => 'Main Navigation';

  @override
  String get tutorialStep11Desc =>
      'All set! Use the bottom bar to easily navigate between Prescription, Calendar, and My Progress.';

  @override
  String get treatmentSummaryFrequency => 'Frequency';

  @override
  String get durationDays => 'Days';

  @override
  String get durationMonths => 'Months';

  @override
  String get durationYears => 'Years';

  @override
  String get durationIndefinite => 'Indefinite';

  @override
  String get durationTreatmentDuration => 'Treatment duration';

  @override
  String get durationIndefiniteTitle => 'Indefinite Treatment - Optimized';

  @override
  String get durationIndefiniteBullet1 =>
      '• Doses are generated automatically as needed';

  @override
  String get durationIndefiniteBullet2 =>
      '• Better performance in calendar and application';

  @override
  String get durationIndefiniteBullet3 =>
      '• You can pause or stop treatment at any time';

  @override
  String get addPrescriptionStep3Label => 'Interval between doses';

  @override
  String get addPrescriptionStep3Hint => 'E.g.: 8 (every 8 hours)';

  @override
  String get addPrescriptionCurrentStock => 'Current quantity';

  @override
  String get addPrescriptionBoxStock => 'Total quantity per box';

  @override
  String get addPrescriptionDosePerTake => 'Dose per intake';

  @override
  String get addPrescriptionStep6Examples =>
      '(E.g.: \"Take with food\", \"Do not drive\")';

  @override
  String get addPrescriptionStep6NotesLabel => 'Notes (Optional)';

  @override
  String get addPrescriptionStep7Review => 'Review details before confirming';

  @override
  String get addPrescriptionStep7AlarmNotice =>
      'Upon confirming, alarms will be scheduled automatically to remind you of each dose';

  @override
  String addPrescriptionTreatmentUpdated(String medicine) {
    return 'Treatment updated for $medicine';
  }

  @override
  String addPrescriptionRemindersConfigured(String medicine) {
    return 'Reminders configured for $medicine';
  }

  @override
  String get addPrescriptionCurrentStockHint => 'E.g.: 30';

  @override
  String get addPrescriptionBoxStockHint => 'E.g.: 60';

  @override
  String get addPrescriptionDoseHint => 'E.g.: 1';

  @override
  String get addPrescriptionDiscardTitle => 'Discard prescription?';

  @override
  String get addPrescriptionDiscardContent =>
      'You have entered data in the form. If you exit now, changes will be lost.';

  @override
  String get addPrescriptionContinueEditing => 'Keep editing';

  @override
  String get addPrescriptionExitAndDiscard => 'Exit and discard';

  @override
  String get addPrescriptionScanCamera => 'Camera';

  @override
  String get addPrescriptionScanGallery => 'Gallery';

  @override
  String get addPrescriptionScanAnalyzing =>
      'Analyzing prescription with AI...';

  @override
  String get addPrescriptionScanSuccess =>
      'Prescription analyzed successfully. Form completed.';

  @override
  String get addPrescriptionScanNoData =>
      'Could not extract prescription details.';

  @override
  String addPrescriptionScanError(String error) {
    return 'Error analyzing prescription: $error';
  }

  @override
  String get addPrescriptionInteractionWarning =>
      'A potential drug interaction was detected.';

  @override
  String get drugInteractionTitle => 'Interaction Detected ⚠️';

  @override
  String get drugInteractionDisclaimer =>
      'We recommend consulting your doctor or pharmacist before starting both treatments simultaneously.';

  @override
  String get drugInteractionReview => 'Review / Modify';

  @override
  String get drugInteractionContinueAnyway => 'Continue anyway';

  @override
  String get chatBotRecordingNotice => 'Recording... Tap the mic to send';

  @override
  String get chatBotCancelRecording => 'Cancel recording';

  @override
  String get chatBotTakeRecipePhoto => 'Take Prescription Photo';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get helpGuideTitle => 'Reminder Optimization Guide';

  @override
  String get helpGuideSubtitle =>
      'Prevent battery saver or system from muting alarms. Live diagnostics and shortcuts to settings.';

  @override
  String get helpHowToUseTitle => 'How to use the app?';

  @override
  String get helpHowToUseSubtitle =>
      'Learn how to register treatments, schedules, and inventory.';

  @override
  String get helpTermsTitle => 'Terms of Use';

  @override
  String get helpTermsSubtitle => 'Terms of service and responsibilities.';

  @override
  String get helpPrivacyTitle => 'Privacy Policy';

  @override
  String get helpPrivacySubtitle =>
      'How we handle and protect your medical data.';

  @override
  String get helpAppVersionTitle => 'App Version';

  @override
  String get helpAppVersionSubtitle => 'Current version and build information.';

  @override
  String get helpDevelopersTitle => 'Developers';

  @override
  String get helpDevelopersSubtitle => 'Creator team and project credits.';

  @override
  String get helpUnderstood => 'Understood';

  @override
  String get helpLoadingVersion => 'Loading version...';

  @override
  String helpVersionText(String version, String buildNumber) {
    return 'MedDue version $version (Build $buildNumber).';
  }

  @override
  String get helpProgramming => 'Programming:';

  @override
  String get helpDesign => 'Design:';

  @override
  String get helpTesting => 'Testing:';

  @override
  String get helpSpecialThanks =>
      'Special Thanks to the University of Cundinamarca Ubaté branch for encouraging innovative projects and the guidance of teachers and executives.\n\nUniversity of Cundinamarca\nSystems and Computing Engineering\n©All Rights Reserved\n2022-2026';

  @override
  String get reportsEvolutionTitle => 'Adherence Evolution';

  @override
  String get reportsSeeMore => 'See more';

  @override
  String get reportsBreakdownTitle => 'Breakdown by Treatment';

  @override
  String get reportsNoTreatmentsInPeriod =>
      'No treatments registered in this period.';

  @override
  String get reportsSeeLess => 'See less';

  @override
  String get reportsSeeAll => 'See all';

  @override
  String get reportsRecentHistoryTitle => 'Recent History';

  @override
  String get reportsNoRecentRecords => 'No recent records.';

  @override
  String get reportsOmissionsPatternTitle => 'Pattern of Omissions';

  @override
  String get reportsSeeAnalysis => 'View analysis';

  @override
  String get cancel => 'Cancel';

  @override
  String get chatBotSelectFromGallery => 'Select from gallery';

  @override
  String get cardAiHealthTips => 'AI Health Tips';

  @override
  String get cardAiTipsDescription =>
      'Smart clinical tips tailored to each medication and mode.';

  @override
  String get cardViewPro => 'View PRO';

  @override
  String get doseOptionsTitle => 'Dose Options';

  @override
  String get markAsTaken => 'Mark as taken';

  @override
  String get markAsTakenDesc => 'Automatically deducts from inventory';

  @override
  String get doseMarkedTaken => 'Dose marked as taken.';

  @override
  String lowStockWarning(int count) {
    return 'Low stock: $count doses left';
  }

  @override
  String get markAsSkipped => 'Mark as skipped';

  @override
  String get markAsSkippedDesc => 'Will not deduct inventory but logs omission';

  @override
  String get doseMarkedSkipped => 'Dose marked as skipped.';

  @override
  String get deferDose => 'Snooze dose';

  @override
  String get deferDoseDesc => 'Postpones dose by 10, 15, 30 or 60 minutes';

  @override
  String get deferSelectTime =>
      'Select how long you want to postpone the dose:';

  @override
  String deferPlusMinutes(int minutes) {
    return '+$minutes min';
  }

  @override
  String get deferPlusOneHour => '+1 hour';

  @override
  String doseDeferredMinutes(int minutes) {
    return 'Dose snoozed for $minutes minutes.';
  }

  @override
  String get editTreatment => 'Edit treatment';

  @override
  String get editTreatmentDesc => 'Modify only this dose or full treatment';

  @override
  String get deleteTreatment => 'Delete treatment';

  @override
  String get deleteTreatmentDesc => 'Removes this treatment and all its alarms';

  @override
  String get confirmDeleteTitle => 'Confirm deletion';

  @override
  String get confirmDeleteMessage =>
      'Are you sure you want to delete this treatment?';

  @override
  String get treatmentDeleted => 'Treatment deleted.';

  @override
  String get whatToEdit => 'What would you like to edit?';

  @override
  String get editSingleDose => 'Edit only this dose';

  @override
  String editSingleDoseDesc(String time) {
    return 'Change scheduled time for this dose ($time)';
  }

  @override
  String get editFullTreatment => 'Edit full treatment';

  @override
  String get editFullTreatmentDesc =>
      'Modify medication, schedules, duration, and inventory';

  @override
  String get doseTimeChanged => 'Dose time changed.';

  @override
  String get loginToViewPrescriptions => 'Log in to view your prescriptions.';

  @override
  String get errorLoadingPrescriptions =>
      'An error occurred while loading prescriptions.';

  @override
  String get noPrescriptionsYet =>
      'You haven\'t added any prescriptions yet. Add one to get started!';

  @override
  String get generalViewPets => 'Overview (Pets)';

  @override
  String get generalViewAll => 'Overview (All)';

  @override
  String get selectPet => 'Select Pet';

  @override
  String get myProfile => 'My Profile';

  @override
  String get bannerGeneralAllPets => 'Overview: All pets';

  @override
  String get bannerGeneralAllPatients => 'Overview: All patients';

  @override
  String bannerViewingPetTreatments(String name) {
    return 'Viewing treatments for: $name';
  }

  @override
  String bannerViewingPatientSchedule(String name) {
    return 'Viewing medical schedule for: $name';
  }

  @override
  String get chatBotPromptMeds => 'Tell me about my active medications';

  @override
  String get chatBotPromptReminders => 'What are my next reminders for today?';

  @override
  String get chatBotPromptProgress =>
      'Show me my progress report and adherence statistics';

  @override
  String get chatBotPromptFaq =>
      'What are the frequently asked questions about using the app?';

  @override
  String get chatBotNoAudioDetected => 'No audio detected. Please try again.';

  @override
  String get chatBotEditMessageTitle => 'Edit message';

  @override
  String get chatBotSaveAndResend => 'Save and resend';

  @override
  String get appearanceCalendarSaved => 'Calendar layout saved.';

  @override
  String get appearanceInterfaceSaved => 'Interface style saved.';

  @override
  String get appearanceScreenModeTitle => 'Display mode';

  @override
  String get appearanceSectionThemeNav => 'Theme & Navigation';

  @override
  String get appearanceScreenModeSubtitle => 'Choose how the app looks.';

  @override
  String get appearanceThemeLight => 'Light';

  @override
  String get appearanceThemeLightDesc => 'Day mode';

  @override
  String get appearanceThemeDark => 'Dark';

  @override
  String get appearanceThemeDarkDesc => 'Night mode';

  @override
  String get appearanceThemeSystem => 'System';

  @override
  String get appearanceThemeSystemDesc => 'Automatic (system)';

  @override
  String get appearanceNavStyleTitle => 'Navigation style';

  @override
  String get appearanceNavStyleSubtitle =>
      'Choose the style of your navigation bar.';

  @override
  String get appearanceNavClassic => 'Classic';

  @override
  String get appearanceNavClassicDesc => 'Traditional navigation bar';

  @override
  String get appearanceNavModern => 'Modern';

  @override
  String get appearanceNavModernDesc => 'Premium floating bar';

  @override
  String get appearanceCalendarViewTitle => 'Calendar view';

  @override
  String get appearanceCalendarViewSubtitle =>
      'Choose how many days to display simultaneously in the Calendar.';

  @override
  String get appearanceCalendarWeekly => 'Weekly';

  @override
  String get appearanceCalendarWeeklyDesc => '1 row';

  @override
  String get appearanceCalendarBiweekly => 'Biweekly';

  @override
  String get appearanceCalendarBiweeklyDesc => '2 rows';

  @override
  String get appearanceCalendarMonthly => 'Monthly';

  @override
  String get appearanceCalendarMonthlyDesc => 'Full month';

  @override
  String get optionsPersonalizationWizard => 'Personalization Wizard';

  @override
  String get optionsPersonalizationWizardSubtitle =>
      'Re-run the guided setup to adjust your profile, purpose, and style.';

  @override
  String get optionsSettingsUpdatedSuccess => 'Settings updated successfully.';

  @override
  String get onboardingTakePhoto => 'Take photo with camera';

  @override
  String get onboardingChooseGallery => 'Choose from gallery';

  @override
  String get onboardingWelcomeTitle => 'Welcome to MedDue!';

  @override
  String get onboardingWelcomeSubtitle =>
      'Your smart assistant to never miss a dose and care for your loved ones.';

  @override
  String get onboardingPunctualityTitle => 'Reliable Punctuality';

  @override
  String get onboardingPunctualityDesc =>
      'On-time alarms that ring even without internet or signal.';

  @override
  String get onboardingPrivacyTitle => 'Protected Medical Privacy';

  @override
  String get onboardingPrivacyDesc =>
      'Your treatments and prescriptions stay protected and isolated.';

  @override
  String get onboardingCaregiverTitle => 'Caregiver & Patients Mode';

  @override
  String get onboardingCaregiverDesc =>
      'Organize doses for your parents, children, or patients in one app.';

  @override
  String get onboardingAcceptTerms =>
      'I have read and accept the Terms of Service and Medical Data Privacy Policy.';

  @override
  String get onboardingIdentityTitle => 'What would you like us to call you?';

  @override
  String get onboardingIdentitySubtitle =>
      'We will personalize your reminders, reports, and assistant voice.';

  @override
  String get onboardingChangePhoto => 'Change photo';

  @override
  String get onboardingUploadPhoto => 'Upload photo';

  @override
  String get onboardingNameLabel => 'Name or nickname';

  @override
  String get onboardingNameHint => 'E.g. Alex Smith';

  @override
  String get onboardingGoogleNameNote =>
      'If you signed in with Google, your name was loaded automatically.';

  @override
  String get onboardingPurposeTitle => 'How will you use MedDue?';

  @override
  String get onboardingPurposeSubtitle =>
      'We will adapt the home screen and options to your needs.';

  @override
  String get onboardingPurposePersonalTitle => 'For me (Personal Use)';

  @override
  String get onboardingPurposePersonalDesc =>
      'Track my own medications, prescriptions, and daily adherence.';

  @override
  String get onboardingPurposeCaregiverTitle => 'I\'m a Caregiver / Family';

  @override
  String get onboardingPurposeCaregiverDesc =>
      'Manage doses for parents, children, patients, or other family members.';

  @override
  String get onboardingPurposeAnimalTitle => 'Pets & Animals (Veterinary)';

  @override
  String get onboardingPurposeAnimalDesc =>
      'Manage treatments, doses, and reminders for pets or veterinary clinics.';

  @override
  String get onboardingStyleTitle => 'Which visual style do you prefer?';

  @override
  String get onboardingStyleSubtitle =>
      'You can change this anytime in Settings.';

  @override
  String get onboardingStyleModernTitle => 'Modern (Recommended)';

  @override
  String get onboardingStyleModernDesc =>
      'Visual design with floating cards, soft gradients, and capsule bar.';

  @override
  String get onboardingStyleClassicTitle => 'Classic';

  @override
  String get onboardingStyleClassicDesc =>
      'Clean, direct, traditional design focused on simplicity.';

  @override
  String get onboardingStyleAccessibleTitle => 'Accessible / Simplified';

  @override
  String get onboardingStyleAccessibleDesc =>
      'Large buttons, high-visibility typography, and high contrast (ideal for seniors).';

  @override
  String get onboardingReminderTitle => 'How would you like to be reminded?';

  @override
  String get onboardingReminderSubtitle =>
      'Choose the alert intensity for your medication doses.';

  @override
  String get onboardingReminderAlarmTitle => 'Alarm Mode (Recommended)';

  @override
  String get onboardingReminderAlarmDesc =>
      'Rings continuously like an alarm clock and lights up the screen until you respond.';

  @override
  String get onboardingReminderActiveTitle => 'Active Mode';

  @override
  String get onboardingReminderActiveDesc =>
      'Interactive notification with quick buttons to Take, Skip, or Snooze.';

  @override
  String get onboardingReminderInfoTitle => 'Informational Mode';

  @override
  String get onboardingReminderInfoDesc =>
      'Discreet notification that automatically logs the dose.';

  @override
  String onboardingSummaryTitle(String name) {
    return 'All set';
  }

  @override
  String get onboardingSummarySubtitle =>
      'Review your setup before getting started.';

  @override
  String get onboardingSummaryValPersonal => 'Personal Use';

  @override
  String get onboardingSummaryValCaregiver => 'Caregiver Mode';

  @override
  String get onboardingSummaryValAnimals => 'Animal Mode';

  @override
  String get onboardingSummaryValModern => 'Modern';

  @override
  String get onboardingSummaryValClassic => 'Classic';

  @override
  String get onboardingSummaryValAccessible => 'Accessible / Simplified';

  @override
  String get onboardingSummaryValAlarm => 'Alarm Clock';

  @override
  String get onboardingSummaryValActive => 'Active Mode';

  @override
  String get onboardingSummaryValInfo => 'Informational';

  @override
  String get onboardingDefaultFriend => 'Friend';

  @override
  String get onboardingBtnContinue => 'Continue';

  @override
  String get onboardingBtnStart => 'Start using MedDue';

  @override
  String onboardingSaveError(String error) {
    return 'Error saving settings: $error';
  }

  @override
  String get drawerProActive => 'MedDue Pro Active';

  @override
  String get drawerGetPro => 'Get MedDue Pro';

  @override
  String get drawerAnnualPlanActive => 'Annual Plan Active';

  @override
  String get drawerMonthlyPlanActive => 'Monthly Plan Active';

  @override
  String get drawerProSubtitle => 'Unlimited treatments and reports';

  @override
  String get subCloseTooltip => 'Close';

  @override
  String get subBadgePro => 'MEDDUE PRO';

  @override
  String get subTitleMemberPro => 'You\'re already a Pro Member!';

  @override
  String get subTitleNoLimits =>
      'Care for your health and your family without limits';

  @override
  String get subSubtitleActiveAnnual =>
      'Your subscription is active (Annual Plan).\nYou enjoy all Pro benefits.';

  @override
  String get subSubtitleActiveMonthly =>
      'Your subscription is active (Monthly Plan).\nYou enjoy all Pro benefits.';

  @override
  String subSubtitleSourceFeature(String feature) {
    return 'To use $feature, upgrade to MedDue Pro at an affordable price.';
  }

  @override
  String get subSubtitleDefault =>
      'Unlock advanced tools built for your peace of mind and your family.';

  @override
  String get subCardMedicationsTitle1 => 'Unlimited medications';

  @override
  String get subCardMedicationsTitle2 => 'and treatments';

  @override
  String get subCardMedicationsSubtitle =>
      'Go beyond the free plan\'s 3-treatment limit.';

  @override
  String get subCardMedicationsDialogTitle =>
      'Unlimited Medications & Treatments';

  @override
  String get subCardMedicationsDialogDesc =>
      'On the free plan you can manage up to 3 simultaneous treatments. With MedDue Pro you can add unlimited treatments, prescriptions, and reminders, plus scan prescriptions with AI Vision.';

  @override
  String get subCardCaregiverTitle1 => 'Unlimited Caregiver';

  @override
  String get subCardCaregiverTitle2 => '& Pets Mode';

  @override
  String get subCardCaregiverSubtitle =>
      'Add patients, family members, or pets without restrictions.';

  @override
  String get subCardCaregiverDialogTitle => 'Unlimited Caregiver & Pets Mode';

  @override
  String get subCardCaregiverDialogDesc =>
      'Create and manage multiple independent profiles for family members, patients, or veterinary pets, with completely separate doses and schedules.';

  @override
  String get subCardPdfReportsTitle => 'PDF Medical Reports';

  @override
  String get subCardPdfReportsSubtitle =>
      'Export your adherence and doses to share with your doctor.';

  @override
  String get subCardPdfReportsDialogTitle => 'PDF Medical Reports';

  @override
  String get subCardPdfReportsDialogDesc =>
      'Generate complete clinical PDF documents with your adherence rate, taken doses, and notes to share directly with your specialist.';

  @override
  String get subCardVoiceAiTitle1 => 'Midi Voice Assistant';

  @override
  String get subCardVoiceAiTitle2 => '(AI Pro)';

  @override
  String get subCardVoiceAiSubtitle =>
      'Speak via voice messages and listen to Midi\'s responses.';

  @override
  String get subCardVoiceAiDialogTitle => 'Midi Voice Assistant (AI Pro)';

  @override
  String get subCardVoiceAiDialogDesc =>
      'Ask questions about your medications by voice and listen to spoken responses from Midi, your AI assistant.';

  @override
  String get subCardHomeWidgetsTitle => 'Home Screen Widgets';

  @override
  String get subCardHomeWidgetsSubtitle =>
      'Mark your doses directly from your phone\'s home screen.';

  @override
  String get subCardHomeWidgetsDialogTitle => 'Home Screen Widgets';

  @override
  String get subCardHomeWidgetsDialogDesc =>
      'Track your upcoming doses and log taken medications directly from interactive home screen widgets.';

  @override
  String get subActiveBannerTitle => 'Active Subscription';

  @override
  String subActiveBannerValidUntil(String date) {
    return 'Valid until: $date';
  }

  @override
  String get subActiveBannerPermanent => 'Active & Permanent Subscription';

  @override
  String get subPlanAnnualTitle => 'Annual Plan';

  @override
  String get subPlanAnnualBadge => 'SAVE 44%';

  @override
  String get subPlanAnnualPrice => '\$39.90';

  @override
  String get subPlanAnnualPeriod => '/ year';

  @override
  String get subPlanAnnualSubtext => 'Equivalent to \$3.32/month';

  @override
  String get subPlanMonthlyTitle => 'Monthly Plan';

  @override
  String get subPlanMonthlyPrice => '\$5.90';

  @override
  String get subPlanMonthlyPeriod => '/ month';

  @override
  String get subPlanMonthlySubtext => 'Cancel anytime';

  @override
  String get subBtnAnnualCta => 'Subscribe for \$39.90 / year';

  @override
  String get subBtnMonthlyCta => 'Subscribe for \$5.90 / month';

  @override
  String get subPriceDisclaimer => 'Cancel anytime with no penalty.';

  @override
  String get subDialogGotIt => 'Got it';

  @override
  String get subSnackLoginRequired => 'Please sign in to subscribe.';

  @override
  String get subSnackWelcomePro =>
      '🎉 Welcome to MedDue Pro! All features are unlocked.';

  @override
  String subSnackError(String error) {
    return 'Error processing subscription: $error';
  }

  @override
  String get subModalCancelTitle => 'Return to Free Plan';

  @override
  String get subModalCancelContent =>
      'Are you sure you want to return to the free plan? Unlimited features, AI scanning, PDF reports, AI voice, and advanced modes will be disabled.';

  @override
  String get subModalKeepPro => 'Keep Pro';

  @override
  String get subModalConfirmCancel => 'Confirm';

  @override
  String get subSnackCanceledSuccess => 'You have returned to the Free Plan.';

  @override
  String subSnackCancelError(String error) {
    return 'Error canceling: $error';
  }

  @override
  String get onboardingSummaryUser => 'Usuário';

  @override
  String get onboardingSummaryPurpose => 'Objetivo';

  @override
  String get onboardingSummaryStyle => 'Estilo Visual';

  @override
  String get onboardingSummaryReminders => 'Lembretes';

  @override
  String get optionsSectionGeneral => 'General & Personalization';

  @override
  String get optionsSectionAlerts => 'Alerts & Privacy';

  @override
  String get optionsSectionModes => 'Specialized Modes';

  @override
  String get optionsSectionGuided => 'Guided Setup';

  @override
  String get optionsMidiTitle => 'AI Assistant (Midi)';

  @override
  String get optionsMidiSubtitle =>
      'Neural voice, auto-read, speed, and response style.';

  @override
  String get optionsCaregiverClinicalTitle => 'Clinical / Hospital Mode';

  @override
  String get optionsCaregiverClinicalSubtitle =>
      'Alerts, floors, beds, and team patients.';

  @override
  String get optionsCaregiverFamilyTitle => 'Family Caregiver Mode';

  @override
  String get optionsCaregiverFamilySubtitle =>
      'Alerts and follow-up for family or caregivers.';

  @override
  String get optionsAnimalClinicTitle => 'Veterinary Mode';

  @override
  String get optionsAnimalClinicSubtitle =>
      'Boxes, microchip, and veterinary team alerts.';

  @override
  String get optionsAnimalHomeTitle => 'Home Pets';

  @override
  String get optionsAnimalHomeSubtitle =>
      'Treatments and alerts for your pets.';

  @override
  String get optionsPlanWorkspaceTitle => 'Plan & Workspace';

  @override
  String optionsPlanWorkspaceSubtitle(String planName) {
    return '$planName · Change plan or manage team';
  }

  @override
  String get languageSectionInterface => 'Interface language';

  @override
  String get accessibilityTitle => 'Accessibility';

  @override
  String get accessibilitySeniorEnable => 'Enable all aids (Senior Mode)';

  @override
  String get accessibilitySeniorRestore => 'Restore standard view';

  @override
  String get accessibilitySeniorEnabledSnack => 'Full Senior Mode enabled.';

  @override
  String get accessibilitySeniorRestoredSnack =>
      'Accessibility settings restored to standard mode.';

  @override
  String get accessibilitySectionReadability => 'Readability & Contrast';

  @override
  String get accessibilityLargeTextTitle => 'Large Text';

  @override
  String get accessibilityLargeTextDesc =>
      'Increases global font size for easier reading without eye strain.';

  @override
  String get accessibilityHighContrastTitle => 'High Contrast';

  @override
  String get accessibilityHighContrastDesc =>
      'Enhances color, text, and border contrast for maximum clarity.';

  @override
  String get accessibilityCardBorderTitle => 'Card borders';

  @override
  String get accessibilityCardBorderDesc =>
      'Draws a clear outline around all cards and information blocks.';

  @override
  String get accessibilitySectionInteraction => 'Interaction & Simplicity';

  @override
  String get accessibilityLargeButtonsTitle => 'Large Buttons';

  @override
  String get accessibilityLargeButtonsDesc =>
      'Expands primary button height (min. 56 px) for easier tapping.';

  @override
  String get accessibilitySimplifiedTitle => 'Simplified Interface';

  @override
  String get accessibilitySimplifiedDesc =>
      'Hides secondary details and keeps only the essentials: your medications and doses.';

  @override
  String get appearanceTitle => 'Design & Appearance';

  @override
  String get appearanceSectionLayout => 'Layout & Effects';

  @override
  String get appearanceScrollFadeTitle => 'Soft scroll fade';

  @override
  String get appearanceScrollFadeDescModern =>
      'Gently fades the top and bottom edges of lists for smoother transitions.';

  @override
  String get appearanceScrollFadeDescClassic =>
      'Fades edges while scrolling (visible when using Modern navigation style).';

  @override
  String get appearanceScrollFadeEnabledSnack => 'Scroll fade enabled.';

  @override
  String get appearanceScrollFadeDisabledSnack => 'Scroll fade disabled.';

  @override
  String get appearanceThemeSaved => 'Theme saved.';

  @override
  String get privacyTitle => 'Data & Privacy';

  @override
  String get privacySectionScreen => 'Screen Privacy';

  @override
  String get privacySecureScreenTitle => 'Screenshot protection';

  @override
  String get privacySecureScreenDesc =>
      'Blocks screenshots and hides MedDue\'s preview in the app switcher.';

  @override
  String get privacySecureScreenEnabledSnack =>
      'Screen protection enabled (Anti-screenshot).';

  @override
  String get privacySecureScreenDisabledSnack => 'Screen protection disabled.';

  @override
  String get privacySecureScreenFailedSnack =>
      'Could not change screen protection on this device.';

  @override
  String get privacyHideMedTitle => 'Hide medication on lock screen';

  @override
  String get privacyHideMedDesc =>
      'Hides the specific medication name in notifications while locked.';

  @override
  String get privacyHideMedEnabledSnack =>
      'Medication names hidden on lock screen.';

  @override
  String get privacyHideMedDisabledSnack =>
      'Medication names visible on lock screen.';

  @override
  String get privacySectionLegal => 'Legal Documentation & Transparency';

  @override
  String get privacyLegalTitle => 'Terms & Privacy Policy';

  @override
  String privacyLegalSubtitle(String version) {
    return 'Current documents (v$version). Compliant with Google Play Health Apps & GDPR.';
  }

  @override
  String get privacySectionData => 'Data Management & Deletion';

  @override
  String get privacyClearHistoryTitle => 'Delete medical history';

  @override
  String get privacyClearHistorySubtitle =>
      'Permanently deletes all your registered treatments and cancels their alarms.';

  @override
  String get privacyClearChatsTitle => 'Delete AI chat history';

  @override
  String get privacyClearChatsSubtitle =>
      'Deletes all saved conversations with the Midi assistant.';

  @override
  String get privacyDeleteAccountTitle => 'Delete my account & personal data';

  @override
  String get privacyDeleteAccountSubtitle =>
      'Irreversibly deletes your account, managed profiles, and all your data.';

  @override
  String get privacyHiddenMedTitle => 'Scheduled medication';

  @override
  String get privacyHiddenMedBody =>
      'It\'s time for your scheduled dose. Unlock to view details.';

  @override
  String get notificationsTitle => 'Notifications & Alarms';

  @override
  String get notificationsDefaultPhoneAlarm => 'Phone Alarm (Default)';

  @override
  String get notificationsSectionMode => 'Reminder Mode';

  @override
  String get notificationsModeAuto => 'Informational';

  @override
  String get notificationsModeActive => 'Active';

  @override
  String get notificationsModeAlarm => 'Alarm';

  @override
  String get notificationsModeUpdatedSnack => 'Reminder mode updated.';

  @override
  String get notificationsSnoozeTitle => 'Snooze duration';

  @override
  String notificationsSnoozeSavedSnack(String minutes) {
    return 'Snooze duration saved ($minutes min).';
  }

  @override
  String get notificationsSectionSound => 'Alarm Sound';

  @override
  String get notificationsSectionReliability => 'Background Reliability';

  @override
  String get notificationsTestAlarm => 'Test Alarm';

  @override
  String get midiOptionsTitle => 'AI Assistant (Midi)';

  @override
  String get midiResponseStyleHeader => 'Response style';

  @override
  String get midiResponseStyleDesc =>
      'Choose how detailed you want Midi\'s responses to be.';

  @override
  String get midiStyleConcise => 'Concise';

  @override
  String get midiStyleBalanced => 'Balanced';

  @override
  String get midiStyleDetailed => 'Detailed';

  @override
  String get midiVoiceSectionHeader => 'Neural voice & reading';

  @override
  String get midiAutoReadLabel => 'Auto-read';

  @override
  String get midiAutoReadVoiceOnly => 'Voice only';

  @override
  String get midiAutoReadAlways => 'Always';

  @override
  String get midiAutoReadOff => 'Off';

  @override
  String get midiSpeedLabel => 'Speech speed';

  @override
  String get midiSpeedCalm => 'Calm';

  @override
  String get midiSpeedNatural => 'Natural';

  @override
  String get midiSpeedAgile => 'Brisk';

  @override
  String get midiPreferredVoiceHeader => 'Preferred neural voice';

  @override
  String get midiVoiceAutoTitle => 'Automatic (Recommended)';

  @override
  String get midiVoiceAutoSubtitle =>
      'Prioritizes the best available neural voice';

  @override
  String get midiVoiceAutoBadge => 'Auto';

  @override
  String get midiVoiceEmpty =>
      'No additional voices detected on this device. Midi will use the system default voice.';

  @override
  String get midiVoiceNeuralBadge => 'Neural HD';

  @override
  String get midiVoiceLocalBadge => 'Local';

  @override
  String get caregiverModeTitle => 'Caregiver Mode';

  @override
  String get caregiverModeToggleTitle => 'Enable Caregiver Mode';

  @override
  String get caregiverModeToggleDesc =>
      'Enables multi-profile management and consolidated reminders for family or patients.';

  @override
  String get caregiverModeActivatedSnack => 'Caregiver Mode enabled.';

  @override
  String get caregiverModeActivatedReplacedSnack =>
      'Caregiver Mode enabled (Animal Mode disabled).';

  @override
  String get caregiverModeDeactivatedSnack => 'Caregiver Mode disabled.';

  @override
  String get animalModeTitle => 'Animal Mode (Veterinary)';

  @override
  String get animalModeToggleTitle => 'Enable Animal Mode (Veterinary)';

  @override
  String get animalModeToggleDesc =>
      'Adapts the interface, reminders, and records for home pets or veterinary patients.';

  @override
  String get animalModeActivatedSnack => 'Animal Mode enabled.';

  @override
  String get animalModeActivatedReplacedSnack =>
      'Animal Mode enabled (Caregiver Mode disabled).';

  @override
  String get animalModeDeactivatedSnack => 'Animal Mode disabled.';

  @override
  String get emptyHiddenPersonalAnimals =>
      'Your personal profile is hidden. Add a pet to get started.';

  @override
  String get emptyHiddenPersonalCaregiver =>
      'Your personal profile is hidden. Add a patient or family member to get started.';

  @override
  String alarmNotificationTitle(String med) {
    return 'Time to take: $med';
  }

  @override
  String alarmNotificationTitlePatient(String med, String patient) {
    return 'Give $med to $patient';
  }

  @override
  String get alarmNotificationBodySelf =>
      'Please confirm if you took your dose.';

  @override
  String alarmNotificationBodyDose(String dose, String unit) {
    return 'It\'s time to give $dose $unit.';
  }

  @override
  String alarmNotificationBodyAuto(String hours) {
    return 'Dose logged automatically. Next dose in $hours hours.';
  }

  @override
  String alarmLocationRoom(String room) {
    return 'Located in Room $room';
  }

  @override
  String alarmLocationBox(String box) {
    return 'Located in Box/Cage $box';
  }

  @override
  String alarmLocationRoomShort(String room) {
    return 'Room $room';
  }

  @override
  String alarmLocationBoxShort(String box) {
    return 'Box $box';
  }

  @override
  String alarmLocationCategory(String category) {
    return 'Location: $category';
  }

  @override
  String get alarmRingingBadge => 'MEDDUE • MEDICATION TIME';

  @override
  String get alarmRingingTestBadge => 'ALARM MODE TEST';

  @override
  String alarmDoseBadge(String dose, String unit) {
    return 'Dose: $dose $unit';
  }

  @override
  String get alarmActionTake => 'Take Dose';

  @override
  String alarmActionSnooze(String minutes) {
    return 'Snooze ($minutes min)';
  }

  @override
  String get alarmActionSkip => 'Skip';

  @override
  String get alarmRevealMedName => 'Show name';

  @override
  String get alarmHideMedName => 'Hide name';

  @override
  String get commonDone => 'Done';

  @override
  String get commonNext => 'Next';

  @override
  String get widgetAllCaughtUp => 'All caught up';

  @override
  String get widgetLoginToSeeDoses => 'Sign in to view your doses';

  @override
  String get widgetNoPendingToday => 'No pending doses today';

  @override
  String widgetTodaySummary(String taken, String total) {
    return 'Today: $taken/$total taken';
  }

  @override
  String widgetTodayShort(String taken, String total) {
    return '$taken/$total today';
  }

  @override
  String get widgetScheduledMedication => 'Scheduled medication';

  @override
  String get widgetDoseTakenTitle => 'Dose marked as taken!';

  @override
  String get widgetDoseTakenBody =>
      'The dose was recorded from the MedDue Widget.';

  @override
  String get widgetDoseSnoozedTitle => 'Dose snoozed';

  @override
  String widgetDoseSnoozedBody(String minutes) {
    return 'The dose has been snoozed for $minutes minutes.';
  }

  @override
  String get widgetDoseSkippedTitle => 'Dose skipped';

  @override
  String get widgetDoseSkippedBody => 'You skipped this dose.';

  @override
  String get notificationsCardManagementTitle => 'Dose management';

  @override
  String get notificationsCardManagementSubtitle =>
      'Choose between a discreet alert, interactive notification, or full-screen alarm.';

  @override
  String get notificationsModeAutoSubtitle => 'Auto logged';

  @override
  String get notificationsModeActiveSubtitle => 'With actions';

  @override
  String get notificationsModeAlarmSubtitle => 'Full screen';

  @override
  String get notificationsModeAlarmDesc =>
      'Alarm Mode (Recommended): Rings continuously and wakes the full screen like an alarm clock until you confirm or snooze the dose.';

  @override
  String get notificationsModeActiveDesc =>
      'Active Mode: Shows an interactive notification with sound and quick buttons to mark the dose as Taken, Skipped, or Snoozed.';

  @override
  String get notificationsModeAutoDesc =>
      'Informational Mode: Sends a discreet reminder at the scheduled time and logs the dose automatically in your schedule.';

  @override
  String get notificationsSectionSoundSnoozeTest => 'Sound, Snooze & Test';

  @override
  String get notificationsLiveSimTitle => 'Live Simulation';

  @override
  String get notificationsLiveSimSubtitle =>
      'Preview how the full-screen Alarm Mode will look and sound on your phone.';

  @override
  String get notificationsTestAlarmButton => 'Test Alarm Mode Now';

  @override
  String get notificationsSectionReliabilityPrivacy =>
      'System Reliability & Privacy';

  @override
  String get notificationsReliabilityCardTitle => 'Alarm & Battery Reliability';

  @override
  String get notificationsReliabilityCardSubtitle =>
      'Make sure Android allows MedDue to ring on time in the background.';

  @override
  String get notificationsStatusOptimal => 'Optimal';

  @override
  String get notificationsStatusReview => 'Review';

  @override
  String get notificationsPermissionsOk =>
      'Battery, notifications, and exact alarms are properly authorized.';

  @override
  String get notificationsPermissionsMissing =>
      'Key permissions are missing or battery saving is active, which could delay or silence alarms.';

  @override
  String get notificationsOpenOptimizationGuide =>
      'Open Device Optimization Guide';

  @override
  String get notificationsHideMedTitle => 'Hide medication on lock screen';

  @override
  String get notificationsHideMedSubtitle =>
      'Hides the specific medication name in notifications while the phone is locked.';

  @override
  String get notificationsHideMedOnSnack =>
      'Medication names hidden on the lock screen.';

  @override
  String get notificationsHideMedOffSnack =>
      'Medication names visible on the lock screen.';

  @override
  String get notificationsSnoozeCardTitle => 'Snooze duration';

  @override
  String get notificationsSnoozeCardSubtitle =>
      'Minutes the alarm waits when you tap \"Snooze\".';

  @override
  String get notificationsSnoozeCustomOption => 'Custom...';

  @override
  String get notificationsSnoozeCustomTitle => 'Custom duration';

  @override
  String get notificationsSnoozeCustomPrompt =>
      'Enter the snooze duration in minutes (1 to 120):';

  @override
  String get notificationsSnoozeCustomHint => 'e.g. 8';

  @override
  String get notificationsSnoozeInvalidSnack =>
      'Enter a valid number between 1 and 120 minutes.';

  @override
  String get notificationsAlarmSoundTitle => 'Alarm Tone & Sound';

  @override
  String get notificationsAlarmSoundSubtitle =>
      'Configure Alarm Mode sound with your phone tones or custom MedDue tones.';

  @override
  String get notificationsAlarmToneCustomBadge => 'MedDue Custom';

  @override
  String get notificationsAlarmTonePhoneBadge => 'Phone Tone';

  @override
  String get notificationsStopPreviewTooltip => 'Stop preview';

  @override
  String get notificationsPlayPreviewTooltip => 'Play tone';

  @override
  String get notificationsChangeToneButton => 'Change Alarm Tone';

  @override
  String notificationsToneSelectedSnack(String title) {
    return 'Alarm tone selected: $title';
  }

  @override
  String get notificationsModeReactivateError =>
      'Could not reschedule alarms. Please try again.';

  @override
  String get calendarLoginRequired => 'Sign in to view the calendar.';

  @override
  String get calendarLoadError => 'Could not load calendar data.';

  @override
  String get legalPageTitle => 'Legal & Privacy';

  @override
  String get legalTabTerms => 'Terms of Use';

  @override
  String get legalTabPrivacy => 'Privacy Policy';

  @override
  String legalVersionBanner(String version, String updated) {
    return 'Version $version • Updated: $updated';
  }

  @override
  String get legalAcceptButton => 'Understood & Accept Terms';

  @override
  String get tutorialHubTitle => 'Tutorials & Guides';

  @override
  String get tutorialGuidePrevious => 'Previous';

  @override
  String get tutorialGuideGotIt => 'Got it!';

  @override
  String get pdfReportTitle => 'Adherence Report';

  @override
  String pdfReportPeriod(String interval) {
    return 'Report Period: $interval';
  }

  @override
  String get pdfAdherenceRate => 'Adherence Rate';

  @override
  String pdfDosesTaken(String count) {
    return 'Doses Taken: $count';
  }

  @override
  String pdfDosesSkipped(String count) {
    return 'Doses Skipped: $count';
  }

  @override
  String pdfDosesNotified(String count) {
    return 'Doses Notified: $count';
  }

  @override
  String pdfDosesSnoozed(String count) {
    return 'Doses Snoozed: $count';
  }

  @override
  String get pdfBreakdownTitle => 'Breakdown by Treatment';

  @override
  String get pdfColMedication => 'Medication';

  @override
  String get pdfColCompliance => 'Compliance';

  @override
  String get pdfColTaken => 'Taken';

  @override
  String get pdfColScheduled => 'Scheduled';

  @override
  String get pdfIntervalWeek => 'WEEK';

  @override
  String get pdfIntervalMonth => 'MONTH';

  @override
  String get pdfIntervalYear => 'YEAR';

  @override
  String get pdfIntervalAll => 'ALL TIME';

  @override
  String get alarmToneSheetTitle => 'Alarm Tone';

  @override
  String get alarmToneSheetSubtitle =>
      'Choose how your phone sounds in Alarm Mode';

  @override
  String alarmToneTabCustom(String count) {
    return 'Custom ($count)';
  }

  @override
  String get alarmToneTabPhone => 'From Phone';

  @override
  String get alarmToneDoneButton => 'Done';

  @override
  String get alarmToneBadgeSystem => 'System';

  @override
  String get alarmToneBadgeDevice => 'Device';

  @override
  String get alarmToneDefaultSubtitle =>
      'Official alarm tone from your system clock';

  @override
  String get alarmToneRingtoneTitle => 'Phone ringtone';

  @override
  String get alarmToneRingtoneSubtitle => 'Tone assigned to incoming calls';

  @override
  String get alarmToneSystemPickerTitle => 'Choose from phone picker...';

  @override
  String get alarmToneSystemPickerSubtitle =>
      'Browse all tones and sounds stored on your device';

  @override
  String get alarmToneDetectedHeader => 'TONES DETECTED ON YOUR DEVICE';

  @override
  String get alarmToneInstalledSubtitle => 'Tone installed on your phone';

  @override
  String get alarmToneStopTooltip => 'Stop';

  @override
  String get alarmTonePlayTooltip => 'Preview';

  @override
  String get subSegmentPersonal => 'Personal';

  @override
  String get subSegmentEnterprise => 'Business';

  @override
  String get subBillingAnnual => 'Annual';

  @override
  String get subBillingMonthly => 'Monthly';

  @override
  String get subPeriodYear => 'year';

  @override
  String get subPeriodMonth => 'month';

  @override
  String subContinueButton(String price, String period) {
    return 'Continue · $price / $period';
  }

  @override
  String get qrJoinWithCodeTitle => 'Join with a QR code';

  @override
  String get qrScanCodeButton => 'Scan QR code';

  @override
  String qrCodeCopiedSnack(String code) {
    return 'Code $code copied to clipboard';
  }

  @override
  String get qrLinkCopiedSnack => 'Invite link copied to clipboard';

  @override
  String get qrShareCopiedSnack => 'Invite link copied to share';

  @override
  String get onbNameTitle => 'What should we call you?';

  @override
  String get onbNameSubtitle =>
      'We\'ll personalize your reminders, reports, and your assistant\'s greetings.';

  @override
  String get onbNameLabel => 'Name or nickname';

  @override
  String get onbNameGoogleHint =>
      'If you signed in with Google, we prefill your name automatically.';

  @override
  String onbProfileGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get onbProfileEmpty => 'Your MedDue profile';

  @override
  String get onbContinue => 'Continue';

  @override
  String get onbSaveChanges => 'Save changes';

  @override
  String get onbStartUsing => 'Start using MedDue';

  @override
  String get chatQuickWhenEndsTitle => 'When does it end?';

  @override
  String get chatQuickWhenEndsSubtitle => 'Dates and days left';

  @override
  String get chatPromptMyMeds => 'Tell me about my active medications';

  @override
  String get chatPromptWhenEnds =>
      'When will my treatment end and how many days are left?';

  @override
  String get chatPromptReminders => 'What are my upcoming reminders for today?';

  @override
  String get chatPromptProgress =>
      'Show me my progress report and adherence statistics';

  @override
  String get tutorialFreePlanBadge => 'Free Plan';

  @override
  String tutorialGuidesCompleted(String completed, String total) {
    return '$completed of $total guides completed';
  }

  @override
  String get tutorialHeroTitle => 'Learn how to get the most out of MedDue';

  @override
  String get tutorialStartTourButton => 'Start on-screen tour';

  @override
  String get tutorialGuidesByFeature => 'Guides by feature';

  @override
  String get tutorialBadgeCompleted => 'Completed';

  @override
  String get tutorialBadgeActiveInPlan => 'Active in your plan';

  @override
  String tutorialStepsCount(String count) {
    return '$count steps';
  }

  @override
  String get subActiveBadge => 'ACTIVE';

  @override
  String subValidUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get subActiveSubscription => 'Active subscription';

  @override
  String get subSharedAccess => 'Shared access';

  @override
  String get subPlanAnnual => 'Annual plan';

  @override
  String get subPlanMonthly => 'Monthly plan';

  @override
  String get subCatalogHeroPersonalTitle => 'Your health, without limits';

  @override
  String get subCatalogHeroEnterpriseTitle => 'For healthcare teams';

  @override
  String get subCatalogHeroPersonalSubtitle =>
      'Personal and family plans with everything included.';

  @override
  String get subCatalogHeroEnterpriseSubtitle =>
      'Veterinary clinics, medical centers, and hospitals with QR access.';

  @override
  String subUnlockFeatureSubtitle(String feature) {
    return 'Unlock $feature.';
  }

  @override
  String get subChooseYourPlan => 'Choose your plan';

  @override
  String get subSingleUser => '1 user';

  @override
  String subUpToUsers(String count) {
    return 'Up to $count users';
  }

  @override
  String get subPopularBadge => 'Popular';

  @override
  String get subPerMonthShort => '/ mo';

  @override
  String subPerMonthEq(String price) {
    return '$price/mo';
  }

  @override
  String subWhatsIncluded(String planName) {
    return 'What $planName includes';
  }

  @override
  String get subPricingDisclaimer => 'Prices in COP · Cancel anytime';

  @override
  String get subChangeOrUpgradeButton => 'Change or upgrade plan';

  @override
  String get subBackToFreeButton => 'Switch to free plan';

  @override
  String get subMultiUserAccessTitle => 'Multi-user Access (QR & Email)';

  @override
  String subSeatsUsed(String used, String total) {
    return '$used of $total seats used';
  }

  @override
  String get subGroupMemberLabel => 'Group member';

  @override
  String get subSharedMemberInfo =>
      'Your Pro access is shared by this plan\'s owner. You can leave anytime and return to the free plan.';

  @override
  String get subLeaveGroupButton => 'Leave group';

  @override
  String get subLeaveFamilyButton => 'Leave family';

  @override
  String get subOrgHintVet => 'Your veterinary clinic name (optional)';

  @override
  String get subOrgHintClinic => 'Your clinic name (optional)';

  @override
  String get subOrgHintHospital => 'Hospital name (optional)';

  @override
  String get subOrgHintFamily => 'Your family name (optional)';

  @override
  String get subLoginToSubscribe => 'Please sign in to subscribe.';

  @override
  String subActivatedMultiUser(String planName) {
    return '$planName activated! Your workspace is ready to share.';
  }

  @override
  String subActivatedSingle(String planName) {
    return 'Welcome to $planName! Your workspace is ready.';
  }

  @override
  String get subCancelDialogTitle => 'Switch to Free Plan';

  @override
  String get subCancelDialogBody =>
      'Are you sure you want to switch back to the free plan? Unlimited features, PDF reports, AI voice, and shared access will be disabled.';

  @override
  String get subKeepProButton => 'Keep Pro';

  @override
  String get subReturnedToFreeSnack => 'You are back on the Free Plan.';

  @override
  String get subLeaveDialogGroupTitle => 'Leave group?';

  @override
  String get subLeaveDialogFamilyTitle => 'Leave family?';

  @override
  String get subLeaveDialogBody =>
      'Your account will return to the free plan. You can rejoin anytime using a new invite code or link.';

  @override
  String get subLeaveAction => 'Leave';

  @override
  String get subLeftGroupSnack =>
      'You left the group. Your account returned to the Free Plan.';

  @override
  String get subLeftFamilySnack =>
      'You left the family. Your account returned to the Free Plan.';

  @override
  String get planFeatPersonal1 => 'Unlimited treatments and medications';

  @override
  String get planFeatPersonal2 => 'Midi assistant with voice and Pro AI';

  @override
  String get planFeatPersonal3 => 'Clinical adherence reports in PDF';

  @override
  String get planFeatPersonal4 => 'Home Pet Mode (individual use)';

  @override
  String get planFeatPersonal5 => 'Interactive home-screen widgets';

  @override
  String get planFeatFamily1 => 'Up to 5 users linked via QR, link, or email';

  @override
  String get planFeatFamily2 =>
      'Family Caregiver & Home Pets with missed-dose alerts';

  @override
  String get planFeatFamily3 => 'Synced calendars, doses, and alerts';

  @override
  String get planFeatFamily4 => 'PDF medical reports & Midi voice AI';

  @override
  String get planFeatVet1 => 'Up to 10 vets/assistants via QR or email';

  @override
  String get planFeatVet2 => 'Unlimited multi-species advanced Animal Mode';

  @override
  String get planFeatVet3 => 'AI-powered protocols and drug alerts';

  @override
  String get planFeatVet4 => 'PDF follow-up export for pet owners';

  @override
  String get planFeatClinic1 =>
      'Up to 15 professionals connected via QR or email';

  @override
  String get planFeatClinic2 =>
      'Multi-patient management with profiles and alerts';

  @override
  String get planFeatClinic3 => 'Clinical Midi Pro AI assistant with voice';

  @override
  String get planFeatClinic4 => 'Structured PDF adherence reports';

  @override
  String get planFeatHospital1 =>
      'Up to 50 users with QR code and role management';

  @override
  String get planFeatHospital2 =>
      'Centralized team panel and instant revocation';

  @override
  String get planFeatHospital3 =>
      'Unlimited treatments, patients, and PDF reports';

  @override
  String get planFeatHospital4 =>
      'Priority support and institutional onboarding';

  @override
  String get reportsOverallTitle => 'Your overall adherence';

  @override
  String get reportsSuggestionEmptyTitle => 'No doses in this period';

  @override
  String get reportsSuggestionEmptyBody =>
      'There are no scheduled doses for the selected date range.';

  @override
  String get reportsSuggestionExcellentTitle => 'Excellent adherence';

  @override
  String get reportsSuggestionExcellentBody =>
      'You keep great consistency with your doses. Keep it up!';

  @override
  String get reportsSuggestionGoodTitle => 'Good progress';

  @override
  String get reportsSuggestionGoodBody =>
      'You\'re on the right track. Link your doses to daily habits so you never miss one.';

  @override
  String get reportsSuggestionWatchTitle => 'Watch your schedule';

  @override
  String get reportsSuggestionWatchSnoozeBody =>
      'You\'ve snoozed several doses. Consider adjusting the times in your prescription.';

  @override
  String get reportsSuggestionWatchReminderBody =>
      'Enable reminders 15 minutes before each dose so your medication is ready.';

  @override
  String get reportsSuggestionMissedTitle => 'Frequent missed doses';

  @override
  String get reportsSuggestionMissedBody =>
      'You\'ve missed several doses. Turn up your alarm volume to stay on track.';

  @override
  String get reportsSuggestionLowTitle => 'Low adherence';

  @override
  String get reportsSuggestionLowBody =>
      'Most doses have not been logged. Talk to your doctor if you\'re having trouble with your treatment.';

  @override
  String get drawerSectionHomePet => 'HOME PET';

  @override
  String get drawerMyPetTitle => 'My Pet';

  @override
  String get drawerMyPetSubtitle => 'Enable or set up your home pet';

  @override
  String get drawerSectionMyFamily => 'MY FAMILY';

  @override
  String get drawerSectionMyClinic => 'MY CLINIC';

  @override
  String get drawerSectionMyHospital => 'MY HOSPITAL';

  @override
  String get drawerFamilyAccessTitle => 'Family & Access (QR / Link)';

  @override
  String get drawerFamilyAccessSubMember => 'View family group and leave';

  @override
  String get drawerFamilyAccessSubOwner => 'Invite family or edit alerts';

  @override
  String get drawerManageFamilyTitle => 'Manage Family';

  @override
  String get drawerManageFamilySubtitle => 'Patients, caregivers, and links';

  @override
  String get drawerHomePetsTitle => 'Home pets';

  @override
  String get drawerHomePetsSubtitle => 'Switch to pet profiles';

  @override
  String get drawerFamilyAlertsTitle => 'Family Alerts';

  @override
  String get drawerFamilyAlertsSubtitle => 'Follow-up when a dose is missed';

  @override
  String get drawerMedicalTeamTitle => 'Medical Team (QR / Link)';

  @override
  String get drawerMedicalTeamSubMember => 'View shared team and leave';

  @override
  String get drawerMedicalTeamSubOwner => 'Invite doctors or nurses';

  @override
  String get drawerClinicalAlertsTitle => 'Clinical Alerts & Settings';

  @override
  String get drawerClinicalAlertsSubtitle => 'Pending dose alerts and floors';

  @override
  String get drawerVetPatientsTitle => 'Veterinary Patients';

  @override
  String get drawerVetAlertsTitle => 'Veterinary Alerts & Settings';

  @override
  String get drawerVetAlertsSubtitle => 'Pending dose alerts and kennels';

  @override
  String get drawerTutorialGuidedSubtitle =>
      'Guided tour, modes, and Pro features';

  @override
  String get animalGuideTooltip => 'Animal Mode Guide';

  @override
  String get animalOverviewTitle => 'What does Animal Mode include?';

  @override
  String get animalOverviewSubtitle =>
      'Built for both home pet owners and veterinary clinics.';

  @override
  String get animalBullet1Title =>
      'Profiles tailored by species, breed, and weight';

  @override
  String get animalBullet1Subtitle =>
      'Track dogs, cats, birds, and exotic pets with accurate weight-based dosing.';

  @override
  String get animalBullet2Title => 'Veterinary green visual theme';

  @override
  String get animalBullet2Subtitle =>
      'The interface shifts to green accents and icons so you can tell it apart instantly.';

  @override
  String get animalBullet3Title => 'Home or Veterinary Clinic Mode';

  @override
  String get animalBullet3Subtitle =>
      'Choose a simple view for your pet or multi-animal management with cages and kennels.';

  @override
  String get animalActivateButton => 'Enable Animal Mode';

  @override
  String get animalSectionType => 'Animal Care Mode';

  @override
  String get animalTypeHomeTitle => 'Individual Pet / Home';

  @override
  String get animalTypeHomeSubtitle =>
      'For pet owners managing home treatment (simplified profile with species, breed, and weight).';

  @override
  String get animalTypeClinicTitle => 'Veterinary Clinic / Multi-Animal';

  @override
  String get animalTypeClinicSubtitle =>
      'For clinics, boarding, or shelters managing multiple animals, kennels, and microchips.';

  @override
  String get animalVetPlanBadge => 'Veterinary Plan';

  @override
  String get animalSectionAlerts => 'Veterinary Notifications & Alerts';

  @override
  String get animalAlertDosesTitle => 'Animal medication alerts';

  @override
  String get animalAlertDosesDesc =>
      'Receive scheduled alarms and reminders for your pets\' or veterinary patients\' doses.';

  @override
  String get animalIncludeLocationTitle =>
      'Include kennel, box, or species in alerts';

  @override
  String get animalIncludeLocationDesc =>
      'Shows the location (cage, kennel, box) or animal species directly in the notification.';

  @override
  String get animalMissedDoseTitle => 'Alert me if a dose wasn\'t given';

  @override
  String get animalMissedDoseDesc =>
      'If nobody confirms a pet or patient dose on time, you\'ll get an alert to confirm or give it.';

  @override
  String get animalNotifyAfterLabel => 'Notify me after:';

  @override
  String get animalSectionRecords => 'Pet & Patient Records';

  @override
  String get animalHidePersonalTitle =>
      'Hide \"My Profile\" (pets/patients only)';

  @override
  String get animalHidePersonalDesc =>
      'Off by default to keep your personal prescriptions accessible. Turn on to use the app exclusively in veterinary mode.';

  @override
  String get animalYourPetRecordTitle => 'Your Pet Profile';

  @override
  String get animalManageRecordsTitle => 'Manage Pets & Patients';

  @override
  String animalPetsConfiguredCount(String count) {
    return '$count pet(s) configured on your account.';
  }

  @override
  String get animalCreatePetPrompt =>
      'Create your pet\'s profile to log their medications.';

  @override
  String get animalVetCountOne =>
      '1 animal registered in your veterinary directory.';

  @override
  String animalVetCountMany(String count) {
    return '$count animals registered in your veterinary directory.';
  }

  @override
  String get caregiverGuideTooltip => 'Caregiver Mode Guide';

  @override
  String get caregiverOverviewTitle => 'What does Caregiver Mode include?';

  @override
  String get caregiverOverviewSubtitle =>
      'Designed for family caregivers, nurses, and eldercare professionals.';

  @override
  String get caregiverBullet1Title => 'Quick patient switcher on Home';

  @override
  String get caregiverBullet1Subtitle =>
      'Switch between each family member or patient\'s treatments in one tap.';

  @override
  String get caregiverBullet2Title => 'Patient-labeled alarms';

  @override
  String get caregiverBullet2Subtitle =>
      'Each reminder clearly shows who the dose is for and their room.';

  @override
  String get caregiverBullet3Title => 'Local or invite-linked profiles';

  @override
  String get caregiverBullet3Subtitle =>
      'Create profiles on your phone or sync live with the patient\'s account.';

  @override
  String get caregiverActivateButton => 'Enable Caregiver Mode';

  @override
  String get caregiverSectionType => 'Care Mode';

  @override
  String get caregiverTypeFamilyTitle => 'Family Caregiver';

  @override
  String get caregiverTypeFamilySubtitle =>
      'Ideal for organizing doses for parents, children, grandparents, or relatives at home.';

  @override
  String get caregiverTypeClinicalTitle => 'Clinical / Hospital Caregiver';

  @override
  String get caregiverTypeClinicalSubtitle =>
      'Enables extra clinical fields like floor, room/bed number, and blood type.';

  @override
  String get caregiverClinicPlanBadge => 'Clinics / Hospitals';

  @override
  String get caregiverSectionAlerts => 'Patient Alerts & Notifications';

  @override
  String get caregiverAlertDosesTitle => 'Receive patient dose alerts';

  @override
  String get caregiverAlertDosesDesc =>
      'Enable scheduled alarms and notifications for all managed patients\' treatments.';

  @override
  String get caregiverIncludeLocationTitle =>
      'Show room and location in alerts';

  @override
  String get caregiverIncludeLocationDesc =>
      'Includes the patient\'s room, bed, or floor number directly in the alert text.';

  @override
  String get caregiverMissedDoseTitle => 'Alert me if a dose is missed';

  @override
  String get caregiverMissedDoseDesc =>
      'If your family member doesn\'t confirm a dose on time, we\'ll notify you so you can log or remind them.';

  @override
  String get caregiverSectionDirectory => 'Patient Directory';

  @override
  String get caregiverHidePersonalTitle =>
      'Hide \"My Profile\" (patients only)';

  @override
  String get caregiverHidePersonalDesc =>
      'Off by default to keep your personal prescriptions accessible. Turn on to use the app only for patients.';

  @override
  String get caregiverPatientsCountOne =>
      '1 patient registered in your directory.';

  @override
  String caregiverPatientsCountMany(String count) {
    return '$count patients registered in your directory.';
  }

  @override
  String get drawerSectionMyVet => 'MY VET CLINIC';

  @override
  String get drawerVetTeamTitle => 'Vet Team (QR / Link)';

  @override
  String get drawerVetTeamSubMember => 'View shared plan and leave';

  @override
  String get drawerVetTeamSubOwner => 'Invite vets or assistants';

  @override
  String get qrJoinWithCodeDesc =>
      'Scan the QR code or enter the invitation code to activate your access inside a family group or organization (hospital, clinic, or vet).';

  @override
  String get qrOrEnterManually => 'or enter the code manually';

  @override
  String get qrActivateAccessButton => 'Activate access';

  @override
  String get qrCodeEmptySnack => 'Scan a QR code or enter the invitation code.';

  @override
  String get qrLoginRequiredSnack => 'Sign in to activate your shared access.';

  @override
  String qrAccessActivatedSnack(String name) {
    return 'Access activated in $name';
  }

  @override
  String get planShortPersonal => 'Personal';

  @override
  String get planShortFamily => 'Family';

  @override
  String get planShortVet => 'Veterinary';

  @override
  String get planShortClinic => 'Clinics';

  @override
  String get planShortHospital => 'Hospitals';

  @override
  String get reportsChartErrorSnack => 'Error generating the report chart.';

  @override
  String get reportsIntervalThisWeek => 'This Week';

  @override
  String get reportsIntervalThisMonth => 'This Month';

  @override
  String get reportsIntervalThisYear => 'This Year';

  @override
  String get reportsIntervalHistory => 'All-Time';

  @override
  String get reportsImprovementTitle => 'Keep improving!';

  @override
  String reportsImprovementBody(int percent) {
    return 'Your adherence improved by $percent% compared to the previous period.';
  }

  @override
  String get reportsOmissionNoneTitle => 'Great consistency!';

  @override
  String get reportsOmissionNoneSubtitle =>
      'You have no recorded missed doses.';

  @override
  String get reportsOmissionNoneRec => 'Keep up this excellent dosing habit.';

  @override
  String get reportsOmissionMorningTitle =>
      'You tend to miss more doses in the morning';

  @override
  String get reportsOmissionMorningRange => 'Between 6:00 AM and 12:00 PM';

  @override
  String get reportsOmissionMorningRec =>
      'Recommendation: Keep your pillbox near breakfast so you don\'t forget it.';

  @override
  String get reportsOmissionAfternoonTitle =>
      'You tend to miss more doses in the afternoon';

  @override
  String get reportsOmissionAfternoonRange => 'Between 12:00 PM and 6:00 PM';

  @override
  String get reportsOmissionAfternoonRec =>
      'Recommendation: Enable reminders at that time to improve your adherence.';

  @override
  String get reportsOmissionNightTitle =>
      'You tend to miss more doses at night';

  @override
  String get reportsOmissionNightRange => 'Between 6:00 PM and 12:00 AM';

  @override
  String get reportsOmissionNightRec =>
      'Recommendation: Set a backup alarm 15 minutes before bedtime.';

  @override
  String get reportsOmissionEarlyTitle =>
      'You tend to miss more doses overnight';

  @override
  String get reportsOmissionEarlyRange => 'Between 12:00 AM and 6:00 AM';

  @override
  String get reportsOmissionEarlyRec =>
      'Recommendation: Adjust your dosing times to avoid interrupting your sleep.';

  @override
  String get omissionAnalysisTitle => 'Omission Analysis';

  @override
  String get omissionAnalysisSubtitle => 'Detected patterns and critical times';

  @override
  String get omissionTimeDistributionTitle => 'Distribution by time slot';

  @override
  String get omissionSlotMorning => 'Morning (6:00 - 12:00)';

  @override
  String get omissionSlotAfternoon => 'Afternoon (12:00 - 18:00)';

  @override
  String get omissionSlotNight => 'Evening (18:00 - 24:00)';

  @override
  String get omissionSlotEarly => 'Overnight (0:00 - 6:00)';

  @override
  String get omissionMostMissedTitle => 'Most missed medications';

  @override
  String omissionTimesCount(int count, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times ($percent%)',
      one: '1 time ($percent%)',
    );
    return '$_temp0';
  }

  @override
  String get omissionRecommendationHeader => 'Personalized recommendation';

  @override
  String get omissionRecMorning =>
      'Most of your missed doses happen in the morning. Try linking your medication to your breakfast routine or placing it near your coffee maker or toothbrush.';

  @override
  String get omissionRecAfternoon =>
      'You tend to miss doses in the afternoon, likely due to work or errands. Set audible alarms or carry a pocket pillbox with you.';

  @override
  String get omissionRecNight =>
      'Most missed doses happen in the evening. Link your medication to your bedtime routine or enable a smart reminder before going to sleep.';

  @override
  String get omissionRecEarly =>
      'You have missed doses overnight. If your treatment doesn\'t strictly require overnight dosing, ask your doctor about adjusting your schedule so it doesn\'t disrupt your rest.';

  @override
  String treatmentEveryHoursCompact(int hours) {
    return 'Every ${hours}h';
  }

  @override
  String treatmentEveryHoursSpaced(int hours) {
    return 'Every $hours h';
  }

  @override
  String get treatmentStartLabel => 'Start';

  @override
  String get treatmentEndLabel => 'End';

  @override
  String get treatmentDoseLabel => 'Dose';

  @override
  String get treatmentViewFullDetail => 'View full medication details';

  @override
  String get midiStyleConciseSub => 'Ideal for voice';

  @override
  String get midiStyleBalancedSub => 'Clear and natural';

  @override
  String get midiStyleDetailedSub => 'More clinical';

  @override
  String get midiVoicePreviewStop => 'Stop';

  @override
  String get midiVoicePreviewPlay => 'Preview voice';

  @override
  String get alarmCustomCampanaTitle => 'Medical Bell';

  @override
  String get alarmCustomCampanaSubtitle => 'Soft harmonic double-bell chords';

  @override
  String get alarmCustomClasicaTitle => 'Classic Alarm';

  @override
  String get alarmCustomClasicaSubtitle =>
      'Traditional rhythmic alarm clock ring';

  @override
  String get alarmCustomDigitalTitle => 'Digital Pulse';

  @override
  String get alarmCustomDigitalSubtitle =>
      'Crisp, modern electronic chime sequence';

  @override
  String get alarmCustomSuaveTitle => 'Soft Melody';

  @override
  String get alarmCustomSuaveSubtitle => 'Calm, warm marimba-style arpeggio';

  @override
  String get optTitle => 'Alarm Optimization';

  @override
  String get optRefreshTooltip => 'Refresh status';

  @override
  String get optSectionDiagnosis => 'Diagnostics & Permissions';

  @override
  String get optStatusCardTitle => 'Permissions & Battery Status';

  @override
  String get optStatusCardSubtitle =>
      'Check if your OS allows MedDue alarms to ring in the background.';

  @override
  String get optBadgeNeedsSetup => 'Needs Setup';

  @override
  String get optBatteryTitle => 'Battery Optimization';

  @override
  String get optBatteryOk => 'Unrestricted (Optimal)';

  @override
  String get optBatteryWarn => 'Optimized (Android may delay alarms)';

  @override
  String get optActionReview => 'Review';

  @override
  String get optActionDisable => 'Disable';

  @override
  String get optActionConfigured => 'Configured';

  @override
  String get optActionAllow => 'Allow';

  @override
  String get optActionView => 'View';

  @override
  String get optActionEnable => 'Enable';

  @override
  String get optExactTitle => 'Exact Alarms';

  @override
  String get optExactOk => 'Allowed (Rings right on schedule)';

  @override
  String get optExactWarn => 'Restricted (System may batch alerts)';

  @override
  String get optNotifTitle => 'System Notifications';

  @override
  String get optNotifOk => 'Active and allowed';

  @override
  String get optNotifWarn => 'Disabled (You won\'t receive alerts)';

  @override
  String get optFullScreenTitle => 'Full-Screen Alerts (Android 14+)';

  @override
  String get optFullScreenOk => 'Allowed (Wakes and shows alarm when ringing)';

  @override
  String get optFullScreenWarn => 'Restricted (Shows floating banner only)';

  @override
  String get optShortcutsTitle => 'System Shortcuts';

  @override
  String get optShortcutsSubtitle =>
      'Open your phone\'s settings screens directly.';

  @override
  String get optShortcutBatteryTitle => 'Battery Saver';

  @override
  String get optShortcutBatterySub =>
      'Select \"Unrestricted\" or \"Don\'t optimize\"';

  @override
  String get optShortcutExactTitle => 'Alarms & Reminders';

  @override
  String get optShortcutExactSub =>
      'Allow scheduling alarms to the exact minute';

  @override
  String get optShortcutAutoStartTitle => 'Auto-start';

  @override
  String get optShortcutAutoStartSub =>
      'Allow running after reboot or clearing memory';

  @override
  String get optShortcutNotifTitle => 'Notification Settings';

  @override
  String get optShortcutNotifSub =>
      'Manage channels, sound, and display priority';

  @override
  String get optShortcutFullScreenTitle => 'Full-Screen Alerts';

  @override
  String get optShortcutFullScreenSub =>
      'Allow alarms to wake the screen directly (Android 14+)';

  @override
  String get optShortcutAppInfoTitle => 'App Info';

  @override
  String get optShortcutAppInfoSub =>
      'System permissions, storage, and full-screen access';

  @override
  String get optSectionGuides => 'Brand Guides & Technical Help';

  @override
  String get optReasonsTitle => 'Why does this happen on Android?';

  @override
  String get optReasonsSubtitle =>
      'Learn the technical reasons the system may silence reminders.';

  @override
  String get optReason1Title => '1. Sleep & Android \"Doze Mode\"';

  @override
  String get optReason1Desc =>
      'When the screen turns off, Android suspends background processes. Without \"Unrestricted\" battery permission, alarms may stay silent until you wake the screen.';

  @override
  String get optReason2Title =>
      '2. Strict memory management (Xiaomi, Samsung, Huawei)';

  @override
  String get optReason2Desc =>
      'Manufacturer skins automatically close background apps from RAM. Enable \"Auto-start\" and lock MedDue in your recent apps list to prevent this.';

  @override
  String get optReason3Title => '3. Exact Alarm restriction (Android 12+)';

  @override
  String get optReason3Desc =>
      'Modern Android versions require explicit permission to schedule alarms to the exact minute. Without it, Android may delay them by 10 to 30 minutes.';

  @override
  String get optReason4Title => '4. Lock Screen & Full-Screen Alarm';

  @override
  String get optReason4Desc =>
      'For the alarm to wake the phone and show full-screen take/snooze buttons, the app needs lock-screen display permissions.';

  @override
  String get optBrandGuideTitle => 'Manufacturer Guide';

  @override
  String optBrandGuideSubtitle(String manufacturer) {
    return 'Detected device: $manufacturer. Brand-specific steps:';
  }

  @override
  String get optBrandXiaomiStep1 =>
      '1. Tap \"Auto-start\" above and enable MedDue.';

  @override
  String get optBrandXiaomiStep2 =>
      '2. Go to Settings > Apps > Manage apps > MedDue > Battery saver and pick \"No restrictions\".';

  @override
  String get optBrandXiaomiStep3 =>
      '3. Under \"Other permissions\", enable \"Show on Lock screen\" and \"Pop-up windows\".';

  @override
  String get optBrandXiaomiStep4 =>
      '4. In recent apps, long-press the MedDue card and tap the lock icon 🔒.';

  @override
  String get optBrandSamsungStep1 =>
      '1. In \"Battery Saver\", find MedDue and choose \"Unrestricted\".';

  @override
  String get optBrandSamsungStep2 =>
      '2. Go to Settings > Device care > Battery > Background usage limits.';

  @override
  String get optBrandSamsungStep3 =>
      '3. In \"Never sleeping apps\", tap \"+\" and add MedDue.';

  @override
  String get optBrandHuaweiStep1 =>
      '1. Go to Settings > Battery > App launch > MedDue.';

  @override
  String get optBrandHuaweiStep2 => '2. Turn off \"Manage automatically\".';

  @override
  String get optBrandHuaweiStep3 =>
      '3. Enable all 3 toggles: Auto-launch, Secondary launch, and Run in background.';

  @override
  String get optBrandOppoStep1 =>
      '1. Go to Settings > Battery > More settings > App battery management > MedDue.';

  @override
  String get optBrandOppoStep2 =>
      '2. Enable \"Allow background activity\" and \"Allow auto-launch\".';

  @override
  String get optBrandOppoStep3 => '3. Lock the app in your Recent Apps screen.';

  @override
  String get optBrandGenericTitle => 'Motorola / Google Pixel / Generic';

  @override
  String get optBrandGenericStep1 =>
      '1. Go to App Info > Battery usage > \"Unrestricted\".';

  @override
  String get optBrandGenericStep2 =>
      '2. Go to App Info > Alarms & reminders > \"Allowed\".';

  @override
  String get optBrandGenericStep3 =>
      '3. Disable \"Pause app activity if unused\".';

  @override
  String get optDontKillTitle => 'DontKillMyApp Database';

  @override
  String get optDontKillSubtitle => 'Find extra tips for any device model.';

  @override
  String get optDontKillVisit => 'Visit';

  @override
  String get optDoneButton => 'Got It & Configured';

  @override
  String get privacyHistoryDeletedSnack =>
      'Medication history deleted successfully.';

  @override
  String privacyHistoryDeleteErrorSnack(String error) {
    return 'Error deleting history: $error';
  }

  @override
  String get privacyClearHistoryDialogTitle => 'Delete medical history?';

  @override
  String get privacyClearHistoryDialogBody =>
      'This will permanently delete all of your registered medications and their scheduled reminders. This action cannot be undone.\n\nDo you want to continue?';

  @override
  String get privacyDeleteAllButton => 'Delete All';

  @override
  String get privacyChatsDeletedSnack =>
      'Midi chat history deleted successfully.';

  @override
  String privacyChatsDeleteErrorSnack(String error) {
    return 'Error deleting chats: $error';
  }

  @override
  String get privacyClearChatsDialogTitle => 'Delete Midi chats?';

  @override
  String get privacyClearChatsDialogBody =>
      'This will permanently delete your entire conversation history with the Midi assistant. This action cannot be undone.\n\nDo you want to continue?';

  @override
  String get privacyAccountDeletedSnack =>
      'Your account and all your data have been permanently deleted.';

  @override
  String get privacyAccountDeleteErrorFallback => 'Error deleting account.';

  @override
  String get privacyGoogleReauthErrorFallback =>
      'Error re-authenticating with Google.';

  @override
  String get privacyReauthTitle => 'Confirm your password';

  @override
  String get privacyReauthBody =>
      'For security reasons, enter your current password to confirm the permanent deletion of your account:';

  @override
  String get privacyReauthPasswordLabel => 'Password';

  @override
  String get privacyReauthConfirmButton => 'Confirm Deletion';

  @override
  String get privacyDeleteAccountDialogTitle => 'Delete account permanently?';

  @override
  String get privacyDeleteAccountDialogBody =>
      'This action is final and IRREVERSIBLE.\n\nThe following will be permanently deleted from MedDue\'s database:\n• Your account and sign-in credentials\n• All of your treatments and reminders\n• Your managed caregiver or pet profiles\n• Your medical and Midi chat history\n\nAre you sure you want to continue?';

  @override
  String get privacyDeleteMyAccountButton => 'Delete My Account';

  @override
  String get tutorialGuideCloseTooltip => 'Close guide';

  @override
  String get tutorialIllusCoreLosartan => 'Losartan 50 mg';

  @override
  String get tutorialIllusCoreVitaminD => 'Vitamin D3';

  @override
  String get tutorialIllusCoreCalendarSync => 'Synced weekly and monthly views';

  @override
  String get tutorialIllusCoreOptimalAdh => 'Optimal adherence';

  @override
  String get tutorialIllusCoreStreak => '14-day streak without missing a dose.';

  @override
  String get tutorialIllusCoreMidiQ =>
      '“Can I take this medication with breakfast?”';

  @override
  String get tutorialIllusCaregiverGrandpa => 'Grandpa Carlos';

  @override
  String get tutorialIllusCaregiverMyProfile => 'My Profile';

  @override
  String get tutorialIllusCaregiverAll => 'All';

  @override
  String get tutorialIllusCaregiverShortName => 'Grandpa';

  @override
  String get tutorialIllusCaregiverLinked =>
      'Grandpa Carlos · Linked family member';

  @override
  String get tutorialIllusCaregiverLiveQr => 'Linked live via QR or link';

  @override
  String get tutorialIllusAnimalAlert => '⚠️ Pending dose for Michi';

  @override
  String get tutorialIllusCaregiverAlert =>
      '⚠️ Grandpa Carlos hasn\'t logged his dose yet';

  @override
  String get tutorialIllusAlertDelay =>
      '5 min passed. You can log it or remind them.';

  @override
  String get tutorialIllusActionTake => 'Take';

  @override
  String get tutorialIllusActionSkip => 'Skip';

  @override
  String get tutorialIllusActionSnooze => 'Snooze';

  @override
  String get tutorialIllusHideMyProfile =>
      'Hide \"My Profile\": Off (your prescriptions stay visible)';

  @override
  String get tutorialIllusAnimalCardTitle => 'Michi · Feline';

  @override
  String get tutorialIllusAnimalCardSub => '4.2 kg · Box 3 · Active chip';

  @override
  String get tutorialIllusFamilyChip => 'Family';

  @override
  String get tutorialIllusPetsChip => 'Pets';

  @override
  String get tutorialIllusVetTeamSync => 'Veterinary team synced in real time';

  @override
  String get tutorialIllusProUnlimited => 'Unlimited prescriptions & profiles';

  @override
  String get tutorialIllusProWidgets => 'Interactive home-screen widgets';

  @override
  String get tutorialIllusProMidiVoice =>
      'Midi AI Assistant with real-time voice';

  @override
  String get tutorialIllusProPdfReady =>
      'Clinical adherence report ready in PDF';

  @override
  String get tutorialIllusProShareTitle => 'Share via QR or link';

  @override
  String get tutorialIllusProShareSub =>
      'Up to 5 family members or 50 team members.';

  @override
  String get qrTeamSheetTitle => 'Team & Shared Access';

  @override
  String get qrPlanSeatsTitle => 'Plan seats';

  @override
  String qrPlanSeatsCount(int used, int total) {
    return '$used of $total users';
  }

  @override
  String qrLinkedMembersTitle(int count) {
    return 'Linked members ($count)';
  }

  @override
  String get qrEmptyMembersCaregiver =>
      'No members have joined yet. Once they scan your QR code, they\'ll appear here and in Caregiver Mode automatically.';

  @override
  String get qrEmptyMembersSimple =>
      'No members have joined yet. Once they scan your QR code, they\'ll appear here.';

  @override
  String get qrMemberStatusActive => 'Active';

  @override
  String get qrMemberStatusInvited => 'Invited';

  @override
  String get qrCaregiverModeBadge => 'Caregiver Mode';

  @override
  String qrAlertDelayBadge(int minutes) {
    return 'Alert +${minutes}m';
  }

  @override
  String get qrEditMemberTooltip => 'Edit member';

  @override
  String get qrRemoveAccessTooltip => 'Remove access';

  @override
  String get qrScanInstruction =>
      'Ask your team or family to scan this QR code or enter the code in MedDue Pro.';

  @override
  String get qrRegenerateTooltip => 'Regenerate QR code';

  @override
  String get qrCopyCodeButton => 'Copy code';

  @override
  String get qrCopyLinkButton => 'Copy link';

  @override
  String get qrShareInviteButton => 'Share invite';

  @override
  String get qrInviteByEmailHeader => 'Invite by email';

  @override
  String get qrEmailHint => 'email@clinic.com';

  @override
  String get qrAddMemberButton => 'Add';

  @override
  String qrShareMessageBody(String groupName, String inviteLink, String code) {
    return 'Join my $groupName plan on MedDue! 🎉\n\nOpen or copy this link in MedDue Pro:\n$inviteLink\n\nOr enter the code: $code';
  }

  @override
  String qrShareSubject(String groupName) {
    return 'Invitation to $groupName on MedDue';
  }

  @override
  String get qrFamilyNameDialogTitle => 'Family name';

  @override
  String get qrOrgNameDialogTitle => 'Team / organization name';

  @override
  String get qrFamilyNameHint => 'E.g., Smith Family';

  @override
  String get qrOrgNameHint => 'E.g., St. Rafael Clinic';

  @override
  String get qrOrgNameResetSnack => 'Name reset to the plan default';

  @override
  String qrOrgNameUpdatedSnack(String name) {
    return 'Name updated to \"$name\"';
  }

  @override
  String qrOrgNameErrorSnack(String error) {
    return 'Could not update name: $error';
  }

  @override
  String get qrEditMemberTitle => 'Edit member';

  @override
  String get qrMemberNameLabel => 'Name or nickname';

  @override
  String get qrMemberNameHint => 'E.g., Grandpa Carlos';

  @override
  String get qrMemberRoleLabel => 'Role in group';

  @override
  String get qrMissedAlertTitle => 'Alert me if a dose is missed';

  @override
  String get qrMissedAlertDesc =>
      'Get notified if the scheduled time passes without logging, so you can remind or log it for them.';

  @override
  String get qrMemberUpdatedSnack => 'Member updated successfully';

  @override
  String qrMemberUpdateErrorSnack(String error) {
    return 'Could not update member: $error';
  }

  @override
  String get qrInvalidEmailSnack => 'Enter a valid email address.';

  @override
  String qrInviteRegisteredSnack(String email) {
    return 'Invitation sent for $email';
  }

  @override
  String qrRemoveMemberTitle(String name) {
    return 'Remove $name from the group?';
  }

  @override
  String get qrRemoveMemberBody =>
      'This person will lose shared access to MedDue Pro until invited again.';

  @override
  String get qrRemoveButton => 'Remove';

  @override
  String qrMemberRemovedSnack(String name) {
    return '$name was removed from the group';
  }

  @override
  String qrMemberRemoveErrorSnack(String error) {
    return 'Could not remove user: $error';
  }

  @override
  String get qrRegeneratedSnack =>
      'New QR code generated. The previous one was deactivated.';

  @override
  String qrRegenerateErrorSnack(String error) {
    return 'Error regenerating code: $error';
  }

  @override
  String get qrScannerCloseTooltip => 'Close scanner';

  @override
  String get qrScannerTorchTooltip => 'Flashlight';

  @override
  String get qrScannerHint =>
      'Point at the QR code from your family, clinic, vet, or hospital to activate your access.';

  @override
  String get planFullPersonal => 'MedDue Pro Personal';

  @override
  String get planFullFamily => 'MedDue Pro Family';

  @override
  String get planFullVet => 'MedDue Veterinary';

  @override
  String get planFullClinic => 'MedDue Clinics';

  @override
  String get planFullHospital => 'MedDue Hospitals';

  @override
  String get cgManagePatientsTitle => 'Patient Management';

  @override
  String get cgManagePetsTitle => 'Pet & Patient Management';

  @override
  String get cgAddPatientButton => 'Add Patient';

  @override
  String get cgAddPetButton => 'Add Pet';

  @override
  String get cgSummaryPatientsTitle => 'Patient Summary';

  @override
  String get cgSummaryPetsTitle => 'Pet Summary';

  @override
  String get cgModeBadgeAnimals => 'Animal Mode';

  @override
  String get cgModeBadgeClinical => 'Clinical Mode';

  @override
  String get cgModeBadgeFamily => 'Family Mode';

  @override
  String get cgStatTotal => 'Total';

  @override
  String get cgStatMicrochip => 'With Microchip';

  @override
  String get cgStatInRoom => 'In Room';

  @override
  String get cgStatLinked => 'Linked';

  @override
  String get cgListPatientsTitle => 'Patient List';

  @override
  String get cgListPetsTitle => 'Pet List';

  @override
  String get cgEmptyPatientsTitle => 'No patients registered yet';

  @override
  String get cgEmptyPetsTitle => 'No pets registered yet';

  @override
  String get cgEmptyPatientsDesc =>
      'Add family or hospital patients to manage their medications.';

  @override
  String get cgEmptyPetsDesc =>
      'Add your pets or veterinary patients to manage their medications and doses.';

  @override
  String get cgAddFirstPatient => 'Add First Patient';

  @override
  String get cgAddFirstPet => 'Add First Pet';

  @override
  String cgBadgeRoom(String room) {
    return 'Room: $room';
  }

  @override
  String cgBadgeBox(String box) {
    return 'Box: $box';
  }

  @override
  String cgBadgeChip(String chip) {
    return 'Chip: $chip';
  }

  @override
  String get cgBadgeLinked => 'Linked';

  @override
  String cgBadgeAllergies(String allergies) {
    return 'Allergies: $allergies';
  }

  @override
  String get cgBadgeHasNotes => 'Has notes';

  @override
  String get cgDeletePatientTitle => 'Delete Patient';

  @override
  String get cgDeletePetTitle => 'Delete Pet';

  @override
  String cgDeletePatientBody(String name) {
    return 'Are you sure you want to delete \"$name\"?\n\nThis will permanently remove their associated medications and history.';
  }

  @override
  String cgDeletePetBody(String name) {
    return 'Are you sure you want to delete \"$name\"?\n\nThis will permanently remove their associated medications and treatments.';
  }

  @override
  String get cgDeletedPatientSnack => 'Patient deleted successfully.';

  @override
  String get cgDeletedPetSnack => 'Pet deleted successfully.';

  @override
  String cgDeleteErrorSnack(String error) {
    return 'Error deleting: $error';
  }

  @override
  String get cgEditPatientTitle => 'Edit Patient';

  @override
  String get cgEditPetTitle => 'Edit Pet / Animal';

  @override
  String get cgAddPetPageTitle => 'Add Pet / Animal';

  @override
  String get cgTabManagedProfile => 'Managed Profile';

  @override
  String get cgTabPetProfile => 'Pet Profile';

  @override
  String get cgTabLinkEmail => 'Link by Email';

  @override
  String get cgTabLinkTutor => 'Link Guardian';

  @override
  String get cgLinkExistingTitle => 'Link Existing Account';

  @override
  String get cgLinkExistingSubtitle =>
      'The user must have a registered MedDue account';

  @override
  String get cgLinkEmailLabel => 'User email address';

  @override
  String get cgLinkEmailHint => 'example@email.com';

  @override
  String get cgLinkUserButton => 'Link User';

  @override
  String get cgSectionMainInfo => 'Main Information';

  @override
  String get cgSectionPetInfo => 'Pet Information';

  @override
  String get cgPatientNameLabel => 'Patient Name / Alias';

  @override
  String get cgPetNameLabel => 'Pet / Animal Name';

  @override
  String get cgPatientNameHint => 'E.g., John Doe';

  @override
  String get cgPetNameHint => 'E.g., Max, Luna, Toby';

  @override
  String get cgSpeciesLabel => 'Species';

  @override
  String get cgSpecifySpeciesLabel => 'Specify Species';

  @override
  String get cgSpecifySpeciesHint => 'E.g., Ferret, Parrot, Hedgehog';

  @override
  String get cgBreedLabel => 'Breed / Mix (Optional)';

  @override
  String get cgBreedHint => 'E.g., Golden Retriever, Siamese, Mixed';

  @override
  String get cgWeightLabel => 'Weight in kg (Optional)';

  @override
  String get cgWeightHint => 'E.g., 14.5';

  @override
  String get cgMicrochipLabel => 'Microchip / ID (Optional)';

  @override
  String get cgMicrochipHint => 'E.g., 981098...';

  @override
  String get cgRoleStatusLabel => 'Role / Status';

  @override
  String get cgRelationshipRoleLabel => 'Relationship / Role';

  @override
  String get cgFamilyRelationLabel => 'Family Relationship';

  @override
  String get cgSpecifyRelLabel => 'Specify Relationship / Role';

  @override
  String get cgSpecifyRelHintAnimal => 'E.g., Foster care';

  @override
  String get cgSpecifyRelHintHuman => 'E.g., Uncle, Caregiver';

  @override
  String get cgVetAreaLabel => 'Veterinary Area / Ward';

  @override
  String get cgCategoryFloorLabel => 'Category / Floor';

  @override
  String get cgSpecifyAreaLabel => 'Specify Area / Ward';

  @override
  String get cgSpecifyCategoryLabel => 'Specify Category / Floor';

  @override
  String get cgSpecifyAreaHint => 'E.g., Surgery, Boarding';

  @override
  String get cgSpecifyCategoryHint => 'E.g., South Wing, ICU';

  @override
  String get cgCageBoxLabel => 'Cage / Box / Kennel (Optional)';

  @override
  String get cgRoomBedLabel => 'Room / Bed';

  @override
  String get cgCageBoxHint => 'E.g., Box 3, Cage B';

  @override
  String get cgRoomBedHint => 'E.g., 204B';

  @override
  String get cgSectionMedInfo => 'Medical Information (Optional)';

  @override
  String get cgSectionVetInfo => 'Veterinary Information (Optional)';

  @override
  String get cgBloodTypeLabel => 'Blood Type';

  @override
  String get cgSpecifyBloodLabel => 'Specify Blood Type';

  @override
  String get cgAllergiesLabelHuman => 'Allergies or Notes';

  @override
  String get cgAllergiesLabelAnimal => 'Allergies or Contraindications';

  @override
  String get cgAllergiesHintHuman => 'E.g., Penicillin, Lactose intolerance';

  @override
  String get cgAllergiesHintAnimal => 'E.g., Ivermectin, Chicken allergy';

  @override
  String get cgVetNotesLabel => 'Clinical Notes / Vet Instructions';

  @override
  String get cgVetNotesHint =>
      'E.g., No bath for 10 days, give tablets with food...';

  @override
  String get cgColorIdentifier => 'Identifier Color';

  @override
  String get cgSaveChanges => 'Save Changes';

  @override
  String get cgSavePatient => 'Save Patient';

  @override
  String get cgSavePet => 'Save Pet';

  @override
  String get cgEmailRequiredSnack => 'Please enter an email address.';

  @override
  String get cgUserNotFoundSnack => 'No user was found with that email.';

  @override
  String get cgCannotLinkSelfSnack => 'You cannot link yourself.';

  @override
  String cgUserLinkedSnack(String name) {
    return 'User $name linked successfully!';
  }

  @override
  String cgLinkErrorSnack(String error) {
    return 'Error linking user: $error';
  }

  @override
  String get cgPatientNameRequiredSnack => 'Patient name is required.';

  @override
  String get cgPetNameRequiredSnack => 'Pet name is required.';

  @override
  String get cgPatientUpdatedSnack => 'Patient updated successfully!';

  @override
  String get cgPetUpdatedSnack => 'Pet/Animal updated successfully!';

  @override
  String get cgPatientAddedSnack => 'Patient added successfully!';

  @override
  String get cgPetAddedSnack => 'Pet/Animal added successfully!';

  @override
  String cgSaveErrorSnack(String error) {
    return 'Error saving: $error';
  }

  @override
  String get cgOptUnknown => 'I don\'t know';

  @override
  String get cgOptCustom => 'Custom';

  @override
  String get cgRelChild => 'Child';

  @override
  String get cgRelParent => 'Parent';

  @override
  String get cgRelGrandparent => 'Grandparent';

  @override
  String get cgRelPartner => 'Partner';

  @override
  String get cgRelSibling => 'Sibling';

  @override
  String get cgRelPatient => 'Patient';

  @override
  String get cgRelResident => 'Resident';

  @override
  String get cgRelLinkedFamily => 'Linked Family Member';

  @override
  String get cgRelLinkedTutor => 'Linked Guardian';

  @override
  String get cgRelOwnPet => 'Own pet';

  @override
  String get cgRelClinicPet => 'Clinic patient';

  @override
  String get cgRelObservation => 'Under observation';

  @override
  String get cgRelAdoption => 'For adoption';

  @override
  String cgCatFloor(String num) {
    return 'Floor $num';
  }

  @override
  String cgCatWing(String wing) {
    return 'Wing $wing';
  }

  @override
  String get cgSpecDog => 'Canine (Dog)';

  @override
  String get cgSpecCat => 'Feline (Cat)';

  @override
  String get cgSpecHorse => 'Equine (Horse)';

  @override
  String get cgSpecBovine => 'Bovine';

  @override
  String get cgSpecBird => 'Bird';

  @override
  String get cgSpecRodent => 'Rodent / Rabbit';

  @override
  String get cgSpecPorcine => 'Porcine';

  @override
  String get cgSpecExotic => 'Exotic';

  @override
  String get cgDialogEditPerson => 'Edit Person';

  @override
  String get cgDialogAddPerson => 'Add Person';

  @override
  String get cgDialogTabLinkEmail => 'Link (Email)';

  @override
  String get cgDialogTabCreateLocal => 'Create Local';

  @override
  String get cgDialogSaveProfile => 'Save Profile';

  @override
  String get cgDialogLinkDesc => 'Link with an existing MedDue user.';

  @override
  String get cgDialogLocalDesc => 'Create a profile managed entirely by you.';

  @override
  String get cgDialogEmailLabel => 'Email address';

  @override
  String get cgDialogNameAliasLabel => 'Name / Alias';

  @override
  String get cgDialogNameAliasHint => 'E.g., Mom, John';

  @override
  String get cgDialogRelIdLabel => 'Relationship / ID';

  @override
  String get cgDialogKinshipLabel => 'Relationship';

  @override
  String get cgDialogSpecifyRelLabel => 'Specify Relationship';

  @override
  String get cgDialogBloodOptLabel => 'Blood Type (Optional)';

  @override
  String get cgDialogAllergiesOptLabel => 'Allergies (Optional)';

  @override
  String get cgDialogAllergiesShortHint => 'E.g., Penicillin';

  @override
  String get cgDialogLinkedSuccess => 'Profile linked successfully';

  @override
  String get cgDialogUpdatedSuccess => 'Profile updated successfully';

  @override
  String get cgDialogCreatedSuccess => 'Profile created successfully';

  @override
  String get cgDialogUserNotFound => 'User not found.';

  @override
  String get cgDialogCannotLinkOwn => 'You cannot link your own account.';

  @override
  String get onbPrevStepTooltip => 'Previous step';

  @override
  String get onbCloseTooltip => 'Close setup';

  @override
  String get onbRemovePhoto => 'Remove photo';

  @override
  String get onbWelcomeHeading => 'Welcome to MedDue';

  @override
  String get onbWelcomeSub =>
      'Your smart assistant to never miss a dose and care for your loved ones.';

  @override
  String get onbPillar1Title => 'On-time offline';

  @override
  String get onbPillar1Sub =>
      'Exact alarms even without signal or in airplane mode.';

  @override
  String get onbPillar2Title => 'Protected medical privacy';

  @override
  String get onbPillar2Sub =>
      'Your treatments and prescriptions stay protected and isolated.';

  @override
  String get onbPillar3Title => 'Personal, caregiver & pets';

  @override
  String get onbPillar3Sub =>
      'Manage your doses or your loved ones\' in one place.';

  @override
  String get onbMedicalNotice =>
      'Medical notice: MedDue is a reminder and tracking tool. It is not a medical device and does not replace your doctor\'s advice.';

  @override
  String get onbTermsPill => 'Terms of Use';

  @override
  String get onbPrivacyPill => 'Privacy';

  @override
  String get onbAcceptPrefix => 'I have read and accept the ';

  @override
  String get onbAcceptTermsLink => 'Terms of Service';

  @override
  String get onbAcceptAnd => ' and ';

  @override
  String get onbAcceptPrivacyLink => 'Privacy Policy';

  @override
  String get onbAcceptSuffix => ' of MedDue.';

  @override
  String get onbTrustFooter => 'Google Play • GDPR • No medical data selling';

  @override
  String get onbPurposeHeaderTitle => 'How will you use MedDue?';

  @override
  String get onbPurposeHeaderSub =>
      'We\'ll tailor colors, the home screen, and features to your daily routine.';

  @override
  String get onbPurposePersonalTitle => 'For me (Personal)';

  @override
  String get onbPurposePersonalSub =>
      'Track your own medications, prescriptions, and daily adherence.';

  @override
  String get onbPurposeCaregiverTitle => 'I\'m a Caregiver / Family';

  @override
  String get onbPurposeCaregiverSub =>
      'Manage doses for parents, kids, or patients in separate profiles.';

  @override
  String get onbCareTypeLabel => 'Care type';

  @override
  String get onbCareTypeFamily => 'Family';

  @override
  String get onbCareTypeClinical => 'Clinical';

  @override
  String get onbPurposeAnimalTitle => 'Pets & Animals';

  @override
  String get onbPurposeAnimalSub =>
      'Track doses, vaccines, and veterinary treatments in a dedicated space.';

  @override
  String get onbAnimalModeLabel => 'Mode';

  @override
  String get onbAnimalModeHome => 'Home';

  @override
  String get onbAnimalModeVet => 'Veterinary';

  @override
  String get onbStyleHeaderTitle => 'Choose your visual style';

  @override
  String get onbStyleHeaderSub =>
      'This is how your Prescriptions screen and navigation bar will look.';

  @override
  String get onbStyleModern => 'Modern';

  @override
  String get onbStyleClassic => 'Classic';

  @override
  String get onbStyleAccessible => 'Accessible';

  @override
  String get onbStyleModernDesc =>
      'Floating pill bar with an integrated + button.';

  @override
  String get onbStyleClassicDesc =>
      'Solid bottom bar with the + button on the right.';

  @override
  String get onbStyleAccessibleDesc =>
      'Maximum legibility and touch comfort for easy daily use.';

  @override
  String get onbTagLargeText => 'Large text';

  @override
  String get onbTagLargeButtons => 'Large buttons';

  @override
  String get onbTagHighContrast => 'High contrast';

  @override
  String get onbCalHeaderTitle => 'Calendar view';

  @override
  String get onbCalHeaderSub =>
      'Choose how many days to show at once in your dose calendar.';

  @override
  String get onbCalWeekly => 'Weekly';

  @override
  String get onbCalBiweekly => '2 Weeks';

  @override
  String get onbCalMonthly => 'Monthly';

  @override
  String get onbCalWeeklyDesc =>
      'Shows 1 week and leaves more room for your doses.';

  @override
  String get onbCalBiweeklyDesc =>
      'Shows 2 weeks in a row for easier planning.';

  @override
  String get onbCalMonthlyDesc =>
      'Full month view with daily status indicators.';

  @override
  String get onbThemeHeaderTitle => 'Screen theme';

  @override
  String get onbThemeHeaderSub =>
      'Adjust MedDue\'s brightness to your preference or time of day.';

  @override
  String get onbThemeLight => 'Light';

  @override
  String get onbThemeDark => 'Dark';

  @override
  String get onbThemeSystem => 'System';

  @override
  String get onbThemeLightDesc => 'Bright, crisp surfaces for daytime use.';

  @override
  String get onbThemeDarkDesc =>
      'Easier on the eyes in low-light environments.';

  @override
  String get onbThemeSystemDesc =>
      'Follows your device\'s light or dark mode setting.';

  @override
  String get onbRemHeaderTitle => 'How should we remind you?';

  @override
  String get onbRemHeaderSub => 'Choose the alert intensity for your doses.';

  @override
  String get onbRemAlarm => 'Alarm';

  @override
  String get onbRemActive => 'Active';

  @override
  String get onbRemInfo => 'Passive';

  @override
  String get onbRemAlarmDesc =>
      'Rings continuously like an alarm clock and wakes the screen.';

  @override
  String get onbRemActiveDesc =>
      'Interactive notification to Take, Skip, or Snooze.';

  @override
  String get onbRemInfoDesc =>
      'Discreet alert ideal if you already have a steady daily routine.';

  @override
  String get onbSnoozeLabel => 'Snooze:';

  @override
  String get onbHideNamesOnLock => 'Hide names on lock screen';

  @override
  String get onbPermHeaderTitle => 'Enable key permissions';

  @override
  String get onbPermHeaderSub =>
      'So your reminders ring right on time even when your phone is locked.';

  @override
  String get onbPermAllReadyTitle => 'All set to alert you on time';

  @override
  String get onbPermAllReadySub =>
      'Your notifications and alarms are configured properly.';

  @override
  String get onbPermQuickTitle => 'Quick setup';

  @override
  String get onbPermQuickSub =>
      'Grant basic alerts in one tap before adjusting system settings.';

  @override
  String get onbPermRequestBtn => 'Request system permissions';

  @override
  String get onbPermNotifTitle => 'Notifications';

  @override
  String get onbPermNotifSub =>
      'Get timely alerts and quick buttons for your doses.';

  @override
  String get onbPermNotifSubIos =>
      'Get timely alerts and medication reminders.';

  @override
  String get onbPermExactTitle => 'Exact alarms';

  @override
  String get onbPermExactSub =>
      'Rings on the exact minute without system delays.';

  @override
  String get onbPermBatteryTitle => 'Unrestricted battery';

  @override
  String get onbPermBatterySub =>
      'Prevents your phone from silencing MedDue in the background.';

  @override
  String get onbPermFullTitle => 'Full-screen alerts';

  @override
  String get onbPermFullSub =>
      'Wakes the screen like an alarm clock when a dose is due.';

  @override
  String get onbPermLaterHint =>
      'You can continue and adjust them later in Settings.';

  @override
  String get onbPermPillReady => 'Done';

  @override
  String get onbPermPillEnable => 'Enable';

  @override
  String onbSummaryGreeting(String name) {
    return 'All set, $name!';
  }

  @override
  String get onbSummarySub => 'Tap any row to tweak a detail before saving.';

  @override
  String get onbSummaryRowProfile => 'Profile';

  @override
  String get onbSummaryRowPurpose => 'Purpose';

  @override
  String get onbSummaryRowStyle => 'Style';

  @override
  String get onbSummaryRowCalendar => 'Calendar';

  @override
  String get onbSummaryRowTheme => 'Theme';

  @override
  String get onbSummaryRowAlerts => 'Alerts';

  @override
  String get onbSummaryRowPerms => 'Permissions';

  @override
  String get onbSummaryPrivate => 'Private';

  @override
  String get onbSummaryVisible => 'Visible';

  @override
  String get onbSummaryPermsPending => 'Pending activation';

  @override
  String get onbSummaryPermsActive => 'All active';

  @override
  String get onbSummaryPermWarn =>
      'Some alert permissions are pending. Tap here to enable them anytime.';

  @override
  String get onbSummaryAnimalsPrefix => 'Pets';

  @override
  String get onbSummaryCaregiverPrefix => 'Caregiver';

  @override
  String get onbMockPlanToday => 'Here\'s your plan for today';

  @override
  String get onbMockSampleDate => 'Thursday, Oct 22';

  @override
  String get onbMockSampleDateShort => 'Thu, October 22';

  @override
  String get onbMockSampleMonth => 'October 2026';

  @override
  String get onbMockDaySummary => 'Day summary';

  @override
  String get onbMockStatPend => 'PEND.';

  @override
  String get onbMockStatTaken => 'TAKEN';

  @override
  String get onbMockStatAdh => 'ADH.';

  @override
  String get onbMockDosesOfDay => 'Today\'s doses';

  @override
  String get onbMockMedsOfDay => 'Today\'s medications';

  @override
  String get onbMockDoseProgress => '3 of 5 doses';

  @override
  String get onbMockDoseDetail1 => 'Every 8h • 1 Emulsion';

  @override
  String get onbMockDoseDetail2 => 'Every 8h • 1 Sachet';

  @override
  String get onbMockOverallPerf => 'Your overall performance';

  @override
  String get onbMockDoseRatio => '211 / 337 doses';

  @override
  String get onbMockOnTimeDesc => 'Doses taken on time';

  @override
  String get onbMockClinicalGoal => 'Clinical goal: 80%';

  @override
  String get onbMockCapTaken => '63% on time';

  @override
  String get onbMockCapMissed => '33% missed';

  @override
  String get onbMockCapSnoozed => 'Postponed';

  @override
  String get onbMockCapNotified => 'To confirm';

  @override
  String get onbMockZeroDays => '0 days';

  @override
  String get onbMockNoStreak => 'No streak';

  @override
  String get onbMockMorningMiss => 'Morning misses';

  @override
  String get onbMockViewAnalysis => 'View analysis →';

  @override
  String get onbMockIntWeek => 'Wk';

  @override
  String get onbMockIntMonth => 'Mo';

  @override
  String get onbMockIntYear => 'Yr';

  @override
  String get onbMockIntAll => 'All';

  @override
  String get onbMockNavRx => 'Rx';

  @override
  String get onbMockNavCal => 'Cal.';

  @override
  String get onbMockNavProg => 'Prog.';

  @override
  String get onbMockAlarmBanner => 'MEDICATION ALARM';

  @override
  String get onbMockHiddenTitle => 'Scheduled medication';

  @override
  String get onbMockHiddenSub => 'Hidden for privacy';

  @override
  String get onbMockMedDetail => '1 tablet • Time for your dose';

  @override
  String get onbMockTakeDose => 'Take Dose';

  @override
  String onbMockSnoozeBtn(int minutes) {
    return 'Snooze ${minutes}m';
  }

  @override
  String get onbMockNow => 'now';

  @override
  String get loadingUserData => 'Loading user data...';

  @override
  String get registerTermsPrefix =>
      'By signing up, you can personalize your experience and accept the ';

  @override
  String get registerTermsAnd => ' and the ';

  @override
  String registerGoogleUnexpectedError(String error) {
    return 'Unexpected error signing up with Google: $error';
  }

  @override
  String get authNoActiveSession => 'There is no active session.';

  @override
  String authSignInError(String error) {
    return 'Error signing in: $error';
  }

  @override
  String authSignUpError(String error) {
    return 'Error creating account: $error';
  }

  @override
  String authSignOutError(String error) {
    return 'Error signing out: $error';
  }

  @override
  String get authGoogleCancelled =>
      'Google sign-in was canceled or received no response.';

  @override
  String get authGoogleReauthCancelled =>
      'Google re-authentication was canceled.';

  @override
  String authGoogleReauthError(String error) {
    return 'Google re-authentication error: $error';
  }

  @override
  String get authGoogleNoToken =>
      'Could not retrieve the Google token. Check Play Services and OAuth/SHA-1 configuration in Firebase.';

  @override
  String get authGoogleDevError =>
      'Google Sign-In rejected (Error 10 / DEVELOPER_ERROR). SHA-1 or SHA-256 fingerprint is missing in Firebase Console for com.meditime.app.';

  @override
  String authGoogleUnexpectedError(String error) {
    return 'Unexpected error signing in with Google: $error';
  }

  @override
  String authGoogleSignInError(String error) {
    return 'Error signing in with Google: $error';
  }

  @override
  String get authGoogleAuthError => 'Google authentication error';

  @override
  String get authWrongPasswordReauth =>
      'Incorrect password. Please verify your credentials.';

  @override
  String authDeleteAccountError(String error) {
    return 'Error deleting account: $error';
  }

  @override
  String authDeleteAccountCodeError(String code, String message) {
    return 'Error deleting account ($code): $message';
  }

  @override
  String get authGenericPlatformError => 'Platform error';

  @override
  String get authGenericFailure => 'Authentication failure';

  @override
  String get midiReportTitle => 'Report an issue with Midi';

  @override
  String get midiReportSubtitle =>
      'Your report helps us improve accuracy and safety.';

  @override
  String get midiReportQuestion => 'What went wrong?';

  @override
  String get midiReportDetailsLabel => 'Additional details (optional)';

  @override
  String get midiReportDetailsHint =>
      'Briefly describe what happened or what you expected...';

  @override
  String get midiReportSubmitButton => 'Submit report';

  @override
  String get midiReportErrorSnack =>
      'Could not submit the report. Check your connection and try again.';

  @override
  String get midiReportSuccessSnack =>
      'Thank you! We received your report about Midi.';

  @override
  String get midiCatIncorrectInfo => 'Incorrect information';

  @override
  String get midiCatDoseError => 'Dose / schedule error';

  @override
  String get midiCatVoiceIssue => 'Voice issue';

  @override
  String get midiCatAppBug => 'App bug';

  @override
  String get midiCatOther => 'Other';

  @override
  String get chatBubbleStopTooltip => 'Stop';

  @override
  String get chatBubbleListenTooltip => 'Listen';

  @override
  String get chatBubbleStopLabel => 'Stop voice playback';

  @override
  String get chatBubbleListenLabel => 'Listen to response';

  @override
  String get chatBubbleRegenerateTooltip => 'Regenerate';

  @override
  String get chatBubbleRegenerateLabel => 'Regenerate response';

  @override
  String get chatBubbleReportTooltip => 'Report issue';

  @override
  String get chatBubbleReportLabel => 'Report issue in response';

  @override
  String get chatBubbleCopiedTooltip => 'Copied';

  @override
  String get chatBubbleCopyTooltip => 'Copy';

  @override
  String get chatBubbleCopyLabel => 'Copy message';

  @override
  String get chatHistoryBackTooltip => 'Back to chat';

  @override
  String get chatHistoryTooltip => 'History';

  @override
  String get chatHistoryTitle => 'Chat History';

  @override
  String get chatHistorySearchHint => 'Search history...';

  @override
  String get chatHistoryLoginRequired => 'Sign in to view your history.';

  @override
  String get chatHistoryEmpty => 'No previous chats.';

  @override
  String get chatHistoryNoMatches => 'No matching chats found.';

  @override
  String get chatHistoryUntitled => 'Untitled';

  @override
  String get chatHistoryDeleteTitle => 'Delete chat';

  @override
  String get chatHistoryDeleteConfirm =>
      'Are you sure you want to delete this conversation?';

  @override
  String get chatHistoryNewChat => 'New Chat';

  @override
  String get chatMidiSpeaking => 'Midi is speaking...';

  @override
  String chatRecordingStartError(String error) {
    return 'Error starting recording: $error';
  }

  @override
  String chatTranscribeError(String error) {
    return 'Error transcribing audio: $error';
  }

  @override
  String chatSaveError(String error) {
    return 'Error saving: $error';
  }

  @override
  String get chatErrMissingGroqKey =>
      'Groq API key is missing (--dart-define=GROQ_API_KEY=your_key).';

  @override
  String get chatErrInvalidGroqKey =>
      'The Groq key is invalid or expired (Error 401). Verify your key at console.groq.com.';

  @override
  String get chatErrTooLarge =>
      'The message was too long (Error 413). Try a shorter question or start a new conversation to clear the context.';

  @override
  String get chatErrRateLimit =>
      'Groq\'s temporary free rate limit was reached (Error 429). Wait a minute and try again.';

  @override
  String get chatErrModelNotFound =>
      'The requested AI model is temporarily unavailable on your Groq account (Error 404).';

  @override
  String get chatErrTimeout =>
      'The response took too long. Check your internet connection and try again.';

  @override
  String chatErrGeneric(String error) {
    return 'Could not generate a response. Technical detail: $error';
  }

  @override
  String get chatQuotaExceededTitle => 'Daily limit reached';

  @override
  String chatQuotaExceededPremium(int limit) {
    return 'You have reached the safety limit of $limit daily queries with Midi. Your quota will reset automatically at 00:00.';
  }

  @override
  String chatQuotaExceededFree(int freeLimit, int premiumLimit) {
    return 'You have used your $freeLimit free daily queries with Midi. Your quota will automatically renew at midnight.\n\nYou can upgrade to MedDue Premium for up to $premiumLimit daily queries and priority responses.';
  }

  @override
  String get chatQuotaUnderstood => 'Got it';

  @override
  String get chatQuotaViewPremium => 'View Premium Plans';

  @override
  String get chatQuotaSourceExpanded =>
      'expanded queries with the Midi AI assistant';

  @override
  String chatQuotaSourceUpTo(int limit) {
    return 'up to $limit daily queries with the Midi assistant';
  }

  @override
  String get chatLimitsBadgeFree => 'Free';

  @override
  String get chatLimitsTitle => 'Usage limits & quick settings';

  @override
  String get chatLimitsUsedToday => 'Queries used today';

  @override
  String chatLimitsAvailable(int count) {
    return '$count queries available';
  }

  @override
  String get chatLimitsResetAt => 'Resets at 00:00';

  @override
  String get chatLimitsUpgradeButton => 'Upgrade limit with Premium';

  @override
  String get chatLimitsStyleLabel => 'Response style';

  @override
  String get chatLimitsVoiceTitle => 'Neural voice & speed';

  @override
  String get chatLimitsVoiceSubtitle => 'Choose and test available voices';

  @override
  String chatLimitsTooltip(int remaining, int limit) {
    return 'Midi limits and settings ($remaining/$limit available)';
  }

  @override
  String chatBannerPetAssisting(String name, String species, String weight) {
    return 'Pet Mode • Assisting $name ($species$weight)';
  }

  @override
  String get chatBannerPetDefaultSpecies => 'Pet';

  @override
  String chatBannerPetGeneral(int count) {
    return 'Pet Mode • Overview ($count pets registered)';
  }

  @override
  String get chatBannerModeClinical => 'Clinical Mode';

  @override
  String get chatBannerModeCaregiver => 'Caregiver Mode';

  @override
  String chatBannerPatient(String mode, String name, String extra) {
    return '$mode • Patient: $name$extra';
  }

  @override
  String chatBannerRoomShort(String room) {
    return 'Rm. $room';
  }

  @override
  String chatBannerCaregiverGeneral(String mode, int count) {
    return '$mode • Overview ($count patients in care)';
  }

  @override
  String chatWelcomeAnimalProfile(String name, String species) {
    return 'Hi! I\'m Midi, your MedDue veterinary assistant 🐾. I help you organize **$name**\'s$species treatments, check when each medication ends, track doses prescribed by your vet, and prevent poisoning from dangerous foods or human medications. How can I help you today?';
  }

  @override
  String chatWelcomeAnimalGeneral(String countText) {
    return 'Hi! I\'m Midi, your veterinary assistant in the **overview** 🐾$countText. I help you supervise treatments for all your pets, track when each one finishes, and care for their health without mix-ups. Which pet or dose would you like to ask about?';
  }

  @override
  String chatWelcomeAnimalCount(int count) {
    return ' ($count pets registered)';
  }

  @override
  String chatWelcomeCaregiverProfile(String name, String room) {
    return 'Hi! I\'m Midi, your MedDue care assistant 🩺. I\'m focused on the treatments and safety of **$name**$room. I assist you by verifying doses using the 5 rights, alerting you to allergies, and checking when each treatment ends. How can I help you today?';
  }

  @override
  String chatWelcomeCaregiverGeneral(String countText) {
    return 'Hi! I\'m Midi, your care assistant in the **patients overview** 🩺$countText. You supervise multiple patients and I help you organize their doses, check which doses are due today per patient, and see when their treatments end. How can I assist you today?';
  }

  @override
  String chatWelcomeCaregiverCount(int count) {
    return ' ($count patients assigned)';
  }

  @override
  String get chatDisclaimerAnimal =>
      'Midi does not replace a consultation with a licensed veterinarian. If you suspect poisoning from human medications or an emergency, go to a veterinary clinic immediately.';

  @override
  String get chatDisclaimerCaregiver =>
      'Midi is a care support assistant. Medication administration must be verified against medical prescriptions and the 5 rights rule.';

  @override
  String chatQuickPlanOf(String name) {
    return '$name\'s plan';
  }

  @override
  String get chatQuickDosesSchedules => 'Doses and schedules';

  @override
  String chatPromptPetActive(String name) {
    return 'What are $name\'s active treatments?';
  }

  @override
  String get chatQuickWhenEndsShort => 'Days left & end date';

  @override
  String chatPromptPetWhenEnds(String name) {
    return 'When does $name\'s treatment end and how many days are left?';
  }

  @override
  String get chatQuickDoseByWeightTitle => 'Dose by weight';

  @override
  String chatQuickDoseByWeightSub(String name) {
    return 'Calculation for $name';
  }

  @override
  String chatPromptPetDoseWeight(String name) {
    return 'How are doses by weight calculated for $name and why is assuming human doses dangerous?';
  }

  @override
  String get chatQuickToxicDrugsTitle => 'Toxic drugs';

  @override
  String get chatQuickToxicDrugsSub => 'Hazards for pets';

  @override
  String get chatPromptToxicDrugs =>
      'Which common human medications are toxic or fatal for dogs and cats?';

  @override
  String get chatQuickTreatmentsTitle => 'Treatments';

  @override
  String get chatQuickAllPetsSub => 'View all pets';

  @override
  String get chatPromptAllPetsActive =>
      'What are the active treatments for each of my pets?';

  @override
  String get chatQuickWhenTheyEndTitle => 'When do they end?';

  @override
  String get chatQuickEndPerPetSub => 'End date per pet';

  @override
  String get chatPromptAllPetsWhenEnds =>
      'When does each of my pets\' treatment end and how many days remain for each?';

  @override
  String get chatQuickToxicDrugsDeadlySub => 'Fatal hazards';

  @override
  String get chatQuickForbiddenFoodsTitle => 'Forbidden foods';

  @override
  String get chatQuickForbiddenFoodsSub => 'Toxic foods & plants';

  @override
  String get chatPromptForbiddenFoods =>
      'Which common household foods and plants are toxic for dogs and cats?';

  @override
  String get chatQuickMedsSchedulesSub => 'Medications & schedules';

  @override
  String chatPromptPatientActive(String name) {
    return 'What are the scheduled treatments and times for $name?';
  }

  @override
  String chatPromptPatientWhenEnds(String name) {
    return 'When does $name\'s treatment finish and how many days remain?';
  }

  @override
  String get chatQuickFiveRightsTitle => 'The 5 rights';

  @override
  String get chatQuickFiveRightsSub => 'Safe administration';

  @override
  String chatPromptFiveRightsPatient(String name) {
    return 'Remind me of the 5 rights rule for safely administering medication to $name.';
  }

  @override
  String get chatQuickAlertsCareTitle => 'Alerts & care';

  @override
  String get chatQuickAlertsCareSub => 'Allergies & notes';

  @override
  String chatPromptPatientAlerts(String name) {
    return 'What precautions and potential allergies should I watch for with $name\'s treatments?';
  }

  @override
  String get chatQuickPatientDosesTitle => 'Patient doses';

  @override
  String get chatQuickTodaySummarySub => 'Today\'s summary';

  @override
  String get chatPromptPatientsDosesToday =>
      'What are the doses scheduled for today grouped by patient?';

  @override
  String get chatQuickEndPerPatientSub => 'End date per patient';

  @override
  String get chatPromptPatientsWhenEnds =>
      'When does each patient\'s treatment end and how many days are left for each?';

  @override
  String get chatQuickClinicalSafetySub => 'Clinical safety';

  @override
  String get chatPromptFiveRightsGeneral =>
      'Remind me of the 5 rights rule for safe medication administration.';

  @override
  String get chatQuickDoseLogTitle => 'Dose log';

  @override
  String get chatQuickPendingPerPatientSub => 'Pending per patient';

  @override
  String get chatPromptPatientsPending =>
      'Which doses today are marked as taken or pending for each patient?';

  @override
  String editTreatScheduleAdjusted(String time) {
    return 'Schedule adjusted. First dose set for $time.';
  }

  @override
  String editTreatUpdateError(String error) {
    return 'Error updating treatment: $error';
  }

  @override
  String get editTreatSectionMed => 'Medication';

  @override
  String get editTreatMedNameLabel => 'Medication name';

  @override
  String get editTreatPresentationLabel => 'Form';

  @override
  String get editTreatSectionDoses => 'Doses & Schedule';

  @override
  String editTreatDosesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses/day',
      one: '1 dose/day',
    );
    return '$_temp0';
  }

  @override
  String get editTreatDosePerIntakeTitle => 'Dose per intake';

  @override
  String get editTreatDosePerIntakeSub => 'Amount taken at each scheduled time';

  @override
  String get editTreatFrequencyLabel => 'Frequency between doses';

  @override
  String editTreatEveryHours(int hours) {
    return 'Every $hours h';
  }

  @override
  String get editTreatOther => 'Other';

  @override
  String get editTreatCustomIntervalLabel => 'Interval in hours';

  @override
  String get editTreatCustomIntervalHint => 'E.g. 5';

  @override
  String get editTreatCustomIntervalSuffix => 'hours';

  @override
  String get editTreatScheduledHeader => 'Scheduled dose times';

  @override
  String get editTreatTapToAdjust => 'Tap to adjust';

  @override
  String editTreatDoseNumber(int number) {
    return 'Dose $number';
  }

  @override
  String get editTreatSectionDuration => 'Treatment Duration';

  @override
  String get editTreatContinuousTitle => 'Continuous / indefinite treatment';

  @override
  String get editTreatContinuousSub =>
      'For chronic medications or no fixed end date';

  @override
  String get editTreatQuantityLabel => 'Quantity';

  @override
  String get editTreatUnitLabel => 'Unit';

  @override
  String get editTreatUnitDays => 'Days';

  @override
  String get editTreatUnitMonths => 'Months';

  @override
  String get editTreatUnitYears => 'Years';

  @override
  String editTreatEndsOn(String date) {
    return 'Ends on: $date';
  }

  @override
  String get editTreatDateToday => 'Today';

  @override
  String get editTreatDateYesterday => 'Yesterday';

  @override
  String get editTreatDateTomorrow => 'Tomorrow';

  @override
  String get editTreatSectionInventory => 'Inventory Tracking';

  @override
  String get editTreatInventoryToggleTitle =>
      'Track inventory for this medication';

  @override
  String get editTreatInventoryToggleSub =>
      'Automatically deducts doses and alerts you when stock is low';

  @override
  String get editTreatInventoryCurrentLabel => 'Current amount';

  @override
  String get editTreatInventoryCurrentHint => 'E.g. 30';

  @override
  String get editTreatInventoryTotalLabel => 'Total per box';

  @override
  String get editTreatInventoryTotalHint => 'E.g. 60';

  @override
  String get editTreatSectionNotes => 'Notes & Medical Instructions';

  @override
  String get editTreatNotesHint =>
      'E.g. Take with meals, avoid taking with antacids...';

  @override
  String get editTreatSavingButton => 'Saving...';

  @override
  String get editTreatSaveChangesButton => 'Save Changes';

  @override
  String get instrStep1Title => 'Step 1: Enter user details';

  @override
  String get instrStep1Body =>
      'On the home screen, enter the name of the user who will receive the prescription. Make sure to type the patient\'s full and accurate name.';

  @override
  String get instrStep2Title => 'Step 2: Add the medication';

  @override
  String get instrStep2Body =>
      'In the \"Medication name\" field, type the name of the prescribed medication. You can enter either the brand name or the generic name.';

  @override
  String get instrStep3Title => 'Step 3: Select the dose time';

  @override
  String get instrStep3Body =>
      'Tap the \"Dose time\" field. A time picker will open. Set the hour and minutes when the patient should take the medication.';

  @override
  String get instrStep4Title => 'Step 4: Choose the number of doses';

  @override
  String get instrStep4Body =>
      'In the \"Number of doses\" dropdown, select how many times a day the patient should take the medication. Available options generally range from 1 to 10 doses.';

  @override
  String get instrStep5Title => 'Step 5: Review and confirm';

  @override
  String get instrStep5Body =>
      'Carefully review all entered details: user name, medication name, dose time, and number of doses. Make sure all information is accurate and complete.';

  @override
  String get instrStep6Title => 'Step 6: Add the prescription';

  @override
  String get instrStep6Body =>
      'Press the \"Add\" button. The app will validate the information entered. If everything is correct, a confirmation message will appear indicating the prescription was added successfully. The new prescription will be saved and available in the prescriptions section of the app.';

  @override
  String get helpTutorialsInteractiveTitle => 'Interactive Tutorials & Guides';

  @override
  String get helpTutorialsInteractiveSubtitle =>
      'Learn how to use prescriptions, Caregiver Mode, Veterinary Mode, and Pro features.';

  @override
  String get homeTipCatVet => 'VETERINARY';

  @override
  String get homeTipCatCaregiver => 'CAREGIVER MODE';

  @override
  String get homeTipPetsSelectorTitle => 'Pets & My Profile Switcher';

  @override
  String get homeTipPatientsSelectorTitle => 'Profile & Patients Switcher';

  @override
  String get homeTipPetsSelectorDesc =>
      'Switch with one tap between your pets, Overview, or My Profile (My Prescriptions).';

  @override
  String get homeTipPatientsSelectorDesc =>
      'Switch with one tap between My Profile (My Prescriptions), Overview, or each family member/patient.';

  @override
  String get selectPatient => 'Select Patient';

  @override
  String get tutorialCtaStartTour => 'Start on-screen tour';

  @override
  String get tutorialCtaManagePatients => 'Manage Patients';

  @override
  String get tutorialCtaViewProFamily => 'View MedDue Pro Family';

  @override
  String get tutorialCtaSourceCaregiver => 'Family Caregiver Mode and alerts';

  @override
  String get tutorialCtaManagePets => 'Manage Pets';

  @override
  String get tutorialCtaViewPetPlans => 'View Plans with Pets';

  @override
  String get tutorialCtaSourceAnimal => 'Pet and Veterinary Mode';

  @override
  String get tutorialCtaManageMyPlan => 'Manage my plan';

  @override
  String get tutorialCtaExplorePro => 'Explore MedDue Pro';

  @override
  String get selectorTabFamily => 'Family';

  @override
  String get selectorTabPets => 'Pets';

  @override
  String get selectorSearchPetHint => 'Search pet, species, or box...';

  @override
  String get selectorSearchPatientHint => 'Search patient or room...';

  @override
  String get selectorMyProfileTitle => 'My Profile (My Prescriptions)';

  @override
  String get selectorMyProfileSub => 'My personal medications and reminders';

  @override
  String get selectorAllPetsTitle => 'All pets';

  @override
  String get selectorAllPetsSub => 'View the plan for all your pets';

  @override
  String get selectorAllPatientsSub => 'View the plan for all your patients';

  @override
  String get selectorSectionPets => 'PETS & ANIMALS';

  @override
  String get selectorSectionPatients => 'PATIENTS';

  @override
  String get selectorSortAZ => 'Name (A-Z)';

  @override
  String get selectorSortZA => 'Name (Z-A)';

  @override
  String get selectorNoPetsFound => 'No pets found';

  @override
  String get selectorNoPatientsFound => 'No patients found';

  @override
  String get selectorDosesToday => 'Doses today';

  @override
  String get selectorManagePetsTitle => 'Manage pets & animals';

  @override
  String get selectorManagePatientsTitle => 'Manage patients';

  @override
  String get selectorManagePetsSub => 'Add, edit, or discharge pets';

  @override
  String get selectorManagePatientsSub => 'Add, edit, or remove patients';

  @override
  String get pharmTitle => 'Pharmacy Finder';

  @override
  String get pharmLocDialogTitle => 'Location Usage';

  @override
  String get pharmLocDialogIntro =>
      'MedDue requests access to your device location while using the Pharmacy Finder to:';

  @override
  String get pharmLocDialogBullets =>
      '• Detect your current position and show you on the map.\n• Search and calculate the distance to nearby pharmacies and health centers.';

  @override
  String get pharmLocDialogPrivacyTitle => '🔒 Privacy Commitment:';

  @override
  String get pharmLocDialogPrivacyBullets =>
      '• Your location is not stored on our servers or external databases.\n• Location is never collected in the background.\n• It is never shared with ad networks or third parties.';

  @override
  String get pharmLocNotNow => 'Not now';

  @override
  String get pharmLocContinue => 'Got it & Continue';

  @override
  String get pharmErrGpsOff =>
      'Location services (GPS) are turned off on your device. Please enable them.';

  @override
  String get pharmErrPermRequired =>
      'Location permission is required to show nearby pharmacies.';

  @override
  String get pharmErrPermDenied =>
      'Enable location permission to search for nearby pharmacies.';

  @override
  String get pharmErrPermForever =>
      'Location permission was permanently denied. Enable it in settings.';

  @override
  String get pharmErrNoLocation => 'Could not obtain your current location.';

  @override
  String pharmErrLoadFailed(String error) {
    return 'Could not load the pharmacy finder: $error';
  }

  @override
  String get pharmErrOpenMaps => 'Could not open the maps app.';

  @override
  String get pharmErrMapLoad => 'Could not load the map.';

  @override
  String get pharmRadiusLabel => 'Radius:';

  @override
  String get pharmRetry => 'Retry';

  @override
  String get pharmOpenSettings => 'Open settings';

  @override
  String get pharmEmptyRadius =>
      'No pharmacies found within the selected radius.';

  @override
  String get pharmFoundTitle => 'Pharmacies found';

  @override
  String get rxCardSavedTitle => 'Prescription Saved';

  @override
  String get rxCardExtractedTitle => 'Extracted Prescription Data';

  @override
  String get rxCardPetPatientLabel => 'Pet / Patient';

  @override
  String get rxCardPetToTreatLabel => 'Patient / Pet to treat';

  @override
  String get rxCardAssignedPatientLabel => 'Assigned patient';

  @override
  String get rxCardPersonalMe => 'My Personal Profile (Me)';

  @override
  String get rxCardMedNameLabel => 'Medication Name';

  @override
  String get rxCardDosePerIntake => 'Dose per intake';

  @override
  String get rxCardIntervalHours => 'Interval (hours)';

  @override
  String get rxCardDurationDays => 'Duration (days)';

  @override
  String get rxCardExtraNotes => 'Additional notes';

  @override
  String get rxCardValidationName => 'Medication name is required.';

  @override
  String get rxCardValidationPositive =>
      'Dose, interval, and duration must be greater than 0.';

  @override
  String get rxCardConfirmSave => 'Confirm & Save';

  @override
  String adhCardPeriodToday(String date) {
    return '$date (Today)';
  }

  @override
  String adhCardPeriodThisMonth(String range) {
    return '$range (This month)';
  }

  @override
  String adhCardPeriodThisYear(String year) {
    return '$year (This year)';
  }

  @override
  String adhCardPeriodLastDays(String range, int days) {
    return '$range (Last $days days)';
  }

  @override
  String get adhCardGreatConsistency => 'Great consistency!';

  @override
  String get adhCardNoOmissions =>
      'You have no recorded omissions in the evaluated period.';

  @override
  String get adhCardMostMissedMorning => 'Most missed: Morning';

  @override
  String get adhCardTipMorning => 'Tip: Keep your pillbox near your breakfast.';

  @override
  String get adhCardMostMissedAfternoon => 'Most missed: Afternoon';

  @override
  String get adhCardTipAfternoon => 'Tip: Enable extra reminders at that time.';

  @override
  String get adhCardMostMissedNight => 'Most missed: Night';

  @override
  String get adhCardTipNight => 'Tip: Set an alarm 15 min before bedtime.';

  @override
  String get adhCardMostMissedEarly => 'Most missed: Early morning';

  @override
  String get adhCardTipEarly =>
      'Tip: Adjust times to avoid interrupting sleep.';

  @override
  String get adhCardRoomToImprove => 'Room to improve';

  @override
  String adhCardPendingCount(int count) {
    return 'You have $count pending or unconfirmed doses in this period.';
  }

  @override
  String get adhCardLoginRequired => 'Sign in to view your progress.';

  @override
  String get adhCardEmptyActive =>
      'You have no active medications yet to calculate your adherence progress.';

  @override
  String get adhCardTitle => 'Adherence Report';

  @override
  String get adhCardBadgeGood => '✓ Good';

  @override
  String get adhCardBadgeFair => '⚠ Needs work';

  @override
  String get adhCardTaken => 'Taken';

  @override
  String get adhCardMissed => 'Missed';

  @override
  String get adhCardNotified => 'Notified';

  @override
  String get adhCardScheduled => 'Scheduled';

  @override
  String get adhCardBreakdownTitle => 'Breakdown by treatment';

  @override
  String adhCardBreakdownStats(int taken, int missed, int notified) {
    return 'Taken $taken · Missed $missed · Notif. $notified';
  }

  @override
  String get adhCardRecentHistory => 'Recent history';

  @override
  String get adhCardStatusTaken => 'Taken';

  @override
  String get adhCardStatusMissed => 'Missed';

  @override
  String get adhCardStatusNotified => 'Notified';

  @override
  String get adhCardStatusPending => 'Pending';

  @override
  String get adhCardBannerGood =>
      'Great job! Keep up this consistency with your medications.';

  @override
  String get adhCardBannerFair =>
      'Your adherence can improve. Try enabling reminders 15 min before each dose.';

  @override
  String get adhCardTapFooter => 'Tap to view full report and trends';

  @override
  String get chatRxAnalyzedPrompt =>
      'I analyzed your prescription. Please confirm the extracted details to save it:';

  @override
  String get chatRxExtractFailed =>
      'I could not extract information from the prescription. Please make sure the photo is clear and try again, or type the details.';

  @override
  String get chatAdhIntroToday => 'for today';

  @override
  String get chatAdhIntroMonth => 'for this month';

  @override
  String get chatAdhIntroYear => 'for this year';

  @override
  String get chatAdhIntroPeriod => 'for the requested period';

  @override
  String chatAdhIntroMessage(String period) {
    return 'Here is your adherence report $period with your treatment and dose progress:';
  }

  @override
  String get chatReportLoginRequired => 'Sign in to submit reports.';

  @override
  String chatDoseBulkUpdated(int count, String profile, String status) {
    return 'Successfully updated **$count** doses of your active medications$profile to **$status**!';
  }

  @override
  String get chatDoseNoneFound =>
      'I didn\'t find any upcoming scheduled or pending dose to update.';

  @override
  String chatDoseMedNotFound(String med) {
    return 'Medication \"$med\" was not found.';
  }

  @override
  String chatDoseNoneForMed(String med, String profile) {
    return 'I didn\'t find any upcoming pending or scheduled dose for **$med**$profile.';
  }

  @override
  String chatDoseBulkUpdatedMed(
    int count,
    String med,
    String profile,
    String status,
  ) {
    return 'Successfully updated **$count** doses of **$med**$profile to **$status**!';
  }

  @override
  String chatDoseSnoozed(String med, String profile, int minutes) {
    return 'Dose of **$med**$profile snoozed for **$minutes minutes**!';
  }

  @override
  String chatDoseMarked(String med, String profile, String status) {
    return 'Dose of **$med**$profile marked as **$status**!';
  }

  @override
  String chatDoseLowStockWarn(int remaining) {
    return '\n⚠️ *Warning: Low stock for this medication. You have $remaining doses left.*';
  }

  @override
  String chatDoseUpdateError(String error) {
    return 'I couldn\'t complete the update action: $error';
  }

  @override
  String get chatInteractionFallback =>
      'A potential drug interaction was detected.';

  @override
  String get chatSavingTreatmentDialog => 'Saving treatment in MedDue...';

  @override
  String chatTreatmentSavedAnimal(String med, String name) {
    return '**$med** treatment assigned and saved for **$name** 🐾! Alarms and doses are scheduled.';
  }

  @override
  String chatTreatmentSavedCaregiver(String med, String name) {
    return '**$med** treatment successfully assigned to **$name** 🩺! Administration alerts are active.';
  }

  @override
  String chatTreatmentSavedPersonal(String med) {
    return '**$med** treatment added to your MedDue account! Alarms and notifications have been configured.';
  }

  @override
  String get evoDetailsSubtitle => 'Compliance breakdown by period';

  @override
  String get evoKpiAverage => 'Average';

  @override
  String get evoKpiHighest => 'Highest';

  @override
  String get evoKpiLowest => 'Lowest';

  @override
  String get evoBreakdownTitle => 'Breakdown by date / period';

  @override
  String get evoEmptyPeriod => 'No data recorded in this period.';

  @override
  String get evoNoDoses => 'No doses';

  @override
  String evoDosesTakenRatio(int taken, int total) {
    return '$taken of $total doses taken';
  }

  @override
  String get evoZeroScheduled => '0 scheduled doses';

  @override
  String evoMissedShort(int count) {
    return '$count missed ';
  }

  @override
  String evoNotifiedShort(int count) {
    return '$count notif. ';
  }

  @override
  String evoSnoozedShort(int count) {
    return '$count snoozed';
  }

  @override
  String get histSheetTitle => 'Dose History';

  @override
  String histDosesRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses recorded',
      one: '1 dose recorded',
    );
    return '$_temp0';
  }

  @override
  String get histFilterAllF => 'All';

  @override
  String get histFilterAllM => 'All';

  @override
  String get histFilterTaken => 'Taken';

  @override
  String get histFilterMissed => 'Missed';

  @override
  String get histFilterNotified => 'Notified';

  @override
  String get histFilterSnoozed => 'Snoozed';

  @override
  String get histEmptyFilter => 'No doses recorded with this filter.';

  @override
  String get histStatusSnoozed => 'Snoozed';

  @override
  String breakdownCountPeriod(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treatments in this period',
      one: '1 treatment in this period',
    );
    return '$_temp0';
  }

  @override
  String get breakdownTierHigh => 'High (≥80%)';

  @override
  String get breakdownTierMedium => 'Medium (50-79%)';

  @override
  String get breakdownTierLow => 'Low (<50%)';

  @override
  String get breakdownSearchHint => 'Search medication...';

  @override
  String get breakdownEmptyFilter => 'No treatments recorded with this filter.';

  @override
  String get streakMilestone7 => 'Flawless Week';

  @override
  String get streakMilestone14 => 'Iron Habit';

  @override
  String get streakMilestone30 => 'Perfect Month';

  @override
  String get streakMilestoneMastery => 'Clinical Mastery';

  @override
  String get streakBadgeActive => 'ACTIVE STREAK';

  @override
  String get streakBadgeNone => 'NO STREAK';

  @override
  String streakDaysHeadline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DAYS',
      one: '1 DAY',
    );
    return '$_temp0';
  }

  @override
  String get streakMsgOnFire => 'Your streak is on fire!';

  @override
  String get streakMsgStarted => 'Consistency ignited!';

  @override
  String get streakMsgZero => 'Today is the perfect day to start your streak!';

  @override
  String get streakBodyMotivation =>
      'Taking each medication on time strengthens your health and builds lasting wellness habits.';

  @override
  String get streakWeekChainTitle => 'This week\'s chain';

  @override
  String streakWeekCompleted(int done) {
    return '$done/7 completed';
  }

  @override
  String streakNextMilestone(String name, int days) {
    return 'Next goal: $name ($days days)';
  }

  @override
  String streakDaysRemaining(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days consecutive days left to unlock it',
      one: '1 consecutive day left to unlock it',
    );
    return '$_temp0';
  }

  @override
  String get streakGoalAchieved => 'Goal achieved with honors!';

  @override
  String get streakContinueBtn => 'CONTINUE!';

  @override
  String get rolePersonal => 'Personal';

  @override
  String get roleFamily => 'Family';

  @override
  String get roleCaregiver => 'Caregiver';

  @override
  String get rolePets => 'Pets';

  @override
  String get roleVeterinarian => 'Veterinarian';

  @override
  String get roleAssistant => 'Assistant';

  @override
  String get roleReception => 'Reception';

  @override
  String get roleDoctor => 'Doctor';

  @override
  String get roleNurse => 'Nurse';

  @override
  String get roleCoordinator => 'Coordinator';

  @override
  String get genCgLoginRequired => 'Sign in to view prescriptions.';

  @override
  String get genCgEmptyPets =>
      'You have no registered pets. Add one from the switcher.';

  @override
  String get genCgEmptyPatients =>
      'You have no assigned patients. Add one from the dropdown menu.';

  @override
  String get genCgLoadError => 'An error occurred while loading prescriptions.';

  @override
  String get genCgNoData => 'No data available.';

  @override
  String get genCgTitle => 'Overview';

  @override
  String get genCgSubtitlePets => 'Treatments for all pets';

  @override
  String get genCgSubtitlePatients => 'Medications for all patients';

  @override
  String get genCgUpcomingPets => 'Upcoming doses (All pets)';

  @override
  String get genCgUpcomingAll => 'Upcoming doses (All)';

  @override
  String get genCgDayPets => 'Doses for the day (All pets)';

  @override
  String get genCgDayAll => 'Doses for the day (All)';

  @override
  String get genCgNoDosesTodayPets =>
      'No doses scheduled for today for any pet.';

  @override
  String get genCgNoDosesTodayPatients =>
      'No doses scheduled for today for any patient.';

  @override
  String get genCgNoDosesDayPets =>
      'No doses scheduled for this day for any pet.';

  @override
  String get genCgNoDosesDayPatients =>
      'No doses scheduled for this day for any patient.';

  @override
  String genCgDoseLine(int amount, String form) {
    return 'Dose: $amount $form';
  }

  @override
  String get genCgConfirmDoseTitle => 'Confirm dose';

  @override
  String genCgConfirmDoseBody(String med, String name) {
    return 'Mark $name\'s $med dose as taken?';
  }

  @override
  String get genCgDoseMarkedTaken => 'Dose marked as taken.';

  @override
  String get genCgMarkAsTakenBtn => 'Mark as taken';

  @override
  String get calDoseOptionsTitle => 'Dose Options';

  @override
  String calLowStockSnack(int count) {
    return 'Low stock: $count doses remaining';
  }

  @override
  String get calMarkTakenSub => 'Automatically deducts from inventory';

  @override
  String get calMarkMissedTitle => 'Mark as missed';

  @override
  String get calMarkMissedSub =>
      'Won\'t deduct inventory, but records the omission';

  @override
  String get calDoseMarkedMissed => 'Dose marked as missed.';

  @override
  String get calSnoozeTitle => 'Snooze dose';

  @override
  String get calSnoozeSub => 'Postpone dose by 10, 15, 30, or 60 minutes';

  @override
  String get calSnoozePrompt => 'Choose how long to snooze this dose:';

  @override
  String get calSnoozeOneHour => '+1 hour';

  @override
  String calDoseSnoozedSnack(int minutes) {
    return 'Dose snoozed for $minutes minutes.';
  }

  @override
  String get calEditTreatmentTitle => 'Edit treatment';

  @override
  String get calEditTreatmentSub => 'Edit only this dose or the full treatment';

  @override
  String get calDeleteTreatmentTitle => 'Delete treatment';

  @override
  String get calDeleteTreatmentSub =>
      'Removes this treatment and all its alarms';

  @override
  String get calConfirmDeleteTitle => 'Confirm deletion';

  @override
  String get calConfirmDeleteBody =>
      'Are you sure you want to delete this treatment?';

  @override
  String get calTreatmentDeletedSnack => 'Treatment deleted.';

  @override
  String get calWhatToEditTitle => 'What would you like to edit?';

  @override
  String get calEditOnlyThisDoseTitle => 'Edit only this dose';

  @override
  String calEditOnlyThisDoseSub(String time) {
    return 'Change the scheduled time for this dose ($time)';
  }

  @override
  String get calEditFullTreatmentTitle => 'Edit full treatment';

  @override
  String get calEditFullTreatmentSub =>
      'Modify medication, schedule, duration, and inventory';

  @override
  String get indefInfoTitle => 'Indefinite Treatment';

  @override
  String get indefInfoBody =>
      'This treatment will run continuously until you mark it as completed or delete it.';

  @override
  String get indefInfoBullets =>
      '• Doses are generated automatically as needed\n• You can pause or stop the treatment at any time\n• The calendar shows doses month by month for better performance';

  @override
  String get stateErrorGeneric =>
      'An unexpected error occurred. Please try again.';

  @override
  String get stateEmptyGeneric => 'No data found.';

  @override
  String patientRxTitle(String email) {
    return '$email\'s Prescriptions';
  }

  @override
  String get patientRxLoadError =>
      'An error occurred while loading the patient\'s prescriptions.';

  @override
  String get patientRxEmptyMeds =>
      'This patient has no registered medications yet.';

  @override
  String get patientRxEmptyFuture =>
      'This patient has no upcoming scheduled doses.';

  @override
  String patientRxSubtitle(int amount, String form, String time) {
    return 'Dose: $amount $form\nNext dose: $time';
  }

  @override
  String get guardMoreTreatments => 'more than 3 active treatments at once';

  @override
  String get guardPetProfiles =>
      'pet profiles (Pro Personal, Family, or Veterinary)';

  @override
  String get guardPatientProfiles =>
      'patient profiles (Pro Family, Clinics, or Hospitals)';

  @override
  String get guardExportPdf => 'exporting PDF reports for your doctor';

  @override
  String get guardVoiceAssistant => 'the AI voice assistant';

  @override
  String get guardCaregiverMode =>
      'Caregiver Mode (Family, Clinics, or Hospitals plans)';

  @override
  String get guardCaregiverClinical => 'Clinical / Hospital Caregiver Mode';

  @override
  String get guardAnimalMode =>
      'Pet Mode (Pro Personal, Family, or Veterinary)';

  @override
  String get guardAnimalClinic => 'Veterinary Clinic Mode';

  @override
  String reportsDaysRangeShort(int start, int end) {
    return 'Days $start-$end';
  }

  @override
  String reportsDaysRangeFull(int start, int end, String month) {
    return '$month $start–$end';
  }

  @override
  String get chatRateLimitWait =>
      'Please wait a moment before sending another query.';

  @override
  String get alarmDoseRecorded => 'Dose recorded!';

  @override
  String get chatMidiNamePersonal => 'Midi';

  @override
  String get chatMidiNamePatients => 'Midi Patients';

  @override
  String get chatMidiNameVet => 'Midi Vet';

  @override
  String chatHeaderOverviewPatients(int count) {
    return 'Overview • $count patients';
  }

  @override
  String chatHeaderOverviewPets(int count) {
    return 'Overview • $count pets';
  }

  @override
  String get notifChannelDosesName => 'MedDue Dose Reminders';

  @override
  String get notifChannelDosesDesc => 'Channel for medication dose reminders.';

  @override
  String get notifChannelActiveName => 'MedDue Active Doses';

  @override
  String get notifChannelActiveDesc =>
      'Channel for dose notifications that require user action.';

  @override
  String get notifChannelSnoozeName => 'MedDue Snoozed Doses';

  @override
  String get notifChannelSnoozeDesc => 'Channel for snoozed reminders.';

  @override
  String get notifChannelAlarmName => 'MedDue Alarm';

  @override
  String get notifChannelAlarmDesc =>
      'High-priority channel for continuous medication sound alarms.';

  @override
  String get notifSummaryDoses => 'MedDue Doses';

  @override
  String get notifSummaryAlarm => 'MedDue Alarm';

  @override
  String get notifSummarySnoozed => 'MedDue Snoozed';

  @override
  String get notifMissedDefaultPet => 'your pet';

  @override
  String get notifMissedDefaultFamily => 'Your family member';

  @override
  String notifMissedAnimalTitle(String name) {
    return '⚠️ Pending dose for $name';
  }

  @override
  String notifMissedHumanTitle(String name) {
    return '⚠️ $name hasn\'t logged their dose yet';
  }

  @override
  String notifMissedAnimalBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  ) {
    return '$minutes min have passed since $time ($med • $dose $presentation). Confirm if it has been given.';
  }

  @override
  String notifMissedHumanBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  ) {
    return '$minutes min have passed since $time ($med • $dose $presentation). You can log it or remind them.';
  }

  @override
  String notifMissedFallbackTitle(String med) {
    return '⚠️ Pending dose: $med';
  }

  @override
  String get notifMissedFallbackBody => 'Confirm if the dose has been given.';

  @override
  String notifMissedFallbackProfileBody(String med) {
    return 'Check if $med has been given.';
  }

  @override
  String get notifFallbackMedName => 'Medication';

  @override
  String get notifEmergencyBody => 'Confirm your dose in the app.';

  @override
  String get notifSnoozeAlarmTitle => 'SNOOZED ALARM!';

  @override
  String get notifSnoozeReminderTitle => 'Snoozed Reminder';

  @override
  String notifSnoozeBody(String time) {
    return 'It\'s time to take your $time dose';
  }

  @override
  String get notifFallbackTakeMed => 'Time to take your medication.';

  @override
  String notifFallbackGiveDoseTo(String name) {
    return 'Give dose to $name.';
  }

  @override
  String notifFallbackGiveDoseDetail(
    String dose,
    String presentation,
    String name,
  ) {
    return 'Give $dose $presentation to $name.';
  }

  @override
  String get notifFallbackConfirmDose =>
      'Please confirm if you took your dose.';

  @override
  String get notifOfflineTitle => 'Action recorded';

  @override
  String get notifOfflineTaken => 'Dose marked as taken (offline)';

  @override
  String get notifOfflineSkipped => 'Dose skipped (offline)';

  @override
  String get notifOfflineSnoozed => 'Dose snoozed (offline)';

  @override
  String get notifOfflineProcessed => 'Action processed (offline)';

  @override
  String notifOfflineSyncLater(String message) {
    return '$message. It will sync once you are back online.';
  }

  @override
  String get notifTestTitle => 'TEST: Sample Notification';

  @override
  String get notifTestBody => 'Tap a button to test the notification action';

  @override
  String get notifTestCallbackTitle => 'Test Callback';

  @override
  String get notifTestCallbackBody => 'Tap this notification to test';

  @override
  String get notifTestAction => 'Test';
}
