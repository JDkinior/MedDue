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
}
