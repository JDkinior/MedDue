// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'MedDue';

  @override
  String get commonAccept => 'Aceptar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonError => 'Error';

  @override
  String get commonSuccess => 'Éxito';

  @override
  String get commonLoading => 'Cargando...';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonOptional => 'Opcional';

  @override
  String get navHome => 'Inicio';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get navMedications => 'Medicamentos';

  @override
  String get navPrescription => 'Receta';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navChatBot => 'Midi Chat';

  @override
  String get appBarProgress => 'Mi Progreso';

  @override
  String get appBarCalendar => 'Calendario';

  @override
  String get appBarMedications => 'Medicamentos';

  @override
  String get appBarProfile => 'Mi Perfil';

  @override
  String get appBarAdherenceReport => 'Reporte de Adherencia';

  @override
  String get appBarHelp => 'Ayuda y Soporte';

  @override
  String get drawerCaregiverMode => 'Modo Cuidador';

  @override
  String get drawerSectionMain => 'PRINCIPAL';

  @override
  String get drawerProfile => 'Mi Perfil';

  @override
  String get drawerProfileSubtitle => 'Ver y editar tu información';

  @override
  String get drawerAdherenceReport => 'Reporte de Adherencia';

  @override
  String get drawerAdherenceReportSubtitle => 'Estadísticas y reportes';

  @override
  String get drawerOptions => 'Opciones';

  @override
  String get drawerOptionsSubtitle => 'Ajustes de la aplicación';

  @override
  String get drawerSectionHelp => 'AYUDA';

  @override
  String get drawerHelp => 'Ayuda';

  @override
  String get drawerHelpSubtitle => 'Centro de ayuda y soporte';

  @override
  String get drawerTutorial => 'Tutorial';

  @override
  String get drawerTutorialSubtitle => 'Guías y consejos de uso';

  @override
  String get drawerChatbot => 'Chatbot MedDue';

  @override
  String get drawerChatbotSubtitle => 'Asistente inteligente';

  @override
  String get drawerSectionManage => 'GESTIÓN';

  @override
  String get drawerManagePatients => 'Gestionar Pacientes';

  @override
  String get drawerManagePatientsSubtitle => 'Agregar, editar o eliminar';

  @override
  String get drawerCaregiverSettings => 'Configuración Cuidador';

  @override
  String get drawerCaregiverSettingsSubtitle =>
      'Preferencias del modo cuidador';

  @override
  String get drawerLogout => 'Salir';

  @override
  String get drawerLogoutSubtitle => 'Cerrar sesión';

  @override
  String get optionsTitle => 'Opciones';

  @override
  String get optionsAccessibility => 'Accesibilidad';

  @override
  String get optionsAccessibilitySubtitle =>
      'Oculta opciones secundarias y se enfoca solo en lo más importante.';

  @override
  String get optionsAppearance => 'Diseño y Apariencia';

  @override
  String get optionsAppearanceSubtitle =>
      'Personaliza la apariencia de la app a tu gusto.';

  @override
  String get optionsNotifications => 'Notificaciones y Alarmas';

  @override
  String get optionsNotificationsSubtitle =>
      'Configura cómo quieres recibir tus recordatorios.';

  @override
  String get optionsPermissions => 'Permisos';

  @override
  String get optionsPermissionsSubtitle =>
      'Notificaciones, pantalla completa, alarmas exactas y batería siempre a la mano.';

  @override
  String get voiceAlarmCardTitle => 'Alarma con Voz';

  @override
  String get voiceAlarmCardSubtitle =>
      'Lee en voz alta el medicamento y la persona al sonar la alarma. Ideal para adultos mayores y familias.';

  @override
  String get voiceAlarmEnableTitle => 'Activar alarma hablada';

  @override
  String get voiceAlarmIncludeNameTitle => 'Decir nombre de la persona';

  @override
  String get voiceAlarmIncludeDoseTitle => 'Decir dosis a tomar';

  @override
  String get voiceAlarmSpeakOnBannerTitle =>
      'Hablar también en notificación flotante';

  @override
  String get voiceAlarmIncludeLocationTitle => 'Decir habitación / ubicación';

  @override
  String get voiceAlarmRepeatTitle => 'Repetir aviso de voz';

  @override
  String get voiceAlarmRepeatIntervalTitle => 'Intervalo de repetición';

  @override
  String get voiceAlarmVoiceTitle => 'Voz de la alarma';

  @override
  String get voiceAlarmVoiceSystemDefault => 'Predeterminada del sistema';

  @override
  String get voiceAlarmPreviewButton => 'Escuchar ejemplo';

  @override
  String get voiceAlarmStopPreviewButton => 'Detener ejemplo';

  @override
  String get voiceAlarmProLockedSubtitle =>
      'Disponible en planes Pro y Familiar. Toca para ver planes.';

  @override
  String get permissionsRefreshTooltip => 'Actualizar estado';

  @override
  String permissionsSummaryReady(String count) {
    return 'Todo listo ($count de 4 activos)';
  }

  @override
  String get permissionsSummaryReadySubtitle =>
      'MedDue puede sonar con pantalla completa y sin interrupciones.';

  @override
  String permissionsSummaryPending(String count) {
    return '$count de 4 permisos activos';
  }

  @override
  String get permissionsSummaryPendingSubtitle =>
      'Activa los permisos pendientes para asegurar tus alarmas.';

  @override
  String get permissionsSectionAlarms => 'Alarmas y Notificaciones';

  @override
  String get permissionsLiveStatusTitle => 'Estado en tiempo real';

  @override
  String get permissionsLiveStatusSubtitle =>
      'Toca cualquier permiso para abrir directamente los ajustes de Android.';

  @override
  String get permissionsNotificationsTitle => 'Notificaciones';

  @override
  String get permissionsNotificationsOn => 'Activas y autorizadas';

  @override
  String get permissionsNotificationsOff =>
      'Desactivadas. No recibirás recordatorios.';

  @override
  String get permissionsExactAlarmsTitle => 'Alarmas exactas';

  @override
  String get permissionsExactAlarmsOn => 'Permitido. Sonará al minuto exacto.';

  @override
  String get permissionsExactAlarmsOff =>
      'Restringido. Android puede retrasar avisos.';

  @override
  String get permissionsFullScreenTitle => 'Pantalla completa';

  @override
  String get permissionsFullScreenBadge => 'Modo Alarma';

  @override
  String get permissionsFullScreenOn =>
      'Autorizado. La alarma encenderá la pantalla.';

  @override
  String get permissionsFullScreenOff =>
      'Desactivado. Solo mostrará una notificación normal.';

  @override
  String get permissionsBatteryTitle => 'Batería sin restricciones';

  @override
  String get permissionsBatteryOn =>
      'Óptimo. Sin ahorro de energía en segundo plano.';

  @override
  String get permissionsBatteryOff =>
      'Optimizada. El sistema puede suspender alarmas.';

  @override
  String get permissionsStatusActive => 'Activo';

  @override
  String get permissionsStatusEnable => 'Activar';

  @override
  String get permissionsSamsungNoteTitle => 'Nota para Samsung (One UI)';

  @override
  String get permissionsSamsungNoteBody =>
      'Samsung One UI puede revocar \"Pantalla completa\" o volver a restringir la batería tras actualizar/reinstalar la app o ponerla en suspensión. En \"Información de la app\" desactiva \"Gestionar app si no se usa\" y añade MedDue a \"Aplicaciones nunca suspendidas\".';

  @override
  String get permissionsSectionOther => 'Otros Permisos y Sistema';

  @override
  String permissionsAutoStartTitle(String brand) {
    return 'Inicio automático / Batería ($brand)';
  }

  @override
  String get permissionsAutoStartSubtitle =>
      'Permite que MedDue siga activo tras reiniciar o limpiar memoria.';

  @override
  String get permissionsAppInfoTitle => 'Información de la app y permisos';

  @override
  String get permissionsAppInfoSubtitle =>
      'Cámara (QR), micrófono (Midi), ubicación (farmacias) y suspensión.';

  @override
  String get permissionsGuideTitle => 'Guía de optimización por marca';

  @override
  String get permissionsGuideSubtitle =>
      'Pasos detallados para evitar que Android silencie tus alarmas.';

  @override
  String get fullScreenDialogTitle => 'Activa pantalla completa';

  @override
  String get fullScreenDialogBody =>
      'Para que el Modo Alarma se abra a pantalla completa al sonar (y no como una notificación normal), autoriza el permiso de pantalla completa en los ajustes de Android.';

  @override
  String get fullScreenDialogLater => 'Más tarde';

  @override
  String get fullScreenDialogEnable => 'Activar';

  @override
  String get alarmStyleCardTitle => 'Apariencia de la Alarma';

  @override
  String get alarmStyleCardSubtitle =>
      'Personaliza el color, la animación del fondo o elige una foto propia.';

  @override
  String get alarmStyleColorLabel => 'Color de acento';

  @override
  String get alarmStyleAnimatedBgTitle => 'Fondo degradado en movimiento';

  @override
  String get alarmStyleCustomPhotoTitle => 'Foto de fondo personalizada';

  @override
  String get alarmStylePickPhoto => 'Elegir foto';

  @override
  String get alarmStyleChangePhoto => 'Cambiar foto';

  @override
  String get alarmStyleRemovePhoto => 'Quitar foto';

  @override
  String get optionsPrivacy => 'Datos y Privacidad';

  @override
  String get optionsPrivacySubtitle =>
      'Gestiona tu historial médico y de chats.';

  @override
  String get optionsCaregiver => 'Modo Cuidador';

  @override
  String get optionsCaregiverSubtitle =>
      'Configura la gestión multi-perfil para familiares o sector clínico.';

  @override
  String get optionsAnimals => 'Modo Animales (Veterinaria)';

  @override
  String get optionsAnimalsSubtitle =>
      'Adapta la aplicación para veterinarias y mascotas (individual o múltiple).';

  @override
  String get drawerAnimalsMode => 'Modo Animales';

  @override
  String get drawerManageAnimals => 'Gestionar Mascotas / Animales';

  @override
  String get drawerManageAnimalsSubtitle => 'Agregar, editar o dar de alta';

  @override
  String get drawerAnimalsSettings => 'Configuración Modo Animales';

  @override
  String get drawerAnimalsSettingsSubtitle =>
      'Preferencias del modo animales y veterinaria';

  @override
  String get optionsLanguage => 'Idioma';

  @override
  String get optionsLanguageSubtitle =>
      'Selecciona el idioma de la aplicación.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSubtitle =>
      'Selecciona tu idioma preferido para la interfaz.';

  @override
  String get languageSystem => 'Automático (Sistema)';

  @override
  String get languageSystemDesc => 'Seguir la configuración del dispositivo';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageSpanishDesc => 'Español (predeterminado)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishDesc => 'Inglés';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languagePortugueseDesc => 'Portugués';

  @override
  String get languageChangedSnackbar => 'Idioma actualizado correctamente.';

  @override
  String get homeGreetingMorning => '¡Buenos días!';

  @override
  String get homeGreetingAfternoon => '¡Buenas tardes!';

  @override
  String get homeGreetingEvening => '¡Buenas noches!';

  @override
  String get homeNextDose => 'Próxima toma';

  @override
  String get homeTodayDoses => 'Tomas de hoy';

  @override
  String get homeCompleted => 'Completadas';

  @override
  String get homePending => 'Pendientes';

  @override
  String get homeNoPendingDoses => 'No tienes tomas pendientes por ahora.';

  @override
  String get homeAddTreatment => 'Agregar Tratamiento';

  @override
  String helloUser(String name) {
    return 'Hola, $name';
  }

  @override
  String get planForToday => 'Aquí está tu plan para hoy';

  @override
  String get planForDay => 'Aquí está tu plan para este día';

  @override
  String get summaryToday => 'Resumen de hoy';

  @override
  String get summaryDay => 'Resumen del día';

  @override
  String get pendingUppercase => 'PENDIENTES';

  @override
  String get takenUppercase => 'TOMADAS';

  @override
  String get adherenceUppercase => 'ADHERENCIA';

  @override
  String get upcomingDoses => 'Próximas dosis';

  @override
  String get dosesOfTheDay => 'Dosis del día';

  @override
  String get noDosesToday => 'No tienes dosis programadas para hoy.';

  @override
  String get noDosesDay => 'No tienes dosis programadas para este día.';

  @override
  String everyHours(int hours) {
    return 'Cada $hours horas';
  }

  @override
  String get everyHourSingle => 'Cada hora';

  @override
  String get actionTake => 'Tomar';

  @override
  String get actionSkip => 'Omitir';

  @override
  String get actionSnooze => 'Aplazar';

  @override
  String get doseTakenSuccess => 'Toma registrada exitosamente';

  @override
  String get doseSkippedSuccess => 'Toma omitida';

  @override
  String doseSnoozedSuccess(int minutes) {
    return 'Toma aplazada por $minutes minutos';
  }

  @override
  String get doseStatusPending => 'Pendiente';

  @override
  String get doseStatusNotified => 'Notificada';

  @override
  String get doseStatusTaken => 'Tomada';

  @override
  String get doseStatusSkipped => 'Omitida';

  @override
  String get doseStatusSnoozed => 'Aplazada';

  @override
  String get doseStatusScheduled => 'Programada';

  @override
  String get presentationComprimidos => 'Comprimidos';

  @override
  String get presentationGrageas => 'Grageas';

  @override
  String get presentationCapsulas => 'Cápsulas';

  @override
  String get presentationSobres => 'Sobres';

  @override
  String get presentationJarabes => 'Jarabes';

  @override
  String get presentationGotas => 'Gotas';

  @override
  String get presentationSuspensiones => 'Suspensiones';

  @override
  String get presentationEmulsiones => 'Emulsiones';

  @override
  String get daySummary => 'Resumen del día';

  @override
  String dosesCompletedSummary(int taken, int total) {
    return '$taken de $total dosis completadas';
  }

  @override
  String get medicationsOfTheDay => 'Medicamentos del día';

  @override
  String get treatmentDetailTitle => 'Detalle del Tratamiento';

  @override
  String get treatmentMedicineName => 'Medicamento';

  @override
  String get treatmentDose => 'Dosis';

  @override
  String get treatmentFrequency => 'Frecuencia';

  @override
  String get treatmentInstructions => 'Instrucciones';

  @override
  String get treatmentActive => 'Activo';

  @override
  String get treatmentFinished => 'Finalizado';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarToday => 'Hoy';

  @override
  String get calendarNoEvents => 'No hay dosis programadas para este día.';

  @override
  String get intervalWeek => 'Semana';

  @override
  String get intervalMonth => 'Mes';

  @override
  String get intervalYear => 'Año';

  @override
  String get intervalAll => 'Todo';

  @override
  String get overallPerformance => 'Tu desempeño general';

  @override
  String get adherence => 'Adherencia';

  @override
  String get taken => 'Tomadas';

  @override
  String get skipped => 'Omitidas';

  @override
  String get activeStreak => 'Racha activa';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$count $_temp0';
  }

  @override
  String get insightNoDataTitle => 'Sin datos';

  @override
  String get insightNoDataText =>
      'No hay dosis programadas. Agrega medicamentos para ver tu progreso.';

  @override
  String get insightGoodTitle => '¡Buen ritmo!';

  @override
  String get insightGoodText =>
      'Pequeños hábitos, grandes resultados. ¡Sigue así!';

  @override
  String get insightAttentionTitle => 'Atención';

  @override
  String get insightAttentionText =>
      'Buen ritmo, pero has tenido algunas omisiones.';

  @override
  String get insightAlertTitle => '¡Alerta!';

  @override
  String get insightAlertText =>
      'Tu nivel de adherencia actual es bajo. Revisa tus alarmas.';

  @override
  String get weekSummary => 'Resumen de la semana';

  @override
  String get monthSummary => 'Resumen del mes';

  @override
  String get yearSummary => 'Resumen del año';

  @override
  String get cumulativeSummary => 'Resumen acumulado';

  @override
  String dosesInPeriod(int count) {
    return '$count dosis en periodo';
  }

  @override
  String get mostRecent => 'Más recientes';

  @override
  String get oldestFirst => 'Más antiguos';

  @override
  String seeMore(int count) {
    return 'Ver más ($count dosis más)';
  }

  @override
  String get seeLess => 'Ver menos';

  @override
  String get complianceWeekly => 'Cumplimiento de la semana';

  @override
  String get complianceMonthly => 'Cumplimiento del mes';

  @override
  String get complianceYearly => 'Cumplimiento del año';

  @override
  String get complianceHistorical => 'Cumplimiento histórico';

  @override
  String get complianceWeeklySubtitle => 'Porcentaje de tomas por día';

  @override
  String get complianceMonthlySubtitle =>
      'Porcentaje de tomas por bloques de 5 días';

  @override
  String get complianceYearlySubtitle => 'Porcentaje de tomas por mes';

  @override
  String get complianceHistoricalSubtitle =>
      'Porcentaje de tomas en los últimos 6 meses';

  @override
  String get complianceChartTitle => 'Gráfico de cumplimiento';

  @override
  String get progressByPatient => 'Progreso por paciente';

  @override
  String get chatBotGreeting =>
      '¡Hola! Soy Midi, tu asistente de salud en MedDue.';

  @override
  String get chatBotPlaceholder =>
      'Escribe un mensaje o haz una pregunta médica...';

  @override
  String get chatBotListening => 'Escuchando...';

  @override
  String get chatBotClearHistory => 'Borrar conversación';

  @override
  String get loginSlogan => 'Controla tus medicamentos\nMejora tu salud';

  @override
  String get loginSignIn => 'Iniciar sesión';

  @override
  String get loginRegister => 'Registrarme';

  @override
  String get loginEmailLabel => 'Correo Electrónico';

  @override
  String get loginEmailHint => 'Escribe tu correo electrónico';

  @override
  String get loginPasswordLabel => 'Contraseña';

  @override
  String get loginPasswordHint => 'Escribe tu contraseña';

  @override
  String get loginButton => 'Iniciar Sesión';

  @override
  String get loginOr => 'o';

  @override
  String get loginWithGoogle => 'Continuar con Google';

  @override
  String get loginNoAccount => '¿No tienes cuenta? Regístrate aquí';

  @override
  String get loginErrorEmptyEmail => 'Por favor ingresa tu correo';

  @override
  String get loginErrorEmptyPassword => 'Por favor ingresa tu contraseña';

  @override
  String get loginErrorGeneral => 'Error al iniciar sesión';

  @override
  String get loginErrorUserNotFound => 'Usuario no encontrado';

  @override
  String get loginErrorWrongPassword => 'Contraseña incorrecta';

  @override
  String get loginErrorInvalidEmail => 'Formato de correo inválido';

  @override
  String get loginErrorGoogle =>
      'Error al iniciar sesión con Google. Inténtalo de nuevo.';

  @override
  String get registerTitle => 'Crear cuenta';

  @override
  String get registerSubtitle => 'Comienza a gestionar tus medicamentos';

  @override
  String get registerPasswordHint => 'Crea tu contraseña';

  @override
  String get registerButton => 'Registrarme';

  @override
  String get registerAlreadyHaveAccount =>
      '¿Ya tienes cuenta? Inicia sesión aquí';

  @override
  String get registerErrorInvalidEmail => 'Por favor ingresa un correo válido';

  @override
  String get registerErrorShortPassword =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get registerErrorFailed => 'No se pudo crear la cuenta';

  @override
  String get registerErrorEmailInUse => 'El correo ya está en uso';

  @override
  String get registerErrorWeakPassword => 'La contraseña es demasiado débil';

  @override
  String get registerErrorGoogle =>
      'Error al registrarse con Google. Inténtalo de nuevo.';

  @override
  String get doseDetailDoseTime => 'Hora de esta toma';

  @override
  String get doseDetailTreatmentFinished => 'Tratamiento Finalizado';

  @override
  String get doseDetailNoMoreDoses => 'No hay más dosis programadas.';

  @override
  String get doseDetailNextDosePrompt => 'Esta es la próxima dosis';

  @override
  String get doseDetailNextAlarm => 'Próxima Alarma:';

  @override
  String get doseDetailTimeNow => 'Es momento de tomar la dosis';

  @override
  String doseDetailInSeconds(int seconds) {
    return 'En $seconds segundos';
  }

  @override
  String doseDetailInDaysHours(int days, int hours) {
    return 'En $days días y $hours horas';
  }

  @override
  String doseDetailInHoursMinutes(int hours, int minutes) {
    return 'En $hours horas y $minutes minutos';
  }

  @override
  String doseDetailInMinutes(int minutes) {
    return 'En $minutes minutos';
  }

  @override
  String get doseDetailUpdateError => 'Error al actualizar la dosis';

  @override
  String get treatmentSummaryMedicine => 'Medicamento';

  @override
  String treatmentSummaryPresentation(String presentation) {
    return 'Presentación: $presentation';
  }

  @override
  String get treatmentSummarySchedules => 'Horarios';

  @override
  String get treatmentSummaryDuration => 'Duración';

  @override
  String get treatmentSummaryNotDefined => '• No definido';

  @override
  String treatmentSummaryDaysInParentheses(int days) {
    return '($days días)';
  }

  @override
  String treatmentSummaryEveryHours(int hours) {
    return 'Cada $hours horas';
  }

  @override
  String get treatmentSummaryAutoGenerated =>
      '• Dosis generadas automáticamente';

  @override
  String treatmentSummaryTotalDoses(String total) {
    return '• Total $total dosis';
  }

  @override
  String treatmentSummaryUntil(String date) {
    return '• Hasta $date';
  }

  @override
  String get treatmentSummaryStockTitle => 'Inventario y Stock';

  @override
  String treatmentSummaryStockAvailable(int current, int total) {
    return 'Disponible: $current de $total';
  }

  @override
  String treatmentSummaryDosePerIntake(int dose) {
    return 'Dosis por toma: $dose';
  }

  @override
  String treatmentSummaryRemainingIntakes(int count) {
    return 'Tomas restantes: $count';
  }

  @override
  String get treatmentSummaryNotes => 'Notas';

  @override
  String get treatmentSummaryNoNotes => '• Ninguna';

  @override
  String get treatmentSummaryDownloadPdfTooltip => 'Descargar PDF';

  @override
  String get addPrescriptionTitle => 'Agregar Receta';

  @override
  String get editTreatmentTitle => 'Editar Tratamiento';

  @override
  String get addPrescriptionAiScanTooltip => 'Escanear receta con IA';

  @override
  String get addPrescriptionStep0Question => '¿Qué medicamento vas a agregar?';

  @override
  String get addPrescriptionStep0QuestionAnimal =>
      '¿Qué medicamento o tratamiento vas a agregar?';

  @override
  String get addPrescriptionStep0Label => 'Nombre del medicamento';

  @override
  String get addPrescriptionStep0LabelAnimal =>
      'Nombre del medicamento / tratamiento';

  @override
  String get addPrescriptionStep0Hint => 'Escribe el nombre del medicamento';

  @override
  String get addPrescriptionStep0HintAnimal =>
      'Escribe el nombre del fármaco o tratamiento';

  @override
  String addPrescriptionPetPrefix(String name) {
    return 'Mascota: $name';
  }

  @override
  String addPrescriptionPatientPrefix(String name) {
    return 'Paciente: $name';
  }

  @override
  String get addPrescriptionStep1Question =>
      '¿Cuál es la presentación del medicamento?';

  @override
  String get addPrescriptionStep1Hint => 'Selecciona una opción';

  @override
  String get addPrescriptionStep2Question => '¿Cuándo será la primera dosis?';

  @override
  String addPrescriptionStep2SelectedTime(String time) {
    return 'Hora seleccionada: $time';
  }

  @override
  String get addPrescriptionStep3Question => '¿Con qué frecuencia lo tomarás?';

  @override
  String get addPrescriptionStep3QuestionAnimal =>
      '¿Con qué frecuencia se administrará?';

  @override
  String addPrescriptionStep3SelectedHours(int hours) {
    return 'Cada $hours horas';
  }

  @override
  String get addPrescriptionStep4Question =>
      '¿Cuánto tiempo durará el tratamiento?';

  @override
  String get addPrescriptionStep5Question =>
      '¿Tienes medicamentos en inventario?';

  @override
  String get addPrescriptionStep6Question =>
      '¿Quieres añadir alguna nota o indicación médica?';

  @override
  String get addPrescriptionStep6NotesHint =>
      'Escribe aquí notas adicionales...';

  @override
  String get addPrescriptionStep7Summary => 'Resumen del tratamiento';

  @override
  String get addPrescriptionSavedSuccess => 'Tratamiento guardado exitosamente';

  @override
  String get addPrescriptionUpdatedSuccess =>
      'Tratamiento actualizado exitosamente';

  @override
  String get addPrescriptionSaveError => 'Error al guardar el tratamiento';

  @override
  String get chatBotWelcome =>
      '¡Hola! Soy Midi, tu asistente virtual de MedDue. Estoy aquí para ayudarte a organizar tus medicamentos, recordarte tus dosis o responder cualquier duda que tengas sobre la aplicación. ¿En qué te puedo ayudar hoy?';

  @override
  String get chatBotAskAbout => 'Puedes preguntarme sobre:';

  @override
  String get chatBotQuickMeds => 'Mis medicamentos';

  @override
  String get chatBotQuickMedsSubtitle => 'Info, dosis y horarios';

  @override
  String get chatBotQuickReminders => 'Recordatorios';

  @override
  String get chatBotQuickRemindersSubtitle => 'Alarmas y notificaciones';

  @override
  String get chatBotQuickProgress => 'Mi progreso';

  @override
  String get chatBotQuickProgressSubtitle => 'Adherencia y estadísticas';

  @override
  String get chatBotQuickFaq => 'Dudas frecuentes';

  @override
  String get chatBotQuickFaqSubtitle => 'Resuelve tus preguntas';

  @override
  String get chatBotMedicalDisclaimer =>
      'Midi no reemplaza la opinión médica profesional. Ante cualquier duda de salud, consulta a tu médico.';

  @override
  String get chatBotInputHint => 'Pregunta lo que necesitas...';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileBirthDate => 'Fecha de nacimiento';

  @override
  String get profileBloodType => 'Tipo de sangre';

  @override
  String get profileAllergies => 'Alergias';

  @override
  String get profileNotSpecified => 'No especificado';

  @override
  String get profilePersonalData => 'Datos Personales';

  @override
  String get profileName => 'Nombre';

  @override
  String get profileNameHint => 'Tu nombre completo';

  @override
  String get profilePhone => 'Número de Teléfono';

  @override
  String get profilePhoneHint => 'Tu número de teléfono';

  @override
  String get profileEmail => 'Correo';

  @override
  String get profileEmailHint => 'Tu correo electrónico';

  @override
  String get profileDob => 'Fecha de Nacimiento';

  @override
  String get profileMedicalData => 'Datos Médicos';

  @override
  String get profileBloodTypeHint => 'Ej: O+';

  @override
  String get profileAllergiesHint => 'Ej: Penicilina';

  @override
  String get profileImportantMeds => 'Medicamentos Importantes';

  @override
  String get profileImportantMedsHint => 'Los que tomas regularmente';

  @override
  String get profileMedicalHistory => 'Historial Médico';

  @override
  String get profileMedicalHistoryHint => 'Condiciones médicas relevantes';

  @override
  String get profileNearbyPharmacies => 'Farmacias Cercanas';

  @override
  String get profileNearbyPharmaciesSubtitle => 'Buscar farmacias en el mapa';

  @override
  String get profileInfoBannerTitle => 'Información Importante';

  @override
  String get profileInfoBannerText =>
      'Mantener tus datos personales y médicos actualizados permite una mejor asistencia en caso de emergencias médicas.';

  @override
  String get profileSaveSuccess => 'Perfil actualizado exitosamente';

  @override
  String get profileSaveButton => 'Guardar Cambios';

  @override
  String get reportsLoginRequired => 'Inicia sesión para ver tus reportes.';

  @override
  String get reportsLoadError => 'Error al cargar los datos para el reporte.';

  @override
  String get reportsNoTreatments =>
      'No hay tratamientos para generar un reporte.';

  @override
  String get reportsQuickSummary => 'Resumen Rápido';

  @override
  String get reportsScheduledDoses => 'Programadas';

  @override
  String get reportsTakenDoses => 'Tomadas';

  @override
  String get reportsSkippedDoses => 'Omitidas';

  @override
  String get reportsNotifiedDoses => 'Notificadas';

  @override
  String get reportsSnoozedDoses => 'Aplazadas';

  @override
  String get tutorialTapToContinue => 'Toca para continuar';

  @override
  String get tutorialSkip => 'Saltar';

  @override
  String get tutorialStep1Title => 'Menú Principal';

  @override
  String get tutorialStep1Desc =>
      'Accede al menú lateral para ver tu Perfil, Reportes de Adherencia en PDF, gestionar Pacientes (Modo Cuidador) y ajustar Notificaciones.';

  @override
  String get tutorialStep2Title => 'Midi, tu Asistente Virtual';

  @override
  String get tutorialStep2Desc =>
      'Conoce a Midi, tu asistente inteligente. Chatea con él para resolver dudas sobre medicamentos, dosis, efectos secundarios e interacciones.';

  @override
  String get tutorialStep3Title => 'Resumen Diario';

  @override
  String get tutorialStep3Desc =>
      'Monitorea tu nivel de adherencia hoy y visualiza de un vistazo las dosis pendientes y tomadas del día.';

  @override
  String get tutorialStep4Title => 'Selector de Fechas';

  @override
  String get tutorialStep4Desc =>
      'Navega en el tiempo: toca la fecha para planificar o registrar medicamentos de días anteriores o futuros.';

  @override
  String get tutorialStep5Title => 'Agregar Receta o Tratamiento';

  @override
  String get tutorialStep5Desc =>
      'Toca el botón + para registrar nuevos medicamentos, definir frecuencias de tomas y configurar recordatorios automáticos.';

  @override
  String get tutorialStep6Title => 'Pestaña Calendario';

  @override
  String get tutorialStep6Desc =>
      'Accede al Calendario interactivo para ver tu historial de tomas organizado día por día.';

  @override
  String get tutorialStep7Title => 'Historial y Detalle del Día';

  @override
  String get tutorialStep7Desc =>
      'Revisa cada día según tus dosis:\n🟢 Tomadas  🔴 Omitidas  🟡 Pendientes\n\nToca cualquier día para ver la lista de dosis programadas.';

  @override
  String get tutorialStep8Title => 'Pestaña Mi Progreso';

  @override
  String get tutorialStep8Desc =>
      'Accede a la pestaña Progreso para analizar tus estadísticas de salud, cumplimiento acumulado y rachas.';

  @override
  String get tutorialStep9Title => 'Estadísticas y Modo Cuidador';

  @override
  String get tutorialStep9Desc =>
      'Mide tu porcentaje general de adherencia, dosis tomadas vs omitidas y el cumplimiento por paciente si usas el Modo Cuidador.';

  @override
  String get tutorialStep10Title => 'Filtros y Resumen Desplegable';

  @override
  String get tutorialStep10Desc =>
      'Filtra tu progreso por Semana, Mes o Año. Usa \"Ver más\" para desplegar la lista y cambia el orden entre \"Más recientes\" y \"Más antiguos\".';

  @override
  String get tutorialStep11Title => 'Navegación Principal';

  @override
  String get tutorialStep11Desc =>
      '¡Todo listo! Usa la barra inferior para moverte cómodamente entre Receta, Calendario y Mi Progreso.';

  @override
  String get treatmentSummaryFrequency => 'Frecuencia';

  @override
  String get durationDays => 'Días';

  @override
  String get durationMonths => 'Meses';

  @override
  String get durationYears => 'Años';

  @override
  String get durationIndefinite => 'Indefinido';

  @override
  String get durationTreatmentDuration => 'Duración del tratamiento';

  @override
  String get durationIndefiniteTitle => 'Tratamiento Indefinido - Optimizado';

  @override
  String get durationIndefiniteBullet1 =>
      '• Las dosis se generan automáticamente según sea necesario';

  @override
  String get durationIndefiniteBullet2 =>
      '• Mejor rendimiento en el calendario y la aplicación';

  @override
  String get durationIndefiniteBullet3 =>
      '• Puedes pausar o detener el tratamiento en cualquier momento';

  @override
  String get addPrescriptionStep3Label => 'Intervalo entre dosis';

  @override
  String get addPrescriptionStep3Hint => 'Ej: 8 (cada 8 horas)';

  @override
  String get addPrescriptionCurrentStock => 'Cantidad actual';

  @override
  String get addPrescriptionBoxStock => 'Cantidad total por caja';

  @override
  String get addPrescriptionDosePerTake => 'Dosis por toma';

  @override
  String get addPrescriptionStep6Examples =>
      '(Ej: \"Tomar con comida\", \"No conducir\")';

  @override
  String get addPrescriptionStep6NotesLabel => 'Notas (Opcional)';

  @override
  String get addPrescriptionStep7Review =>
      'Revisa los datos antes de confirmar';

  @override
  String get addPrescriptionStep7AlarmNotice =>
      'Al confirmar, se programarán las alarmas automáticamente para recordarte cada dosis';

  @override
  String addPrescriptionTreatmentUpdated(String medicine) {
    return 'Tratamiento actualizado para $medicine';
  }

  @override
  String addPrescriptionRemindersConfigured(String medicine) {
    return 'Recordatorios configurados para $medicine';
  }

  @override
  String get addPrescriptionCurrentStockHint => 'Ej: 30';

  @override
  String get addPrescriptionBoxStockHint => 'Ej: 60';

  @override
  String get addPrescriptionDoseHint => 'Ej: 1';

  @override
  String get addPrescriptionDiscardTitle => '¿Descartar receta?';

  @override
  String get addPrescriptionDiscardContent =>
      'Tienes datos ingresados en el formulario. Si sales ahora, se perderán los cambios.';

  @override
  String get addPrescriptionContinueEditing => 'Continuar editando';

  @override
  String get addPrescriptionExitAndDiscard => 'Salir y descartar';

  @override
  String get addPrescriptionScanCamera => 'Cámara';

  @override
  String get addPrescriptionScanGallery => 'Galería';

  @override
  String get addPrescriptionScanAnalyzing => 'Analizando receta con IA...';

  @override
  String get addPrescriptionScanSuccess =>
      'Receta analizada con éxito. Formulario completado.';

  @override
  String get addPrescriptionScanNoData =>
      'No se pudo extraer información de la receta.';

  @override
  String addPrescriptionScanError(String error) {
    return 'Error al analizar la receta: $error';
  }

  @override
  String get addPrescriptionInteractionWarning =>
      'Se ha detectado una posible interacción medicamentosa.';

  @override
  String get drugInteractionTitle => 'Interacción Detectada ⚠️';

  @override
  String get drugInteractionDisclaimer =>
      'Te recomendamos consultar con tu médico o farmacéutico antes de iniciar ambos tratamientos de manera simultánea.';

  @override
  String get drugInteractionReview => 'Revisar / Modificar';

  @override
  String get drugInteractionContinueAnyway => 'Continuar de todos modos';

  @override
  String get chatBotRecordingNotice => 'Grabando... Toca el mic para enviar';

  @override
  String get chatBotCancelRecording => 'Cancelar grabación';

  @override
  String get chatBotTakeRecipePhoto => 'Tomar Foto de la Receta';

  @override
  String get helpSupport => 'Ayuda y Soporte';

  @override
  String get helpGuideTitle => 'Guía de Optimización de Recordatorios';

  @override
  String get helpGuideSubtitle =>
      'Evita que el ahorro de batería o el sistema silencien tus alarmas. Diagnóstico en vivo y accesos directos a configuraciones.';

  @override
  String get helpHowToUseTitle => '¿Cómo usar la aplicación?';

  @override
  String get helpHowToUseSubtitle =>
      'Aprende a registrar tratamientos, horarios e inventario.';

  @override
  String get helpTermsTitle => 'Términos de uso';

  @override
  String get helpTermsSubtitle =>
      'Condiciones de servicio y responsabilidades.';

  @override
  String get helpPrivacyTitle => 'Política de Privacidad';

  @override
  String get helpPrivacySubtitle =>
      'Cómo tratamos y protegemos tus datos médicos.';

  @override
  String get helpAppVersionTitle => 'Versión de la aplicación';

  @override
  String get helpAppVersionSubtitle =>
      'Información de la versión y compilación actual.';

  @override
  String get helpDevelopersTitle => 'Desarrolladores';

  @override
  String get helpDevelopersSubtitle =>
      'Equipo creador y créditos del proyecto.';

  @override
  String get helpUnderstood => 'Entendido';

  @override
  String get helpLoadingVersion => 'Cargando versión...';

  @override
  String helpVersionText(String version, String buildNumber) {
    return 'MedDue versión $version (Build $buildNumber).';
  }

  @override
  String get helpProgramming => 'Programación:';

  @override
  String get helpDesign => 'Diseño:';

  @override
  String get helpTesting => 'Testing:';

  @override
  String get helpSpecialThanks =>
      'Agradecimientos Especiales a la Universidad de Cundinamarca seccional Ubaté por incentivar el desarrollo de proyectos innovadores y el acompañamiento por parte de los docentes y directivos.\n\nUniversidad de Cundinamarca\nIngeniería en Sistemas y Computación\n©Todos los Derechos Reservados\n2022-2026';

  @override
  String get reportsEvolutionTitle => 'Evolución de adherencia';

  @override
  String get reportsSeeMore => 'Ver más';

  @override
  String get reportsBreakdownTitle => 'Desglose por tratamiento';

  @override
  String get reportsNoTreatmentsInPeriod =>
      'No hay tratamientos registrados en este período.';

  @override
  String get reportsSeeLess => 'Ver menos';

  @override
  String get reportsSeeAll => 'Ver todo';

  @override
  String get reportsRecentHistoryTitle => 'Historial reciente';

  @override
  String get reportsNoRecentRecords => 'No hay registros recientes.';

  @override
  String get reportsOmissionsPatternTitle => 'Patrón de omisiones';

  @override
  String get reportsSeeAnalysis => 'Ver análisis';

  @override
  String get cancel => 'Cancelar';

  @override
  String get chatBotSelectFromGallery => 'Seleccionar de la galería';

  @override
  String get cardAiHealthTips => 'Consejos de Salud con IA';

  @override
  String get cardAiTipsDescription =>
      'Consejos clínicos inteligentes adaptados a cada medicamento y modo.';

  @override
  String get cardViewPro => 'Ver PRO';

  @override
  String get doseOptionsTitle => 'Opciones de la Dosis';

  @override
  String get markAsTaken => 'Marcar como tomada';

  @override
  String get markAsTakenDesc => 'Descuenta del inventario automáticamente';

  @override
  String get doseMarkedTaken => 'Dosis marcada como tomada.';

  @override
  String lowStockWarning(int count) {
    return 'Stock bajo: te quedan $count dosis';
  }

  @override
  String get markAsSkipped => 'Marcar como omitida';

  @override
  String get markAsSkippedDesc =>
      'No descontará inventario pero registrará la omisión';

  @override
  String get doseMarkedSkipped => 'Dosis marcada como omitida.';

  @override
  String get deferDose => 'Aplazar dosis';

  @override
  String get deferDoseDesc => 'Pospone la toma 10, 15, 30 o 60 minutos';

  @override
  String get deferSelectTime =>
      'Selecciona cuánto tiempo deseas posponer la toma:';

  @override
  String deferPlusMinutes(int minutes) {
    return '+$minutes min';
  }

  @override
  String get deferPlusOneHour => '+1 hora';

  @override
  String doseDeferredMinutes(int minutes) {
    return 'Dosis aplazada por $minutes minutos.';
  }

  @override
  String get editTreatment => 'Editar tratamiento';

  @override
  String get editTreatmentDesc =>
      'Modificar solo esta dosis o el tratamiento completo';

  @override
  String get deleteTreatment => 'Eliminar tratamiento';

  @override
  String get deleteTreatmentDesc =>
      'Remueve este tratamiento y todas sus alarmas';

  @override
  String get confirmDeleteTitle => 'Confirmar eliminación';

  @override
  String get confirmDeleteMessage =>
      '¿Estás seguro de que deseas eliminar este tratamiento?';

  @override
  String get treatmentDeleted => 'Tratamiento eliminado.';

  @override
  String get whatToEdit => '¿Qué deseas editar?';

  @override
  String get editSingleDose => 'Editar solo esta dosis';

  @override
  String editSingleDoseDesc(String time) {
    return 'Cambiar la hora programada para esta toma ($time)';
  }

  @override
  String get editFullTreatment => 'Editar tratamiento completo';

  @override
  String get editFullTreatmentDesc =>
      'Modificar medicamento, horarios, duración e inventario';

  @override
  String get doseTimeChanged => 'Hora de la dosis modificada.';

  @override
  String get loginToViewPrescriptions => 'Inicia sesión para ver tus recetas.';

  @override
  String get errorLoadingPrescriptions =>
      'Ocurrió un error al cargar las recetas.';

  @override
  String get noPrescriptionsYet =>
      'Aún no has agregado ninguna receta. ¡Añade una para empezar!';

  @override
  String get generalViewPets => 'Vista General (Mascotas)';

  @override
  String get generalViewAll => 'Vista General (Todos)';

  @override
  String get selectPet => 'Seleccionar Mascota';

  @override
  String get myProfile => 'Mi Perfil';

  @override
  String get bannerGeneralAllPets => 'Vista General: Todas las mascotas';

  @override
  String get bannerGeneralAllPatients => 'Vista General: Todos los pacientes';

  @override
  String bannerViewingPetTreatments(String name) {
    return 'Viendo tratamientos de: $name';
  }

  @override
  String bannerViewingPatientSchedule(String name) {
    return 'Viendo agenda médica de: $name';
  }

  @override
  String get chatBotPromptMeds => 'Háblame sobre mis medicamentos activos';

  @override
  String get chatBotPromptReminders =>
      '¿Cuáles son mis próximos recordatorios para hoy?';

  @override
  String get chatBotPromptProgress =>
      'Muéstrame mi reporte de progreso y estadísticas de adherencia';

  @override
  String get chatBotPromptFaq =>
      '¿Cuáles son las preguntas frecuentes sobre el uso de la aplicación?';

  @override
  String get chatBotNoAudioDetected => 'No se detectó audio. Intenta de nuevo.';

  @override
  String get chatBotEditMessageTitle => 'Editar mensaje';

  @override
  String get chatBotSaveAndResend => 'Guardar y reenviar';

  @override
  String get appearanceCalendarSaved => 'Diseño de calendario guardado.';

  @override
  String get appearanceInterfaceSaved => 'Diseño de interfaz guardado.';

  @override
  String get appearanceScreenModeTitle => 'Modo de pantalla';

  @override
  String get appearanceSectionThemeNav => 'Tema y Navegación';

  @override
  String get appearanceScreenModeSubtitle =>
      'Elige cómo se mostrará la aplicación.';

  @override
  String get appearanceThemeLight => 'Claro';

  @override
  String get appearanceThemeLightDesc => 'Modo diurno';

  @override
  String get appearanceThemeDark => 'Oscuro';

  @override
  String get appearanceThemeDarkDesc => 'Modo nocturno';

  @override
  String get appearanceThemeSystem => 'Sistema';

  @override
  String get appearanceThemeSystemDesc => 'Automático (sistema)';

  @override
  String get appearanceNavStyleTitle => 'Estilo de navegación';

  @override
  String get appearanceNavStyleSubtitle =>
      'Selecciona el estilo de tu barra de navegación.';

  @override
  String get appearanceNavClassic => 'Clásica';

  @override
  String get appearanceNavClassicDesc => 'Barra de navegación tradicional';

  @override
  String get appearanceNavModern => 'Moderna';

  @override
  String get appearanceNavModernDesc => 'Flotante premium';

  @override
  String get appearanceCalendarViewTitle => 'Vista de calendario';

  @override
  String get appearanceCalendarViewSubtitle =>
      'Elige cuántos días visualizar simultáneamente en el Calendario.';

  @override
  String get appearanceCalendarWeekly => 'Semanal';

  @override
  String get appearanceCalendarWeeklyDesc => '1 fila';

  @override
  String get appearanceCalendarBiweekly => 'Quincenal';

  @override
  String get appearanceCalendarBiweeklyDesc => '2 filas';

  @override
  String get appearanceCalendarMonthly => 'Mensual';

  @override
  String get appearanceCalendarMonthlyDesc => 'Completo';

  @override
  String get optionsPersonalizationWizard => 'Asistente de Personalización';

  @override
  String get optionsPersonalizationWizardSubtitle =>
      'Vuelve a ejecutar el recorrido guiado para ajustar tu perfil, propósito y estilo.';

  @override
  String get optionsSettingsUpdatedSuccess =>
      'Configuración actualizada con éxito.';

  @override
  String get onboardingTakePhoto => 'Tomar foto con la cámara';

  @override
  String get onboardingChooseGallery => 'Elegir de la galería';

  @override
  String get onboardingWelcomeTitle => '¡Bienvenido a MedDue!';

  @override
  String get onboardingWelcomeSubtitle =>
      'Tu asistente inteligente para no olvidar ninguna dosis y cuidar de quienes amas.';

  @override
  String get onboardingPunctualityTitle => 'Puntualidad Segura';

  @override
  String get onboardingPunctualityDesc =>
      'Alarmas puntuales que suenan incluso sin internet o señal.';

  @override
  String get onboardingPrivacyTitle => 'Privacidad Médica Blindada';

  @override
  String get onboardingPrivacyDesc =>
      'Tus tratamientos y recetas están protegidos y aislados.';

  @override
  String get onboardingCaregiverTitle => 'Modo Cuidador y Pacientes';

  @override
  String get onboardingCaregiverDesc =>
      'Organiza las dosis de tus padres, hijos o pacientes en una sola aplicación.';

  @override
  String get onboardingAcceptTerms =>
      'He leído y acepto los Términos de Servicio y la Política de Privacidad de Datos Médicos.';

  @override
  String get onboardingIdentityTitle => '¿Cómo te gustaría que te llamemos?';

  @override
  String get onboardingIdentitySubtitle =>
      'Personalizaremos tus recordatorios, reportes y la voz de tu asistente.';

  @override
  String get onboardingChangePhoto => 'Cambiar foto';

  @override
  String get onboardingUploadPhoto => 'Subir foto';

  @override
  String get onboardingNameLabel => 'Nombre o apodo';

  @override
  String get onboardingNameHint => 'Ej. Juan Pérez';

  @override
  String get onboardingGoogleNameNote =>
      'Si iniciaste sesión con Google, tu nombre se cargó automáticamente.';

  @override
  String get onboardingPurposeTitle => '¿Para qué usarás MedDue?';

  @override
  String get onboardingPurposeSubtitle =>
      'Adaptaremos la pantalla de inicio y las opciones a tus necesidades.';

  @override
  String get onboardingPurposePersonalTitle => 'Para mí (Uso Personal)';

  @override
  String get onboardingPurposePersonalDesc =>
      'Registrar mis propios medicamentos, recetas y seguir mi adherencia diaria.';

  @override
  String get onboardingPurposeCaregiverTitle => 'Soy Cuidador / Familiar';

  @override
  String get onboardingPurposeCaregiverDesc =>
      'Gestionar las dosis de mis padres, hijos, pacientes u otros familiares a mi cargo.';

  @override
  String get onboardingPurposeAnimalTitle =>
      'Mascotas y Animales (Veterinaria)';

  @override
  String get onboardingPurposeAnimalDesc =>
      'Gestionar tratamientos, dosis y recordatorios para mascotas o clínica veterinaria.';

  @override
  String get onboardingStyleTitle => '¿Qué estilo visual prefieres?';

  @override
  String get onboardingStyleSubtitle =>
      'Puedes cambiar esto en cualquier momento desde Opciones.';

  @override
  String get onboardingStyleModernTitle => 'Moderna (Recomendada)';

  @override
  String get onboardingStyleModernDesc =>
      'Diseño visual con tarjetas flotantes, degradados suaves y barra tipo cápsula.';

  @override
  String get onboardingStyleClassicTitle => 'Clásica';

  @override
  String get onboardingStyleClassicDesc =>
      'Diseño limpio, directo y tradicional enfocado en la máxima simplicidad.';

  @override
  String get onboardingStyleAccessibleTitle => 'Accesible / Simplificada';

  @override
  String get onboardingStyleAccessibleDesc =>
      'Botones grandes, tipografía de alta visibilidad y alto contraste (ideal para adultos mayores).';

  @override
  String get onboardingReminderTitle => '¿Cómo prefieres recibir avisos?';

  @override
  String get onboardingReminderSubtitle =>
      'Elige la intensidad del aviso para tus dosis de medicamento.';

  @override
  String get onboardingReminderAlarmTitle => 'Modo Alarma (Recomendado)';

  @override
  String get onboardingReminderAlarmDesc =>
      'Suena continuamente en bucle como un despertador y enciende la pantalla hasta interactuar.';

  @override
  String get onboardingReminderActiveTitle => 'Modo Activo';

  @override
  String get onboardingReminderActiveDesc =>
      'Notificación interactiva con botones rápidos para Tomar, Omitir o Aplazar.';

  @override
  String get onboardingReminderInfoTitle => 'Modo Informativo';

  @override
  String get onboardingReminderInfoDesc =>
      'Aviso discreto que registra automáticamente la toma.';

  @override
  String onboardingSummaryTitle(String name) {
    return 'Todo listo';
  }

  @override
  String get onboardingSummarySubtitle =>
      'Revisa tu configuración antes de empezar.';

  @override
  String get onboardingSummaryValPersonal => 'Uso Personal';

  @override
  String get onboardingSummaryValCaregiver => 'Modo Cuidador';

  @override
  String get onboardingSummaryValAnimals => 'Modo Animales';

  @override
  String get onboardingSummaryValModern => 'Moderna';

  @override
  String get onboardingSummaryValClassic => 'Clásica';

  @override
  String get onboardingSummaryValAccessible => 'Accesible / Simplificada';

  @override
  String get onboardingSummaryValAlarm => 'Alarma Despertador';

  @override
  String get onboardingSummaryValActive => 'Modo Activo';

  @override
  String get onboardingSummaryValInfo => 'Informativo';

  @override
  String get onboardingDefaultFriend => 'Amigo';

  @override
  String get onboardingBtnContinue => 'Continuar';

  @override
  String get onboardingBtnStart => 'Empezar a usar MedDue';

  @override
  String onboardingSaveError(String error) {
    return 'Error al guardar la configuración: $error';
  }

  @override
  String get drawerProActive => 'MedDue Pro Activo';

  @override
  String get drawerGetPro => 'Obtener MedDue Pro';

  @override
  String get drawerAnnualPlanActive => 'Plan Anual Activo';

  @override
  String get drawerMonthlyPlanActive => 'Plan Mensual Activo';

  @override
  String get drawerProSubtitle => 'Tratamientos y reportes ilimitados';

  @override
  String get subCloseTooltip => 'Cerrar';

  @override
  String get subBadgePro => 'MEDDUE PRO';

  @override
  String get subTitleMemberPro => '¡Ya eres Miembro Pro!';

  @override
  String get subTitleNoLimits =>
      'Cuida tu salud y la de tu familia sin límites';

  @override
  String get subSubtitleActiveAnnual =>
      'Tu suscripción está activa (Plan Anual).\nDisfrutas de todos los beneficios Pro.';

  @override
  String get subSubtitleActiveMonthly =>
      'Tu suscripción está activa (Plan Mensual).\nDisfrutas de todos los beneficios Pro.';

  @override
  String subSubtitleSourceFeature(String feature) {
    return 'Para usar $feature, pásate a MedDue Pro por un precio muy accesible.';
  }

  @override
  String get subSubtitleDefault =>
      'Desbloquea herramientas avanzadas pensadas para tu tranquilidad y la de tu familia.';

  @override
  String get subCardMedicationsTitle1 => 'Medicamentos y';

  @override
  String get subCardMedicationsTitle2 => 'Tratamientos ilimitados';

  @override
  String get subCardMedicationsSubtitle =>
      'Supera el límite de 3 tratamientos del plan gratuito.';

  @override
  String get subCardMedicationsDialogTitle =>
      'Medicamentos y Tratamientos Ilimitados';

  @override
  String get subCardMedicationsDialogDesc =>
      'En el plan gratuito puedes gestionar hasta 3 tratamientos simultáneos. Con MedDue Pro puedes añadir todos los tratamientos, recetas y recordatorios que necesites sin límite, además de escanear recetas con Visión IA.';

  @override
  String get subCardCaregiverTitle1 => 'Modo Cuidador &';

  @override
  String get subCardCaregiverTitle2 => 'Mascotas ilimitado';

  @override
  String get subCardCaregiverSubtitle =>
      'Registra pacientes, familiares o animales sin restricción.';

  @override
  String get subCardCaregiverDialogTitle =>
      'Modo Cuidador y Mascotas Ilimitado';

  @override
  String get subCardCaregiverDialogDesc =>
      'Crea y gestiona múltiples perfiles independientes para familiares, pacientes o mascotas veterinarias, con dosis y calendarios totalmente separados.';

  @override
  String get subCardPdfReportsTitle => 'Reportes Médicos en PDF';

  @override
  String get subCardPdfReportsSubtitle =>
      'Exporta tu adherencia y dosis para llevar a tu médico.';

  @override
  String get subCardPdfReportsDialogTitle => 'Reportes Médicos en PDF';

  @override
  String get subCardPdfReportsDialogDesc =>
      'Genera documentos clínicos completos con tu porcentaje de adherencia, dosis tomadas y observaciones en PDF para compartir directamente con tu especialista.';

  @override
  String get subCardVoiceAiTitle1 => 'Asistente Midi con Voz';

  @override
  String get subCardVoiceAiTitle2 => '(IA Pro)';

  @override
  String get subCardVoiceAiSubtitle =>
      'Habla por mensajes de voz y escucha las respuestas de Midi.';

  @override
  String get subCardVoiceAiDialogTitle => 'Asistente Midi con Voz (IA Pro)';

  @override
  String get subCardVoiceAiDialogDesc =>
      'Resuelve dudas sobre tus medicamentos enviando mensajes de voz y escucha las respuestas de Midi, tu asistente con Inteligencia Artificial.';

  @override
  String get subCardHomeWidgetsTitle => 'Widgets en Pantalla de Inicio';

  @override
  String get subCardHomeWidgetsSubtitle =>
      'Marca tus dosis directamente desde la pantalla de inicio.';

  @override
  String get subCardHomeWidgetsDialogTitle => 'Widgets en Pantalla de Inicio';

  @override
  String get subCardHomeWidgetsDialogDesc =>
      'Consulta tus próximas dosis del día y registra medicamentos tomados directamente desde los widgets interactivos de tu pantalla de inicio.';

  @override
  String get subActiveBannerTitle => 'Suscripción Activa';

  @override
  String subActiveBannerValidUntil(String date) {
    return 'Válida hasta: $date';
  }

  @override
  String get subActiveBannerPermanent => 'Suscripción Activa y Permanente';

  @override
  String get subPlanAnnualTitle => 'Plan Anual';

  @override
  String get subPlanAnnualBadge => 'AHORRA 44%';

  @override
  String get subPlanAnnualPrice => '\$ 39.90';

  @override
  String get subPlanAnnualPeriod => '/ año';

  @override
  String get subPlanAnnualSubtext => 'Equivale a \$ 3.32/mes';

  @override
  String get subPlanMonthlyTitle => 'Plan Mensual';

  @override
  String get subPlanMonthlyPrice => '\$ 5.90';

  @override
  String get subPlanMonthlyPeriod => '/ mes';

  @override
  String get subPlanMonthlySubtext => 'Cancela cuando quieras';

  @override
  String get subBtnAnnualCta => 'Suscribirse por \$ 39.90 / año';

  @override
  String get subBtnMonthlyCta => 'Suscribirse por \$ 5.90 / mes';

  @override
  String get subPriceDisclaimer =>
      'Cancela en cualquier momento sin penalización.';

  @override
  String get subDialogGotIt => 'Entendido';

  @override
  String get subSnackLoginRequired =>
      'Por favor, inicia sesión para suscribirte.';

  @override
  String get subSnackWelcomePro =>
      '🎉 ¡Bienvenido a MedDue Pro! Todas las funciones están desbloqueadas.';

  @override
  String subSnackError(String error) {
    return 'Error al procesar la suscripción: $error';
  }

  @override
  String get subModalCancelTitle => 'Volver al Plan Gratuito';

  @override
  String get subModalCancelContent =>
      '¿Estás seguro de que deseas volver al plan gratuito? Se desactivarán las funciones ilimitadas, escaneo IA, reportes PDF, voz IA y modos avanzados.';

  @override
  String get subModalKeepPro => 'Mantener Pro';

  @override
  String get subModalConfirmCancel => 'Confirmar';

  @override
  String get subSnackCanceledSuccess => 'Has vuelto al Plan Gratuito.';

  @override
  String subSnackCancelError(String error) {
    return 'Error al cancelar: $error';
  }

  @override
  String get onboardingSummaryUser => 'Usuario';

  @override
  String get onboardingSummaryPurpose => 'Objetivo';

  @override
  String get onboardingSummaryStyle => 'Estilo Visual';

  @override
  String get onboardingSummaryReminders => 'Recordatorios';

  @override
  String get optionsSectionGeneral => 'General y Personalización';

  @override
  String get optionsSectionAlerts => 'Alertas y Privacidad';

  @override
  String get optionsSectionModes => 'Modos Especializados';

  @override
  String get optionsSectionGuided => 'Configuración Guiada';

  @override
  String get optionsMidiTitle => 'Asistente IA (Midi)';

  @override
  String get optionsMidiSubtitle =>
      'Voz neuronal, lectura automática, velocidad y estilo de respuesta.';

  @override
  String get optionsCaregiverClinicalTitle => 'Modo Clínico / Hospitalario';

  @override
  String get optionsCaregiverClinicalSubtitle =>
      'Alertas, pisos, camas y pacientes del equipo.';

  @override
  String get optionsCaregiverFamilyTitle => 'Modo Cuidador Familiar';

  @override
  String get optionsCaregiverFamilySubtitle =>
      'Alertas y seguimiento de familiares o cuidadores.';

  @override
  String get optionsAnimalClinicTitle => 'Modo Veterinaria';

  @override
  String get optionsAnimalClinicSubtitle =>
      'Boxes, microchip y alertas del equipo veterinario.';

  @override
  String get optionsAnimalHomeTitle => 'Mascotas en casa';

  @override
  String get optionsAnimalHomeSubtitle =>
      'Tratamientos y alertas para tus mascotas.';

  @override
  String get optionsPlanWorkspaceTitle => 'Plan y Espacio de Trabajo';

  @override
  String optionsPlanWorkspaceSubtitle(String planName) {
    return '$planName · Cambiar plan o gestionar equipo';
  }

  @override
  String get languageSectionInterface => 'Idioma de la interfaz';

  @override
  String get accessibilityTitle => 'Accesibilidad';

  @override
  String get accessibilitySeniorEnable =>
      'Activar todas las ayudas (Modo Adulto Mayor)';

  @override
  String get accessibilitySeniorRestore => 'Restaurar vista estándar';

  @override
  String get accessibilitySeniorEnabledSnack =>
      'Modo Adulto Mayor completo activado.';

  @override
  String get accessibilitySeniorRestoredSnack =>
      'Ajustes de accesibilidad restaurados al modo estándar.';

  @override
  String get accessibilitySectionReadability => 'Legibilidad y Contraste';

  @override
  String get accessibilityLargeTextTitle => 'Texto Grande';

  @override
  String get accessibilityLargeTextDesc =>
      'Aumenta el tamaño global de las letras para facilitar la lectura sin forzar la vista.';

  @override
  String get accessibilityHighContrastTitle => 'Alto Contraste';

  @override
  String get accessibilityHighContrastDesc =>
      'Refuerza el contraste de colores, textos y bordes para máxima claridad visual.';

  @override
  String get accessibilityCardBorderTitle => 'Borde en tarjetas';

  @override
  String get accessibilityCardBorderDesc =>
      'Dibuja un contorno definido alrededor de todas las tarjetas y bloques de información.';

  @override
  String get accessibilitySectionInteraction => 'Interacción y Simplicidad';

  @override
  String get accessibilityLargeButtonsTitle => 'Botones Grandes';

  @override
  String get accessibilityLargeButtonsDesc =>
      'Expande la altura de los botones principales (mín. 56 px) para tocarlos con mayor precisión.';

  @override
  String get accessibilitySimplifiedTitle => 'Interfaz Simplificada';

  @override
  String get accessibilitySimplifiedDesc =>
      'Oculta detalles secundarios y deja únicamente lo esencial: tus medicamentos y tus tomas.';

  @override
  String get appearanceTitle => 'Diseño y Apariencia';

  @override
  String get appearanceSectionLayout => 'Distribución y Efectos';

  @override
  String get appearanceScrollFadeTitle => 'Difuminado suave al hacer scroll';

  @override
  String get appearanceScrollFadeDescModern =>
      'Atenúa suavemente los extremos superior e inferior de las listas para evitar cortes abruptos.';

  @override
  String get appearanceScrollFadeDescClassic =>
      'Atenúa los extremos al desplazarse (este efecto es visible cuando usas el estilo de navegación Moderna).';

  @override
  String get appearanceScrollFadeEnabledSnack =>
      'Difuminado de scroll activado.';

  @override
  String get appearanceScrollFadeDisabledSnack =>
      'Difuminado de scroll desactivado.';

  @override
  String get appearanceThemeSaved => 'Tema guardado.';

  @override
  String get privacyTitle => 'Datos y Privacidad';

  @override
  String get privacySectionScreen => 'Privacidad en Pantalla';

  @override
  String get privacySecureScreenTitle => 'Protección contra capturas';

  @override
  String get privacySecureScreenDesc =>
      'Bloquea capturas de pantalla y oculta la vista previa de MedDue al cambiar entre aplicaciones.';

  @override
  String get privacySecureScreenEnabledSnack =>
      'Protección de pantalla activada (Anti-captura).';

  @override
  String get privacySecureScreenDisabledSnack =>
      'Protección de pantalla desactivada.';

  @override
  String get privacySecureScreenFailedSnack =>
      'No se pudo cambiar la protección de pantalla en este dispositivo.';

  @override
  String get privacyHideMedTitle => 'Ocultar fármaco en pantalla bloqueada';

  @override
  String get privacyHideMedDesc =>
      'Oculta el nombre específico del medicamento en las notificaciones mientras el teléfono está bloqueado.';

  @override
  String get privacyHideMedEnabledSnack =>
      'Nombre de medicamentos oculto en pantalla de bloqueo.';

  @override
  String get privacyHideMedDisabledSnack =>
      'Nombre de medicamentos visible en pantalla de bloqueo.';

  @override
  String get privacySectionLegal => 'Documentación Legal y Transparencia';

  @override
  String get privacyLegalTitle => 'Términos y Política de Privacidad';

  @override
  String privacyLegalSubtitle(String version) {
    return 'Documentos vigentes (v$version). Conforme a Google Play Health Apps y RGPD.';
  }

  @override
  String get privacySectionData => 'Gestión y Eliminación de Datos';

  @override
  String get privacyClearHistoryTitle => 'Eliminar historial médico';

  @override
  String get privacyClearHistorySubtitle =>
      'Borra permanentemente todos tus tratamientos registrados y cancela sus alarmas.';

  @override
  String get privacyClearChatsTitle => 'Eliminar historial de chats con IA';

  @override
  String get privacyClearChatsSubtitle =>
      'Borra todas las conversaciones guardadas con el asistente Midi.';

  @override
  String get privacyDeleteAccountTitle =>
      'Eliminar mi cuenta y datos personales';

  @override
  String get privacyDeleteAccountSubtitle =>
      'Elimina de forma irreversible tu cuenta, perfiles gestionados y toda tu información.';

  @override
  String get privacyHiddenMedTitle => 'Medicamento programado';

  @override
  String get privacyHiddenMedBody =>
      'Es hora de tu dosis programada. Desbloquea para ver los detalles.';

  @override
  String get notificationsTitle => 'Notificaciones y Alarmas';

  @override
  String get notificationsDefaultPhoneAlarm =>
      'Alarma del teléfono (Predeterminada)';

  @override
  String get notificationsSectionMode => 'Modo de Recordatorio';

  @override
  String get notificationsModeAuto => 'Informativo';

  @override
  String get notificationsModeActive => 'Activo';

  @override
  String get notificationsModeAlarm => 'Alarma';

  @override
  String get notificationsModeUpdatedSnack =>
      'Modo de recordatorio actualizado.';

  @override
  String get notificationsSnoozeTitle => 'Duración de aplazamiento';

  @override
  String notificationsSnoozeSavedSnack(String minutes) {
    return 'Tiempo de aplazamiento guardado ($minutes min).';
  }

  @override
  String get notificationsSectionSound => 'Sonido de Alarma';

  @override
  String get notificationsSectionReliability => 'Fiabilidad en Segundo Plano';

  @override
  String get notificationsTestAlarm => 'Probar Alarma';

  @override
  String get midiOptionsTitle => 'Asistente IA (Midi)';

  @override
  String get midiResponseStyleHeader => 'Estilo de respuesta';

  @override
  String get midiResponseStyleDesc =>
      'Elige qué tan extensas quieres las respuestas de Midi.';

  @override
  String get midiStyleConcise => 'Conciso';

  @override
  String get midiStyleBalanced => 'Equilibrado';

  @override
  String get midiStyleDetailed => 'Detallado';

  @override
  String get midiVoiceSectionHeader => 'Voz neuronal y lectura';

  @override
  String get midiAutoReadLabel => 'Lectura automática';

  @override
  String get midiAutoReadVoiceOnly => 'Solo voz';

  @override
  String get midiAutoReadAlways => 'Siempre';

  @override
  String get midiAutoReadOff => 'Off';

  @override
  String get midiSpeedLabel => 'Velocidad de habla';

  @override
  String get midiSpeedCalm => 'Calmado';

  @override
  String get midiSpeedNatural => 'Natural';

  @override
  String get midiSpeedAgile => 'Ágil';

  @override
  String get midiPreferredVoiceHeader => 'Voz neuronal preferida';

  @override
  String get midiVoiceAutoTitle => 'Automática (Recomendada)';

  @override
  String get midiVoiceAutoSubtitle =>
      'Prioriza la mejor voz neuronal disponible';

  @override
  String get midiVoiceAutoBadge => 'Auto';

  @override
  String get midiVoiceEmpty =>
      'No se detectaron voces adicionales en este dispositivo. Midi usará la voz predeterminada del sistema.';

  @override
  String get midiVoiceNeuralBadge => 'Neuronal HD';

  @override
  String get midiVoiceLocalBadge => 'Local';

  @override
  String get caregiverModeTitle => 'Modo Cuidador';

  @override
  String get caregiverModeToggleTitle => 'Activar Modo Cuidador';

  @override
  String get caregiverModeToggleDesc =>
      'Habilita la gestión multi-perfil y recordatorios consolidados para familiares o pacientes.';

  @override
  String get caregiverModeActivatedSnack => 'Modo Cuidador activado.';

  @override
  String get caregiverModeActivatedReplacedSnack =>
      'Modo Cuidador activado (Modo Animales desactivado).';

  @override
  String get caregiverModeDeactivatedSnack => 'Modo Cuidador desactivado.';

  @override
  String get animalModeTitle => 'Modo Animales (Veterinaria)';

  @override
  String get animalModeToggleTitle => 'Activar Modo Animales (Veterinaria)';

  @override
  String get animalModeToggleDesc =>
      'Adapta la interfaz, recordatorios y fichas para mascotas del hogar o pacientes veterinarios.';

  @override
  String get animalModeActivatedSnack => 'Modo Animales activado.';

  @override
  String get animalModeActivatedReplacedSnack =>
      'Modo Animales activado (Modo Cuidador desactivado).';

  @override
  String get animalModeDeactivatedSnack => 'Modo Animales desactivado.';

  @override
  String get emptyHiddenPersonalAnimals =>
      'Tu perfil personal está oculto. Agrega una mascota para comenzar.';

  @override
  String get emptyHiddenPersonalCaregiver =>
      'Tu perfil personal está oculto. Agrega un paciente o familiar para comenzar.';

  @override
  String alarmNotificationTitle(String med) {
    return 'Hora de tomar: $med';
  }

  @override
  String alarmNotificationTitlePatient(String med, String patient) {
    return 'Suministrar $med a $patient';
  }

  @override
  String get alarmNotificationBodySelf =>
      'Por favor, confirma si tomaste tu dosis.';

  @override
  String alarmNotificationBodyDose(String dose, String unit) {
    return 'Es momento de darle $dose $unit.';
  }

  @override
  String alarmNotificationBodyAuto(String hours) {
    return 'Dosis registrada automáticamente. Próxima dosis en $hours horas.';
  }

  @override
  String alarmLocationRoom(String room) {
    return 'Se encuentra en la Hab. $room';
  }

  @override
  String alarmLocationBox(String box) {
    return 'Se encuentra en Box/Jaula $box';
  }

  @override
  String alarmLocationRoomShort(String room) {
    return 'Hab. $room';
  }

  @override
  String alarmLocationBoxShort(String box) {
    return 'Box $box';
  }

  @override
  String alarmLocationCategory(String category) {
    return 'Ubicación: $category';
  }

  @override
  String get alarmRingingBadge => 'MEDDUE • HORA DE MEDICAMENTO';

  @override
  String get alarmRingingTestBadge => 'PRUEBA DE MODO ALARMA';

  @override
  String alarmDoseBadge(String dose, String unit) {
    return 'Dosis: $dose $unit';
  }

  @override
  String get alarmActionTake => 'Tomar Dosis';

  @override
  String alarmActionSnooze(String minutes) {
    return 'Aplazar ($minutes min)';
  }

  @override
  String get alarmActionSkip => 'Omitir';

  @override
  String get alarmRevealMedName => 'Mostrar nombre';

  @override
  String get alarmHideMedName => 'Ocultar nombre';

  @override
  String get commonDone => 'Hecho';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get widgetAllCaughtUp => 'Todo al día';

  @override
  String get widgetLoginToSeeDoses => 'Inicia sesión para ver tus dosis';

  @override
  String get widgetNoPendingToday => 'Sin dosis pendientes hoy';

  @override
  String widgetTodaySummary(String taken, String total) {
    return 'Hoy: $taken/$total tomadas';
  }

  @override
  String widgetTodayShort(String taken, String total) {
    return '$taken/$total hoy';
  }

  @override
  String get widgetScheduledMedication => 'Medicamento programado';

  @override
  String get widgetDoseTakenTitle => '¡Dosis marcada como tomada!';

  @override
  String get widgetDoseTakenBody =>
      'Se ha registrado la toma desde el Widget de MedDue.';

  @override
  String get widgetDoseSnoozedTitle => 'Dosis aplazada';

  @override
  String widgetDoseSnoozedBody(String minutes) {
    return 'Se ha aplazado la dosis por $minutes minutos.';
  }

  @override
  String get widgetDoseSkippedTitle => 'Dosis omitida';

  @override
  String get widgetDoseSkippedBody => 'Has omitido esta dosis.';

  @override
  String get notificationsCardManagementTitle => 'Gestión de tomas';

  @override
  String get notificationsCardManagementSubtitle =>
      'Selecciona entre aviso discreto, notificación interactiva o despertador.';

  @override
  String get notificationsModeAutoSubtitle => 'Toma automática';

  @override
  String get notificationsModeActiveSubtitle => 'Con botones';

  @override
  String get notificationsModeAlarmSubtitle => 'Pantalla completa';

  @override
  String get notificationsModeAlarmDesc =>
      'Modo Alarma (Recomendado): Suena en bucle continuo y enciende la pantalla completa como un despertador hasta que confirmes o aplaces la toma.';

  @override
  String get notificationsModeActiveDesc =>
      'Modo Activo: Muestra una notificación interactiva con sonido y botones rápidos para marcar la toma como Tomada, Omitida o Aplazada.';

  @override
  String get notificationsModeAutoDesc =>
      'Modo Informativo: Envía un aviso discreto a la hora programada y registra la toma automáticamente en tu agenda.';

  @override
  String get notificationsSectionSoundSnoozeTest =>
      'Sonido, Aplazamiento y Prueba';

  @override
  String get notificationsLiveSimTitle => 'Simulación en Vivo';

  @override
  String get notificationsLiveSimSubtitle =>
      'Comprueba cómo se verá y sonará la pantalla completa del Modo Alarma en tu teléfono.';

  @override
  String get notificationsTestAlarmButton => 'Probar Modo Alarma Ahora';

  @override
  String get notificationsSectionReliabilityPrivacy =>
      'Fiabilidad del Sistema y Privacidad';

  @override
  String get notificationsReliabilityCardTitle =>
      'Fiabilidad de Alarmas y Batería';

  @override
  String get notificationsReliabilityCardSubtitle =>
      'Verifica que Android autorice a MedDue a sonar puntualmente en segundo plano.';

  @override
  String get notificationsStatusOptimal => 'Óptimo';

  @override
  String get notificationsStatusReview => 'Revisar';

  @override
  String get notificationsPermissionsOk =>
      'Batería, notificaciones y alarmas exactas están correctamente autorizadas.';

  @override
  String get notificationsPermissionsMissing =>
      'Faltan permisos clave o el ahorro de batería está activo, lo que podría retrasar o silenciar alarmas.';

  @override
  String get notificationsOpenOptimizationGuide =>
      'Abrir Guía de Optimización del Dispositivo';

  @override
  String get notificationsHideMedTitle =>
      'Ocultar fármaco en pantalla bloqueada';

  @override
  String get notificationsHideMedSubtitle =>
      'Oculta el nombre específico del medicamento en las notificaciones mientras el teléfono está bloqueado.';

  @override
  String get notificationsHideMedOnSnack =>
      'Nombre de medicamentos oculto en pantalla de bloqueo.';

  @override
  String get notificationsHideMedOffSnack =>
      'Nombre de medicamentos visible en pantalla de bloqueo.';

  @override
  String get notificationsSnoozeCardTitle => 'Tiempo de aplazamiento';

  @override
  String get notificationsSnoozeCardSubtitle =>
      'Minutos que esperará la alarma al pulsar \"Posponer\".';

  @override
  String get notificationsSnoozeCustomOption => 'Personalizado...';

  @override
  String get notificationsSnoozeCustomTitle => 'Tiempo personalizado';

  @override
  String get notificationsSnoozeCustomPrompt =>
      'Ingresa el tiempo de aplazamiento en minutos (1 a 120):';

  @override
  String get notificationsSnoozeCustomHint => 'Ej. 8';

  @override
  String get notificationsSnoozeInvalidSnack =>
      'Ingresa un número válido entre 1 y 120 minutos.';

  @override
  String get notificationsAlarmSoundTitle => 'Tono y Sonido de Alarma';

  @override
  String get notificationsAlarmSoundSubtitle =>
      'Configura el sonido del Modo Alarma con tonos de tu teléfono o personalizados de MedDue.';

  @override
  String get notificationsAlarmToneCustomBadge => 'Personalizado MedDue';

  @override
  String get notificationsAlarmTonePhoneBadge => 'Tono del Teléfono';

  @override
  String get notificationsStopPreviewTooltip => 'Detener vista previa';

  @override
  String get notificationsPlayPreviewTooltip => 'Escuchar tono';

  @override
  String get notificationsChangeToneButton => 'Cambiar Tono de Alarma';

  @override
  String notificationsToneSelectedSnack(String title) {
    return 'Tono de alarma seleccionado: $title';
  }

  @override
  String get notificationsModeReactivateError =>
      'No se pudieron reactivar las alarmas. Intenta de nuevo.';

  @override
  String get calendarLoginRequired => 'Inicia sesión para ver el calendario.';

  @override
  String get calendarLoadError => 'No se pudieron cargar los datos.';

  @override
  String get legalPageTitle => 'Marco Legal y Privacidad';

  @override
  String get legalTabTerms => 'Términos de Uso';

  @override
  String get legalTabPrivacy => 'Política de Privacidad';

  @override
  String legalVersionBanner(String version, String updated) {
    return 'Versión $version • Actualizado: $updated';
  }

  @override
  String get legalAcceptButton => 'Entendido y Acepto los Términos';

  @override
  String get tutorialHubTitle => 'Tutoriales y Guías';

  @override
  String get tutorialGuidePrevious => 'Anterior';

  @override
  String get tutorialGuideGotIt => '¡Entendido!';

  @override
  String get pdfReportTitle => 'Reporte de Adherencia';

  @override
  String pdfReportPeriod(String interval) {
    return 'Periodo del Reporte: $interval';
  }

  @override
  String get pdfAdherenceRate => 'Tasa de Adherencia';

  @override
  String pdfDosesTaken(String count) {
    return 'Dosis Tomadas: $count';
  }

  @override
  String pdfDosesSkipped(String count) {
    return 'Dosis Omitidas: $count';
  }

  @override
  String pdfDosesNotified(String count) {
    return 'Dosis Notificadas: $count';
  }

  @override
  String pdfDosesSnoozed(String count) {
    return 'Dosis Aplazadas: $count';
  }

  @override
  String get pdfBreakdownTitle => 'Desglose por Tratamiento';

  @override
  String get pdfColMedication => 'Medicamento';

  @override
  String get pdfColCompliance => 'Cumplimiento';

  @override
  String get pdfColTaken => 'Tomadas';

  @override
  String get pdfColScheduled => 'Programadas';

  @override
  String get pdfIntervalWeek => 'SEMANA';

  @override
  String get pdfIntervalMonth => 'MES';

  @override
  String get pdfIntervalYear => 'AÑO';

  @override
  String get pdfIntervalAll => 'HISTORIAL COMPLETO';

  @override
  String get alarmToneSheetTitle => 'Tono de Alarma';

  @override
  String get alarmToneSheetSubtitle =>
      'Elige cómo sonará tu teléfono en el Modo Alarma';

  @override
  String alarmToneTabCustom(String count) {
    return 'Personalizados ($count)';
  }

  @override
  String get alarmToneTabPhone => 'Del Teléfono';

  @override
  String get alarmToneDoneButton => 'Listo';

  @override
  String get alarmToneBadgeSystem => 'Sistema';

  @override
  String get alarmToneBadgeDevice => 'Dispositivo';

  @override
  String get alarmToneDefaultSubtitle =>
      'Tono oficial de la alarma de tu reloj del sistema';

  @override
  String get alarmToneRingtoneTitle => 'Tono de llamada del teléfono';

  @override
  String get alarmToneRingtoneSubtitle =>
      'Tono asignado a las llamadas entrantes';

  @override
  String get alarmToneSystemPickerTitle => 'Elegir en selector del teléfono...';

  @override
  String get alarmToneSystemPickerSubtitle =>
      'Explora todos los tonos y sonidos almacenados en tu dispositivo';

  @override
  String get alarmToneDetectedHeader => 'TONOS DETECTADOS EN TU DISPOSITIVO';

  @override
  String get alarmToneInstalledSubtitle => 'Tono instalado en el teléfono';

  @override
  String get alarmToneStopTooltip => 'Detener';

  @override
  String get alarmTonePlayTooltip => 'Probar';

  @override
  String get subSegmentPersonal => 'Personal';

  @override
  String get subSegmentEnterprise => 'Empresas';

  @override
  String get subBillingAnnual => 'Anual';

  @override
  String get subBillingMonthly => 'Mensual';

  @override
  String get subPeriodYear => 'año';

  @override
  String get subPeriodMonth => 'mes';

  @override
  String subContinueButton(String price, String period) {
    return 'Continuar · $price / $period';
  }

  @override
  String get qrJoinWithCodeTitle => 'Únete con un código QR';

  @override
  String get qrScanCodeButton => 'Escanear código QR';

  @override
  String qrCodeCopiedSnack(String code) {
    return 'Código $code copiado al portapapeles';
  }

  @override
  String get qrLinkCopiedSnack =>
      'Enlace de invitación copiado al portapapeles';

  @override
  String get qrShareCopiedSnack =>
      'Enlace de invitación copiado para compartir';

  @override
  String get onbNameTitle => '¿Cómo te gustaría que te llamemos?';

  @override
  String get onbNameSubtitle =>
      'Personalizaremos tus recordatorios, reportes y los saludos de tu asistente.';

  @override
  String get onbNameLabel => 'Nombre o apodo';

  @override
  String get onbNameGoogleHint =>
      'Si iniciaste con Google, precargamos tu nombre automáticamente.';

  @override
  String onbProfileGreeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get onbProfileEmpty => 'Tu perfil en MedDue';

  @override
  String get onbContinue => 'Continuar';

  @override
  String get onbSaveChanges => 'Guardar cambios';

  @override
  String get onbStartUsing => 'Comenzar a usar MedDue';

  @override
  String get chatQuickWhenEndsTitle => '¿Cuándo termina?';

  @override
  String get chatQuickWhenEndsSubtitle => 'Fechas y días restantes';

  @override
  String get chatPromptMyMeds => 'Háblame de mis medicamentos activos';

  @override
  String get chatPromptWhenEnds =>
      '¿Cuándo va a terminar mi tratamiento y cuántos días me faltan?';

  @override
  String get chatPromptReminders =>
      '¿Cuáles son mis próximos recordatorios para hoy?';

  @override
  String get chatPromptProgress =>
      'Muéstrame mi reporte de progreso y estadísticas de adherencia';

  @override
  String get tutorialFreePlanBadge => 'Plan Gratuito';

  @override
  String tutorialGuidesCompleted(String completed, String total) {
    return '$completed de $total guías completadas';
  }

  @override
  String get tutorialHeroTitle =>
      'Aprende a sacar el máximo provecho de MedDue';

  @override
  String get tutorialStartTourButton => 'Iniciar recorrido en pantalla';

  @override
  String get tutorialGuidesByFeature => 'Guías por funcionalidad';

  @override
  String get tutorialBadgeCompleted => 'Completado';

  @override
  String get tutorialBadgeActiveInPlan => 'Activo en tu plan';

  @override
  String tutorialStepsCount(String count) {
    return '$count pasos';
  }

  @override
  String get subActiveBadge => 'ACTIVA';

  @override
  String subValidUntil(String date) {
    return 'Válida hasta el $date';
  }

  @override
  String get subActiveSubscription => 'Suscripción activa';

  @override
  String get subSharedAccess => 'Acceso compartido';

  @override
  String get subPlanAnnual => 'Plan anual';

  @override
  String get subPlanMonthly => 'Plan mensual';

  @override
  String get subCatalogHeroPersonalTitle => 'Tu salud, sin límites';

  @override
  String get subCatalogHeroEnterpriseTitle => 'Para equipos de salud';

  @override
  String get subCatalogHeroPersonalSubtitle =>
      'Planes personales y familiares con todo incluido.';

  @override
  String get subCatalogHeroEnterpriseSubtitle =>
      'Veterinarias, clínicas y hospitales con acceso por QR.';

  @override
  String subUnlockFeatureSubtitle(String feature) {
    return 'Desbloquea $feature.';
  }

  @override
  String get subChooseYourPlan => 'Elige tu plan';

  @override
  String get subSingleUser => '1 usuario';

  @override
  String subUpToUsers(String count) {
    return 'Hasta $count usuarios';
  }

  @override
  String get subPopularBadge => 'Popular';

  @override
  String get subPerMonthShort => '/ mes';

  @override
  String subPerMonthEq(String price) {
    return '$price/mes';
  }

  @override
  String subWhatsIncluded(String planName) {
    return 'Qué incluye $planName';
  }

  @override
  String get subPricingDisclaimer => 'Precios en COP · Cancela cuando quieras';

  @override
  String get subChangeOrUpgradeButton => 'Cambiar o mejorar de plan';

  @override
  String get subBackToFreeButton => 'Volver al plan gratuito';

  @override
  String get subMultiUserAccessTitle => 'Acceso Multiusuario (QR y Correo)';

  @override
  String subSeatsUsed(String used, String total) {
    return '$used de $total cupos utilizados';
  }

  @override
  String get subGroupMemberLabel => 'Miembro del grupo';

  @override
  String get subSharedMemberInfo =>
      'Tu acceso Pro es compartido por el titular de este plan. Puedes salir en cualquier momento y volver al plan gratuito.';

  @override
  String get subLeaveGroupButton => 'Salir del grupo';

  @override
  String get subLeaveFamilyButton => 'Salir de la familia';

  @override
  String get subOrgHintVet => 'Nombre de tu veterinaria (opcional)';

  @override
  String get subOrgHintClinic => 'Nombre de tu clínica (opcional)';

  @override
  String get subOrgHintHospital => 'Nombre del hospital (opcional)';

  @override
  String get subOrgHintFamily => 'Nombre de tu familia (opcional)';

  @override
  String get subLoginToSubscribe =>
      'Por favor, inicia sesión para suscribirte.';

  @override
  String subActivatedMultiUser(String planName) {
    return '¡$planName activado! Tu espacio de trabajo ya está listo para compartir.';
  }

  @override
  String subActivatedSingle(String planName) {
    return '¡Bienvenido a $planName! Tu espacio de trabajo está listo.';
  }

  @override
  String get subCancelDialogTitle => 'Volver al Plan Gratuito';

  @override
  String get subCancelDialogBody =>
      '¿Estás seguro de que deseas volver al plan gratuito? Las funciones ilimitadas, reportes PDF, voz de IA y el acceso compartido se desactivarán.';

  @override
  String get subKeepProButton => 'Mantener Pro';

  @override
  String get subReturnedToFreeSnack => 'Has vuelto al Plan Gratuito.';

  @override
  String get subLeaveDialogGroupTitle => '¿Salir del grupo?';

  @override
  String get subLeaveDialogFamilyTitle => '¿Salir de la familia?';

  @override
  String get subLeaveDialogBody =>
      'Tu cuenta volverá al plan gratuito. Podrás unirte nuevamente en cualquier momento usando un nuevo código o enlace de invitación.';

  @override
  String get subLeaveAction => 'Salir';

  @override
  String get subLeftGroupSnack =>
      'Has salido del grupo. Tu cuenta volvió al Plan Gratuito.';

  @override
  String get subLeftFamilySnack =>
      'Has salido de la familia. Tu cuenta volvió al Plan Gratuito.';

  @override
  String get planFeatPersonal1 => 'Tratamientos y medicamentos ilimitados';

  @override
  String get planFeatPersonal2 => 'Asistente Midi con voz e IA Pro';

  @override
  String get planFeatPersonal3 => 'Reportes clínicos de adherencia en PDF';

  @override
  String get planFeatPersonal4 => 'Modo Mascota en casa (uso individual)';

  @override
  String get planFeatPersonal5 => 'Widgets interactivos en pantalla de inicio';

  @override
  String get planFeatFamily1 =>
      'Hasta 5 usuarios vinculados por QR, enlace o correo';

  @override
  String get planFeatFamily2 =>
      'Modo Cuidador Familiar y Mascotas en casa con alertas si olvidan una dosis';

  @override
  String get planFeatFamily3 => 'Calendarios, dosis y alertas sincronizadas';

  @override
  String get planFeatFamily4 => 'Reportes médicos en PDF e IA Midi con voz';

  @override
  String get planFeatVet1 => 'Hasta 10 veterinarios/auxiliares vía QR o correo';

  @override
  String get planFeatVet2 => 'Modo Animales avanzado multi-especie ilimitado';

  @override
  String get planFeatVet3 => 'Protocolos y alertas farmacológicas con IA';

  @override
  String get planFeatVet4 => 'Exportación PDF de seguimiento para tutores';

  @override
  String get planFeatClinic1 =>
      'Hasta 15 profesionales conectados con QR o correo';

  @override
  String get planFeatClinic2 => 'Gestión multi-paciente con perfiles y alertas';

  @override
  String get planFeatClinic3 => 'Asistente clínico Midi IA Pro con voz';

  @override
  String get planFeatClinic4 => 'Reportes PDF estructurados de adherencia';

  @override
  String get planFeatHospital1 =>
      'Hasta 50 usuarios con código QR y gestión de roles';

  @override
  String get planFeatHospital2 =>
      'Panel de equipo centralizado y revocación rápida';

  @override
  String get planFeatHospital3 =>
      'Tratamientos, pacientes y reportes PDF sin límite';

  @override
  String get planFeatHospital4 =>
      'Soporte prioritario y acompañamiento institucional';

  @override
  String get reportsOverallTitle => 'Tu adherencia general';

  @override
  String get reportsSuggestionEmptyTitle => 'Sin tomas en este período';

  @override
  String get reportsSuggestionEmptyBody =>
      'No hay dosis programadas para el rango de fechas seleccionado.';

  @override
  String get reportsSuggestionExcellentTitle => 'Excelente adherencia';

  @override
  String get reportsSuggestionExcellentBody =>
      'Mantienes una constancia óptima en tus tomas. ¡Sigue así!';

  @override
  String get reportsSuggestionGoodTitle => 'Buen progreso';

  @override
  String get reportsSuggestionGoodBody =>
      'Vas por buen camino. Asocia tus tomas a hábitos diarios para no olvidar ninguna.';

  @override
  String get reportsSuggestionWatchTitle => 'Atención con los horarios';

  @override
  String get reportsSuggestionWatchSnoozeBody =>
      'Has aplazado varias dosis. Evalúa ajustar los horarios en tu receta.';

  @override
  String get reportsSuggestionWatchReminderBody =>
      'Activa recordatorios 15 minutos antes de cada toma para tener tu medicamento listo.';

  @override
  String get reportsSuggestionMissedTitle => 'Dosis omitidas frecuentes';

  @override
  String get reportsSuggestionMissedBody =>
      'Has omitido varias tomas. Sube el volumen de tus alarmas para no perder efectividad.';

  @override
  String get reportsSuggestionLowTitle => 'Baja adherencia';

  @override
  String get reportsSuggestionLowBody =>
      'La mayoría de las dosis no se han registrado. Consulta a tu médico si tienes dificultades con el tratamiento.';

  @override
  String get drawerSectionHomePet => 'MASCOTA EN CASA';

  @override
  String get drawerMyPetTitle => 'Mi Mascota';

  @override
  String get drawerMyPetSubtitle => 'Activa o configura tu mascota en casa';

  @override
  String get drawerSectionMyFamily => 'MI FAMILIA';

  @override
  String get drawerSectionMyClinic => 'MI CLÍNICA';

  @override
  String get drawerSectionMyHospital => 'MI HOSPITAL';

  @override
  String get drawerFamilyAccessTitle => 'Familia y Acceso (QR / Enlace)';

  @override
  String get drawerFamilyAccessSubMember => 'Ver grupo familiar y salir';

  @override
  String get drawerFamilyAccessSubOwner => 'Invita familiares o edita alertas';

  @override
  String get drawerManageFamilyTitle => 'Gestionar Familiares';

  @override
  String get drawerManageFamilySubtitle => 'Pacientes, cuidadores y vínculos';

  @override
  String get drawerHomePetsTitle => 'Mascotas en casa';

  @override
  String get drawerHomePetsSubtitle => 'Cambiar a fichas de mascotas';

  @override
  String get drawerFamilyAlertsTitle => 'Alertas de Familia';

  @override
  String get drawerFamilyAlertsSubtitle => 'Seguimiento si olvidan una dosis';

  @override
  String get drawerMedicalTeamTitle => 'Equipo Médico (QR / Enlace)';

  @override
  String get drawerMedicalTeamSubMember => 'Ver equipo compartido y salir';

  @override
  String get drawerMedicalTeamSubOwner => 'Invita médicos o enfermeros/as';

  @override
  String get drawerClinicalAlertsTitle => 'Alertas y Ajustes Clínicos';

  @override
  String get drawerClinicalAlertsSubtitle =>
      'Avisos de dosis pendientes y pisos';

  @override
  String get drawerVetPatientsTitle => 'Pacientes Veterinarios';

  @override
  String get drawerVetAlertsTitle => 'Alertas y Ajustes Veterinarios';

  @override
  String get drawerVetAlertsSubtitle => 'Avisos de dosis pendientes y boxes';

  @override
  String get drawerTutorialGuidedSubtitle =>
      'Recorrido guiado, modos y funciones Pro';

  @override
  String get animalGuideTooltip => 'Guía de Modo Animales';

  @override
  String get animalOverviewTitle => '¿Qué incluye el Modo Animales?';

  @override
  String get animalOverviewSubtitle =>
      'Pensado tanto para tutores de mascotas en casa como para clínicas veterinarias.';

  @override
  String get animalBullet1Title => 'Fichas adaptadas por especie, raza y peso';

  @override
  String get animalBullet1Subtitle =>
      'Registra perros, gatos, aves, exóticos y lleva el control exacto de sus dosis por peso.';

  @override
  String get animalBullet2Title => 'Tema visual verde veterinario';

  @override
  String get animalBullet2Subtitle =>
      'La interfaz se transforma con iconografía y acentos verdes para distinguirla al instante.';

  @override
  String get animalBullet3Title => 'Modo Hogar o Clínica Veterinaria';

  @override
  String get animalBullet3Subtitle =>
      'Elige entre una vista simple para tu mascota o gestión multi-animal con jaulas y boxes.';

  @override
  String get animalActivateButton => 'Activar Modo Animales';

  @override
  String get animalSectionType => 'Modalidad de Cuidado Animal';

  @override
  String get animalTypeHomeTitle => 'Mascota Individual / Hogar';

  @override
  String get animalTypeHomeSubtitle =>
      'Para tutores de mascotas en tratamiento doméstico (ficha simplificada con especie, raza y peso).';

  @override
  String get animalTypeClinicTitle => 'Clínica Veterinaria / Multi-Animales';

  @override
  String get animalTypeClinicSubtitle =>
      'Para veterinarias, hospitalización o refugios con múltiples animales, jaulas/boxes y microchip.';

  @override
  String get animalVetPlanBadge => 'Plan Veterinarias';

  @override
  String get animalSectionAlerts => 'Notificaciones y Alertas Veterinarias';

  @override
  String get animalAlertDosesTitle => 'Alertas de medicamentos de animales';

  @override
  String get animalAlertDosesDesc =>
      'Recibir alarmas y recordatorios programados para las tomas de tus mascotas o pacientes veterinarios.';

  @override
  String get animalIncludeLocationTitle =>
      'Incluir jaula, box o especie en la alerta';

  @override
  String get animalIncludeLocationDesc =>
      'Muestra la ubicación (jaula, canil, box) o la especie del animal directamente en la notificación.';

  @override
  String get animalMissedDoseTitle => 'Avisarme si no se administró la dosis';

  @override
  String get animalMissedDoseDesc =>
      'Si nadie marca la toma de una mascota o paciente a tiempo, recibirás una alerta para confirmar o aplicarla.';

  @override
  String get animalNotifyAfterLabel => 'Avisarme después de:';

  @override
  String get animalSectionRecords => 'Fichas de Mascotas y Pacientes';

  @override
  String get animalHidePersonalTitle =>
      'Ocultar \"Mi Perfil\" (solo mascotas/pacientes)';

  @override
  String get animalHidePersonalDesc =>
      'Desactivado por defecto para mantener siempre tus recetas personales accesibles. Actívalo si prefieres usar la app exclusivamente en modo veterinario.';

  @override
  String get animalYourPetRecordTitle => 'Ficha de tu Mascota';

  @override
  String get animalManageRecordsTitle => 'Gestionar Mascotas y Pacientes';

  @override
  String animalPetsConfiguredCount(String count) {
    return '$count mascota(s) configurada(s) en tu cuenta.';
  }

  @override
  String get animalCreatePetPrompt =>
      'Crea la ficha de tu mascota para registrar sus medicamentos.';

  @override
  String get animalVetCountOne =>
      '1 animal registrado en tu directorio veterinario.';

  @override
  String animalVetCountMany(String count) {
    return '$count animales registrados en tu directorio veterinario.';
  }

  @override
  String get caregiverGuideTooltip => 'Guía de Modo Cuidador';

  @override
  String get caregiverOverviewTitle => '¿Qué incluye el Modo Cuidador?';

  @override
  String get caregiverOverviewSubtitle =>
      'Diseñado para familiares y profesionales de enfermería o geriatría.';

  @override
  String get caregiverBullet1Title => 'Selector rápido de paciente en Inicio';

  @override
  String get caregiverBullet1Subtitle =>
      'Cambia entre los tratamientos de cada familiar o paciente con un solo toque.';

  @override
  String get caregiverBullet2Title => 'Alarmas identificadas por paciente';

  @override
  String get caregiverBullet2Subtitle =>
      'Cada recordatorio indica claramente a quién corresponde la dosis y su habitación.';

  @override
  String get caregiverBullet3Title =>
      'Perfiles locales o vinculados por invitación';

  @override
  String get caregiverBullet3Subtitle =>
      'Crea fichas en tu teléfono o sincroniza en tiempo real con la cuenta del paciente.';

  @override
  String get caregiverActivateButton => 'Activar Modo Cuidador';

  @override
  String get caregiverSectionType => 'Modalidad de Cuidado';

  @override
  String get caregiverTypeFamilyTitle => 'Cuidador Familiar';

  @override
  String get caregiverTypeFamilySubtitle =>
      'Ideal para organizar las tomas de padres, hijos, abuelos u otros familiares en casa.';

  @override
  String get caregiverTypeClinicalTitle => 'Cuidador Clínico / Hospitalario';

  @override
  String get caregiverTypeClinicalSubtitle =>
      'Habilita campos clínicos adicionales como piso, número de habitación/cama y grupo sanguíneo.';

  @override
  String get caregiverClinicPlanBadge => 'Clínicas / Hospitales';

  @override
  String get caregiverSectionAlerts => 'Alertas y Notificaciones de Pacientes';

  @override
  String get caregiverAlertDosesTitle =>
      'Recibir alertas de tomas de pacientes';

  @override
  String get caregiverAlertDosesDesc =>
      'Activa las alarmas y notificaciones programadas para los tratamientos de todos tus pacientes gestionados.';

  @override
  String get caregiverIncludeLocationTitle =>
      'Mostrar habitación y ubicación en avisos';

  @override
  String get caregiverIncludeLocationDesc =>
      'Incluye el número de habitación, cama o piso del paciente directamente en el texto de la alerta.';

  @override
  String get caregiverMissedDoseTitle => 'Avisarme si no toma su dosis';

  @override
  String get caregiverMissedDoseDesc =>
      'Si tu familiar no marca su toma a tiempo, te enviaremos una notificación para que puedas marcarla o recordarle.';

  @override
  String get caregiverSectionDirectory => 'Directorio de Pacientes';

  @override
  String get caregiverHidePersonalTitle =>
      'Ocultar \"Mi Perfil\" (solo pacientes)';

  @override
  String get caregiverHidePersonalDesc =>
      'Desactivado por defecto para mantener siempre tus recetas personales accesibles. Actívalo si prefieres usar la app solo para pacientes.';

  @override
  String get caregiverPatientsCountOne =>
      '1 paciente registrado en tu directorio.';

  @override
  String caregiverPatientsCountMany(String count) {
    return '$count pacientes registrados en tu directorio.';
  }

  @override
  String get drawerSectionMyVet => 'MI VETERINARIA';

  @override
  String get drawerVetTeamTitle => 'Equipo Veterinario (QR / Enlace)';

  @override
  String get drawerVetTeamSubMember => 'Ver plan compartido y salir';

  @override
  String get drawerVetTeamSubOwner => 'Invita veterinarios o auxiliares';

  @override
  String get qrJoinWithCodeDesc =>
      'Escanea el QR o ingresa el código de invitación para activar tu acceso dentro de un grupo familiar o una empresa (hospital, clínica o veterinaria).';

  @override
  String get qrOrEnterManually => 'o ingresa el código manualmente';

  @override
  String get qrActivateAccessButton => 'Activar acceso';

  @override
  String get qrCodeEmptySnack =>
      'Escanea un QR o ingresa el código de invitación.';

  @override
  String get qrLoginRequiredSnack =>
      'Inicia sesión para activar tu acceso compartido.';

  @override
  String qrAccessActivatedSnack(String name) {
    return 'Acceso activado en $name';
  }

  @override
  String get planShortPersonal => 'Personal';

  @override
  String get planShortFamily => 'Familiar';

  @override
  String get planShortVet => 'Veterinarias';

  @override
  String get planShortClinic => 'Clínicas';

  @override
  String get planShortHospital => 'Hospitales';

  @override
  String get reportsChartErrorSnack =>
      'Error al generar el gráfico del reporte.';

  @override
  String get reportsIntervalThisWeek => 'Esta Semana';

  @override
  String get reportsIntervalThisMonth => 'Este Mes';

  @override
  String get reportsIntervalThisYear => 'Este Año';

  @override
  String get reportsIntervalHistory => 'Histórico';

  @override
  String get reportsImprovementTitle => '¡Sigue mejorando!';

  @override
  String reportsImprovementBody(int percent) {
    return 'Tu adherencia ha mejorado un $percent% respecto al período anterior.';
  }

  @override
  String get reportsOmissionNoneTitle => '¡Gran constancia!';

  @override
  String get reportsOmissionNoneSubtitle =>
      'No presentas omisiones de dosis registradas.';

  @override
  String get reportsOmissionNoneRec =>
      'Sigue con esta excelente disciplina de toma.';

  @override
  String get reportsOmissionMorningTitle =>
      'Sueles omitir más dosis en la mañana';

  @override
  String get reportsOmissionMorningRange => 'Entre 6:00 a. m. y 12:00 p. m.';

  @override
  String get reportsOmissionMorningRec =>
      'Recomendación: Deja tu pastillero cerca del desayuno para no olvidarlo.';

  @override
  String get reportsOmissionAfternoonTitle =>
      'Sueles omitir más dosis en la tarde';

  @override
  String get reportsOmissionAfternoonRange => 'Entre 12:00 p. m. y 6:00 p. m.';

  @override
  String get reportsOmissionAfternoonRec =>
      'Recomendación: Activa recordatorios en ese horario para mejorar tu adherencia.';

  @override
  String get reportsOmissionNightTitle => 'Sueles omitir más dosis en la noche';

  @override
  String get reportsOmissionNightRange => 'Entre 6:00 p. m. y 12:00 a. m.';

  @override
  String get reportsOmissionNightRec =>
      'Recomendación: Configura una alarma de soporte 15 minutos antes de dormir.';

  @override
  String get reportsOmissionEarlyTitle =>
      'Sueles omitir más dosis de madrugada';

  @override
  String get reportsOmissionEarlyRange => 'Entre 12:00 a. m. y 6:00 a. m.';

  @override
  String get reportsOmissionEarlyRec =>
      'Recomendación: Ajusta las horas de tus tomas para evitar interrumpir tu sueño.';

  @override
  String get omissionAnalysisTitle => 'Análisis de omisiones';

  @override
  String get omissionAnalysisSubtitle =>
      'Patrones y momentos críticos detectados';

  @override
  String get omissionTimeDistributionTitle => 'Distribución por franja horaria';

  @override
  String get omissionSlotMorning => 'Mañana (6:00 - 12:00)';

  @override
  String get omissionSlotAfternoon => 'Tarde (12:00 - 18:00)';

  @override
  String get omissionSlotNight => 'Noche (18:00 - 24:00)';

  @override
  String get omissionSlotEarly => 'Madrugada (0:00 - 6:00)';

  @override
  String get omissionMostMissedTitle => 'Medicamentos más omitidos';

  @override
  String omissionTimesCount(int count, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces ($percent%)',
      one: '1 vez ($percent%)',
    );
    return '$_temp0';
  }

  @override
  String get omissionRecommendationHeader => 'Recomendación personalizada';

  @override
  String get omissionRecMorning =>
      'La mayoría de tus omisiones ocurren por la mañana. Intenta vincular la toma de tus medicamentos con tu rutina de desayuno o coloca los medicamentos cerca de tu cafetera o cepillo de dientes.';

  @override
  String get omissionRecAfternoon =>
      'Sueles olvidar dosis durante la tarde, probablemente por actividades laborales o salidas. Configura alarmas audibles o lleva un pastillero de bolsillo contigo.';

  @override
  String get omissionRecNight =>
      'El horario nocturno concentra más olvidos. Vincula tu medicación con el momento de ir a la cama o activa el recordatorio inteligente antes de acostarte.';

  @override
  String get omissionRecEarly =>
      'Tienes omisiones en horario de madrugada. Si tu tratamiento no requiere tomas nocturnas estrictas, consulta con tu médico la posibilidad de ajustar los horarios para no interrumpir tu descanso.';

  @override
  String treatmentEveryHoursCompact(int hours) {
    return 'Cada ${hours}h';
  }

  @override
  String treatmentEveryHoursSpaced(int hours) {
    return 'Cada $hours h';
  }

  @override
  String get treatmentStartLabel => 'Inicio';

  @override
  String get treatmentEndLabel => 'Fin';

  @override
  String get treatmentDoseLabel => 'Dosis';

  @override
  String get treatmentViewFullDetail => 'Ver detalle completo del medicamento';

  @override
  String get midiStyleConciseSub => 'Ideal para voz';

  @override
  String get midiStyleBalancedSub => 'Claro y natural';

  @override
  String get midiStyleDetailedSub => 'Más clínico';

  @override
  String get midiVoicePreviewStop => 'Detener';

  @override
  String get midiVoicePreviewPlay => 'Probar voz';

  @override
  String get alarmCustomCampanaTitle => 'Campana Médica';

  @override
  String get alarmCustomCampanaSubtitle =>
      'Acordes armónicos suaves de doble campana';

  @override
  String get alarmCustomClasicaTitle => 'Alarma Clásica';

  @override
  String get alarmCustomClasicaSubtitle =>
      'Timbre rítmico tradicional estilo despertador';

  @override
  String get alarmCustomDigitalTitle => 'Pulso Digital';

  @override
  String get alarmCustomDigitalSubtitle =>
      'Secuencia electrónica moderna y nítida';

  @override
  String get alarmCustomSuaveTitle => 'Melodía Suave';

  @override
  String get alarmCustomSuaveSubtitle =>
      'Arpegio tranquilo y cálido tipo marimba';

  @override
  String get optTitle => 'Optimización de Alarmas';

  @override
  String get optRefreshTooltip => 'Actualizar estado';

  @override
  String get optSectionDiagnosis => 'Diagnóstico y Permisos';

  @override
  String get optStatusCardTitle => 'Estado de Permisos y Batería';

  @override
  String get optStatusCardSubtitle =>
      'Verifica si el sistema operativo permite que MedDue suene en segundo plano.';

  @override
  String get optBadgeNeedsSetup => 'Requiere Ajustes';

  @override
  String get optBatteryTitle => 'Optimización de Batería';

  @override
  String get optBatteryOk => 'Sin restricciones (Óptimo)';

  @override
  String get optBatteryWarn => 'Optimizada (Android puede demorar alarmas)';

  @override
  String get optActionReview => 'Revisar';

  @override
  String get optActionDisable => 'Desactivar';

  @override
  String get optActionConfigured => 'Configurado';

  @override
  String get optActionAllow => 'Permitir';

  @override
  String get optActionView => 'Ver';

  @override
  String get optActionEnable => 'Activar';

  @override
  String get optExactTitle => 'Alarmas Exactas';

  @override
  String get optExactOk => 'Permitido (Sonará a la hora programada)';

  @override
  String get optExactWarn => 'Restringido (El sistema agrupa avisos)';

  @override
  String get optNotifTitle => 'Notificaciones del Sistema';

  @override
  String get optNotifOk => 'Activas y autorizadas';

  @override
  String get optNotifWarn => 'Desactivadas (No recibirás avisos)';

  @override
  String get optFullScreenTitle => 'Avisos en Pantalla Completa (Android 14+)';

  @override
  String get optFullScreenOk =>
      'Autorizado (Enciende y muestra alarma al sonar)';

  @override
  String get optFullScreenWarn => 'Restringido (Solo mostrará banner flotante)';

  @override
  String get optShortcutsTitle => 'Accesos Directos del Sistema';

  @override
  String get optShortcutsSubtitle =>
      'Abre directamente las pantallas de configuración de tu teléfono.';

  @override
  String get optShortcutBatteryTitle => 'Ahorro de Batería';

  @override
  String get optShortcutBatterySub =>
      'Selecciona \"Sin restricciones\" o \"No optimizar\"';

  @override
  String get optShortcutExactTitle => 'Alarmas y Recordatorios Exactos';

  @override
  String get optShortcutExactSub =>
      'Permitir programación de alarmas al minuto exacto';

  @override
  String get optShortcutAutoStartTitle => 'Inicio Automático (Autostart)';

  @override
  String get optShortcutAutoStartSub =>
      'Permitir ejecución tras reiniciar o limpiar memoria';

  @override
  String get optShortcutNotifTitle => 'Ajustes de Notificaciones';

  @override
  String get optShortcutNotifSub =>
      'Gestionar canales, sonido y prioridad en pantalla';

  @override
  String get optShortcutFullScreenTitle => 'Avisos en Pantalla Completa';

  @override
  String get optShortcutFullScreenSub =>
      'Permitir encendido directo de la alarma (Android 14+)';

  @override
  String get optShortcutAppInfoTitle => 'Información de la App';

  @override
  String get optShortcutAppInfoSub =>
      'Permisos del sistema, almacenamiento y pantalla completa';

  @override
  String get optSectionGuides => 'Guías por Marca y Ayuda Técnica';

  @override
  String get optReasonsTitle => '¿Por qué ocurre esto en Android?';

  @override
  String get optReasonsSubtitle =>
      'Conoce los motivos técnicos por los que el sistema puede silenciar recordatorios.';

  @override
  String get optReason1Title => '1. Suspensión y \"Doze Mode\" de Android';

  @override
  String get optReason1Desc =>
      'Cuando la pantalla se apaga, Android suspende procesos en segundo plano. Si MedDue no tiene el permiso \"Sin restricciones\", las alarmas se silencian hasta que vuelvas a encender la pantalla.';

  @override
  String get optReason2Title =>
      '2. Gestión estricta de memoria (Xiaomi, Samsung, Huawei)';

  @override
  String get optReason2Desc =>
      'Las capas de personalización cierran apps de la memoria RAM automáticamente. Para evitarlo, es necesario activar \"Inicio Automático\" y fijar MedDue con candado en las aplicaciones recientes.';

  @override
  String get optReason3Title =>
      '3. Restricción de Alarmas Exactas (Android 12+)';

  @override
  String get optReason3Desc =>
      'En versiones modernas de Android, las apps requieren autorización explícita para programar alarmas al minuto exacto. Sin este permiso, Android puede demorarlas entre 10 y 30 minutos.';

  @override
  String get optReason4Title => '4. Pantalla de Bloqueo y Alarma Completa';

  @override
  String get optReason4Desc =>
      'Para que la alarma despierte y encienda la pantalla completa con botones de toma y aplazamiento, la app requiere permisos de visualización sobre pantalla de bloqueo.';

  @override
  String get optBrandGuideTitle => 'Guía por Fabricante';

  @override
  String optBrandGuideSubtitle(String manufacturer) {
    return 'Dispositivo detectado: $manufacturer. Pasos específicos según la marca:';
  }

  @override
  String get optBrandXiaomiStep1 =>
      '1. Toca en \"Inicio Automático\" arriba y activa MedDue.';

  @override
  String get optBrandXiaomiStep2 =>
      '2. En Ajustes > Apps > Administrar apps > MedDue > Ahorro de batería, elige \"Sin restricciones\".';

  @override
  String get optBrandXiaomiStep3 =>
      '3. En \"Otros permisos\", activa \"Mostrar en pantalla de bloqueo\" y \"Ventanas emergentes\".';

  @override
  String get optBrandXiaomiStep4 =>
      '4. En apps recientes, mantén pulsada la tarjeta de MedDue y toca el candado 🔒.';

  @override
  String get optBrandSamsungStep1 =>
      '1. En \"Ahorro de Batería\", busca MedDue y selecciona \"No restringida\".';

  @override
  String get optBrandSamsungStep2 =>
      '2. Ve a Ajustes > Cuidado del dispositivo > Batería > Límites de uso en segundo plano.';

  @override
  String get optBrandSamsungStep3 =>
      '3. En \"Aplicaciones nunca suspendidas\", toca \"+\" y añade MedDue.';

  @override
  String get optBrandHuaweiStep1 =>
      '1. Ve a Ajustes > Batería > Inicio de aplicaciones > MedDue.';

  @override
  String get optBrandHuaweiStep2 =>
      '2. Desactiva \"Gestionar automáticamente\".';

  @override
  String get optBrandHuaweiStep3 =>
      '3. Activa las 3 casillas: Inicio automático, Inicio secundario y Ejecutar en 2do plano.';

  @override
  String get optBrandOppoStep1 =>
      '1. Ve a Ajustes > Batería > Más ajustes > Uso de batería de la app > MedDue.';

  @override
  String get optBrandOppoStep2 =>
      '2. Activa \"Permitir actividad en segundo plano\" e \"Inicio automático\".';

  @override
  String get optBrandOppoStep3 =>
      '3. Bloquea la app con candado en Aplicaciones recientes.';

  @override
  String get optBrandGenericTitle => 'Motorola / Google Pixel / Genérico';

  @override
  String get optBrandGenericStep1 =>
      '1. Ve a Información de la App > Uso de batería > \"Sin restricciones\".';

  @override
  String get optBrandGenericStep2 =>
      '2. Ve a Información de la App > Alarmas y recordatorios > \"Permitido\".';

  @override
  String get optBrandGenericStep3 =>
      '3. Desactiva \"Pausar actividad de la app si no se usa\".';

  @override
  String get optDontKillTitle => 'Base de Datos DontKillMyApp';

  @override
  String get optDontKillSubtitle =>
      'Consulta trucos adicionales para cualquier modelo.';

  @override
  String get optDontKillVisit => 'Visitar';

  @override
  String get optDoneButton => 'Entendido y Configurado';

  @override
  String get privacyHistoryDeletedSnack =>
      'Historial de medicamentos eliminado con éxito.';

  @override
  String privacyHistoryDeleteErrorSnack(String error) {
    return 'Error al eliminar historial: $error';
  }

  @override
  String get privacyClearHistoryDialogTitle => '¿Eliminar historial médico?';

  @override
  String get privacyClearHistoryDialogBody =>
      'Esta acción eliminará de forma permanente todos tus medicamentos registrados y sus recordatorios programados. Esta acción no se puede deshacer.\n\n¿Deseas continuar?';

  @override
  String get privacyDeleteAllButton => 'Eliminar Todo';

  @override
  String get privacyChatsDeletedSnack =>
      'Historial de chats con Midi eliminado con éxito.';

  @override
  String privacyChatsDeleteErrorSnack(String error) {
    return 'Error al eliminar chats: $error';
  }

  @override
  String get privacyClearChatsDialogTitle => '¿Eliminar chats con Midi?';

  @override
  String get privacyClearChatsDialogBody =>
      'Esta acción eliminará de forma permanente todo tu historial de conversaciones con el asistente Midi. Esta acción no se puede deshacer.\n\n¿Deseas continuar?';

  @override
  String get privacyAccountDeletedSnack =>
      'Tu cuenta y todos tus datos fueron eliminados correctamente.';

  @override
  String get privacyAccountDeleteErrorFallback =>
      'Error al eliminar la cuenta.';

  @override
  String get privacyGoogleReauthErrorFallback =>
      'Error al reautenticar con Google.';

  @override
  String get privacyReauthTitle => 'Confirma tu contraseña';

  @override
  String get privacyReauthBody =>
      'Por motivos de seguridad, introduce tu contraseña actual para confirmar la eliminación definitiva de tu cuenta:';

  @override
  String get privacyReauthPasswordLabel => 'Contraseña';

  @override
  String get privacyReauthConfirmButton => 'Confirmar Eliminación';

  @override
  String get privacyDeleteAccountDialogTitle =>
      '¿Eliminar cuenta permanentemente?';

  @override
  String get privacyDeleteAccountDialogBody =>
      'Esta acción es definitiva e IRREVERSIBLE.\n\nSe eliminarán permanentemente de la base de datos de MedDue:\n• Tu cuenta y credenciales de acceso\n• Todos tus tratamientos y recordatorios\n• Tus perfiles de cuidadores o mascotas gestionados\n• Tu historial médico y de consultas con Midi\n\n¿Estás seguro de que deseas continuar?';

  @override
  String get privacyDeleteMyAccountButton => 'Eliminar Mi Cuenta';

  @override
  String get tutorialGuideCloseTooltip => 'Cerrar guía';

  @override
  String get tutorialIllusCoreLosartan => 'Losartán 50 mg';

  @override
  String get tutorialIllusCoreVitaminD => 'Vitamina D3';

  @override
  String get tutorialIllusCoreCalendarSync =>
      'Vista semanal y mensual sincronizada';

  @override
  String get tutorialIllusCoreOptimalAdh => 'Adherencia óptima';

  @override
  String get tutorialIllusCoreStreak =>
      'Racha de 14 días sin olvidar tus tomas.';

  @override
  String get tutorialIllusCoreMidiQ =>
      '“¿Puedo tomar este medicamento con el desayuno?”';

  @override
  String get tutorialIllusCaregiverGrandpa => 'Abuelo Carlos';

  @override
  String get tutorialIllusCaregiverMyProfile => 'Mi Perfil';

  @override
  String get tutorialIllusCaregiverAll => 'Todos';

  @override
  String get tutorialIllusCaregiverShortName => 'Abuelo';

  @override
  String get tutorialIllusCaregiverLinked =>
      'Abuelo Carlos · Familiar vinculado';

  @override
  String get tutorialIllusCaregiverLiveQr =>
      'Vinculado en vivo por QR o enlace';

  @override
  String get tutorialIllusAnimalAlert => '⚠️ Dosis pendiente para Michi';

  @override
  String get tutorialIllusCaregiverAlert =>
      '⚠️ Abuelo Carlos aún no marcó su dosis';

  @override
  String get tutorialIllusAlertDelay =>
      'Pasaron 5 min. Puedes marcarla o avisarle.';

  @override
  String get tutorialIllusActionTake => 'Tomar';

  @override
  String get tutorialIllusActionSkip => 'Omitir';

  @override
  String get tutorialIllusActionSnooze => 'Aplazar';

  @override
  String get tutorialIllusHideMyProfile =>
      'Ocultar \"Mi Perfil\": Desactivado (tus recetas siguen visibles)';

  @override
  String get tutorialIllusAnimalCardTitle => 'Michi · Felino';

  @override
  String get tutorialIllusAnimalCardSub => '4.2 kg · Box 3 · Chip activo';

  @override
  String get tutorialIllusFamilyChip => 'Familia';

  @override
  String get tutorialIllusPetsChip => 'Mascotas';

  @override
  String get tutorialIllusVetTeamSync =>
      'Equipo Veterinario sincronizado en tiempo real';

  @override
  String get tutorialIllusProUnlimited => 'Recetas y perfiles ilimitados';

  @override
  String get tutorialIllusProWidgets => 'Widgets interactivos en inicio';

  @override
  String get tutorialIllusProMidiVoice =>
      'Asistente Midi IA con voz en tiempo real';

  @override
  String get tutorialIllusProPdfReady =>
      'Informe clínico de adherencia listo en PDF';

  @override
  String get tutorialIllusProShareTitle => 'Comparte por QR o enlace';

  @override
  String get tutorialIllusProShareSub =>
      'Hasta 5 familiares o 50 miembros de equipo.';

  @override
  String get qrTeamSheetTitle => 'Equipo y acceso compartido';

  @override
  String get qrPlanSeatsTitle => 'Cupos del plan';

  @override
  String qrPlanSeatsCount(int used, int total) {
    return '$used de $total usuarios';
  }

  @override
  String qrLinkedMembersTitle(int count) {
    return 'Miembros vinculados ($count)';
  }

  @override
  String get qrEmptyMembersCaregiver =>
      'Aún no hay miembros unidos. Cuando escaneen tu QR aparecerán aquí y en Modo Cuidador automáticamente.';

  @override
  String get qrEmptyMembersSimple =>
      'Aún no hay miembros unidos. Cuando escaneen tu QR aparecerán aquí.';

  @override
  String get qrMemberStatusActive => 'Activo';

  @override
  String get qrMemberStatusInvited => 'Invitado';

  @override
  String get qrCaregiverModeBadge => 'Modo Cuidador';

  @override
  String qrAlertDelayBadge(int minutes) {
    return 'Alerta +${minutes}m';
  }

  @override
  String get qrEditMemberTooltip => 'Editar miembro';

  @override
  String get qrRemoveAccessTooltip => 'Quitar acceso';

  @override
  String get qrScanInstruction =>
      'Pide a tu equipo o familia escanear este QR o ingresar el código en MedDue Pro.';

  @override
  String get qrRegenerateTooltip => 'Regenerar código QR';

  @override
  String get qrCopyCodeButton => 'Copiar código';

  @override
  String get qrCopyLinkButton => 'Copiar enlace';

  @override
  String get qrShareInviteButton => 'Compartir invitación';

  @override
  String get qrInviteByEmailHeader => 'Invitar por correo electrónico';

  @override
  String get qrEmailHint => 'correo@clinica.com';

  @override
  String get qrAddMemberButton => 'Agregar';

  @override
  String qrShareMessageBody(String groupName, String inviteLink, String code) {
    return '¡Únete a mi plan $groupName en MedDue! 🎉\n\nAbre o copia este enlace en MedDue Pro:\n$inviteLink\n\nO ingresa el código: $code';
  }

  @override
  String qrShareSubject(String groupName) {
    return 'Invitación a $groupName en MedDue';
  }

  @override
  String get qrFamilyNameDialogTitle => 'Nombre de la familia';

  @override
  String get qrOrgNameDialogTitle => 'Nombre del equipo / organización';

  @override
  String get qrFamilyNameHint => 'Ej: Familia Pérez';

  @override
  String get qrOrgNameHint => 'Ej: Clínica San Rafael';

  @override
  String get qrOrgNameResetSnack =>
      'Nombre restablecido al predeterminado del plan';

  @override
  String qrOrgNameUpdatedSnack(String name) {
    return 'Nombre actualizado a \"$name\"';
  }

  @override
  String qrOrgNameErrorSnack(String error) {
    return 'No se pudo actualizar el nombre: $error';
  }

  @override
  String get qrEditMemberTitle => 'Editar miembro';

  @override
  String get qrMemberNameLabel => 'Nombre o apodo';

  @override
  String get qrMemberNameHint => 'Ej: Abuelo Carlos';

  @override
  String get qrMemberRoleLabel => 'Rol en el grupo';

  @override
  String get qrMissedAlertTitle => 'Avisarme si no toma su dosis';

  @override
  String get qrMissedAlertDesc =>
      'Recibe una notificación si pasa el tiempo y no marca su toma, para recordarle o marcarla tú.';

  @override
  String get qrMemberUpdatedSnack => 'Miembro actualizado correctamente';

  @override
  String qrMemberUpdateErrorSnack(String error) {
    return 'No se pudo actualizar el miembro: $error';
  }

  @override
  String get qrInvalidEmailSnack => 'Ingresa un correo electrónico válido.';

  @override
  String qrInviteRegisteredSnack(String email) {
    return 'Invitación registrada para $email';
  }

  @override
  String qrRemoveMemberTitle(String name) {
    return '¿Quitar a $name del grupo?';
  }

  @override
  String get qrRemoveMemberBody =>
      'Esta persona perderá el acceso compartido a MedDue Pro hasta que vuelva a ser invitada.';

  @override
  String get qrRemoveButton => 'Quitar';

  @override
  String qrMemberRemovedSnack(String name) {
    return '$name fue removido del grupo';
  }

  @override
  String qrMemberRemoveErrorSnack(String error) {
    return 'No se pudo quitar al usuario: $error';
  }

  @override
  String get qrRegeneratedSnack =>
      'Nuevo código QR generado. El anterior fue desactivado.';

  @override
  String qrRegenerateErrorSnack(String error) {
    return 'Error al regenerar código: $error';
  }

  @override
  String get qrScannerCloseTooltip => 'Cerrar escáner';

  @override
  String get qrScannerTorchTooltip => 'Linterna';

  @override
  String get qrScannerHint =>
      'Apunta al código QR de tu familia, clínica, veterinaria u hospital para activar tu acceso.';

  @override
  String get planFullPersonal => 'MedDue Pro Personal';

  @override
  String get planFullFamily => 'MedDue Pro Familiar';

  @override
  String get planFullVet => 'MedDue Veterinarias';

  @override
  String get planFullClinic => 'MedDue Clínicas';

  @override
  String get planFullHospital => 'MedDue Hospitales';

  @override
  String get cgManagePatientsTitle => 'Gestión de Pacientes';

  @override
  String get cgManagePetsTitle => 'Gestión de Mascotas / Pacientes';

  @override
  String get cgAddPatientButton => 'Agregar Paciente';

  @override
  String get cgAddPetButton => 'Agregar Mascota';

  @override
  String get cgSummaryPatientsTitle => 'Resumen de Pacientes';

  @override
  String get cgSummaryPetsTitle => 'Resumen de Mascotas';

  @override
  String get cgModeBadgeAnimals => 'Modo Animales';

  @override
  String get cgModeBadgeClinical => 'Modo Clínico';

  @override
  String get cgModeBadgeFamily => 'Modo Familiar';

  @override
  String get cgStatTotal => 'Total';

  @override
  String get cgStatMicrochip => 'Con Microchip';

  @override
  String get cgStatInRoom => 'En Habitación';

  @override
  String get cgStatLinked => 'Vinculados';

  @override
  String get cgListPatientsTitle => 'Listado de Pacientes';

  @override
  String get cgListPetsTitle => 'Listado de Mascotas';

  @override
  String get cgEmptyPatientsTitle => 'No tienes pacientes registrados';

  @override
  String get cgEmptyPetsTitle => 'No tienes mascotas registradas';

  @override
  String get cgEmptyPatientsDesc =>
      'Agrega pacientes familiares o de hospital para gestionar sus medicamentos.';

  @override
  String get cgEmptyPetsDesc =>
      'Agrega a tus mascotas o pacientes veterinarios para gestionar sus medicamentos y dosis.';

  @override
  String get cgAddFirstPatient => 'Agregar Primer Paciente';

  @override
  String get cgAddFirstPet => 'Agregar Primera Mascota';

  @override
  String cgBadgeRoom(String room) {
    return 'Hab: $room';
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
  String get cgBadgeLinked => 'Vinculado';

  @override
  String cgBadgeAllergies(String allergies) {
    return 'Alergias: $allergies';
  }

  @override
  String get cgBadgeHasNotes => 'Con notas';

  @override
  String get cgDeletePatientTitle => 'Eliminar Paciente';

  @override
  String get cgDeletePetTitle => 'Eliminar Mascota';

  @override
  String cgDeletePatientBody(String name) {
    return '¿Estás seguro de que deseas eliminar a \"$name\"?\n\nEsta acción borrará permanentemente sus medicamentos e historial asociados.';
  }

  @override
  String cgDeletePetBody(String name) {
    return '¿Estás seguro de que deseas eliminar a \"$name\"?\n\nEsta acción borrará permanentemente sus medicamentos y tratamientos asociados.';
  }

  @override
  String get cgDeletedPatientSnack => 'Paciente eliminado exitosamente.';

  @override
  String get cgDeletedPetSnack => 'Mascota eliminada exitosamente.';

  @override
  String cgDeleteErrorSnack(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get cgEditPatientTitle => 'Editar Paciente';

  @override
  String get cgEditPetTitle => 'Editar Mascota / Animal';

  @override
  String get cgAddPetPageTitle => 'Agregar Mascota / Animal';

  @override
  String get cgTabManagedProfile => 'Perfil Gestionado';

  @override
  String get cgTabPetProfile => 'Perfil de Mascota';

  @override
  String get cgTabLinkEmail => 'Vincular por Correo';

  @override
  String get cgTabLinkTutor => 'Vincular Tutor';

  @override
  String get cgLinkExistingTitle => 'Vincular Cuenta Existente';

  @override
  String get cgLinkExistingSubtitle =>
      'El usuario debe tener una cuenta registrada en MedDue';

  @override
  String get cgLinkEmailLabel => 'Correo electrónico del usuario';

  @override
  String get cgLinkEmailHint => 'ejemplo@correo.com';

  @override
  String get cgLinkUserButton => 'Vincular Usuario';

  @override
  String get cgSectionMainInfo => 'Información Principal';

  @override
  String get cgSectionPetInfo => 'Información de la Mascota';

  @override
  String get cgPatientNameLabel => 'Nombre / Alias del Paciente';

  @override
  String get cgPetNameLabel => 'Nombre de la Mascota / Animal';

  @override
  String get cgPatientNameHint => 'Ej: Juan David';

  @override
  String get cgPetNameHint => 'Ej: Max, Luna, Toby';

  @override
  String get cgSpeciesLabel => 'Especie';

  @override
  String get cgSpecifySpeciesLabel => 'Especificar Especie';

  @override
  String get cgSpecifySpeciesHint => 'Ej: Hurón, Loro, Erizo';

  @override
  String get cgBreedLabel => 'Raza / Cruce (Opcional)';

  @override
  String get cgBreedHint => 'Ej: Golden Retriever, Siamés, Mestizo';

  @override
  String get cgWeightLabel => 'Peso en kg (Opcional)';

  @override
  String get cgWeightHint => 'Ej: 14.5';

  @override
  String get cgMicrochipLabel => 'Microchip / ID (Opcional)';

  @override
  String get cgMicrochipHint => 'Ej: 981098...';

  @override
  String get cgRoleStatusLabel => 'Rol / Estado';

  @override
  String get cgRelationshipRoleLabel => 'Relación / Rol';

  @override
  String get cgFamilyRelationLabel => 'Relación Familiar';

  @override
  String get cgSpecifyRelLabel => 'Especificar Relación / Rol';

  @override
  String get cgSpecifyRelHintAnimal => 'Ej: En acogida temporal';

  @override
  String get cgSpecifyRelHintHuman => 'Ej: Tío, Cuidador';

  @override
  String get cgVetAreaLabel => 'Área / Sala Veterinaria';

  @override
  String get cgCategoryFloorLabel => 'Categoría / Piso';

  @override
  String get cgSpecifyAreaLabel => 'Especificar Área/Sala';

  @override
  String get cgSpecifyCategoryLabel => 'Especificar Categoría/Piso';

  @override
  String get cgSpecifyAreaHint => 'Ej: Quirófano, Hospitalización';

  @override
  String get cgSpecifyCategoryHint => 'Ej: Pabellón Sur, Terapia Intensiva';

  @override
  String get cgCageBoxLabel => 'Jaula / Box / Canil (Opcional)';

  @override
  String get cgRoomBedLabel => 'Habitación / Cama';

  @override
  String get cgCageBoxHint => 'Ej: Box 3, Jaula B';

  @override
  String get cgRoomBedHint => 'Ej: 204B';

  @override
  String get cgSectionMedInfo => 'Información Médica (Opcional)';

  @override
  String get cgSectionVetInfo => 'Información Veterinaria (Opcional)';

  @override
  String get cgBloodTypeLabel => 'Tipo de Sangre';

  @override
  String get cgSpecifyBloodLabel => 'Especificar Tipo de Sangre';

  @override
  String get cgAllergiesLabelHuman => 'Alergias o Observaciones';

  @override
  String get cgAllergiesLabelAnimal => 'Alergias o Contraindicaciones';

  @override
  String get cgAllergiesHintHuman =>
      'Ej: Penicilina, Intolerancia a la lactosa';

  @override
  String get cgAllergiesHintAnimal => 'Ej: Ivermectina, Alergia al pollo';

  @override
  String get cgVetNotesLabel => 'Notas Clínicas / Indicaciones del Veterinario';

  @override
  String get cgVetNotesHint =>
      'Ej: No bañar por 10 días, suministrar pastillas con paté...';

  @override
  String get cgColorIdentifier => 'Color Identificador';

  @override
  String get cgSaveChanges => 'Guardar Cambios';

  @override
  String get cgSavePatient => 'Guardar Paciente';

  @override
  String get cgSavePet => 'Guardar Mascota';

  @override
  String get cgEmailRequiredSnack => 'Por favor ingresa un correo electrónico.';

  @override
  String get cgUserNotFoundSnack =>
      'No se encontró ningún usuario con ese correo.';

  @override
  String get cgCannotLinkSelfSnack => 'No puedes vincularte a ti mismo.';

  @override
  String cgUserLinkedSnack(String name) {
    return '¡Usuario $name vinculado con éxito!';
  }

  @override
  String cgLinkErrorSnack(String error) {
    return 'Error al vincular: $error';
  }

  @override
  String get cgPatientNameRequiredSnack =>
      'El nombre del paciente es obligatorio.';

  @override
  String get cgPetNameRequiredSnack =>
      'El nombre de la mascota es obligatorio.';

  @override
  String get cgPatientUpdatedSnack => '¡Paciente actualizado con éxito!';

  @override
  String get cgPetUpdatedSnack => '¡Mascota/Animal actualizada con éxito!';

  @override
  String get cgPatientAddedSnack => '¡Paciente agregado con éxito!';

  @override
  String get cgPetAddedSnack => '¡Mascota/Animal agregada con éxito!';

  @override
  String cgSaveErrorSnack(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get cgOptUnknown => 'No lo sé';

  @override
  String get cgOptCustom => 'Personalizado';

  @override
  String get cgRelChild => 'Hijo/a';

  @override
  String get cgRelParent => 'Padre/Madre';

  @override
  String get cgRelGrandparent => 'Abuelo/a';

  @override
  String get cgRelPartner => 'Pareja';

  @override
  String get cgRelSibling => 'Hermano/a';

  @override
  String get cgRelPatient => 'Paciente';

  @override
  String get cgRelResident => 'Residente';

  @override
  String get cgRelLinkedFamily => 'Familiar Vinculado';

  @override
  String get cgRelLinkedTutor => 'Tutor Vinculado';

  @override
  String get cgRelOwnPet => 'Mascota propia';

  @override
  String get cgRelClinicPet => 'Paciente en clínica';

  @override
  String get cgRelObservation => 'En observación';

  @override
  String get cgRelAdoption => 'En adopción';

  @override
  String cgCatFloor(String num) {
    return 'Piso $num';
  }

  @override
  String cgCatWing(String wing) {
    return 'Pabellón $wing';
  }

  @override
  String get cgSpecDog => 'Canino (Perro)';

  @override
  String get cgSpecCat => 'Felino (Gato)';

  @override
  String get cgSpecHorse => 'Equino (Caballo)';

  @override
  String get cgSpecBovine => 'Bovino';

  @override
  String get cgSpecBird => 'Ave';

  @override
  String get cgSpecRodent => 'Roedor / Conejo';

  @override
  String get cgSpecPorcine => 'Porcino';

  @override
  String get cgSpecExotic => 'Exótico';

  @override
  String get cgDialogEditPerson => 'Editar Persona';

  @override
  String get cgDialogAddPerson => 'Agregar Persona';

  @override
  String get cgDialogTabLinkEmail => 'Vincular (Correo)';

  @override
  String get cgDialogTabCreateLocal => 'Crear Local';

  @override
  String get cgDialogSaveProfile => 'Guardar Perfil';

  @override
  String get cgDialogLinkDesc => 'Vincular con un usuario existente de MedDue.';

  @override
  String get cgDialogLocalDesc =>
      'Crear un perfil gestionado enteramente por ti.';

  @override
  String get cgDialogEmailLabel => 'Correo electrónico';

  @override
  String get cgDialogNameAliasLabel => 'Nombre / Alias';

  @override
  String get cgDialogNameAliasHint => 'Ej: Mamá, Juan';

  @override
  String get cgDialogRelIdLabel => 'Relación / Identificador';

  @override
  String get cgDialogKinshipLabel => 'Parentesco';

  @override
  String get cgDialogSpecifyRelLabel => 'Especificar Relación';

  @override
  String get cgDialogBloodOptLabel => 'Tipo de Sangre (Opcional)';

  @override
  String get cgDialogAllergiesOptLabel => 'Alergias (Opcional)';

  @override
  String get cgDialogAllergiesShortHint => 'Ej: Penicilina';

  @override
  String get cgDialogLinkedSuccess => 'Perfil vinculado exitosamente';

  @override
  String get cgDialogUpdatedSuccess => 'Perfil actualizado exitosamente';

  @override
  String get cgDialogCreatedSuccess => 'Perfil creado exitosamente';

  @override
  String get cgDialogUserNotFound => 'Usuario no encontrado.';

  @override
  String get cgDialogCannotLinkOwn => 'No puedes vincular tu propia cuenta.';

  @override
  String get onbPrevStepTooltip => 'Paso anterior';

  @override
  String get onbCloseTooltip => 'Cerrar asistente';

  @override
  String get onbRemovePhoto => 'Quitar foto';

  @override
  String get onbWelcomeHeading => 'Bienvenido a MedDue';

  @override
  String get onbWelcomeSub =>
      'Tu asistente inteligente para no olvidar ninguna toma y cuidar de los tuyos.';

  @override
  String get onbPillar1Title => 'Puntualidad sin internet';

  @override
  String get onbPillar1Sub =>
      'Alarmas exactas incluso sin señal o en modo avión.';

  @override
  String get onbPillar2Title => 'Privacidad médica blindada';

  @override
  String get onbPillar2Sub =>
      'Tus tratamientos y recetas están protegidos y aislados.';

  @override
  String get onbPillar3Title => 'Personal, cuidador y mascotas';

  @override
  String get onbPillar3Sub =>
      'Gestiona tus tomas o las de tus seres queridos en un solo lugar.';

  @override
  String get onbMedicalNotice =>
      'Aviso médico: MedDue es una herramienta de recordatorio y registro. No es un dispositivo médico ni sustituye el criterio de tu médico tratante.';

  @override
  String get onbTermsPill => 'Términos de Uso';

  @override
  String get onbPrivacyPill => 'Privacidad';

  @override
  String get onbAcceptPrefix => 'He leído y acepto los ';

  @override
  String get onbAcceptTermsLink => 'Términos de Servicio';

  @override
  String get onbAcceptAnd => ' y la ';

  @override
  String get onbAcceptPrivacyLink => 'Política de Privacidad';

  @override
  String get onbAcceptSuffix => ' de MedDue.';

  @override
  String get onbTrustFooter =>
      'Google Play • RGPD • Sin venta de datos médicos';

  @override
  String get onbPurposeHeaderTitle => '¿Para qué usarás MedDue?';

  @override
  String get onbPurposeHeaderSub =>
      'Adaptaremos los colores, la pantalla principal y las funciones a tu día a día.';

  @override
  String get onbPurposePersonalTitle => 'Para mí (Uso Personal)';

  @override
  String get onbPurposePersonalSub =>
      'Registra tus propios medicamentos, recetas y sigue tu adherencia diaria.';

  @override
  String get onbPurposeCaregiverTitle => 'Soy Cuidador / Familiar';

  @override
  String get onbPurposeCaregiverSub =>
      'Gestiona las tomas de tus padres, hijos o pacientes en perfiles separados.';

  @override
  String get onbCareTypeLabel => 'Tipo de cuidado';

  @override
  String get onbCareTypeFamily => 'Familiar';

  @override
  String get onbCareTypeClinical => 'Clínico';

  @override
  String get onbPurposeAnimalTitle => 'Mascotas y Animales';

  @override
  String get onbPurposeAnimalSub =>
      'Controla dosis, vacunas y tratamientos veterinarios de forma dedicada.';

  @override
  String get onbAnimalModeLabel => 'Modalidad';

  @override
  String get onbAnimalModeHome => 'Hogar';

  @override
  String get onbAnimalModeVet => 'Veterinaria';

  @override
  String get onbStyleHeaderTitle => 'Elige tu estilo visual';

  @override
  String get onbStyleHeaderSub =>
      'Así se verá tu pantalla de Recetas y la barra de navegación.';

  @override
  String get onbStyleModern => 'Moderna';

  @override
  String get onbStyleClassic => 'Clásica';

  @override
  String get onbStyleAccessible => 'Accesible';

  @override
  String get onbStyleModernDesc =>
      'Barra flotante tipo cápsula y botón + integrado.';

  @override
  String get onbStyleClassicDesc =>
      'Barra inferior sólida y botón + sobre la derecha.';

  @override
  String get onbStyleAccessibleDesc =>
      'Máxima legibilidad y confort táctil para uso diario sencillo.';

  @override
  String get onbTagLargeText => 'Texto grande';

  @override
  String get onbTagLargeButtons => 'Botones amplios';

  @override
  String get onbTagHighContrast => 'Alto contraste';

  @override
  String get onbCalHeaderTitle => 'Vista de calendario';

  @override
  String get onbCalHeaderSub =>
      'Elige cuántos días ver a la vez en tu calendario de tomas.';

  @override
  String get onbCalWeekly => 'Semanal';

  @override
  String get onbCalBiweekly => 'Quincenal';

  @override
  String get onbCalMonthly => 'Mensual';

  @override
  String get onbCalWeeklyDesc =>
      'Muestra 1 semana y deja más espacio para tus dosis.';

  @override
  String get onbCalBiweeklyDesc =>
      'Muestra 2 semanas seguidas para planificar mejor.';

  @override
  String get onbCalMonthlyDesc =>
      'Vista completa del mes con estados por cada día.';

  @override
  String get onbThemeHeaderTitle => 'Tema de pantalla';

  @override
  String get onbThemeHeaderSub =>
      'Ajusta el brillo de MedDue según tu preferencia o la hora del día.';

  @override
  String get onbThemeLight => 'Claro';

  @override
  String get onbThemeDark => 'Oscuro';

  @override
  String get onbThemeSystem => 'Sistema';

  @override
  String get onbThemeLightDesc =>
      'Superficies luminosas y frescas para usar de día.';

  @override
  String get onbThemeDarkDesc => 'Descansa la vista en ambientes con poca luz.';

  @override
  String get onbThemeSystemDesc =>
      'Sigue el modo claro u oscuro configurado en tu móvil.';

  @override
  String get onbRemHeaderTitle => '¿Cómo quieres tus avisos?';

  @override
  String get onbRemHeaderSub => 'Elige la intensidad de alerta para tus tomas.';

  @override
  String get onbRemAlarm => 'Alarma';

  @override
  String get onbRemActive => 'Activo';

  @override
  String get onbRemInfo => 'Informativo';

  @override
  String get onbRemAlarmDesc =>
      'Suena en bucle como despertador y enciende la pantalla.';

  @override
  String get onbRemActiveDesc =>
      'Notificación interactiva para Tomar, Omitir o Aplazar.';

  @override
  String get onbRemInfoDesc =>
      'Aviso discreto ideal si ya tienes una rutina fija diaria.';

  @override
  String get onbSnoozeLabel => 'Aplazar:';

  @override
  String get onbHideNamesOnLock => 'Ocultar nombres en bloqueo';

  @override
  String get onbPermHeaderTitle => 'Activa los permisos clave';

  @override
  String get onbPermHeaderSub =>
      'Para que tus recordatorios suenen puntuales incluso con el teléfono bloqueado.';

  @override
  String get onbPermAllReadyTitle => 'Todo listo para avisarte a tiempo';

  @override
  String get onbPermAllReadySub =>
      'Tus notificaciones y alarmas están configuradas correctamente.';

  @override
  String get onbPermQuickTitle => 'Configuración rápida';

  @override
  String get onbPermQuickSub =>
      'Concede los avisos básicos en un toque antes de ajustar opciones del sistema.';

  @override
  String get onbPermRequestBtn => 'Solicitar permisos del sistema';

  @override
  String get onbPermNotifTitle => 'Notificaciones';

  @override
  String get onbPermNotifSub =>
      'Recibe avisos puntuales y botones rápidos para tus tomas.';

  @override
  String get onbPermNotifSubIos =>
      'Recibe avisos puntuales y recordatorios de tus medicamentos.';

  @override
  String get onbPermExactTitle => 'Alarmas exactas';

  @override
  String get onbPermExactSub =>
      'Suena en el minuto exacto sin retrasos del sistema.';

  @override
  String get onbPermBatteryTitle => 'Batería sin restricciones';

  @override
  String get onbPermBatterySub =>
      'Evita que el teléfono silencie MedDue en segundo plano.';

  @override
  String get onbPermFullTitle => 'Avisos a pantalla completa';

  @override
  String get onbPermFullSub =>
      'Enciende la pantalla como un despertador cuando llega una toma.';

  @override
  String get onbPermLaterHint =>
      'Puedes continuar y ajustarlos más tarde desde Opciones.';

  @override
  String get onbPermPillReady => 'Listo';

  @override
  String get onbPermPillEnable => 'Activar';

  @override
  String onbSummaryGreeting(String name) {
    return '¡Todo listo, $name!';
  }

  @override
  String get onbSummarySub =>
      'Toca cualquier fila si quieres ajustar un detalle antes de guardar.';

  @override
  String get onbSummaryRowProfile => 'Perfil';

  @override
  String get onbSummaryRowPurpose => 'Propósito';

  @override
  String get onbSummaryRowStyle => 'Estilo';

  @override
  String get onbSummaryRowCalendar => 'Calendario';

  @override
  String get onbSummaryRowTheme => 'Tema';

  @override
  String get onbSummaryRowAlerts => 'Alertas';

  @override
  String get onbSummaryRowPerms => 'Permisos';

  @override
  String get onbSummaryPrivate => 'Privado';

  @override
  String get onbSummaryVisible => 'Visible';

  @override
  String get onbSummaryPermsPending => 'Pendientes por activar';

  @override
  String get onbSummaryPermsActive => 'Todos activos';

  @override
  String get onbSummaryPermWarn =>
      'Hay permisos de alerta pendientes. Toca aquí para activarlos cuando quieras.';

  @override
  String get onbSummaryAnimalsPrefix => 'Animales';

  @override
  String get onbSummaryCaregiverPrefix => 'Cuidador';

  @override
  String get onbMockPlanToday => 'Aquí está tu plan para este día';

  @override
  String get onbMockSampleDate => 'Jueves, 22 de oct';

  @override
  String get onbMockSampleDateShort => 'Jue, 22 de octubre';

  @override
  String get onbMockSampleMonth => 'octubre de 2026';

  @override
  String get onbMockDaySummary => 'Resumen del día';

  @override
  String get onbMockStatPend => 'PEND.';

  @override
  String get onbMockStatTaken => 'TOMADAS';

  @override
  String get onbMockStatAdh => 'ADHER.';

  @override
  String get onbMockDosesOfDay => 'Dosis del día';

  @override
  String get onbMockMedsOfDay => 'Medicamentos del día';

  @override
  String get onbMockDoseProgress => '3 de 5 dosis';

  @override
  String get onbMockDoseDetail1 => 'Cada 8h • 1 Emulsión';

  @override
  String get onbMockDoseDetail2 => 'Cada 8h • 1 Sobre';

  @override
  String get onbMockOverallPerf => 'Tu desempeño general';

  @override
  String get onbMockDoseRatio => '211 / 337 dosis';

  @override
  String get onbMockOnTimeDesc => 'Dosis tomadas a tiempo';

  @override
  String get onbMockClinicalGoal => 'Meta clínica: 80%';

  @override
  String get onbMockCapTaken => '63% a tiempo';

  @override
  String get onbMockCapMissed => '33% sin tomar';

  @override
  String get onbMockCapSnoozed => 'Pospuestas';

  @override
  String get onbMockCapNotified => 'Por confirmar';

  @override
  String get onbMockZeroDays => '0 días';

  @override
  String get onbMockNoStreak => 'Sin racha';

  @override
  String get onbMockMorningMiss => 'Olvidos matutinos';

  @override
  String get onbMockViewAnalysis => 'Ver análisis →';

  @override
  String get onbMockIntWeek => 'Sem';

  @override
  String get onbMockIntMonth => 'Mes';

  @override
  String get onbMockIntYear => 'Año';

  @override
  String get onbMockIntAll => 'Todo';

  @override
  String get onbMockNavRx => 'Receta';

  @override
  String get onbMockNavCal => 'Cal.';

  @override
  String get onbMockNavProg => 'Prog.';

  @override
  String get onbMockAlarmBanner => 'ALARMA DE MEDICAMENTO';

  @override
  String get onbMockHiddenTitle => 'Medicamento programado';

  @override
  String get onbMockHiddenSub => 'Oculto por privacidad';

  @override
  String get onbMockMedDetail => '1 tableta • Hora de tu toma';

  @override
  String get onbMockTakeDose => 'Tomar Dosis';

  @override
  String onbMockSnoozeBtn(int minutes) {
    return 'Aplazar ${minutes}m';
  }

  @override
  String get onbMockNow => 'ahora';

  @override
  String get loadingUserData => 'Cargando datos del usuario...';

  @override
  String get registerTermsPrefix =>
      'Al registrarte, podrás personalizar tu experiencia y aceptar los ';

  @override
  String get registerTermsAnd => ' y la ';

  @override
  String registerGoogleUnexpectedError(String error) {
    return 'Error inesperado al registrarse con Google: $error';
  }

  @override
  String get authNoActiveSession => 'No hay ninguna sesión activa.';

  @override
  String authSignInError(String error) {
    return 'Error al iniciar sesión: $error';
  }

  @override
  String authSignUpError(String error) {
    return 'Error al crear la cuenta: $error';
  }

  @override
  String authSignOutError(String error) {
    return 'Error al cerrar sesión: $error';
  }

  @override
  String get authGoogleCancelled =>
      'Inicio de sesión con Google cancelado o sin respuesta.';

  @override
  String get authGoogleReauthCancelled =>
      'Reautenticación con Google cancelada.';

  @override
  String authGoogleReauthError(String error) {
    return 'Error de reautenticación con Google: $error';
  }

  @override
  String get authGoogleNoToken =>
      'No se pudo obtener el token de Google. Verifica Play Services y configuración OAuth/SHA-1 en Firebase.';

  @override
  String get authGoogleDevError =>
      'Google Sign-In rechazado (Error 10 / DEVELOPER_ERROR). Falta registrar la huella SHA-1 o SHA-256 en Firebase Console para com.meditime.app.';

  @override
  String authGoogleUnexpectedError(String error) {
    return 'Error inesperado al iniciar sesión con Google: $error';
  }

  @override
  String authGoogleSignInError(String error) {
    return 'Error al iniciar sesión con Google: $error';
  }

  @override
  String get authGoogleAuthError => 'Error de autenticación con Google';

  @override
  String get authWrongPasswordReauth =>
      'Contraseña incorrecta. Por favor, verifica tus credenciales.';

  @override
  String authDeleteAccountError(String error) {
    return 'Error al eliminar la cuenta: $error';
  }

  @override
  String authDeleteAccountCodeError(String code, String message) {
    return 'Error al eliminar la cuenta ($code): $message';
  }

  @override
  String get authGenericPlatformError => 'Error de plataforma';

  @override
  String get authGenericFailure => 'Fallo de autenticación';

  @override
  String get midiReportTitle => 'Reportar error en Midi';

  @override
  String get midiReportSubtitle =>
      'Tu reporte nos ayuda a mejorar la precisión y seguridad.';

  @override
  String get midiReportQuestion => '¿Qué salió mal?';

  @override
  String get midiReportDetailsLabel => 'Detalles adicionales (opcional)';

  @override
  String get midiReportDetailsHint =>
      'Describe brevemente qué ocurrió o qué esperabas...';

  @override
  String get midiReportSubmitButton => 'Enviar reporte';

  @override
  String get midiReportErrorSnack =>
      'No se pudo enviar el reporte. Verifica tu conexión e inténtalo de nuevo.';

  @override
  String get midiReportSuccessSnack =>
      '¡Gracias! Recibimos tu reporte sobre Midi.';

  @override
  String get midiCatIncorrectInfo => 'Información incorrecta';

  @override
  String get midiCatDoseError => 'Error de dosis / horario';

  @override
  String get midiCatVoiceIssue => 'Problema de voz';

  @override
  String get midiCatAppBug => 'Falla de la app';

  @override
  String get midiCatOther => 'Otro';

  @override
  String get chatBubbleStopTooltip => 'Detener';

  @override
  String get chatBubbleListenTooltip => 'Escuchar';

  @override
  String get chatBubbleStopLabel => 'Detener lectura de voz';

  @override
  String get chatBubbleListenLabel => 'Escuchar respuesta';

  @override
  String get chatBubbleRegenerateTooltip => 'Regenerar';

  @override
  String get chatBubbleRegenerateLabel => 'Regenerar respuesta';

  @override
  String get chatBubbleReportTooltip => 'Reportar error';

  @override
  String get chatBubbleReportLabel => 'Reportar error en respuesta';

  @override
  String get chatBubbleCopiedTooltip => 'Copiado';

  @override
  String get chatBubbleCopyTooltip => 'Copiar';

  @override
  String get chatBubbleCopyLabel => 'Copiar mensaje';

  @override
  String get chatHistoryBackTooltip => 'Volver al chat';

  @override
  String get chatHistoryTooltip => 'Historial';

  @override
  String get chatHistoryTitle => 'Historial de Chats';

  @override
  String get chatHistorySearchHint => 'Buscar en el historial...';

  @override
  String get chatHistoryLoginRequired => 'Inicia sesión para ver tu historial.';

  @override
  String get chatHistoryEmpty => 'No hay chats anteriores.';

  @override
  String get chatHistoryNoMatches => 'No se encontraron coincidencias.';

  @override
  String get chatHistoryUntitled => 'Sin título';

  @override
  String get chatHistoryDeleteTitle => 'Eliminar chat';

  @override
  String get chatHistoryDeleteConfirm =>
      '¿Estás seguro de que quieres eliminar esta conversación?';

  @override
  String get chatHistoryNewChat => 'Nuevo Chat';

  @override
  String get chatMidiSpeaking => 'Midi está hablando...';

  @override
  String chatRecordingStartError(String error) {
    return 'Error al iniciar grabación: $error';
  }

  @override
  String chatTranscribeError(String error) {
    return 'Error al transcribir: $error';
  }

  @override
  String chatSaveError(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get chatErrMissingGroqKey =>
      'Falta configurar la clave de Groq API (--dart-define=GROQ_API_KEY=tu_clave).';

  @override
  String get chatErrInvalidGroqKey =>
      'La clave de Groq no es válida o expiró (Error 401). Verifica tu clave en console.groq.com.';

  @override
  String get chatErrTooLarge =>
      'El mensaje fue demasiado extenso (Error 413). Intenta con una pregunta más corta o inicia una nueva conversación para limpiar el contexto.';

  @override
  String get chatErrRateLimit =>
      'Se alcanzó el límite gratuito temporal de Groq (Error 429). Espera un minuto e inténtalo nuevamente.';

  @override
  String get chatErrModelNotFound =>
      'El modelo de IA solicitado no está disponible temporalmente en tu cuenta de Groq (Error 404).';

  @override
  String get chatErrTimeout =>
      'La respuesta tardó demasiado. Verifica tu conexión a internet e inténtalo de nuevo.';

  @override
  String chatErrGeneric(String error) {
    return 'No fue posible generar una respuesta. Detalle técnico: $error';
  }

  @override
  String get chatQuotaExceededTitle => 'Límite diario alcanzado';

  @override
  String chatQuotaExceededPremium(int limit) {
    return 'Has alcanzado el límite de seguridad de $limit consultas diarias con Midi. Tu cuota se reiniciará automáticamente a las 00:00.';
  }

  @override
  String chatQuotaExceededFree(int freeLimit, int premiumLimit) {
    return 'Has completado tus $freeLimit consultas diarias gratuitas con Midi. Tu cuota se renovará automáticamente a medianoche.\n\nPuedes actualizar a MedDue Premium para disfrutar de hasta $premiumLimit consultas diarias y respuestas prioritarias.';
  }

  @override
  String get chatQuotaUnderstood => 'Entendido';

  @override
  String get chatQuotaViewPremium => 'Ver Planes Premium';

  @override
  String get chatQuotaSourceExpanded =>
      'consultas ampliadas con el asistente de IA Midi';

  @override
  String chatQuotaSourceUpTo(int limit) {
    return 'hasta $limit consultas diarias con el asistente Midi';
  }

  @override
  String get chatLimitsBadgeFree => 'Gratuito';

  @override
  String get chatLimitsTitle => 'Límites de uso y configuración rápida';

  @override
  String get chatLimitsUsedToday => 'Consultas utilizadas hoy';

  @override
  String chatLimitsAvailable(int count) {
    return '$count consultas disponibles';
  }

  @override
  String get chatLimitsResetAt => 'Reinicia a las 00:00';

  @override
  String get chatLimitsUpgradeButton => 'Ampliar límite con Premium';

  @override
  String get chatLimitsStyleLabel => 'Estilo de respuesta';

  @override
  String get chatLimitsVoiceTitle => 'Voz neuronal y velocidad';

  @override
  String get chatLimitsVoiceSubtitle => 'Elige y prueba las voces disponibles';

  @override
  String chatLimitsTooltip(int remaining, int limit) {
    return 'Límites y configuración de Midi ($remaining/$limit disponibles)';
  }

  @override
  String chatBannerPetAssisting(String name, String species, String weight) {
    return 'Modo Mascotas • Asistiendo a $name ($species$weight)';
  }

  @override
  String get chatBannerPetDefaultSpecies => 'Mascota';

  @override
  String chatBannerPetGeneral(int count) {
    return 'Modo Mascotas • Vista General ($count mascotas registradas)';
  }

  @override
  String get chatBannerModeClinical => 'Modo Clínico';

  @override
  String get chatBannerModeCaregiver => 'Modo Cuidador';

  @override
  String chatBannerPatient(String mode, String name, String extra) {
    return '$mode • Paciente: $name$extra';
  }

  @override
  String chatBannerRoomShort(String room) {
    return 'Hab. $room';
  }

  @override
  String chatBannerCaregiverGeneral(String mode, int count) {
    return '$mode • Vista General ($count pacientes a cargo)';
  }

  @override
  String chatWelcomeAnimalProfile(String name, String species) {
    return '¡Hola! Soy Midi, tu asistente veterinario de MedDue 🐾. Te ayudo a organizar los tratamientos de **$name**$species, consultar cuándo finaliza cada medicación, recordar las dosis prescritas por su veterinario y prevenir intoxicaciones con alimentos o fármacos humanos peligrosos. ¿En qué te ayudo hoy?';
  }

  @override
  String chatWelcomeAnimalGeneral(String countText) {
    return '¡Hola! Soy Midi, tu asistente veterinario en la **vista general** 🐾$countText. Te ayudo a supervisar los tratamientos de todas tus mascotas, saber cuándo termina el tratamiento de cada una y cuidar su salud sin confusiones. ¿Sobre qué mascota o dosis deseas consultar?';
  }

  @override
  String chatWelcomeAnimalCount(int count) {
    return ' ($count mascotas registradas)';
  }

  @override
  String chatWelcomeCaregiverProfile(String name, String room) {
    return '¡Hola! Soy Midi, tu asistente de cuidado de MedDue 🩺. Estoy enfocado en los tratamientos y seguridad de **$name**$room. Te asisto verificando dosis según los 5 correctos, alertándote de alergias y consultando cuándo termina cada tratamiento. ¿En qué te colaboro hoy?';
  }

  @override
  String chatWelcomeCaregiverGeneral(String countText) {
    return '¡Hola! Soy Midi, tu asistente de cuidado en la **vista general de pacientes** 🩺$countText. Supervisas múltiples pacientes y te ayudo a organizar sus tomas, revisar qué dosis tocan hoy por paciente y saber cuándo finalizan sus tratamientos. ¿En qué te asisto hoy?';
  }

  @override
  String chatWelcomeCaregiverCount(int count) {
    return ' ($count pacientes asignados)';
  }

  @override
  String get chatDisclaimerAnimal =>
      'Midi no reemplaza la consulta con un médico veterinario colegiado. Ante sospecha de intoxicación por fármacos humanos o emergencias, acude de inmediato a una clínica veterinaria.';

  @override
  String get chatDisclaimerCaregiver =>
      'Midi es un asistente de apoyo al cuidado. La administración de medicamentos debe ser verificada según las prescripciones médicas y la regla de los 5 correctos.';

  @override
  String chatQuickPlanOf(String name) {
    return 'Plan de $name';
  }

  @override
  String get chatQuickDosesSchedules => 'Dosis y horarios';

  @override
  String chatPromptPetActive(String name) {
    return '¿Cuáles son los tratamientos activos de $name?';
  }

  @override
  String get chatQuickWhenEndsShort => 'Días restantes y fin';

  @override
  String chatPromptPetWhenEnds(String name) {
    return '¿Cuándo va a terminar el tratamiento de $name y cuántos días faltan?';
  }

  @override
  String get chatQuickDoseByWeightTitle => 'Dosis por peso';

  @override
  String chatQuickDoseByWeightSub(String name) {
    return 'Cálculo para $name';
  }

  @override
  String chatPromptPetDoseWeight(String name) {
    return '¿Cómo se calculan las dosis por peso para $name y por qué es peligroso asumir dosis humanas?';
  }

  @override
  String get chatQuickToxicDrugsTitle => 'Fármacos tóxicos';

  @override
  String get chatQuickToxicDrugsSub => 'Peligros para mascotas';

  @override
  String get chatPromptToxicDrugs =>
      '¿Qué medicamentos humanos comunes son tóxicos o mortales para perros y gatos?';

  @override
  String get chatQuickTreatmentsTitle => 'Tratamientos';

  @override
  String get chatQuickAllPetsSub => 'Ver todas las mascotas';

  @override
  String get chatPromptAllPetsActive =>
      '¿Cuáles son los tratamientos activos de cada una de mis mascotas?';

  @override
  String get chatQuickWhenTheyEndTitle => '¿Cuándo terminan?';

  @override
  String get chatQuickEndPerPetSub => 'Fin por mascota';

  @override
  String get chatPromptAllPetsWhenEnds =>
      '¿Cuándo finaliza el tratamiento de cada una de mis mascotas y cuántos días le quedan a cada una?';

  @override
  String get chatQuickToxicDrugsDeadlySub => 'Peligros mortales';

  @override
  String get chatQuickForbiddenFoodsTitle => 'Alimentos prohibidos';

  @override
  String get chatQuickForbiddenFoodsSub => 'Comidas y plantas tóxicas';

  @override
  String get chatPromptForbiddenFoods =>
      '¿Qué alimentos y plantas habituales en el hogar son tóxicos para perros y gatos?';

  @override
  String get chatQuickMedsSchedulesSub => 'Medicamentos y horarios';

  @override
  String chatPromptPatientActive(String name) {
    return '¿Cuáles son los tratamientos y horarios programados para $name?';
  }

  @override
  String chatPromptPatientWhenEnds(String name) {
    return '¿Cuándo finaliza el tratamiento de $name y cuántos días le faltan?';
  }

  @override
  String get chatQuickFiveRightsTitle => 'Los 5 correctos';

  @override
  String get chatQuickFiveRightsSub => 'Seguridad en administración';

  @override
  String chatPromptFiveRightsPatient(String name) {
    return 'Recuérdame la regla de los 5 correctos para la administración segura de medicamentos a $name.';
  }

  @override
  String get chatQuickAlertsCareTitle => 'Alertas y cuidados';

  @override
  String get chatQuickAlertsCareSub => 'Alergias y notas';

  @override
  String chatPromptPatientAlerts(String name) {
    return '¿Qué precauciones y posibles alergias debo vigilar con los tratamientos de $name?';
  }

  @override
  String get chatQuickPatientDosesTitle => 'Dosis de pacientes';

  @override
  String get chatQuickTodaySummarySub => 'Resumen de hoy';

  @override
  String get chatPromptPatientsDosesToday =>
      '¿Cuáles son las dosis programadas para hoy agrupadas por paciente?';

  @override
  String get chatQuickEndPerPatientSub => 'Fin de tratamiento por paciente';

  @override
  String get chatPromptPatientsWhenEnds =>
      '¿Cuándo termina el tratamiento de cada paciente y cuántos días restan para cada uno?';

  @override
  String get chatQuickClinicalSafetySub => 'Seguridad clínica';

  @override
  String get chatPromptFiveRightsGeneral =>
      'Recuérdame la regla de los 5 correctos para la administración segura de medicamentos.';

  @override
  String get chatQuickDoseLogTitle => 'Registro de tomas';

  @override
  String get chatQuickPendingPerPatientSub => 'Pendientes por paciente';

  @override
  String get chatPromptPatientsPending =>
      '¿Qué dosis de hoy están marcadas como tomadas o pendientes según cada paciente?';

  @override
  String editTreatScheduleAdjusted(String time) {
    return 'Horario ajustado. Primera toma programada a las $time.';
  }

  @override
  String editTreatUpdateError(String error) {
    return 'Error al actualizar el tratamiento: $error';
  }

  @override
  String get editTreatSectionMed => 'Medicamento';

  @override
  String get editTreatMedNameLabel => 'Nombre del medicamento';

  @override
  String get editTreatPresentationLabel => 'Presentación';

  @override
  String get editTreatSectionDoses => 'Dosis y Horarios';

  @override
  String editTreatDosesPerDay(int count) {
    return '$count dosis al día';
  }

  @override
  String get editTreatDosePerIntakeTitle => 'Dosis por toma';

  @override
  String get editTreatDosePerIntakeSub =>
      'Cantidad administrada en cada horario';

  @override
  String get editTreatFrequencyLabel => 'Frecuencia entre tomas';

  @override
  String editTreatEveryHours(int hours) {
    return 'Cada $hours h';
  }

  @override
  String get editTreatOther => 'Otro';

  @override
  String get editTreatCustomIntervalLabel => 'Intervalo en horas';

  @override
  String get editTreatCustomIntervalHint => 'Ej: 5';

  @override
  String get editTreatCustomIntervalSuffix => 'horas';

  @override
  String get editTreatScheduledHeader => 'Horario de dosis programadas';

  @override
  String get editTreatTapToAdjust => 'Toca para ajustar';

  @override
  String editTreatDoseNumber(int number) {
    return 'Dosis $number';
  }

  @override
  String get editTreatSectionDuration => 'Duración del Tratamiento';

  @override
  String get editTreatContinuousTitle => 'Tratamiento continuo / indefinido';

  @override
  String get editTreatContinuousSub =>
      'Para medicamentos crónicos o sin fecha de término fija';

  @override
  String get editTreatQuantityLabel => 'Cantidad';

  @override
  String get editTreatUnitLabel => 'Unidad';

  @override
  String get editTreatUnitDays => 'Días';

  @override
  String get editTreatUnitMonths => 'Meses';

  @override
  String get editTreatUnitYears => 'Años';

  @override
  String editTreatEndsOn(String date) {
    return 'Finaliza el: $date';
  }

  @override
  String get editTreatDateToday => 'Hoy';

  @override
  String get editTreatDateYesterday => 'Ayer';

  @override
  String get editTreatDateTomorrow => 'Mañana';

  @override
  String get editTreatSectionInventory => 'Control de Inventario';

  @override
  String get editTreatInventoryToggleTitle =>
      'Gestionar inventario de este medicamento';

  @override
  String get editTreatInventoryToggleSub =>
      'Descuenta dosis automáticamente y te alerta si el stock es bajo';

  @override
  String get editTreatInventoryCurrentLabel => 'Cantidad actual';

  @override
  String get editTreatInventoryCurrentHint => 'Ej: 30';

  @override
  String get editTreatInventoryTotalLabel => 'Total por caja';

  @override
  String get editTreatInventoryTotalHint => 'Ej: 60';

  @override
  String get editTreatSectionNotes => 'Notas e Indicaciones Médicas';

  @override
  String get editTreatNotesHint =>
      'Ej: Tomar con las comidas, evitar tomar junto con antiácidos...';

  @override
  String get editTreatSavingButton => 'Guardando...';

  @override
  String get editTreatSaveChangesButton => 'Guardar Cambios';

  @override
  String get instrStep1Title => 'Paso 1: Ingresa los datos del usuario';

  @override
  String get instrStep1Body =>
      'En la pantalla principal, ingresa el nombre del usuario que recibirá la receta. Asegúrate de escribir el nombre completo y correcto del paciente.';

  @override
  String get instrStep2Title => 'Paso 2: Agrega el medicamento';

  @override
  String get instrStep2Body =>
      'En el campo \"Nombre del medicamento\", escribe el nombre del medicamento que se recetará. Puedes ingresar el nombre comercial o el nombre genérico del medicamento.';

  @override
  String get instrStep3Title => 'Paso 3: Selecciona la hora de toma';

  @override
  String get instrStep3Body =>
      'Toca el campo \"Hora de tomar el medicamento\". Se abrirá un selector de tiempo. Ajusta la hora y los minutos en que el paciente debe tomar el medicamento.';

  @override
  String get instrStep4Title => 'Paso 4: Elige el número de dosis';

  @override
  String get instrStep4Body =>
      'En el menú desplegable \"Número de dosis\", selecciona la cantidad de veces al día que el paciente debe tomar el medicamento. Las opciones disponibles generalmente van desde 1 hasta 10 dosis.';

  @override
  String get instrStep5Title => 'Paso 5: Revisa y confirma';

  @override
  String get instrStep5Body =>
      'Revisa cuidadosamente todos los datos ingresados: nombre del usuario, nombre del medicamento, hora de toma y número de dosis. Asegúrate de que toda la información sea correcta y completa.';

  @override
  String get instrStep6Title => 'Paso 6: Agrega la receta';

  @override
  String get instrStep6Body =>
      'Presiona el botón \"Agregar\". La aplicación validará la información ingresada. Si todo está correcto, se mostrará un mensaje de confirmación indicando que la receta se ha agregado correctamente. La nueva receta se guardará y estará disponible para su consulta en la sección de recetas de la aplicación.';

  @override
  String get helpTutorialsInteractiveTitle => 'Tutoriales y Guías Interactivas';

  @override
  String get helpTutorialsInteractiveSubtitle =>
      'Aprende a usar recetas, Modo Cuidador, Veterinaria y funciones Pro.';

  @override
  String get homeTipCatVet => 'VETERINARIA';

  @override
  String get homeTipCatCaregiver => 'MODO CUIDADOR';

  @override
  String get homeTipPetsSelectorTitle => 'Selector de Mascotas y Mi Perfil';

  @override
  String get homeTipPatientsSelectorTitle => 'Selector de Perfil y Pacientes';

  @override
  String get homeTipPetsSelectorDesc =>
      'Alterna con un toque entre tus mascotas, Vista General o Mi Perfil (Mis Recetas).';

  @override
  String get homeTipPatientsSelectorDesc =>
      'Alterna con un toque entre Mi Perfil (Mis Recetas), Vista General o cada familiar/paciente.';

  @override
  String get selectPatient => 'Seleccionar Paciente';

  @override
  String get tutorialCtaStartTour => 'Iniciar recorrido en pantalla';

  @override
  String get tutorialCtaManagePatients => 'Gestionar Pacientes';

  @override
  String get tutorialCtaViewProFamily => 'Ver MedDue Pro Familiar';

  @override
  String get tutorialCtaSourceCaregiver =>
      'el Modo Cuidador Familiar y alertas';

  @override
  String get tutorialCtaManagePets => 'Gestionar Mascotas';

  @override
  String get tutorialCtaViewPetPlans => 'Ver Planes con Mascotas';

  @override
  String get tutorialCtaSourceAnimal => 'el Modo Mascotas y Veterinaria';

  @override
  String get tutorialCtaManageMyPlan => 'Gestionar mi plan';

  @override
  String get tutorialCtaExplorePro => 'Explorar MedDue Pro';

  @override
  String get selectorTabFamily => 'Familia';

  @override
  String get selectorTabPets => 'Mascotas';

  @override
  String get selectorSearchPetHint => 'Buscar mascota, especie o box...';

  @override
  String get selectorSearchPatientHint => 'Buscar paciente o habitación...';

  @override
  String get selectorMyProfileTitle => 'Mi Perfil (Mis Recetas)';

  @override
  String get selectorMyProfileSub =>
      'Mis medicamentos y recordatorios personales';

  @override
  String get selectorAllPetsTitle => 'Todas las mascotas';

  @override
  String get selectorAllPetsSub => 'Ver el plan de todas tus mascotas';

  @override
  String get selectorAllPatientsSub => 'Ver el plan de todos tus pacientes';

  @override
  String get selectorSectionPets => 'MASCOTAS Y ANIMALES';

  @override
  String get selectorSectionPatients => 'PACIENTES';

  @override
  String get selectorSortAZ => 'Nombre (A-Z)';

  @override
  String get selectorSortZA => 'Nombre (Z-A)';

  @override
  String get selectorNoPetsFound => 'No se encontraron mascotas';

  @override
  String get selectorNoPatientsFound => 'No se encontraron pacientes';

  @override
  String get selectorDosesToday => 'Dosis hoy';

  @override
  String get selectorManagePetsTitle => 'Gestionar mascotas y animales';

  @override
  String get selectorManagePatientsTitle => 'Gestionar pacientes';

  @override
  String get selectorManagePetsSub => 'Agregar, editar o dar de alta mascotas';

  @override
  String get selectorManagePatientsSub =>
      'Agregar, editar o eliminar pacientes';

  @override
  String get pharmTitle => 'Localizador de Farmacias';

  @override
  String get pharmLocDialogTitle => 'Uso de Ubicación';

  @override
  String get pharmLocDialogIntro =>
      'MedDue solicita acceso a la ubicación de tu dispositivo mientras usas el Localizador de Farmacias para:';

  @override
  String get pharmLocDialogBullets =>
      '• Detectar tu posición actual y posicionarte en el mapa.\n• Buscar y calcular la distancia hacia farmacias, boticas y centros de salud cercanos.';

  @override
  String get pharmLocDialogPrivacyTitle => '🔒 Compromiso de Privacidad:';

  @override
  String get pharmLocDialogPrivacyBullets =>
      '• Tu ubicación no se almacena en nuestros servidores ni en bases de datos externas.\n• No se recopila ubicación en segundo plano.\n• No se comparte con redes publicitarias ni terceros.';

  @override
  String get pharmLocNotNow => 'Ahora no';

  @override
  String get pharmLocContinue => 'Entendido y Continuar';

  @override
  String get pharmErrGpsOff =>
      'Los servicios de ubicación (GPS) están desactivados en tu dispositivo. Por favor actívalos.';

  @override
  String get pharmErrPermRequired =>
      'Se requiere permiso de ubicación para mostrarte farmacias cercanas.';

  @override
  String get pharmErrPermDenied =>
      'Activa el permiso de ubicación para buscar farmacias cercanas.';

  @override
  String get pharmErrPermForever =>
      'El permiso de ubicación fue denegado permanentemente. Actívalo desde ajustes.';

  @override
  String get pharmErrNoLocation =>
      'No fue posible obtener tu ubicación actual.';

  @override
  String pharmErrLoadFailed(String error) {
    return 'No fue posible cargar el localizador: $error';
  }

  @override
  String get pharmErrOpenMaps => 'No se pudo abrir la aplicación de mapas.';

  @override
  String get pharmErrMapLoad => 'No se pudo cargar el mapa.';

  @override
  String get pharmRadiusLabel => 'Radio:';

  @override
  String get pharmRetry => 'Reintentar';

  @override
  String get pharmOpenSettings => 'Abrir ajustes';

  @override
  String get pharmEmptyRadius =>
      'No se encontraron farmacias dentro del radio seleccionado.';

  @override
  String get pharmFoundTitle => 'Farmacias encontradas';

  @override
  String get rxCardSavedTitle => 'Receta Guardada';

  @override
  String get rxCardExtractedTitle => 'Datos Extraídos de la Receta';

  @override
  String get rxCardPetPatientLabel => 'Mascota / Paciente';

  @override
  String get rxCardPetToTreatLabel => 'Paciente / Mascota a tratar';

  @override
  String get rxCardAssignedPatientLabel => 'Paciente asignado';

  @override
  String get rxCardPersonalMe => 'Mi Perfil Personal (Yo)';

  @override
  String get rxCardMedNameLabel => 'Nombre del Medicamento';

  @override
  String get rxCardDosePerIntake => 'Dosis por toma';

  @override
  String get rxCardIntervalHours => 'Intervalo (horas)';

  @override
  String get rxCardDurationDays => 'Duración (días)';

  @override
  String get rxCardExtraNotes => 'Notas adicionales';

  @override
  String get rxCardValidationName => 'El nombre del medicamento es requerido.';

  @override
  String get rxCardValidationPositive =>
      'La dosis, el intervalo y la duración deben ser mayores a 0.';

  @override
  String get rxCardConfirmSave => 'Confirmar y Guardar';

  @override
  String adhCardPeriodToday(String date) {
    return '$date (Hoy)';
  }

  @override
  String adhCardPeriodThisMonth(String range) {
    return '$range (Mes en curso)';
  }

  @override
  String adhCardPeriodThisYear(String year) {
    return '$year (Año en curso)';
  }

  @override
  String adhCardPeriodLastDays(String range, int days) {
    return '$range (Últimos $days días)';
  }

  @override
  String get adhCardGreatConsistency => '¡Gran constancia!';

  @override
  String get adhCardNoOmissions =>
      'No presentas omisiones registradas en el período evaluado.';

  @override
  String get adhCardMostMissedMorning => 'Mayor omisión: Mañana';

  @override
  String get adhCardTipMorning => 'Tip: Deja tu pastillero cerca del desayuno.';

  @override
  String get adhCardMostMissedAfternoon => 'Mayor omisión: Tarde';

  @override
  String get adhCardTipAfternoon =>
      'Tip: Activa recordatorios extra en ese horario.';

  @override
  String get adhCardMostMissedNight => 'Mayor omisión: Noche';

  @override
  String get adhCardTipNight => 'Tip: Alarma 15 min antes de dormir.';

  @override
  String get adhCardMostMissedEarly => 'Mayor omisión: Madrugada';

  @override
  String get adhCardTipEarly =>
      'Tip: Ajusta horarios para no interrumpir el sueño.';

  @override
  String get adhCardRoomToImprove => 'Oportunidad de mejora';

  @override
  String adhCardPendingCount(int count) {
    return 'Registras $count dosis pendientes o no confirmadas en este período.';
  }

  @override
  String get adhCardLoginRequired => 'Inicia sesión para ver tu progreso.';

  @override
  String get adhCardEmptyActive =>
      'Aún no tienes medicamentos activos registrados para calcular tu progreso de adherencia.';

  @override
  String get adhCardTitle => 'Reporte de Adherencia';

  @override
  String get adhCardBadgeGood => '✓ Buena';

  @override
  String get adhCardBadgeFair => '⚠ Mejorable';

  @override
  String get adhCardTaken => 'Tomadas';

  @override
  String get adhCardMissed => 'Omitidas';

  @override
  String get adhCardNotified => 'Notificadas';

  @override
  String get adhCardScheduled => 'Programadas';

  @override
  String get adhCardBreakdownTitle => 'Desglose por tratamiento';

  @override
  String adhCardBreakdownStats(int taken, int missed, int notified) {
    return 'Tomadas $taken · Omitidas $missed · Notif. $notified';
  }

  @override
  String get adhCardRecentHistory => 'Historial reciente';

  @override
  String get adhCardStatusTaken => 'Tomada';

  @override
  String get adhCardStatusMissed => 'Omitida';

  @override
  String get adhCardStatusNotified => 'Notificada';

  @override
  String get adhCardStatusPending => 'Pendiente';

  @override
  String get adhCardBannerGood =>
      '¡Excelente trabajo! Mantén esta constancia con tus medicamentos.';

  @override
  String get adhCardBannerFair =>
      'Tu adherencia puede mejorar. Intenta activar recordatorios 15 min antes de cada dosis.';

  @override
  String get adhCardTapFooter =>
      'Toca para ver el reporte completo y tendencias';

  @override
  String get chatRxAnalyzedPrompt =>
      'He analizado tu receta. Por favor, confirma los datos extraídos para poder guardarla:';

  @override
  String get chatRxExtractFailed =>
      'No logré extraer la información de la receta. Por favor, asegúrate de que la foto sea clara e inténtalo de nuevo, o escribe los datos.';

  @override
  String get chatAdhIntroToday => 'del día de hoy';

  @override
  String get chatAdhIntroMonth => 'del mes en curso';

  @override
  String get chatAdhIntroYear => 'del año en curso';

  @override
  String get chatAdhIntroPeriod => 'del período consultado';

  @override
  String chatAdhIntroMessage(String period) {
    return 'Aquí tienes tu reporte de adherencia $period con el progreso de tus tratamientos y dosis:';
  }

  @override
  String get chatReportLoginRequired =>
      'Inicia sesión para poder enviar reportes.';

  @override
  String chatDoseBulkUpdated(int count, String profile, String status) {
    return '¡Se actualizaron **$count** dosis de tus medicamentos activos$profile a **$status** con éxito!';
  }

  @override
  String get chatDoseNoneFound =>
      'No encontré ninguna dosis programada o pendiente cercana para actualizar.';

  @override
  String chatDoseMedNotFound(String med) {
    return 'No se encontró el medicamento \"$med\".';
  }

  @override
  String chatDoseNoneForMed(String med, String profile) {
    return 'No encontré ninguna dosis pendiente o programada cercana para **$med**$profile.';
  }

  @override
  String chatDoseBulkUpdatedMed(
    int count,
    String med,
    String profile,
    String status,
  ) {
    return '¡Se actualizaron **$count** dosis de **$med**$profile a **$status** con éxito!';
  }

  @override
  String chatDoseSnoozed(String med, String profile, int minutes) {
    return '¡Dosis de **$med**$profile aplazada por **$minutes minutos** con éxito!';
  }

  @override
  String chatDoseMarked(String med, String profile, String status) {
    return '¡Dosis de **$med**$profile marcada como **$status** con éxito!';
  }

  @override
  String chatDoseLowStockWarn(int remaining) {
    return '\n⚠️ *Advertencia: Stock bajo de este medicamento. Te quedan $remaining dosis.*';
  }

  @override
  String chatDoseUpdateError(String error) {
    return 'No pude realizar la acción de actualización: $error';
  }

  @override
  String get chatInteractionFallback =>
      'Se ha detectado una posible interacción medicamentosa.';

  @override
  String get chatSavingTreatmentDialog => 'Guardando tratamiento en MedDue...';

  @override
  String chatTreatmentSavedAnimal(String med, String name) {
    return '¡Tratamiento de **$med** asignado y registrado para **$name** 🐾! Las alarmas y dosis han quedado programadas.';
  }

  @override
  String chatTreatmentSavedCaregiver(String med, String name) {
    return '¡Tratamiento de **$med** asignado con éxito a **$name** 🩺! Las alertas de administración están activas.';
  }

  @override
  String chatTreatmentSavedPersonal(String med) {
    return '¡Tratamiento de **$med** agregado con éxito a tu cuenta de MedDue! Las alarmas y notificaciones han sido configuradas.';
  }

  @override
  String get evoDetailsSubtitle => 'Detalle de cumplimiento por periodo';

  @override
  String get evoKpiAverage => 'Promedio';

  @override
  String get evoKpiHighest => 'Mayor';

  @override
  String get evoKpiLowest => 'Menor';

  @override
  String get evoBreakdownTitle => 'Desglose por fecha / periodo';

  @override
  String get evoEmptyPeriod => 'No hay datos registrados en este periodo.';

  @override
  String get evoNoDoses => 'Sin dosis';

  @override
  String evoDosesTakenRatio(int taken, int total) {
    return '$taken de $total dosis tomadas';
  }

  @override
  String get evoZeroScheduled => '0 dosis programadas';

  @override
  String evoMissedShort(int count) {
    return '$count omitidas ';
  }

  @override
  String evoNotifiedShort(int count) {
    return '$count notif. ';
  }

  @override
  String evoSnoozedShort(int count) {
    return '$count aplaz.';
  }

  @override
  String get histSheetTitle => 'Historial de tomas';

  @override
  String histDosesRecorded(int count) {
    return '$count dosis registradas';
  }

  @override
  String get histFilterAllF => 'Todas';

  @override
  String get histFilterAllM => 'Todos';

  @override
  String get histFilterTaken => 'Tomadas';

  @override
  String get histFilterMissed => 'Omitidas';

  @override
  String get histFilterNotified => 'Notificadas';

  @override
  String get histFilterSnoozed => 'Aplazadas';

  @override
  String get histEmptyFilter => 'No hay tomas registradas con este filtro.';

  @override
  String get histStatusSnoozed => 'Aplazada';

  @override
  String breakdownCountPeriod(int count) {
    return '$count tratamientos en este período';
  }

  @override
  String get breakdownTierHigh => 'Alta (≥80%)';

  @override
  String get breakdownTierMedium => 'Media (50-79%)';

  @override
  String get breakdownTierLow => 'Baja (<50%)';

  @override
  String get breakdownSearchHint => 'Buscar medicamento...';

  @override
  String get breakdownEmptyFilter =>
      'No hay tratamientos registrados con este filtro.';

  @override
  String get streakMilestone7 => 'Semana Impecable';

  @override
  String get streakMilestone14 => 'Hábito de Hierro';

  @override
  String get streakMilestone30 => 'Mes Perfecto';

  @override
  String get streakMilestoneMastery => 'Maestría Clínica';

  @override
  String get streakBadgeActive => 'RACHA ACTIVA';

  @override
  String get streakBadgeNone => 'SIN RACHA';

  @override
  String streakDaysHeadline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DÍAS',
      one: '1 DÍA',
    );
    return '$_temp0';
  }

  @override
  String get streakMsgOnFire => '¡Tu racha está que arde!';

  @override
  String get streakMsgStarted => '¡Constancia encendida!';

  @override
  String get streakMsgZero => '¡Hoy es el día ideal para iniciar tu racha!';

  @override
  String get streakBodyMotivation =>
      'Tomar cada medicamento a tiempo fortalece tu salud y crea una disciplina de bienestar duradera.';

  @override
  String get streakWeekChainTitle => 'Cadena de esta semana';

  @override
  String streakWeekCompleted(int done) {
    return '$done/7 completados';
  }

  @override
  String streakNextMilestone(String name, int days) {
    return 'Próxima meta: $name ($days días)';
  }

  @override
  String streakDaysRemaining(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltan $days días consecutivos para desbloquearlo',
      one: 'Falta 1 día consecutivo para desbloquearlo',
    );
    return '$_temp0';
  }

  @override
  String get streakGoalAchieved => '¡Meta superada con honores!';

  @override
  String get streakContinueBtn => '¡CONTINUAR!';

  @override
  String get rolePersonal => 'Personal';

  @override
  String get roleFamily => 'Familiar';

  @override
  String get roleCaregiver => 'Cuidador';

  @override
  String get rolePets => 'Mascotas';

  @override
  String get roleVeterinarian => 'Veterinario';

  @override
  String get roleAssistant => 'Auxiliar';

  @override
  String get roleReception => 'Recepción';

  @override
  String get roleDoctor => 'Médico';

  @override
  String get roleNurse => 'Enfermero/a';

  @override
  String get roleCoordinator => 'Coordinador';

  @override
  String get genCgLoginRequired => 'Inicia sesión para ver las recetas.';

  @override
  String get genCgEmptyPets =>
      'No tienes mascotas registradas. Agrega una desde el selector.';

  @override
  String get genCgEmptyPatients =>
      'No tienes pacientes asignados. Agrega uno desde el menú desplegable.';

  @override
  String get genCgLoadError => 'Ocurrió un error al cargar las recetas.';

  @override
  String get genCgNoData => 'No hay datos disponibles.';

  @override
  String get genCgTitle => 'Vista General';

  @override
  String get genCgSubtitlePets => 'Tratamientos de todas las mascotas';

  @override
  String get genCgSubtitlePatients => 'Medicamentos de todos los pacientes';

  @override
  String get genCgUpcomingPets => 'Próximas dosis (Todas las mascotas)';

  @override
  String get genCgUpcomingAll => 'Próximas dosis (Todos)';

  @override
  String get genCgDayPets => 'Dosis del día (Todas las mascotas)';

  @override
  String get genCgDayAll => 'Dosis del día (Todos)';

  @override
  String get genCgNoDosesTodayPets =>
      'No hay dosis programadas para hoy en ninguna mascota.';

  @override
  String get genCgNoDosesTodayPatients =>
      'No hay dosis programadas para hoy en ningún paciente.';

  @override
  String get genCgNoDosesDayPets =>
      'No hay dosis programadas para este día en ninguna mascota.';

  @override
  String get genCgNoDosesDayPatients =>
      'No hay dosis programadas para este día en ningún paciente.';

  @override
  String genCgDoseLine(int amount, String form) {
    return 'Dosis: $amount $form';
  }

  @override
  String get genCgConfirmDoseTitle => 'Confirmar dosis';

  @override
  String genCgConfirmDoseBody(String med, String name) {
    return '¿Marcar la dosis de $med de $name como tomada?';
  }

  @override
  String get genCgDoseMarkedTaken => 'Dosis marcada como tomada.';

  @override
  String get genCgMarkAsTakenBtn => 'Marcar como tomada';

  @override
  String get calDoseOptionsTitle => 'Opciones de la Dosis';

  @override
  String calLowStockSnack(int count) {
    return 'Stock bajo: te quedan $count dosis';
  }

  @override
  String get calMarkTakenSub => 'Descuenta del inventario automáticamente';

  @override
  String get calMarkMissedTitle => 'Marcar como omitida';

  @override
  String get calMarkMissedSub =>
      'No descontará inventario pero registrará la omisión';

  @override
  String get calDoseMarkedMissed => 'Dosis marcada como omitida.';

  @override
  String get calSnoozeTitle => 'Aplazar dosis';

  @override
  String get calSnoozeSub => 'Pospone la toma 10, 15, 30 o 60 minutos';

  @override
  String get calSnoozePrompt =>
      'Selecciona cuánto tiempo deseas posponer la toma:';

  @override
  String get calSnoozeOneHour => '+1 hora';

  @override
  String calDoseSnoozedSnack(int minutes) {
    return 'Dosis aplazada por $minutes minutos.';
  }

  @override
  String get calEditTreatmentTitle => 'Editar tratamiento';

  @override
  String get calEditTreatmentSub =>
      'Modificar solo esta dosis o el tratamiento completo';

  @override
  String get calDeleteTreatmentTitle => 'Eliminar tratamiento';

  @override
  String get calDeleteTreatmentSub =>
      'Remueve este tratamiento y todas sus alarmas';

  @override
  String get calConfirmDeleteTitle => 'Confirmar eliminación';

  @override
  String get calConfirmDeleteBody =>
      '¿Estás seguro de que deseas eliminar este tratamiento?';

  @override
  String get calTreatmentDeletedSnack => 'Tratamiento eliminado.';

  @override
  String get calWhatToEditTitle => '¿Qué deseas editar?';

  @override
  String get calEditOnlyThisDoseTitle => 'Editar solo esta dosis';

  @override
  String calEditOnlyThisDoseSub(String time) {
    return 'Cambiar la hora programada para esta toma ($time)';
  }

  @override
  String get calEditFullTreatmentTitle => 'Editar tratamiento completo';

  @override
  String get calEditFullTreatmentSub =>
      'Modificar medicamento, horarios, duración e inventario';

  @override
  String get indefInfoTitle => 'Tratamiento Indefinido';

  @override
  String get indefInfoBody =>
      'Este tratamiento se ejecutará de forma continua hasta que lo marques como completado o lo elimines.';

  @override
  String get indefInfoBullets =>
      '• Las dosis se generan automáticamente según sea necesario\n• Puedes pausar o detener el tratamiento en cualquier momento\n• El calendario mostrará las dosis mes a mes para mejor rendimiento';

  @override
  String get stateErrorGeneric =>
      'Ocurrió un error inesperado. Por favor, intenta de nuevo.';

  @override
  String get stateEmptyGeneric => 'No se encontraron datos.';

  @override
  String patientRxTitle(String email) {
    return 'Recetas de $email';
  }

  @override
  String get patientRxLoadError =>
      'Ocurrió un error al cargar las recetas del paciente.';

  @override
  String get patientRxEmptyMeds =>
      'El paciente aún no tiene medicamentos registrados.';

  @override
  String get patientRxEmptyFuture =>
      'El paciente no tiene dosis futuras programadas.';

  @override
  String patientRxSubtitle(int amount, String form, String time) {
    return 'Dosis: $amount $form\nPróxima toma: $time';
  }

  @override
  String get guardMoreTreatments => 'más de 3 tratamientos a la vez';

  @override
  String get guardPetProfiles =>
      'perfiles de mascotas (Pro Personal, Familiar o Veterinarias)';

  @override
  String get guardPatientProfiles =>
      'perfiles de pacientes (Pro Familiar, Clínicas u Hospitales)';

  @override
  String get guardExportPdf =>
      'la exportación de reportes en PDF para el médico';

  @override
  String get guardVoiceAssistant =>
      'el asistente por voz con Inteligencia Artificial';

  @override
  String get guardCaregiverMode =>
      'el Modo Cuidador (planes Familiar, Clínicas u Hospitales)';

  @override
  String get guardCaregiverClinical =>
      'el Modo Cuidador Clínico / Hospitalario';

  @override
  String get guardAnimalMode =>
      'el Modo Animales (Pro Personal, Familiar o Veterinarias)';

  @override
  String get guardAnimalClinic => 'el Modo Clínica Veterinaria';

  @override
  String reportsDaysRangeShort(int start, int end) {
    return 'Días $start-$end';
  }

  @override
  String reportsDaysRangeFull(int start, int end, String month) {
    return 'Días $start al $end de $month';
  }

  @override
  String get chatRateLimitWait =>
      'Por favor, espera un momento antes de enviar otra consulta.';

  @override
  String get alarmDoseRecorded => '¡Dosis registrada!';

  @override
  String get chatMidiNamePersonal => 'Midi';

  @override
  String get chatMidiNamePatients => 'Midi Pacientes';

  @override
  String get chatMidiNameVet => 'Midi Veterinario';

  @override
  String chatHeaderOverviewPatients(int count) {
    return 'Vista general • $count pacientes';
  }

  @override
  String chatHeaderOverviewPets(int count) {
    return 'Vista general • $count mascotas';
  }

  @override
  String get notifChannelDosesName => 'MedDue Recordatorios de Dosis';

  @override
  String get notifChannelDosesDesc =>
      'Canal para recordatorios de dosis de medicamentos.';

  @override
  String get notifChannelActiveName => 'MedDue Dosis Activas';

  @override
  String get notifChannelActiveDesc =>
      'Canal para notificaciones de dosis que requieren acción del usuario.';

  @override
  String get notifChannelSnoozeName => 'MedDue Dosis Aplazadas';

  @override
  String get notifChannelSnoozeDesc => 'Canal para recordatorios aplazados.';

  @override
  String get notifChannelAlarmName => 'MedDue Alarma Despertador';

  @override
  String get notifChannelAlarmDesc =>
      'Canal de máxima prioridad para alarmas sonoras continuas de medicamentos.';

  @override
  String get notifSummaryDoses => 'MedDue Dosis';

  @override
  String get notifSummaryAlarm => 'MedDue Alarma';

  @override
  String get notifSummarySnoozed => 'MedDue Aplazado';

  @override
  String get notifMissedDefaultPet => 'tu mascota';

  @override
  String get notifMissedDefaultFamily => 'Tu familiar';

  @override
  String notifMissedAnimalTitle(String name) {
    return '⚠️ Dosis pendiente para $name';
  }

  @override
  String notifMissedHumanTitle(String name) {
    return '⚠️ $name aún no ha marcado su dosis';
  }

  @override
  String notifMissedAnimalBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  ) {
    return 'Pasaron $minutes min desde las $time ($med • $dose $presentation). Confirma si ya se le administró.';
  }

  @override
  String notifMissedHumanBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  ) {
    return 'Pasaron $minutes min desde las $time ($med • $dose $presentation). Puedes marcarla o avisarle.';
  }

  @override
  String notifMissedFallbackTitle(String med) {
    return '⚠️ Dosis pendiente: $med';
  }

  @override
  String get notifMissedFallbackBody =>
      'Confirma si ya se administró la dosis.';

  @override
  String notifMissedFallbackProfileBody(String med) {
    return 'Revisa si ya se administró $med.';
  }

  @override
  String get notifFallbackMedName => 'Medicamento';

  @override
  String get notifEmergencyBody => 'Confirma tu dosis en la aplicación.';

  @override
  String get notifSnoozeAlarmTitle => '¡ALARMA APLAZADA!';

  @override
  String get notifSnoozeReminderTitle => 'Recordatorio Aplazado';

  @override
  String notifSnoozeBody(String time) {
    return 'Es hora de tomar tu dosis de las $time';
  }

  @override
  String get notifFallbackTakeMed => 'Hora de tomar tu medicamento.';

  @override
  String notifFallbackGiveDoseTo(String name) {
    return 'Suministrar dosis a $name.';
  }

  @override
  String notifFallbackGiveDoseDetail(
    String dose,
    String presentation,
    String name,
  ) {
    return 'Suministrar $dose $presentation a $name.';
  }

  @override
  String get notifFallbackConfirmDose =>
      'Por favor, confirma si tomaste tu dosis.';

  @override
  String get notifOfflineTitle => 'Acción registrada';

  @override
  String get notifOfflineTaken => 'Dosis marcada como tomada (sin conexión)';

  @override
  String get notifOfflineSkipped => 'Dosis omitida (sin conexión)';

  @override
  String get notifOfflineSnoozed => 'Dosis aplazada (sin conexión)';

  @override
  String get notifOfflineProcessed => 'Acción procesada (sin conexión)';

  @override
  String notifOfflineSyncLater(String message) {
    return '$message. Se sincronizará cuando tengas conexión.';
  }

  @override
  String get notifTestTitle => 'PRUEBA: Notificación de Prueba';

  @override
  String get notifTestBody => 'Presiona un botón para probar el callback';

  @override
  String get notifTestCallbackTitle => 'Test Callback';

  @override
  String get notifTestCallbackBody => 'Toca esta notificación para probar';

  @override
  String get notifTestAction => 'Probar';
}
