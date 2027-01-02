// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'MedDue';

  @override
  String get commonAccept => 'Aceitar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonError => 'Erro';

  @override
  String get commonSuccess => 'Sucesso';

  @override
  String get commonLoading => 'Carregando...';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get commonOptional => 'Opcional';

  @override
  String get navHome => 'Início';

  @override
  String get navCalendar => 'Calendário';

  @override
  String get navMedications => 'Medicamentos';

  @override
  String get navPrescription => 'Receita';

  @override
  String get navProgress => 'Progresso';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navChatBot => 'Midi Chat';

  @override
  String get appBarProgress => 'Meu Progresso';

  @override
  String get appBarCalendar => 'Calendário';

  @override
  String get appBarMedications => 'Medicamentos';

  @override
  String get appBarProfile => 'Meu Perfil';

  @override
  String get appBarAdherenceReport => 'Relatório de Adesão';

  @override
  String get appBarHelp => 'Ajuda e Suporte';

  @override
  String get drawerCaregiverMode => 'Modo Cuidador';

  @override
  String get drawerSectionMain => 'PRINCIPAL';

  @override
  String get drawerProfile => 'Meu Perfil';

  @override
  String get drawerProfileSubtitle => 'Ver e editar suas informações';

  @override
  String get drawerAdherenceReport => 'Relatório de Adesão';

  @override
  String get drawerAdherenceReportSubtitle => 'Estatísticas e relatórios';

  @override
  String get drawerOptions => 'Opções';

  @override
  String get drawerOptionsSubtitle => 'Configurações do aplicativo';

  @override
  String get drawerSectionHelp => 'AJUDA';

  @override
  String get drawerHelp => 'Ajuda';

  @override
  String get drawerHelpSubtitle => 'Central de ajuda e suporte';

  @override
  String get drawerTutorial => 'Tutorial';

  @override
  String get drawerTutorialSubtitle => 'Guias e dicas de uso';

  @override
  String get drawerChatbot => 'Midi';

  @override
  String get drawerChatbotSubtitle => 'Assistente inteligente';

  @override
  String get drawerSectionManage => 'GESTÃO';

  @override
  String get drawerManagePatients => 'Gerenciar Pacientes';

  @override
  String get drawerManagePatientsSubtitle => 'Adicionar, editar ou excluir';

  @override
  String get drawerCaregiverSettings => 'Configurações do Cuidador';

  @override
  String get drawerCaregiverSettingsSubtitle => 'Preferências do modo cuidador';

  @override
  String get drawerLogout => 'Sair';

  @override
  String get drawerLogoutSubtitle => 'Encerrar sessão';

  @override
  String get optionsTitle => 'Opções';

  @override
  String get optionsAccessibility => 'Acessibilidade';

  @override
  String get optionsAccessibilitySubtitle =>
      'Oculta opções secundárias e foca apenas no mais importante.';

  @override
  String get optionsAppearance => 'Design e Aparência';

  @override
  String get optionsAppearanceSubtitle =>
      'Personalize a aparência do app ao seu gosto.';

  @override
  String get optionsNotifications => 'Notificações e Alarmes';

  @override
  String get optionsNotificationsSubtitle =>
      'Configure como deseja receber seus lembretes.';

  @override
  String get optionsPermissions => 'Permissões';

  @override
  String get optionsPermissionsSubtitle =>
      'Notificações, tela cheia, alarmes exatos e bateria sempre à mão.';

  @override
  String get voiceAlarmCardTitle => 'Alarme por Voz';

  @override
  String get voiceAlarmCardSubtitle =>
      'Lê em voz alta o medicamento e a pessoa quando o alarme tocar. Ideal para idosos e famílias.';

  @override
  String get voiceAlarmEnableTitle => 'Ativar alarme falado';

  @override
  String get voiceAlarmIncludeNameTitle => 'Dizer o nome da pessoa';

  @override
  String get voiceAlarmIncludeDoseTitle => 'Dizer a dose a tomar';

  @override
  String get voiceAlarmSpeakOnBannerTitle =>
      'Falar também na notificação flutuante';

  @override
  String get voiceAlarmIncludeLocationTitle => 'Dizer quarto / localização';

  @override
  String get voiceAlarmRepeatTitle => 'Repetir aviso de voz';

  @override
  String get voiceAlarmRepeatIntervalTitle => 'Intervalo de repetição';

  @override
  String get voiceAlarmVoiceTitle => 'Voz do alarme';

  @override
  String get voiceAlarmVoiceSystemDefault => 'Padrão do sistema';

  @override
  String get voiceAlarmPreviewButton => 'Ouvir exemplo';

  @override
  String get voiceAlarmStopPreviewButton => 'Parar exemplo';

  @override
  String get voiceAlarmProLockedSubtitle =>
      'Disponível nos planos Pro e Família. Toque para ver planos.';

  @override
  String get permissionsRefreshTooltip => 'Atualizar status';

  @override
  String permissionsSummaryReady(String count) {
    return 'Tudo pronto ($count de 4 ativos)';
  }

  @override
  String get permissionsSummaryReadySubtitle =>
      'O MedDue pode tocar em tela cheia sem interrupções.';

  @override
  String permissionsSummaryPending(String count) {
    return '$count de 4 permissões ativas';
  }

  @override
  String get permissionsSummaryPendingSubtitle =>
      'Ative as permissões pendentes para garantir seus alarmes.';

  @override
  String get permissionsSectionAlarms => 'Alarmes e Notificações';

  @override
  String get permissionsLiveStatusTitle => 'Status em tempo real';

  @override
  String get permissionsLiveStatusSubtitle =>
      'Toque em qualquer permissão para abrir diretamente os ajustes do Android.';

  @override
  String get permissionsNotificationsTitle => 'Notificações';

  @override
  String get permissionsNotificationsOn => 'Ativas e autorizadas';

  @override
  String get permissionsNotificationsOff =>
      'Desativadas. Você não receberá lembretes.';

  @override
  String get permissionsExactAlarmsTitle => 'Alarmes exatos';

  @override
  String get permissionsExactAlarmsOn => 'Permitido. Tocará no minuto exato.';

  @override
  String get permissionsExactAlarmsOff =>
      'Restrito. O Android pode atrasar avisos.';

  @override
  String get permissionsFullScreenTitle => 'Tela cheia';

  @override
  String get permissionsFullScreenBadge => 'Modo Alarme';

  @override
  String get permissionsFullScreenOn => 'Autorizado. O alarme acenderá a tela.';

  @override
  String get permissionsFullScreenOff =>
      'Desativado. Mostrará apenas uma notificação normal.';

  @override
  String get permissionsBatteryTitle => 'Bateria sem restrições';

  @override
  String get permissionsBatteryOn =>
      'Ótimo. Sem economia de energia em segundo plano.';

  @override
  String get permissionsBatteryOff =>
      'Otimizada. O sistema pode suspender alarmes.';

  @override
  String get permissionsStatusActive => 'Ativo';

  @override
  String get permissionsStatusEnable => 'Ativar';

  @override
  String get permissionsSamsungNoteTitle => 'Nota para Samsung (One UI)';

  @override
  String get permissionsSamsungNoteBody =>
      'A Samsung One UI pode revogar \"Tela cheia\" ou restringir a bateria após atualizar/reinstalar o app ou colocá-lo em suspensão. Em \"Informações do app\", desative \"Gerenciar app se não usado\" e adicione o MedDue a \"Apps nunca suspensos\".';

  @override
  String get permissionsSectionOther => 'Outras Permissões e Sistema';

  @override
  String permissionsAutoStartTitle(String brand) {
    return 'Início automático / Bateria ($brand)';
  }

  @override
  String get permissionsAutoStartSubtitle =>
      'Permite que o MedDue continue ativo após reiniciar ou limpar a memória.';

  @override
  String get permissionsAppInfoTitle => 'Informações do app e permissões';

  @override
  String get permissionsAppInfoSubtitle =>
      'Câmera (QR), microfone (Midi), localização (farmácias) e suspensão.';

  @override
  String get permissionsGuideTitle => 'Guia de otimização por marca';

  @override
  String get permissionsGuideSubtitle =>
      'Passos detalhados para evitar que o Android silencie seus alarmes.';

  @override
  String get fullScreenDialogTitle => 'Ative a tela cheia';

  @override
  String get fullScreenDialogBody =>
      'Para que o Modo Alarme abra em tela cheia ao tocar (e não como uma notificação comum), autorize a permissão de tela cheia nas configurações do Android.';

  @override
  String get fullScreenDialogLater => 'Mais tarde';

  @override
  String get fullScreenDialogEnable => 'Ativar';

  @override
  String get alarmStyleCardTitle => 'Aparência do Alarme';

  @override
  String get alarmStyleCardSubtitle =>
      'Personalize a cor de destaque, o fundo animado ou escolha uma foto própria.';

  @override
  String get alarmStyleColorLabel => 'Cor de destaque';

  @override
  String get alarmStyleAnimatedBgTitle => 'Fundo gradiente em movimento';

  @override
  String get alarmStyleCustomPhotoTitle => 'Foto de fundo personalizada';

  @override
  String get alarmStylePickPhoto => 'Escolher foto';

  @override
  String get alarmStyleChangePhoto => 'Trocar foto';

  @override
  String get alarmStyleRemovePhoto => 'Remover foto';

  @override
  String get optionsPrivacy => 'Dados e Privacidade';

  @override
  String get optionsPrivacySubtitle =>
      'Gerencie seu histórico médico e de conversas.';

  @override
  String get optionsCaregiver => 'Modo Cuidador';

  @override
  String get optionsCaregiverSubtitle =>
      'Configure a gestão multi-perfil para familiares ou setor clínico.';

  @override
  String get optionsAnimals => 'Modo Animais (Veterinária)';

  @override
  String get optionsAnimalsSubtitle =>
      'Adapte o aplicativo para clínicas veterinárias e pets (individual ou múltiplo).';

  @override
  String get drawerAnimalsMode => 'Modo Animais';

  @override
  String get drawerManageAnimals => 'Gerenciar Pets / Animais';

  @override
  String get drawerManageAnimalsSubtitle => 'Adicionar, editar ou cadastrar';

  @override
  String get drawerAnimalsSettings => 'Configurações do Modo Animais';

  @override
  String get drawerAnimalsSettingsSubtitle =>
      'Preferências do modo animais e veterinária';

  @override
  String get optionsLanguage => 'Idioma';

  @override
  String get optionsLanguageSubtitle => 'Selecione o idioma do aplicativo.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSubtitle =>
      'Selecione seu idioma preferido para a interface.';

  @override
  String get languageSystem => 'Automático (Sistema)';

  @override
  String get languageSystemDesc => 'Seguir as configurações do dispositivo';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageSpanishDesc => 'Espanhol (padrão)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishDesc => 'Inglês';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languagePortugueseDesc => 'Português';

  @override
  String get languageChangedSnackbar => 'Idioma atualizado com sucesso.';

  @override
  String get homeGreetingMorning => 'Bom dia!';

  @override
  String get homeGreetingAfternoon => 'Boa tarde!';

  @override
  String get homeGreetingEvening => 'Boa noite!';

  @override
  String get homeNextDose => 'Próxima dose';

  @override
  String get homeTodayDoses => 'Doses de hoje';

  @override
  String get homeCompleted => 'Concluídas';

  @override
  String get homePending => 'Pendentes';

  @override
  String get homeNoPendingDoses => 'Você não tem doses pendentes por enquanto.';

  @override
  String get homeAddTreatment => 'Adicionar Tratamento';

  @override
  String helloUser(String name) {
    return 'Olá, $name';
  }

  @override
  String get planForToday => 'Aqui está o seu plano para hoje';

  @override
  String get planForDay => 'Aqui está o seu plano para este dia';

  @override
  String get summaryToday => 'Resumo de hoje';

  @override
  String get summaryDay => 'Resumo do dia';

  @override
  String get pendingUppercase => 'PENDENTES';

  @override
  String get takenUppercase => 'TOMADAS';

  @override
  String get adherenceUppercase => 'ADESÃO';

  @override
  String get upcomingDoses => 'Próximas doses';

  @override
  String get dosesOfTheDay => 'Doses do dia';

  @override
  String get noDosesToday => 'Você não tem doses programadas para hoje.';

  @override
  String get noDosesDay => 'Você não tem doses programadas para este dia.';

  @override
  String everyHours(int hours) {
    return 'A cada $hours horas';
  }

  @override
  String get everyHourSingle => 'A cada hora';

  @override
  String get actionTake => 'Tomar';

  @override
  String get actionSkip => 'Pular';

  @override
  String get actionSnooze => 'Adiar';

  @override
  String get doseTakenSuccess => 'Dose registrada com sucesso';

  @override
  String get doseSkippedSuccess => 'Dose pulada';

  @override
  String doseSnoozedSuccess(int minutes) {
    return 'Dose adiada por $minutes minutos';
  }

  @override
  String get doseStatusPending => 'Pendente';

  @override
  String get doseStatusNotified => 'Notificada';

  @override
  String get doseStatusTaken => 'Tomada';

  @override
  String get doseStatusSkipped => 'Pulada';

  @override
  String get doseStatusSnoozed => 'Adiada';

  @override
  String get doseStatusScheduled => 'Programada';

  @override
  String get presentationComprimidos => 'Comprimidos';

  @override
  String get presentationGrageas => 'Drágeas';

  @override
  String get presentationCapsulas => 'Cápsulas';

  @override
  String get presentationSobres => 'Envelopes';

  @override
  String get presentationJarabes => 'Xaropes';

  @override
  String get presentationGotas => 'Gotas';

  @override
  String get presentationSuspensiones => 'Suspensões';

  @override
  String get presentationEmulsiones => 'Emulsões';

  @override
  String get daySummary => 'Resumo do dia';

  @override
  String dosesCompletedSummary(int taken, int total) {
    return '$taken de $total doses concluídas';
  }

  @override
  String get medicationsOfTheDay => 'Medicamentos do dia';

  @override
  String get treatmentDetailTitle => 'Detalhe do Tratamento';

  @override
  String get treatmentMedicineName => 'Medicamento';

  @override
  String get treatmentDose => 'Dose';

  @override
  String get treatmentFrequency => 'Frequência';

  @override
  String get treatmentInstructions => 'Instruções';

  @override
  String get treatmentActive => 'Ativo';

  @override
  String get treatmentFinished => 'Finalizado';

  @override
  String get calendarTitle => 'Calendário';

  @override
  String get calendarToday => 'Hoje';

  @override
  String get calendarNoEvents => 'Não há doses programadas para este dia.';

  @override
  String get intervalWeek => 'Semana';

  @override
  String get intervalMonth => 'Mês';

  @override
  String get intervalYear => 'Ano';

  @override
  String get intervalAll => 'Tudo';

  @override
  String get overallPerformance => 'Seu desempenho geral';

  @override
  String get adherence => 'Adesão';

  @override
  String get taken => 'Tomadas';

  @override
  String get skipped => 'Puladas';

  @override
  String get activeStreak => 'Sequência ativa';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return '$count $_temp0';
  }

  @override
  String get insightNoDataTitle => 'Sem dados';

  @override
  String get insightNoDataText =>
      'Não há doses programadas. Adicione medicamentos para ver seu progresso.';

  @override
  String get insightGoodTitle => 'Bom ritmo!';

  @override
  String get insightGoodText =>
      'Pequenos hábitos, grandes resultados. Continue assim!';

  @override
  String get insightAttentionTitle => 'Atenção';

  @override
  String get insightAttentionText =>
      'Bom ritmo, mas você teve algumas omissões.';

  @override
  String get insightAlertTitle => 'Alerta!';

  @override
  String get insightAlertText =>
      'Seu nível de adesão atual está baixo. Verifique seus alarmes.';

  @override
  String get weekSummary => 'Resumo da semana';

  @override
  String get monthSummary => 'Resumo do mês';

  @override
  String get yearSummary => 'Resumo do ano';

  @override
  String get cumulativeSummary => 'Resumo acumulado';

  @override
  String dosesInPeriod(int count) {
    return '$count doses no período';
  }

  @override
  String get mostRecent => 'Mais recentes';

  @override
  String get oldestFirst => 'Mais antigos';

  @override
  String seeMore(int count) {
    return 'Ver mais ($count doses a mais)';
  }

  @override
  String get seeLess => 'Ver menos';

  @override
  String get complianceWeekly => 'Cumprimento da semana';

  @override
  String get complianceMonthly => 'Cumprimento do mês';

  @override
  String get complianceYearly => 'Cumprimento do ano';

  @override
  String get complianceHistorical => 'Cumprimento histórico';

  @override
  String get complianceWeeklySubtitle => 'Porcentagem de tomas por dia';

  @override
  String get complianceMonthlySubtitle =>
      'Porcentagem de tomas por blocos de 5 dias';

  @override
  String get complianceYearlySubtitle => 'Porcentagem de tomas por mês';

  @override
  String get complianceHistoricalSubtitle =>
      'Porcentagem de tomas nos últimos 6 meses';

  @override
  String get complianceChartTitle => 'Gráfico de cumprimento';

  @override
  String get progressByPatient => 'Progresso por paciente';

  @override
  String get chatBotGreeting =>
      'Olá! Sou o Midi, seu assistente de saúde no MedDue.';

  @override
  String get chatBotPlaceholder =>
      'Escreva uma mensagem ou faça uma pergunta médica...';

  @override
  String get chatBotListening => 'Ouvindo...';

  @override
  String get chatBotClearHistory => 'Limpar conversa';

  @override
  String get loginSlogan => 'Controle seus medicamentos\nMelhore sua saúde';

  @override
  String get loginSignIn => 'Entrar';

  @override
  String get loginRegister => 'Cadastrar-se';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailHint => 'Digite seu e-mail';

  @override
  String get loginPasswordLabel => 'Senha';

  @override
  String get loginPasswordHint => 'Digite sua senha';

  @override
  String get loginButton => 'Entrar';

  @override
  String get loginOr => 'ou';

  @override
  String get loginWithGoogle => 'Continuar com o Google';

  @override
  String get loginNoAccount => 'Não tem uma conta? Cadastre-se aqui';

  @override
  String get loginErrorEmptyEmail => 'Por favor, digite seu e-mail';

  @override
  String get loginErrorEmptyPassword => 'Por favor, digite sua senha';

  @override
  String get loginErrorGeneral => 'Erro ao fazer login';

  @override
  String get loginErrorUserNotFound => 'Usuário não encontrado';

  @override
  String get loginErrorWrongPassword => 'Senha incorreta';

  @override
  String get loginErrorInvalidEmail => 'Formato de e-mail inválido';

  @override
  String get loginErrorGoogle =>
      'Erro ao fazer login com o Google. Tente novamente.';

  @override
  String get registerTitle => 'Criar conta';

  @override
  String get registerSubtitle => 'Comece a gerenciar seus medicamentos';

  @override
  String get registerPasswordHint => 'Crie sua senha';

  @override
  String get registerButton => 'Cadastrar-se';

  @override
  String get registerAlreadyHaveAccount => 'Já tem uma conta? Entre aqui';

  @override
  String get registerErrorInvalidEmail => 'Por favor, digite um e-mail válido';

  @override
  String get registerErrorShortPassword =>
      'A senha deve ter pelo menos 6 caracteres';

  @override
  String get registerErrorFailed => 'Não foi possível criar a conta';

  @override
  String get registerErrorEmailInUse => 'O e-mail já está em uso';

  @override
  String get registerErrorWeakPassword => 'A senha é muito fraca';

  @override
  String get registerErrorGoogle =>
      'Erro ao se cadastrar com o Google. Tente novamente.';

  @override
  String get doseDetailDoseTime => 'Horário desta dose';

  @override
  String get doseDetailTreatmentFinished => 'Tratamento Finalizado';

  @override
  String get doseDetailNoMoreDoses => 'Não há mais doses programadas.';

  @override
  String get doseDetailNextDosePrompt => 'Esta é a próxima dose';

  @override
  String get doseDetailNextAlarm => 'Próximo Alarme:';

  @override
  String get doseDetailTimeNow => 'É hora de tomar a dose';

  @override
  String doseDetailInSeconds(int seconds) {
    return 'Em $seconds segundos';
  }

  @override
  String doseDetailInDaysHours(int days, int hours) {
    return 'Em $days dias e $hours horas';
  }

  @override
  String doseDetailInHoursMinutes(int hours, int minutes) {
    return 'Em $hours horas e $minutes minutos';
  }

  @override
  String doseDetailInMinutes(int minutes) {
    return 'Em $minutes minutos';
  }

  @override
  String get doseDetailUpdateError => 'Erro ao atualizar a dose';

  @override
  String get treatmentSummaryMedicine => 'Medicamento';

  @override
  String treatmentSummaryPresentation(String presentation) {
    return 'Apresentação: $presentation';
  }

  @override
  String get treatmentSummarySchedules => 'Horários';

  @override
  String get treatmentSummaryDuration => 'Duração';

  @override
  String get treatmentSummaryNotDefined => '• Não definido';

  @override
  String treatmentSummaryDaysInParentheses(int days) {
    return '($days dias)';
  }

  @override
  String treatmentSummaryEveryHours(int hours) {
    return 'A cada $hours horas';
  }

  @override
  String get treatmentSummaryAutoGenerated => '• Doses geradas automaticamente';

  @override
  String treatmentSummaryTotalDoses(String total) {
    return '• Total de $total doses';
  }

  @override
  String treatmentSummaryUntil(String date) {
    return '• Até $date';
  }

  @override
  String get treatmentSummaryStockTitle => 'Inventário e Estoque';

  @override
  String treatmentSummaryStockAvailable(int current, int total) {
    return 'Disponível: $current de $total';
  }

  @override
  String treatmentSummaryDosePerIntake(int dose) {
    return 'Dose por tomada: $dose';
  }

  @override
  String treatmentSummaryRemainingIntakes(int count) {
    return 'Doses restantes: $count';
  }

  @override
  String get treatmentSummaryNotes => 'Notas';

  @override
  String get treatmentSummaryNoNotes => '• Nenhuma';

  @override
  String get treatmentSummaryDownloadPdfTooltip => 'Baixar PDF';

  @override
  String get addPrescriptionTitle => 'Adicionar Receita';

  @override
  String get editTreatmentTitle => 'Editar Tratamento';

  @override
  String get addPrescriptionAiScanTooltip => 'Escanear receita com IA';

  @override
  String get addPrescriptionStep0Question =>
      'Qual medicamento você vai adicionar?';

  @override
  String get addPrescriptionStep0QuestionAnimal =>
      'Qual medicamento ou tratamento você vai adicionar?';

  @override
  String get addPrescriptionStep0Label => 'Nome do medicamento';

  @override
  String get addPrescriptionStep0LabelAnimal =>
      'Nome do medicamento / tratamento';

  @override
  String get addPrescriptionStep0Hint => 'Digite o nome do medicamento';

  @override
  String get addPrescriptionStep0HintAnimal =>
      'Digite o nome do fármaco ou tratamento';

  @override
  String addPrescriptionPetPrefix(String name) {
    return 'Pet: $name';
  }

  @override
  String addPrescriptionPatientPrefix(String name) {
    return 'Paciente: $name';
  }

  @override
  String get addPrescriptionStep1Question =>
      'Qual é a apresentação do medicamento?';

  @override
  String get addPrescriptionStep1Hint => 'Selecione uma opção';

  @override
  String get addPrescriptionStep2Question => 'Quando será a primeira dose?';

  @override
  String addPrescriptionStep2SelectedTime(String time) {
    return 'Horário selecionado: $time';
  }

  @override
  String get addPrescriptionStep3Question =>
      'Com que frequência você vai tomar?';

  @override
  String get addPrescriptionStep3QuestionAnimal =>
      'Com que frequência será administrado?';

  @override
  String addPrescriptionStep3SelectedHours(int hours) {
    return 'A cada $hours horas';
  }

  @override
  String get addPrescriptionStep4Question =>
      'Quanto tempo durará o tratamento?';

  @override
  String get addPrescriptionStep5Question =>
      'Você tem medicamentos em estoque?';

  @override
  String get addPrescriptionStep6Question =>
      'Deseja adicionar alguma nota ou indicação médica?';

  @override
  String get addPrescriptionStep6NotesHint =>
      'Escreva aqui notas adicionais...';

  @override
  String get addPrescriptionStep7Summary => 'Resumo do tratamento';

  @override
  String get addPrescriptionSavedSuccess => 'Tratamento salvo com sucesso';

  @override
  String get addPrescriptionUpdatedSuccess =>
      'Tratamento atualizado com sucesso';

  @override
  String get addPrescriptionSaveError => 'Erro ao salvar o tratamento';

  @override
  String get chatBotWelcome =>
      'Olá! Sou o Midi, seu assistente virtual do MedDue. Estou aqui para ajudar você a organizar seus medicamentos, lembrar suas doses ou responder a qualquer dúvida sobre o aplicativo. Como posso ajudar você hoje?';

  @override
  String get chatBotAskAbout => 'Você pode me perguntar sobre:';

  @override
  String get chatBotQuickMeds => 'Meus medicamentos';

  @override
  String get chatBotQuickMedsSubtitle => 'Info, doses e horários';

  @override
  String get chatBotQuickReminders => 'Lembretes';

  @override
  String get chatBotQuickRemindersSubtitle => 'Alarmes e notificações';

  @override
  String get chatBotQuickProgress => 'Meu progresso';

  @override
  String get chatBotQuickProgressSubtitle => 'Adesão e estatísticas';

  @override
  String get chatBotQuickFaq => 'Dúvidas frequentes';

  @override
  String get chatBotQuickFaqSubtitle => 'Tire suas dúvidas';

  @override
  String get chatBotMedicalDisclaimer =>
      'O Midi não substitui o parecer médico profissional. Em caso de dúvidas sobre sua saúde, consulte seu médico.';

  @override
  String get chatBotInputHint => 'Pergunte o que você precisa...';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileBirthDate => 'Data de nascimento';

  @override
  String get profileBloodType => 'Tipo sanguíneo';

  @override
  String get profileAllergies => 'Alergias';

  @override
  String get profileNotSpecified => 'Não especificado';

  @override
  String get profilePersonalData => 'Dados Pessoais';

  @override
  String get profileName => 'Nome';

  @override
  String get profileNameHint => 'Seu nome completo';

  @override
  String get profilePhone => 'Número de Telefone';

  @override
  String get profilePhoneHint => 'Seu número de telefone';

  @override
  String get profileEmail => 'E-mail';

  @override
  String get profileEmailHint => 'Seu e-mail';

  @override
  String get profileDob => 'Data de Nascimento';

  @override
  String get profileMedicalData => 'Dados Médicos';

  @override
  String get profileBloodTypeHint => 'Ex: O+';

  @override
  String get profileAllergiesHint => 'Ex: Penicilina';

  @override
  String get profileImportantMeds => 'Medicamentos Importantes';

  @override
  String get profileImportantMedsHint => 'Os que você toma regularmente';

  @override
  String get profileMedicalHistory => 'Histórico Médico';

  @override
  String get profileMedicalHistoryHint => 'Condições médicas relevantes';

  @override
  String get profileNearbyPharmacies => 'Farmácias Próximas';

  @override
  String get profileNearbyPharmaciesSubtitle => 'Buscar farmácias no mapa';

  @override
  String get profileInfoBannerTitle => 'Informação Importante';

  @override
  String get profileInfoBannerText =>
      'Manter seus dados pessoais e médicos atualizados permite uma melhor assistência em casos de emergência médica.';

  @override
  String get profileSaveSuccess => 'Perfil atualizado com sucesso';

  @override
  String get profileSaveButton => 'Salvar Alterações';

  @override
  String get reportsLoginRequired => 'Faça login para ver seus relatórios.';

  @override
  String get reportsLoadError => 'Erro ao carregar os dados para o relatório.';

  @override
  String get reportsNoTreatments =>
      'Não há tratamentos para gerar um relatório.';

  @override
  String get reportsQuickSummary => 'Resumo Rápido';

  @override
  String get reportsScheduledDoses => 'Programadas';

  @override
  String get reportsTakenDoses => 'Tomadas';

  @override
  String get reportsSkippedDoses => 'Puladas';

  @override
  String get reportsNotifiedDoses => 'Notificadas';

  @override
  String get reportsSnoozedDoses => 'Adiada';

  @override
  String get tutorialTapToContinue => 'Toque para continuar';

  @override
  String get tutorialSkip => 'Pular';

  @override
  String get tutorialStep1Title => 'Menu Principal';

  @override
  String get tutorialStep1Desc =>
      'Acesse o menu lateral para ver seu Perfil, Relatórios de Adesão em PDF, gerenciar Pacientes (Modo Cuidador) e ajustar Notificações.';

  @override
  String get tutorialStep2Title => 'Midi, seu Assistente Virtual';

  @override
  String get tutorialStep2Desc =>
      'Conheça o Midi, seu assistente inteligente. Converse com ele para esclarecer dúvidas sobre medicamentos, doses, efeitos colaterais e interações.';

  @override
  String get tutorialStep3Title => 'Resumo Diário';

  @override
  String get tutorialStep3Desc =>
      'Acompanhe seu nível de adesão hoje e veja em um relance as doses pendentes e tomadas do dia.';

  @override
  String get tutorialStep4Title => 'Seletor de Datas';

  @override
  String get tutorialStep4Desc =>
      'Navegue no tempo: toque na data para planejar ou registrar medicamentos de dias anteriores ou futuros.';

  @override
  String get tutorialStep5Title => 'Adicionar Receita ou Tratamento';

  @override
  String get tutorialStep5Desc =>
      'Toque no botão + para registrar novos medicamentos, definir frequência de tomas e configurar lembretes automáticos.';

  @override
  String get tutorialStep6Title => 'Aba Calendário';

  @override
  String get tutorialStep6Desc =>
      'Acesse o Calendário interativo para ver seu histórico de tomas organizado dia a dia.';

  @override
  String get tutorialStep7Title => 'Histórico e Detalhe do Dia';

  @override
  String get tutorialStep7Desc =>
      'Revise cada dia de acordo com suas doses:\n🟢 Tomadas  🔴 Puladas  🟡 Pendentes\n\nToque em qualquer dia para ver a lista de doses programadas.';

  @override
  String get tutorialStep8Title => 'Aba Meu Progresso';

  @override
  String get tutorialStep8Desc =>
      'Acesse a aba Progresso para analisar suas estatísticas de saúde, cumprimento acumulado e sequências.';

  @override
  String get tutorialStep9Title => 'Estatísticas e Modo Cuidador';

  @override
  String get tutorialStep9Desc =>
      'Meça sua porcentagem geral de adesão, doses tomadas vs puladas e o cumprimento por paciente caso use o Modo Cuidador.';

  @override
  String get tutorialStep10Title => 'Filtros e Resumo Expansível';

  @override
  String get tutorialStep10Desc =>
      'Filtre seu progresso por Semana, Mês ou Ano. Use \"Ver mais\" para expandir a lista e alterne a ordem entre \"Mais recentes\" e \"Mais antigos\".';

  @override
  String get tutorialStep11Title => 'Navegação Principal';

  @override
  String get tutorialStep11Desc =>
      'Tudo pronto! Use a barra inferior para navegar facilmente entre Receita, Calendário e Meu Progresso.';

  @override
  String get treatmentSummaryFrequency => 'Frequência';

  @override
  String get durationDays => 'Dias';

  @override
  String get durationMonths => 'Meses';

  @override
  String get durationYears => 'Anos';

  @override
  String get durationIndefinite => 'Indefinido';

  @override
  String get durationTreatmentDuration => 'Duração do tratamento';

  @override
  String get durationIndefiniteTitle => 'Tratamento Indefinido - Otimizado';

  @override
  String get durationIndefiniteBullet1 =>
      '• As doses são geradas automaticamente conforme necessário';

  @override
  String get durationIndefiniteBullet2 =>
      '• Melhor desempenho no calendário e no aplicativo';

  @override
  String get durationIndefiniteBullet3 =>
      '• Você pode pausar ou encerrar o tratamento a qualquer momento';

  @override
  String get addPrescriptionStep3Label => 'Intervalo entre doses';

  @override
  String get addPrescriptionStep3Hint => 'Ex: 8 (a cada 8 horas)';

  @override
  String get addPrescriptionCurrentStock => 'Quantidade atual';

  @override
  String get addPrescriptionBoxStock => 'Quantidade total por caixa';

  @override
  String get addPrescriptionDosePerTake => 'Dose por tomada';

  @override
  String get addPrescriptionStep6Examples =>
      '(Ex: \"Tomar com alimentos\", \"Não dirigir\")';

  @override
  String get addPrescriptionStep6NotesLabel => 'Notas (Opcional)';

  @override
  String get addPrescriptionStep7Review => 'Revise os dados antes de confirmar';

  @override
  String get addPrescriptionStep7AlarmNotice =>
      'Ao confirmar, os alarmes serão programados automaticamente para lembrar cada dose';

  @override
  String addPrescriptionTreatmentUpdated(String medicine) {
    return 'Tratamento atualizado para $medicine';
  }

  @override
  String addPrescriptionRemindersConfigured(String medicine) {
    return 'Lembretes configurados para $medicine';
  }

  @override
  String get addPrescriptionCurrentStockHint => 'Ex: 30';

  @override
  String get addPrescriptionBoxStockHint => 'Ex: 60';

  @override
  String get addPrescriptionDoseHint => 'Ex: 1';

  @override
  String get addPrescriptionDiscardTitle => 'Descartar receita?';

  @override
  String get addPrescriptionDiscardContent =>
      'Você inseriu dados no formulário. Se sair agora, as alterações serão perdidas.';

  @override
  String get addPrescriptionContinueEditing => 'Continuar editando';

  @override
  String get addPrescriptionExitAndDiscard => 'Sair e descartar';

  @override
  String get addPrescriptionScanCamera => 'Câmera';

  @override
  String get addPrescriptionScanGallery => 'Galeria';

  @override
  String get addPrescriptionScanAnalyzing => 'Analisando receita com IA...';

  @override
  String get addPrescriptionScanSuccess =>
      'Receita analisada com sucesso. Formulário preenchido.';

  @override
  String get addPrescriptionScanNoData =>
      'Não foi possível extrair informações da receita.';

  @override
  String addPrescriptionScanError(String error) {
    return 'Erro ao analisar a receita: $error';
  }

  @override
  String get addPrescriptionInteractionWarning =>
      'Foi detectada uma possível interação medicamentosa.';

  @override
  String get drugInteractionTitle => 'Interação Detectada ⚠️';

  @override
  String get drugInteractionDisclaimer =>
      'Recomendamos consultar seu médico ou farmacêutico antes de iniciar ambos os tratamentos simultaneamente.';

  @override
  String get drugInteractionReview => 'Revisar / Modificar';

  @override
  String get drugInteractionContinueAnyway => 'Continuar mesmo assim';

  @override
  String get chatBotRecordingNotice =>
      'Gravando... Toque no microfone para enviar';

  @override
  String get chatBotCancelRecording => 'Cancelar gravação';

  @override
  String get chatBotTakeRecipePhoto => 'Tirar Foto da Receita';

  @override
  String get helpSupport => 'Ajuda e Suporte';

  @override
  String get helpGuideTitle => 'Guia de Otimização de Lembretes';

  @override
  String get helpGuideSubtitle =>
      'Evite que a economia de bateria ou o sistema silenciem seus alarmes. Diagnóstico ao vivo e atalhos para configurações.';

  @override
  String get helpHowToUseTitle => 'Como usar o aplicativo?';

  @override
  String get helpHowToUseSubtitle =>
      'Aprenda a registrar tratamentos, horários e estoque.';

  @override
  String get helpTermsTitle => 'Termos de Uso';

  @override
  String get helpTermsSubtitle => 'Condições de serviço e responsabilidades.';

  @override
  String get helpPrivacyTitle => 'Política de Privacidade';

  @override
  String get helpPrivacySubtitle =>
      'Como tratamos e protegemos seus dados médicos.';

  @override
  String get helpAppVersionTitle => 'Versão do aplicativo';

  @override
  String get helpAppVersionSubtitle =>
      'Informações da versão e compilação atual.';

  @override
  String get helpDevelopersTitle => 'Desenvolvedores';

  @override
  String get helpDevelopersSubtitle => 'Equipe criadora e créditos do projeto.';

  @override
  String get helpUnderstood => 'Entendido';

  @override
  String get helpLoadingVersion => 'Carregando versão...';

  @override
  String helpVersionText(String version, String buildNumber) {
    return 'MedDue versão $version (Build $buildNumber).';
  }

  @override
  String get helpProgramming => 'Programação:';

  @override
  String get helpDesign => 'Design:';

  @override
  String get helpTesting => 'Testes:';

  @override
  String get helpSpecialThanks =>
      'Agradecimentos especiais à Universidade de Cundinamarca unidade Ubaté por incentivar o desenvolvimento de projetos inovadores e pelo acompanhamento de professores e diretores.\n\nUniversidade de Cundinamarca\nEngenharia de Sistemas e Computação\n©Todos os Direitos Reservados\n2022-2026';

  @override
  String get reportsEvolutionTitle => 'Evolução da adesão';

  @override
  String get reportsSeeMore => 'Ver mais';

  @override
  String get reportsBreakdownTitle => 'Detalhamento por tratamento';

  @override
  String get reportsNoTreatmentsInPeriod =>
      'Não há tratamentos registrados neste período.';

  @override
  String get reportsSeeLess => 'Ver menos';

  @override
  String get reportsSeeAll => 'Ver tudo';

  @override
  String get reportsRecentHistoryTitle => 'Histórico recente';

  @override
  String get reportsNoRecentRecords => 'Não há registros recentes.';

  @override
  String get reportsOmissionsPatternTitle => 'Padrão de omissões';

  @override
  String get reportsSeeAnalysis => 'Ver análise';

  @override
  String get cancel => 'Cancelar';

  @override
  String get chatBotSelectFromGallery => 'Selecionar da galeria';

  @override
  String get cardAiHealthTips => 'Dicas de Saúde com IA';

  @override
  String get cardAiTipsDescription =>
      'Dicas clínicas inteligentes adaptadas a cada medicamento e modo.';

  @override
  String get cardViewPro => 'Ver PRO';

  @override
  String get doseOptionsTitle => 'Opções da Dose';

  @override
  String get markAsTaken => 'Marcar como tomada';

  @override
  String get markAsTakenDesc => 'Deduz do estoque automaticamente';

  @override
  String get doseMarkedTaken => 'Dose marcada como tomada.';

  @override
  String lowStockWarning(int count) {
    return 'Estoque baixo: restam $count doses';
  }

  @override
  String get markAsSkipped => 'Marcar como ignorada';

  @override
  String get markAsSkippedDesc =>
      'Não deduzirá do estoque mas registrará a omissão';

  @override
  String get doseMarkedSkipped => 'Dose marcada como ignorada.';

  @override
  String get deferDose => 'Adiar dose';

  @override
  String get deferDoseDesc => 'Adia a tomada em 10, 15, 30 ou 60 minutos';

  @override
  String get deferSelectTime => 'Selecione quanto tempo deseja adiar a tomada:';

  @override
  String deferPlusMinutes(int minutes) {
    return '+$minutes min';
  }

  @override
  String get deferPlusOneHour => '+1 hora';

  @override
  String doseDeferredMinutes(int minutes) {
    return 'Dose adiada por $minutes minutos.';
  }

  @override
  String get editTreatment => 'Editar tratamento';

  @override
  String get editTreatmentDesc =>
      'Modificar apenas esta dose ou o tratamento completo';

  @override
  String get deleteTreatment => 'Excluir tratamento';

  @override
  String get deleteTreatmentDesc =>
      'Remove este tratamento e todos os seus alarmes';

  @override
  String get confirmDeleteTitle => 'Confirmar exclusão';

  @override
  String get confirmDeleteMessage =>
      'Tem certeza de que deseja excluir este tratamento?';

  @override
  String get treatmentDeleted => 'Tratamento excluído.';

  @override
  String get whatToEdit => 'O que você deseja editar?';

  @override
  String get editSingleDose => 'Editar apenas esta dose';

  @override
  String editSingleDoseDesc(String time) {
    return 'Alterar o horário agendado para esta dose ($time)';
  }

  @override
  String get editFullTreatment => 'Editar tratamento completo';

  @override
  String get editFullTreatmentDesc =>
      'Modificar medicamento, horários, duração e estoque';

  @override
  String get doseTimeChanged => 'Horário da dose alterado.';

  @override
  String get loginToViewPrescriptions => 'Faça login para ver suas receitas.';

  @override
  String get errorLoadingPrescriptions =>
      'Ocorreu um erro ao carregar as receitas.';

  @override
  String get noPrescriptionsYet =>
      'Você ainda não adicionou nenhuma receita. Adicione uma para começar!';

  @override
  String get generalViewPets => 'Visão Geral (Pets)';

  @override
  String get generalViewAll => 'Visão Geral (Todos)';

  @override
  String get selectPet => 'Selecionar Pet';

  @override
  String get myProfile => 'Meu Perfil';

  @override
  String get bannerGeneralAllPets => 'Visão Geral: Todos os pets';

  @override
  String get bannerGeneralAllPatients => 'Visão Geral: Todos os pacientes';

  @override
  String bannerViewingPetTreatments(String name) {
    return 'Visualizando tratamentos de: $name';
  }

  @override
  String bannerViewingPatientSchedule(String name) {
    return 'Visualizando agenda médica de: $name';
  }

  @override
  String get chatBotPromptMeds => 'Fale-me sobre os meus medicamentos ativos';

  @override
  String get chatBotPromptReminders =>
      'Quais são meus próximos lembretes para hoje?';

  @override
  String get chatBotPromptProgress =>
      'Mostre meu relatório de progresso e estatísticas de adesão';

  @override
  String get chatBotPromptFaq =>
      'Quais são as dúvidas frequentes sobre o uso do aplicativo?';

  @override
  String get chatBotNoAudioDetected =>
      'Nenhum áudio detectado. Tente novamente.';

  @override
  String get chatBotEditMessageTitle => 'Editar mensagem';

  @override
  String get chatBotSaveAndResend => 'Salvar e reenviar';

  @override
  String get appearanceCalendarSaved => 'Design de calendário salvo.';

  @override
  String get appearanceInterfaceSaved => 'Design de interface salvo.';

  @override
  String get appearanceScreenModeTitle => 'Modo de tela';

  @override
  String get appearanceSectionThemeNav => 'Tema e Navegação';

  @override
  String get appearanceScreenModeSubtitle =>
      'Escolha como o aplicativo será exibido.';

  @override
  String get appearanceThemeLight => 'Claro';

  @override
  String get appearanceThemeLightDesc => 'Modo diurno';

  @override
  String get appearanceThemeDark => 'Escuro';

  @override
  String get appearanceThemeDarkDesc => 'Modo noturno';

  @override
  String get appearanceThemeSystem => 'Sistema';

  @override
  String get appearanceThemeSystemDesc => 'Automático (sistema)';

  @override
  String get appearanceNavStyleTitle => 'Estilo de navegação';

  @override
  String get appearanceNavStyleSubtitle =>
      'Selecione o estilo da sua barra de navegação.';

  @override
  String get appearanceNavClassic => 'Clássica';

  @override
  String get appearanceNavClassicDesc => 'Barra de navegação tradicional';

  @override
  String get appearanceNavModern => 'Moderna';

  @override
  String get appearanceNavModernDesc => 'Flutuante premium';

  @override
  String get appearanceCalendarViewTitle => 'Visualização do calendário';

  @override
  String get appearanceCalendarViewSubtitle =>
      'Escolha como deseja visualizar o calendário.';

  @override
  String get appearanceCalendarWeekly => 'Semanal';

  @override
  String get appearanceCalendarWeeklyDesc => '1 linha';

  @override
  String get appearanceCalendarBiweekly => 'Quinzenal';

  @override
  String get appearanceCalendarBiweeklyDesc => '2 linhas';

  @override
  String get appearanceCalendarMonthly => 'Mensal';

  @override
  String get appearanceCalendarMonthlyDesc => 'Completo';

  @override
  String get optionsPersonalizationWizard => 'Assistente de Personalização';

  @override
  String get optionsPersonalizationWizardSubtitle =>
      'Execute novamente a configuração guiada inicial do MedDue.';

  @override
  String get optionsSettingsUpdatedSuccess =>
      'Configurações atualizadas com sucesso.';

  @override
  String get onboardingTakePhoto => 'Tirar foto com a câmera';

  @override
  String get onboardingChooseGallery => 'Escolher da galeria';

  @override
  String get onboardingWelcomeTitle => 'Boas-vindas ao MedDue!';

  @override
  String get onboardingWelcomeSubtitle =>
      'Seu assistente inteligente para nunca esquecer uma dose de medicamento e cuidar de quem você ama.';

  @override
  String get onboardingPunctualityTitle => 'Pontualidade Segura';

  @override
  String get onboardingPunctualityDesc =>
      'Alarmes pontuais que tocam mesmo sem internet ou sinal.';

  @override
  String get onboardingPrivacyTitle => 'Privacidade Médica Blindada';

  @override
  String get onboardingPrivacyDesc =>
      'Seus tratamentos e receitas estão protegidos e isolados.';

  @override
  String get onboardingCaregiverTitle => 'Modo Cuidador e Pacientes';

  @override
  String get onboardingCaregiverDesc =>
      'Organize as doses de seus pais, filhos ou pacientes em um só aplicativo.';

  @override
  String get onboardingAcceptTerms =>
      'Li e aceito os Termos de Serviço e a Política de Privacidade de Dados Médicos.';

  @override
  String get onboardingIdentityTitle => 'Como você gostaria de ser chamado?';

  @override
  String get onboardingIdentitySubtitle =>
      'Personalizaremos seus lembretes, relatórios e a voz do seu assistente.';

  @override
  String get onboardingChangePhoto => 'Alterar foto';

  @override
  String get onboardingUploadPhoto => 'Enviar foto';

  @override
  String get onboardingNameLabel => 'Nome ou apelido';

  @override
  String get onboardingNameHint => 'Ex. João Silva';

  @override
  String get onboardingGoogleNameNote =>
      'Se você entrou com o Google, seu nome foi carregado automaticamente.';

  @override
  String get onboardingPurposeTitle => 'Para que você usará o MedDue?';

  @override
  String get onboardingPurposeSubtitle =>
      'Adaptaremos a tela inicial e as opções às suas necessidades.';

  @override
  String get onboardingPurposePersonalTitle => 'Para mim (Uso Pessoal)';

  @override
  String get onboardingPurposePersonalDesc =>
      'Registrar meus próprios medicamentos, receitas e acompanhar minha adesão diária.';

  @override
  String get onboardingPurposeCaregiverTitle => 'Sou Cuidador / Familiar';

  @override
  String get onboardingPurposeCaregiverDesc =>
      'Gerenciar as doses de meus pais, filhos, pacientes ou outros familiares sob meus cuidados.';

  @override
  String get onboardingPurposeAnimalTitle => 'Pets e Animais (Veterinária)';

  @override
  String get onboardingPurposeAnimalDesc =>
      'Gerenciar tratamentos, doses e lembretes para animais de estimação ou em clínica veterinária.';

  @override
  String get onboardingStyleTitle => 'Qual estilo visual você prefere?';

  @override
  String get onboardingStyleSubtitle =>
      'Você pode alterar isso a qualquer momento nas Opções.';

  @override
  String get onboardingStyleModernTitle => 'Moderna (Recomendada)';

  @override
  String get onboardingStyleModernDesc =>
      'Design visual com cartões flutuantes, gradientes suaves e barra em formato de cápsula.';

  @override
  String get onboardingStyleClassicTitle => 'Clássica';

  @override
  String get onboardingStyleClassicDesc =>
      'Design limpo, direto e tradicional focado na máxima simplicidade.';

  @override
  String get onboardingStyleAccessibleTitle => 'Acessível / Simplificada';

  @override
  String get onboardingStyleAccessibleDesc =>
      'Botões grandes, tipografia de alta visibilidade e alto contraste (ideal para idosos).';

  @override
  String get onboardingReminderTitle => 'Como prefere ser avisado?';

  @override
  String get onboardingReminderSubtitle =>
      'Escolha a intensidade do aviso para suas doses de medicamento.';

  @override
  String get onboardingReminderAlarmTitle => 'Modo Alarme (Recomendado)';

  @override
  String get onboardingReminderAlarmDesc =>
      'Toca continuamente em loop como um despertador e liga a tela até que você interaja.';

  @override
  String get onboardingReminderActiveTitle => 'Modo Ativo';

  @override
  String get onboardingReminderActiveDesc =>
      'Notificação interativa com botões rápidos para Tomar, Pular ou Adiar.';

  @override
  String get onboardingReminderInfoTitle => 'Modo Informativo';

  @override
  String get onboardingReminderInfoDesc =>
      'Aviso discreto. Ideal se você já tem uma rotina fixa e só deseja uma referência.';

  @override
  String onboardingSummaryTitle(String name) {
    return 'Tudo pronto, $name!';
  }

  @override
  String get onboardingSummarySubtitle =>
      'Configuramos o MedDue sob medida para você. Aqui está um resumo do seu perfil:';

  @override
  String get onboardingSummaryValPersonal => 'Uso Pessoal';

  @override
  String get onboardingSummaryValCaregiver => 'Modo Cuidador';

  @override
  String get onboardingSummaryValAnimals => 'Modo Animais';

  @override
  String get onboardingSummaryValModern => 'Moderna';

  @override
  String get onboardingSummaryValClassic => 'Clássica';

  @override
  String get onboardingSummaryValAccessible => 'Acessível / Simplificada';

  @override
  String get onboardingSummaryValAlarm => 'Alarme Despertador';

  @override
  String get onboardingSummaryValActive => 'Modo Ativo';

  @override
  String get onboardingSummaryValInfo => 'Informativo';

  @override
  String get onboardingDefaultFriend => 'Amigo';

  @override
  String get onboardingBtnContinue => 'Continuar';

  @override
  String get onboardingBtnStart => 'Começar a usar o MedDue';

  @override
  String onboardingSaveError(String error) {
    return 'Erro ao salvar as configurações: $error';
  }

  @override
  String get drawerProActive => 'MedDue Pro Ativo';

  @override
  String get drawerGetPro => 'Obter MedDue Pro';

  @override
  String get drawerAnnualPlanActive => 'Plano Anual Ativo';

  @override
  String get drawerMonthlyPlanActive => 'Plano Mensal Ativo';

  @override
  String get drawerProSubtitle => 'Tratamentos e relatórios ilimitados';

  @override
  String get subCloseTooltip => 'Fechar';

  @override
  String get subBadgePro => 'MEDDUE PRO';

  @override
  String get subTitleMemberPro => 'Você já é Membro Pro!';

  @override
  String get subTitleNoLimits =>
      'Cuide da sua saúde e da sua família sem limites';

  @override
  String get subSubtitleActiveAnnual =>
      'Sua assinatura está ativa (Plano Anual).\nVocê aproveita todos os benefícios Pro.';

  @override
  String get subSubtitleActiveMonthly =>
      'Sua assinatura está ativa (Plano Mensal).\nVocê aproveita todos os benefícios Pro.';

  @override
  String subSubtitleSourceFeature(String feature) {
    return 'Para usar $feature, mude para o MedDue Pro por um valor muito acessível.';
  }

  @override
  String get subSubtitleDefault =>
      'Desbloqueie ferramentas avançadas pensadas para sua tranquilidade e da sua família.';

  @override
  String get subCardMedicationsTitle1 => 'Medicamentos e';

  @override
  String get subCardMedicationsTitle2 => 'Tratamentos ilimitados';

  @override
  String get subCardMedicationsSubtitle =>
      'Supere o limite de 3 tratamentos do plano gratuito.';

  @override
  String get subCardMedicationsDialogTitle =>
      'Medicamentos e Tratamentos Ilimitados';

  @override
  String get subCardMedicationsDialogDesc =>
      'No plano gratuito você pode gerenciar até 3 tratamentos simultâneos. Com o MedDue Pro você pode adicionar todos os tratamentos, receitas e lembretes que precisar sem nenhum limite, além de escanear e digitalizar receitas instantaneamente com Visão IA.';

  @override
  String get subCardCaregiverTitle1 => 'Modo Cuidador &';

  @override
  String get subCardCaregiverTitle2 => 'Pets ilimitado';

  @override
  String get subCardCaregiverSubtitle =>
      'Cadastre pacientes, familiares ou animais sem restrição.';

  @override
  String get subCardCaregiverDialogTitle => 'Modo Cuidador & Pets Ilimitado';

  @override
  String get subCardCaregiverDialogDesc =>
      'Crie e gerencie múltiplos perfis independentes para seus familiares, pacientes sob seus cuidados ou pets veterinários, com doses e calendários totalmente separados.';

  @override
  String get subCardPdfReportsTitle => 'Relatórios Médicos em PDF';

  @override
  String get subCardPdfReportsSubtitle =>
      'Exporte sua adesão e doses para levar ao seu médico.';

  @override
  String get subCardPdfReportsDialogTitle => 'Relatórios Médicos em PDF';

  @override
  String get subCardPdfReportsDialogDesc =>
      'Gere documentos clínicos completos com sua porcentagem de adesão, doses tomadas e observações de saúde em formato PDF para compartilhar diretamente com seu especialista.';

  @override
  String get subCardVoiceAiTitle1 => 'Assistente Midi com Voz';

  @override
  String get subCardVoiceAiTitle2 => '(IA Pro)';

  @override
  String get subCardVoiceAiSubtitle =>
      'Fale por mensagens de voz e ouça as respostas do Midi.';

  @override
  String get subCardVoiceAiDialogTitle => 'Assistente Midi com Voz (IA Pro)';

  @override
  String get subCardVoiceAiDialogDesc =>
      'Tire dúvidas sobre seus medicamentos enviando mensagens de voz e ouça as respostas audíveis do Midi, seu assistente médico com Inteligência Artificial.';

  @override
  String get subCardHomeWidgetsTitle => 'Widgets na Tela Inicial';

  @override
  String get subCardHomeWidgetsSubtitle =>
      'Marque suas doses diretamente da tela de início do seu celular.';

  @override
  String get subCardHomeWidgetsDialogTitle => 'Widgets na Tela Inicial';

  @override
  String get subCardHomeWidgetsDialogDesc =>
      'Acompanhe suas próximas doses do dia e registre medicamentos tomados diretamente a partir dos widgets interativos na tela inicial do seu celular.';

  @override
  String get subActiveBannerTitle => 'Assinatura Ativa';

  @override
  String subActiveBannerValidUntil(String date) {
    return 'Válida até: $date';
  }

  @override
  String get subActiveBannerPermanent => 'Assinatura Ativa e Permanente';

  @override
  String get subPlanAnnualTitle => 'Plano Anual';

  @override
  String get subPlanAnnualBadge => 'ECONOMIZE 44%';

  @override
  String get subPlanAnnualPrice => 'R\$ 39,90';

  @override
  String get subPlanAnnualPeriod => '/ ano';

  @override
  String get subPlanAnnualSubtext => 'Equivale a R\$ 3,32/mês';

  @override
  String get subPlanMonthlyTitle => 'Plano Mensal';

  @override
  String get subPlanMonthlyPrice => 'R\$ 5,90';

  @override
  String get subPlanMonthlyPeriod => '/ mês';

  @override
  String get subPlanMonthlySubtext => 'Cancele quando quiser';

  @override
  String get subBtnAnnualCta => 'Assinar por R\$ 39,90 / ano';

  @override
  String get subBtnMonthlyCta => 'Assinar por R\$ 5,90 / mês';

  @override
  String get subPriceDisclaimer => 'Cancele a qualquer momento sem penalidade.';

  @override
  String get subDialogGotIt => 'Entendido';

  @override
  String get subSnackLoginRequired => 'Por favor, faça login para assinar.';

  @override
  String get subSnackWelcomePro =>
      '🎉 Boas-vindas ao MedDue Pro! Todas as funcionalidades estão desbloqueadas.';

  @override
  String subSnackError(String error) {
    return 'Erro ao processar a assinatura: $error';
  }

  @override
  String get subModalCancelTitle => 'Voltar ao Plano Gratuito';

  @override
  String get subModalCancelContent =>
      'Tem certeza de que deseja voltar ao plano gratuito? As funções ilimitadas, escaneamento com Visão IA, relatórios em PDF, voz de IA e modos avançados serão desativados, retornando à visualização de usuário comum.';

  @override
  String get subModalKeepPro => 'Manter Pro';

  @override
  String get subModalConfirmCancel => 'Confirmar';

  @override
  String get subSnackCanceledSuccess =>
      'Você voltou ao Plano Gratuito. Retornou à visualização de usuário.';

  @override
  String subSnackCancelError(String error) {
    return 'Erro ao cancelar: $error';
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
  String get optionsSectionGeneral => 'Geral e Personalização';

  @override
  String get optionsSectionAlerts => 'Alertas e Privacidade';

  @override
  String get optionsSectionModes => 'Modos Especializados';

  @override
  String get optionsSectionGuided => 'Configuração Guiada';

  @override
  String get optionsMidiTitle => 'Assistente IA (Midi)';

  @override
  String get optionsMidiSubtitle =>
      'Voz neural, leitura automática, velocidade e estilo de resposta.';

  @override
  String get optionsCaregiverClinicalTitle => 'Modo Clínico / Hospitalar';

  @override
  String get optionsCaregiverClinicalSubtitle =>
      'Alertas, andares, leitos e pacientes da equipe.';

  @override
  String get optionsCaregiverFamilyTitle => 'Modo Cuidador Familiar';

  @override
  String get optionsCaregiverFamilySubtitle =>
      'Alertas e acompanhamento de familiares ou cuidadores.';

  @override
  String get optionsAnimalClinicTitle => 'Modo Veterinária';

  @override
  String get optionsAnimalClinicSubtitle =>
      'Boxes, microchip e alertas da equipe veterinária.';

  @override
  String get optionsAnimalHomeTitle => 'Pets em casa';

  @override
  String get optionsAnimalHomeSubtitle =>
      'Tratamentos e alertas para seus pets.';

  @override
  String get optionsPlanWorkspaceTitle => 'Plano e Espaço de Trabalho';

  @override
  String optionsPlanWorkspaceSubtitle(String planName) {
    return '$planName · Alterar plano ou gerenciar equipe';
  }

  @override
  String get languageSectionInterface => 'Idioma da interface';

  @override
  String get accessibilityTitle => 'Acessibilidade';

  @override
  String get accessibilitySeniorEnable => 'Ativar todas as ajudas (Modo Idoso)';

  @override
  String get accessibilitySeniorRestore => 'Restaurar visualização padrão';

  @override
  String get accessibilitySeniorEnabledSnack => 'Modo Idoso completo ativado.';

  @override
  String get accessibilitySeniorRestoredSnack =>
      'Ajustes de acessibilidade restaurados para o modo padrão.';

  @override
  String get accessibilitySectionReadability => 'Legibilidade e Contraste';

  @override
  String get accessibilityLargeTextTitle => 'Texto Grande';

  @override
  String get accessibilityLargeTextDesc =>
      'Aumenta o tamanho global das letras para facilitar a leitura.';

  @override
  String get accessibilityHighContrastTitle => 'Alto Contraste';

  @override
  String get accessibilityHighContrastDesc =>
      'Reforça o contraste de cores, textos e bordas para máxima clareza.';

  @override
  String get accessibilityCardBorderTitle => 'Borda nos cartões';

  @override
  String get accessibilityCardBorderDesc =>
      'Desenha um contorno definido ao redor de todos os cartões e blocos.';

  @override
  String get accessibilitySectionInteraction => 'Interação e Simplicidade';

  @override
  String get accessibilityLargeButtonsTitle => 'Botões Grandes';

  @override
  String get accessibilityLargeButtonsDesc =>
      'Expande a altura dos botões principais (mín. 56 px) para tocar com mais precisão.';

  @override
  String get accessibilitySimplifiedTitle => 'Interface Simplificada';

  @override
  String get accessibilitySimplifiedDesc =>
      'Oculta detalhes secundários e deixa apenas o essencial: seus medicamentos e doses.';

  @override
  String get appearanceTitle => 'Design e Aparência';

  @override
  String get appearanceSectionLayout => 'Layout e Efeitos';

  @override
  String get appearanceScrollFadeTitle => 'Desfoque suave ao rolar';

  @override
  String get appearanceScrollFadeDescModern =>
      'Suaviza as extremidades superior e inferior das listas para evitar cortes abruptos.';

  @override
  String get appearanceScrollFadeDescClassic =>
      'Suaviza as extremidades ao rolar (visível ao usar o estilo de navegação Moderna).';

  @override
  String get appearanceScrollFadeEnabledSnack => 'Desfoque de rolagem ativado.';

  @override
  String get appearanceScrollFadeDisabledSnack =>
      'Desfoque de rolagem desativado.';

  @override
  String get appearanceThemeSaved => 'Tema salvo.';

  @override
  String get privacyTitle => 'Dados e Privacidade';

  @override
  String get privacySectionScreen => 'Privacidade na Tela';

  @override
  String get privacySecureScreenTitle => 'Proteção contra capturas';

  @override
  String get privacySecureScreenDesc =>
      'Bloqueia capturas de tela e oculta a prévia do MedDue ao alternar apps.';

  @override
  String get privacySecureScreenEnabledSnack =>
      'Proteção de tela ativada (Anti-captura).';

  @override
  String get privacySecureScreenDisabledSnack => 'Proteção de tela desativada.';

  @override
  String get privacySecureScreenFailedSnack =>
      'Não foi possível alterar a proteção de tela neste dispositivo.';

  @override
  String get privacyHideMedTitle => 'Ocultar medicamento na tela bloqueada';

  @override
  String get privacyHideMedDesc =>
      'Oculta o nome do medicamento nas notificações enquanto o celular estiver bloqueado.';

  @override
  String get privacyHideMedEnabledSnack =>
      'Nome dos medicamentos oculto na tela de bloqueio.';

  @override
  String get privacyHideMedDisabledSnack =>
      'Nome dos medicamentos visível na tela de bloqueio.';

  @override
  String get privacySectionLegal => 'Documentação Legal e Transparência';

  @override
  String get privacyLegalTitle => 'Termos e Política de Privacidade';

  @override
  String privacyLegalSubtitle(String version) {
    return 'Documentos vigentes (v$version). Em conformidade com Google Play Health Apps e LGPD/RGPD.';
  }

  @override
  String get privacySectionData => 'Gerenciamento e Exclusão de Dados';

  @override
  String get privacyClearHistoryTitle => 'Excluir histórico médico';

  @override
  String get privacyClearHistorySubtitle =>
      'Apaga permanentemente todos os seus tratamentos registrados e cancela os alarmes.';

  @override
  String get privacyClearChatsTitle => 'Excluir histórico de conversas com IA';

  @override
  String get privacyClearChatsSubtitle =>
      'Apaga todas as conversas salvas com o assistente Midi.';

  @override
  String get privacyDeleteAccountTitle =>
      'Excluir minha conta e dados pessoais';

  @override
  String get privacyDeleteAccountSubtitle =>
      'Exclui de forma irreversível sua conta, perfis gerenciados e todos os seus dados.';

  @override
  String get privacyHiddenMedTitle => 'Medicamento agendado';

  @override
  String get privacyHiddenMedBody =>
      'Está na hora da sua dose agendada. Desbloqueie para ver os detalhes.';

  @override
  String get notificationsTitle => 'Notificações e Alarmes';

  @override
  String get notificationsDefaultPhoneAlarm => 'Alarme do telefone (Padrão)';

  @override
  String get notificationsSectionMode => 'Modo de Lembrete';

  @override
  String get notificationsModeAuto => 'Informativo';

  @override
  String get notificationsModeActive => 'Ativo';

  @override
  String get notificationsModeAlarm => 'Alarme';

  @override
  String get notificationsModeUpdatedSnack => 'Modo de lembrete atualizado.';

  @override
  String get notificationsSnoozeTitle => 'Duração da soneca';

  @override
  String notificationsSnoozeSavedSnack(String minutes) {
    return 'Tempo de soneca salvo ($minutes min).';
  }

  @override
  String get notificationsSectionSound => 'Som do Alarme';

  @override
  String get notificationsSectionReliability =>
      'Confiabilidade em Segundo Plano';

  @override
  String get notificationsTestAlarm => 'Testar Alarme';

  @override
  String get midiOptionsTitle => 'Assistente IA (Midi)';

  @override
  String get midiResponseStyleHeader => 'Estilo de resposta';

  @override
  String get midiResponseStyleDesc =>
      'Escolha quão detalhadas você quer as respostas do Midi.';

  @override
  String get midiStyleConcise => 'Conciso';

  @override
  String get midiStyleBalanced => 'Equilibrado';

  @override
  String get midiStyleDetailed => 'Detalhado';

  @override
  String get midiVoiceSectionHeader => 'Voz neural e leitura';

  @override
  String get midiAutoReadLabel => 'Leitura automática';

  @override
  String get midiAutoReadVoiceOnly => 'Somente voz';

  @override
  String get midiAutoReadAlways => 'Sempre';

  @override
  String get midiAutoReadOff => 'Desativado';

  @override
  String get midiSpeedLabel => 'Velocidade da fala';

  @override
  String get midiSpeedCalm => 'Calmo';

  @override
  String get midiSpeedNatural => 'Natural';

  @override
  String get midiSpeedAgile => 'Ágil';

  @override
  String get midiPreferredVoiceHeader => 'Voz neural preferida';

  @override
  String get midiVoiceAutoTitle => 'Automática (Recomendada)';

  @override
  String get midiVoiceAutoSubtitle => 'Prioriza a melhor voz neural disponível';

  @override
  String get midiVoiceAutoBadge => 'Auto';

  @override
  String get midiVoiceEmpty =>
      'Nenhuma voz adicional detectada neste dispositivo. O Midi usará a voz padrão do sistema.';

  @override
  String get midiVoiceNeuralBadge => 'Neural HD';

  @override
  String get midiVoiceLocalBadge => 'Local';

  @override
  String get caregiverModeTitle => 'Modo Cuidador';

  @override
  String get caregiverModeToggleTitle => 'Ativar Modo Cuidador';

  @override
  String get caregiverModeToggleDesc =>
      'Habilita o gerenciamento multi-perfil e lembretes consolidados para familiares ou pacientes.';

  @override
  String get caregiverModeActivatedSnack => 'Modo Cuidador ativado.';

  @override
  String get caregiverModeActivatedReplacedSnack =>
      'Modo Cuidador ativado (Modo Animais desativado).';

  @override
  String get caregiverModeDeactivatedSnack => 'Modo Cuidador desativado.';

  @override
  String get animalModeTitle => 'Modo Animais (Veterinária)';

  @override
  String get animalModeToggleTitle => 'Ativar Modo Animais (Veterinária)';

  @override
  String get animalModeToggleDesc =>
      'Adapta a interface, lembretes e fichas para pets ou pacientes veterinários.';

  @override
  String get animalModeActivatedSnack => 'Modo Animais ativado.';

  @override
  String get animalModeActivatedReplacedSnack =>
      'Modo Animais ativado (Modo Cuidador desativado).';

  @override
  String get animalModeDeactivatedSnack => 'Modo Animais desativado.';

  @override
  String get emptyHiddenPersonalAnimals =>
      'Seu perfil pessoal está oculto. Adicione um pet para começar.';

  @override
  String get emptyHiddenPersonalCaregiver =>
      'Seu perfil pessoal está oculto. Adicione um paciente ou familiar para começar.';

  @override
  String alarmNotificationTitle(String med) {
    return 'Hora de tomar: $med';
  }

  @override
  String alarmNotificationTitlePatient(String med, String patient) {
    return 'Administrar $med a $patient';
  }

  @override
  String get alarmNotificationBodySelf =>
      'Por favor, confirme se você tomou sua dose.';

  @override
  String alarmNotificationBodyDose(String dose, String unit) {
    return 'É hora de administrar $dose $unit.';
  }

  @override
  String alarmNotificationBodyAuto(String hours) {
    return 'Dose registrada automaticamente. Próxima dose em $hours horas.';
  }

  @override
  String alarmLocationRoom(String room) {
    return 'Encontra-se no Quarto $room';
  }

  @override
  String alarmLocationBox(String box) {
    return 'Encontra-se no Box/Gaiola $box';
  }

  @override
  String alarmLocationRoomShort(String room) {
    return 'Quarto $room';
  }

  @override
  String alarmLocationBoxShort(String box) {
    return 'Box $box';
  }

  @override
  String alarmLocationCategory(String category) {
    return 'Localização: $category';
  }

  @override
  String get alarmRingingBadge => 'MEDDUE • HORA DO MEDICAMENTO';

  @override
  String get alarmRingingTestBadge => 'TESTE DO MODO ALARME';

  @override
  String alarmDoseBadge(String dose, String unit) {
    return 'Dose: $dose $unit';
  }

  @override
  String get alarmActionTake => 'Tomar Dose';

  @override
  String alarmActionSnooze(String minutes) {
    return 'Adiar ($minutes min)';
  }

  @override
  String get alarmActionSkip => 'Pular';

  @override
  String get alarmRevealMedName => 'Mostrar nome';

  @override
  String get alarmHideMedName => 'Ocultar nome';

  @override
  String get commonDone => 'Concluído';

  @override
  String get commonNext => 'Avançar';

  @override
  String get widgetAllCaughtUp => 'Tudo em dia';

  @override
  String get widgetLoginToSeeDoses => 'Entre para ver suas doses';

  @override
  String get widgetNoPendingToday => 'Sem doses pendentes hoje';

  @override
  String widgetTodaySummary(String taken, String total) {
    return 'Hoje: $taken/$total tomadas';
  }

  @override
  String widgetTodayShort(String taken, String total) {
    return '$taken/$total hoje';
  }

  @override
  String get widgetScheduledMedication => 'Medicamento programado';

  @override
  String get widgetDoseTakenTitle => 'Dose marcada como tomada!';

  @override
  String get widgetDoseTakenBody =>
      'A dose foi registrada pelo Widget do MedDue.';

  @override
  String get widgetDoseSnoozedTitle => 'Dose adiada';

  @override
  String widgetDoseSnoozedBody(String minutes) {
    return 'A dose foi adiada por $minutes minutos.';
  }

  @override
  String get widgetDoseSkippedTitle => 'Dose ignorada';

  @override
  String get widgetDoseSkippedBody => 'Você pulou esta dose.';

  @override
  String get notificationsCardManagementTitle => 'Gestão de doses';

  @override
  String get notificationsCardManagementSubtitle =>
      'Escolha entre aviso discreto, notificação interativa ou despertador.';

  @override
  String get notificationsModeAutoSubtitle => 'Registro automático';

  @override
  String get notificationsModeActiveSubtitle => 'Com botões';

  @override
  String get notificationsModeAlarmSubtitle => 'Tela cheia';

  @override
  String get notificationsModeAlarmDesc =>
      'Modo Alarme (Recomendado): Toca continuamente e acende a tela cheia como um despertador até você confirmar ou adiar a dose.';

  @override
  String get notificationsModeActiveDesc =>
      'Modo Ativo: Mostra uma notificação interativa com som e botões rápidos para marcar a dose como Tomada, Pulada ou Adiada.';

  @override
  String get notificationsModeAutoDesc =>
      'Modo Informativo: Envia um aviso discreto no horário programado e registra a dose automaticamente na sua agenda.';

  @override
  String get notificationsSectionSoundSnoozeTest => 'Som, Soneca e Teste';

  @override
  String get notificationsLiveSimTitle => 'Simulação ao Vivo';

  @override
  String get notificationsLiveSimSubtitle =>
      'Veja como a tela cheia do Modo Alarme ficará e soará no seu telefone.';

  @override
  String get notificationsTestAlarmButton => 'Testar Modo Alarme Agora';

  @override
  String get notificationsSectionReliabilityPrivacy =>
      'Confiabilidade do Sistema e Privacidade';

  @override
  String get notificationsReliabilityCardTitle =>
      'Confiabilidade de Alarmes e Bateria';

  @override
  String get notificationsReliabilityCardSubtitle =>
      'Verifique se o Android autoriza o MedDue a tocar pontualmente em segundo plano.';

  @override
  String get notificationsStatusOptimal => 'Ótimo';

  @override
  String get notificationsStatusReview => 'Revisar';

  @override
  String get notificationsPermissionsOk =>
      'Bateria, notificações e alarmes exatos estão devidamente autorizados.';

  @override
  String get notificationsPermissionsMissing =>
      'Faltam permissões essenciais ou a economia de bateria está ativa, o que pode atrasar ou silenciar alarmes.';

  @override
  String get notificationsOpenOptimizationGuide =>
      'Abrir Guia de Otimização do Dispositivo';

  @override
  String get notificationsHideMedTitle =>
      'Ocultar medicamento na tela de bloqueio';

  @override
  String get notificationsHideMedSubtitle =>
      'Oculta o nome específico do medicamento nas notificações enquanto o telefone está bloqueado.';

  @override
  String get notificationsHideMedOnSnack =>
      'Nomes de medicamentos ocultos na tela de bloqueio.';

  @override
  String get notificationsHideMedOffSnack =>
      'Nomes de medicamentos visíveis na tela de bloqueio.';

  @override
  String get notificationsSnoozeCardTitle => 'Tempo de soneca';

  @override
  String get notificationsSnoozeCardSubtitle =>
      'Minutos que o alarme aguardará ao tocar em \"Adiar\".';

  @override
  String get notificationsSnoozeCustomOption => 'Personalizado...';

  @override
  String get notificationsSnoozeCustomTitle => 'Tempo personalizado';

  @override
  String get notificationsSnoozeCustomPrompt =>
      'Digite o tempo de soneca em minutos (1 a 120):';

  @override
  String get notificationsSnoozeCustomHint => 'Ex. 8';

  @override
  String get notificationsSnoozeInvalidSnack =>
      'Digite um número válido entre 1 e 120 minutos.';

  @override
  String get notificationsAlarmSoundTitle => 'Tom e Som do Alarme';

  @override
  String get notificationsAlarmSoundSubtitle =>
      'Configure o som do Modo Alarme com tons do telefone ou personalizados do MedDue.';

  @override
  String get notificationsAlarmToneCustomBadge => 'Personalizado MedDue';

  @override
  String get notificationsAlarmTonePhoneBadge => 'Tom do Telefone';

  @override
  String get notificationsStopPreviewTooltip => 'Parar prévia';

  @override
  String get notificationsPlayPreviewTooltip => 'Ouvir tom';

  @override
  String get notificationsChangeToneButton => 'Alterar Tom do Alarme';

  @override
  String notificationsToneSelectedSnack(String title) {
    return 'Tom de alarme selecionado: $title';
  }

  @override
  String get notificationsModeReactivateError =>
      'Não foi possível reativar os alarmes. Tente novamente.';

  @override
  String get calendarLoginRequired => 'Entre para ver o calendário.';

  @override
  String get calendarLoadError => 'Não foi possível carregar os dados.';

  @override
  String get legalPageTitle => 'Termos Legais e Privacidade';

  @override
  String get legalTabTerms => 'Termos de Uso';

  @override
  String get legalTabPrivacy => 'Política de Privacidade';

  @override
  String legalVersionBanner(String version, String updated) {
    return 'Versão $version • Atualizado: $updated';
  }

  @override
  String get legalAcceptButton => 'Entendi e Aceito os Termos';

  @override
  String get tutorialHubTitle => 'Tutoriais e Guias';

  @override
  String get tutorialGuidePrevious => 'Anterior';

  @override
  String get tutorialGuideGotIt => 'Entendi!';

  @override
  String get pdfReportTitle => 'Relatório de Adesão';

  @override
  String pdfReportPeriod(String interval) {
    return 'Período do Relatório: $interval';
  }

  @override
  String get pdfAdherenceRate => 'Taxa de Adesão';

  @override
  String pdfDosesTaken(String count) {
    return 'Doses Tomadas: $count';
  }

  @override
  String pdfDosesSkipped(String count) {
    return 'Doses Ignoradas: $count';
  }

  @override
  String pdfDosesNotified(String count) {
    return 'Doses Notificadas: $count';
  }

  @override
  String pdfDosesSnoozed(String count) {
    return 'Doses Adiadas: $count';
  }

  @override
  String get pdfBreakdownTitle => 'Detalhamento por Tratamento';

  @override
  String get pdfColMedication => 'Medicamento';

  @override
  String get pdfColCompliance => 'Cumprimento';

  @override
  String get pdfColTaken => 'Tomadas';

  @override
  String get pdfColScheduled => 'Programadas';

  @override
  String get pdfIntervalWeek => 'SEMANA';

  @override
  String get pdfIntervalMonth => 'MÊS';

  @override
  String get pdfIntervalYear => 'ANO';

  @override
  String get pdfIntervalAll => 'HISTÓRICO COMPLETO';

  @override
  String get alarmToneSheetTitle => 'Tom do Alarme';

  @override
  String get alarmToneSheetSubtitle =>
      'Escolha como seu telefone tocará no Modo Alarme';

  @override
  String alarmToneTabCustom(String count) {
    return 'Personalizados ($count)';
  }

  @override
  String get alarmToneTabPhone => 'Do Telefone';

  @override
  String get alarmToneDoneButton => 'Pronto';

  @override
  String get alarmToneBadgeSystem => 'Sistema';

  @override
  String get alarmToneBadgeDevice => 'Dispositivo';

  @override
  String get alarmToneDefaultSubtitle =>
      'Tom oficial do alarme do relógio do sistema';

  @override
  String get alarmToneRingtoneTitle => 'Toque de chamada do telefone';

  @override
  String get alarmToneRingtoneSubtitle => 'Tom atribuído às chamadas recebidas';

  @override
  String get alarmToneSystemPickerTitle => 'Escolher no seletor do telefone...';

  @override
  String get alarmToneSystemPickerSubtitle =>
      'Explore todos os tons e sons armazenados no seu dispositivo';

  @override
  String get alarmToneDetectedHeader => 'TONS DETECTADOS NO SEU DISPOSITIVO';

  @override
  String get alarmToneInstalledSubtitle => 'Tom instalado no telefone';

  @override
  String get alarmToneStopTooltip => 'Parar';

  @override
  String get alarmTonePlayTooltip => 'Testar';

  @override
  String get subSegmentPersonal => 'Pessoal';

  @override
  String get subSegmentEnterprise => 'Empresas';

  @override
  String get subBillingAnnual => 'Anual';

  @override
  String get subBillingMonthly => 'Mensal';

  @override
  String get subPeriodYear => 'ano';

  @override
  String get subPeriodMonth => 'mês';

  @override
  String subContinueButton(String price, String period) {
    return 'Continuar · $price / $period';
  }

  @override
  String get qrJoinWithCodeTitle => 'Entrar com um código QR';

  @override
  String get qrScanCodeButton => 'Escanear código QR';

  @override
  String qrCodeCopiedSnack(String code) {
    return 'Código $code copiado para a área de transferência';
  }

  @override
  String get qrLinkCopiedSnack =>
      'Link de convite copiado para a área de transferência';

  @override
  String get qrShareCopiedSnack => 'Link de convite copiado para compartilhar';

  @override
  String get onbNameTitle => 'Como gostaria de ser chamado?';

  @override
  String get onbNameSubtitle =>
      'Personalizaremos seus lembretes, relatórios e as saudações do seu assistente.';

  @override
  String get onbNameLabel => 'Nome ou apelido';

  @override
  String get onbNameGoogleHint =>
      'Se você entrou com o Google, preenchemos seu nome automaticamente.';

  @override
  String onbProfileGreeting(String name) {
    return 'Olá, $name';
  }

  @override
  String get onbProfileEmpty => 'Seu perfil no MedDue';

  @override
  String get onbContinue => 'Continuar';

  @override
  String get onbSaveChanges => 'Salvar alterações';

  @override
  String get onbStartUsing => 'Começar a usar o MedDue';

  @override
  String get chatQuickWhenEndsTitle => 'Quando termina?';

  @override
  String get chatQuickWhenEndsSubtitle => 'Datas e dias restantes';

  @override
  String get chatPromptMyMeds => 'Fale sobre meus medicamentos ativos';

  @override
  String get chatPromptWhenEnds =>
      'Quando meu tratamento termina e quantos dias faltam?';

  @override
  String get chatPromptReminders =>
      'Quais são meus próximos lembretes para hoje?';

  @override
  String get chatPromptProgress =>
      'Mostre meu relatório de progresso e estatísticas de adesão';

  @override
  String get tutorialFreePlanBadge => 'Plano Gratuito';

  @override
  String tutorialGuidesCompleted(String completed, String total) {
    return '$completed de $total guias concluídos';
  }

  @override
  String get tutorialHeroTitle => 'Aprenda a aproveitar ao máximo o MedDue';

  @override
  String get tutorialStartTourButton => 'Iniciar tour na tela';

  @override
  String get tutorialGuidesByFeature => 'Guias por funcionalidade';

  @override
  String get tutorialBadgeCompleted => 'Concluído';

  @override
  String get tutorialBadgeActiveInPlan => 'Ativo no seu plano';

  @override
  String tutorialStepsCount(String count) {
    return '$count passos';
  }

  @override
  String get subActiveBadge => 'ATIVA';

  @override
  String subValidUntil(String date) {
    return 'Válida até $date';
  }

  @override
  String get subActiveSubscription => 'Assinatura ativa';

  @override
  String get subSharedAccess => 'Acesso compartilhado';

  @override
  String get subPlanAnnual => 'Plano anual';

  @override
  String get subPlanMonthly => 'Plano mensal';

  @override
  String get subCatalogHeroPersonalTitle => 'Sua saúde, sem limites';

  @override
  String get subCatalogHeroEnterpriseTitle => 'Para equipes de saúde';

  @override
  String get subCatalogHeroPersonalSubtitle =>
      'Planos pessoais e familiares com tudo incluído.';

  @override
  String get subCatalogHeroEnterpriseSubtitle =>
      'Veterinárias, clínicas e hospitais com acesso por QR.';

  @override
  String subUnlockFeatureSubtitle(String feature) {
    return 'Desbloqueie $feature.';
  }

  @override
  String get subChooseYourPlan => 'Escolha seu plano';

  @override
  String get subSingleUser => '1 usuário';

  @override
  String subUpToUsers(String count) {
    return 'Até $count usuários';
  }

  @override
  String get subPopularBadge => 'Popular';

  @override
  String get subPerMonthShort => '/ mês';

  @override
  String subPerMonthEq(String price) {
    return '$price/mês';
  }

  @override
  String subWhatsIncluded(String planName) {
    return 'O que o $planName inclui';
  }

  @override
  String get subPricingDisclaimer => 'Preços em COP · Cancele quando quiser';

  @override
  String get subChangeOrUpgradeButton => 'Alterar ou fazer upgrade do plano';

  @override
  String get subBackToFreeButton => 'Voltar ao plano gratuito';

  @override
  String get subMultiUserAccessTitle => 'Acesso Multiusuário (QR e E-mail)';

  @override
  String subSeatsUsed(String used, String total) {
    return '$used de $total vagas usadas';
  }

  @override
  String get subGroupMemberLabel => 'Membro do grupo';

  @override
  String get subSharedMemberInfo =>
      'Seu acesso Pro é compartilhado pelo titular deste plano. Você pode sair a qualquer momento e voltar ao plano gratuito.';

  @override
  String get subLeaveGroupButton => 'Sair do grupo';

  @override
  String get subLeaveFamilyButton => 'Sair da família';

  @override
  String get subOrgHintVet => 'Nome da sua veterinária (opcional)';

  @override
  String get subOrgHintClinic => 'Nome da sua clínica (opcional)';

  @override
  String get subOrgHintHospital => 'Nome do hospital (opcional)';

  @override
  String get subOrgHintFamily => 'Nome da sua família (opcional)';

  @override
  String get subLoginToSubscribe => 'Entre na sua conta para assinar.';

  @override
  String subActivatedMultiUser(String planName) {
    return '$planName ativado! Seu espaço de trabalho está pronto para compartilhar.';
  }

  @override
  String subActivatedSingle(String planName) {
    return 'Bem-vindo ao $planName! Seu espaço de trabalho está pronto.';
  }

  @override
  String get subCancelDialogTitle => 'Voltar ao Plano Gratuito';

  @override
  String get subCancelDialogBody =>
      'Tem certeza de que deseja voltar ao plano gratuito? Recursos ilimitados, relatórios PDF, voz de IA e acesso compartilhado serão desativados.';

  @override
  String get subKeepProButton => 'Manter Pro';

  @override
  String get subReturnedToFreeSnack => 'Você voltou ao Plano Gratuito.';

  @override
  String get subLeaveDialogGroupTitle => 'Sair do grupo?';

  @override
  String get subLeaveDialogFamilyTitle => 'Sair da família?';

  @override
  String get subLeaveDialogBody =>
      'Sua conta voltará ao plano gratuito. Você pode entrar novamente quando quiser com um novo código ou link de convite.';

  @override
  String get subLeaveAction => 'Sair';

  @override
  String get subLeftGroupSnack =>
      'Você saiu do grupo. Sua conta voltou ao Plano Gratuito.';

  @override
  String get subLeftFamilySnack =>
      'Você saiu da família. Sua conta voltou ao Plano Gratuito.';

  @override
  String get planFeatPersonal1 => 'Tratamentos e medicamentos ilimitados';

  @override
  String get planFeatPersonal2 => 'Assistente Midi com voz e IA Pro';

  @override
  String get planFeatPersonal3 => 'Relatórios clínicos de adesão em PDF';

  @override
  String get planFeatPersonal4 => 'Modo Pet em casa (uso individual)';

  @override
  String get planFeatPersonal5 => 'Widgets interativos na tela inicial';

  @override
  String get planFeatFamily1 =>
      'Até 5 usuários vinculados por QR, link ou e-mail';

  @override
  String get planFeatFamily2 =>
      'Modo Cuidador Familiar e Pets em casa com alertas de dose esquecida';

  @override
  String get planFeatFamily3 => 'Calendários, doses e alertas sincronizados';

  @override
  String get planFeatFamily4 => 'Relatórios médicos em PDF e IA Midi com voz';

  @override
  String get planFeatVet1 => 'Até 10 veterinários/auxiliares via QR ou e-mail';

  @override
  String get planFeatVet2 => 'Modo Animais avançado multiespécie ilimitado';

  @override
  String get planFeatVet3 => 'Protocolos e alertas farmacológicos com IA';

  @override
  String get planFeatVet4 => 'Exportação PDF de acompanhamento para tutores';

  @override
  String get planFeatClinic1 =>
      'Até 15 profissionais conectados por QR ou e-mail';

  @override
  String get planFeatClinic2 => 'Gestão multipaciente com perfis e alertas';

  @override
  String get planFeatClinic3 => 'Assistente clínico Midi IA Pro com voz';

  @override
  String get planFeatClinic4 => 'Relatórios PDF estruturados de adesão';

  @override
  String get planFeatHospital1 =>
      'Até 50 usuários com código QR e gestão de funções';

  @override
  String get planFeatHospital2 =>
      'Painel de equipe centralizado e revogação rápida';

  @override
  String get planFeatHospital3 =>
      'Tratamentos, pacientes e relatórios PDF ilimitados';

  @override
  String get planFeatHospital4 =>
      'Suporte prioritário e acompanhamento institucional';

  @override
  String get reportsOverallTitle => 'Sua adesão geral';

  @override
  String get reportsSuggestionEmptyTitle => 'Sem doses neste período';

  @override
  String get reportsSuggestionEmptyBody =>
      'Não há doses programadas para o período selecionado.';

  @override
  String get reportsSuggestionExcellentTitle => 'Excelente adesão';

  @override
  String get reportsSuggestionExcellentBody =>
      'Você mantém uma ótima constância nas doses. Continue assim!';

  @override
  String get reportsSuggestionGoodTitle => 'Bom progresso';

  @override
  String get reportsSuggestionGoodBody =>
      'Você está no caminho certo. Associe suas doses a hábitos diários.';

  @override
  String get reportsSuggestionWatchTitle => 'Atenção aos horários';

  @override
  String get reportsSuggestionWatchSnoozeBody =>
      'Você adiou várias doses. Considere ajustar os horários da receita.';

  @override
  String get reportsSuggestionWatchReminderBody =>
      'Ative lembretes 15 minutos antes de cada dose para deixar o medicamento pronto.';

  @override
  String get reportsSuggestionMissedTitle => 'Doses esquecidas frequentes';

  @override
  String get reportsSuggestionMissedBody =>
      'Você pulou várias doses. Aumente o volume dos alarmes para manter o tratamento.';

  @override
  String get reportsSuggestionLowTitle => 'Baixa adesão';

  @override
  String get reportsSuggestionLowBody =>
      'A maioria das doses não foi registrada. Consulte seu médico se tiver dificuldades.';

  @override
  String get drawerSectionHomePet => 'PET EM CASA';

  @override
  String get drawerMyPetTitle => 'Meu Pet';

  @override
  String get drawerMyPetSubtitle => 'Ative ou configure seu pet em casa';

  @override
  String get drawerSectionMyFamily => 'MINHA FAMÍLIA';

  @override
  String get drawerSectionMyClinic => 'MINHA CLÍNICA';

  @override
  String get drawerSectionMyHospital => 'MEU HOSPITAL';

  @override
  String get drawerFamilyAccessTitle => 'Família e Acesso (QR / Link)';

  @override
  String get drawerFamilyAccessSubMember => 'Ver grupo familiar e sair';

  @override
  String get drawerFamilyAccessSubOwner =>
      'Convide familiares ou edite alertas';

  @override
  String get drawerManageFamilyTitle => 'Gerenciar Familiares';

  @override
  String get drawerManageFamilySubtitle => 'Pacientes, cuidadores e vínculos';

  @override
  String get drawerHomePetsTitle => 'Pets em casa';

  @override
  String get drawerHomePetsSubtitle => 'Mudar para fichas de pets';

  @override
  String get drawerFamilyAlertsTitle => 'Alertas da Família';

  @override
  String get drawerFamilyAlertsSubtitle => 'Aviso se esquecerem uma dose';

  @override
  String get drawerMedicalTeamTitle => 'Equipe Médica (QR / Link)';

  @override
  String get drawerMedicalTeamSubMember => 'Ver equipe compartilhada e sair';

  @override
  String get drawerMedicalTeamSubOwner => 'Convide médicos ou enfermeiros(as)';

  @override
  String get drawerClinicalAlertsTitle => 'Alertas e Ajustes Clínicos';

  @override
  String get drawerClinicalAlertsSubtitle =>
      'Avisos de doses pendentes e andares';

  @override
  String get drawerVetPatientsTitle => 'Pacientes Veterinários';

  @override
  String get drawerVetAlertsTitle => 'Alertas e Ajustes Veterinários';

  @override
  String get drawerVetAlertsSubtitle => 'Avisos de doses pendentes e boxes';

  @override
  String get drawerTutorialGuidedSubtitle =>
      'Tour guiado, modos e recursos Pro';

  @override
  String get animalGuideTooltip => 'Guia do Modo Animais';

  @override
  String get animalOverviewTitle => 'O que o Modo Animais inclui?';

  @override
  String get animalOverviewSubtitle =>
      'Pensado tanto para tutores de pets em casa quanto para clínicas veterinárias.';

  @override
  String get animalBullet1Title => 'Fichas adaptadas por espécie, raça e peso';

  @override
  String get animalBullet1Subtitle =>
      'Registre cães, gatos, aves e exóticos com controle exato de doses por peso.';

  @override
  String get animalBullet2Title => 'Tema visual verde veterinário';

  @override
  String get animalBullet2Subtitle =>
      'A interface muda para ícones e tons verdes para identificação imediata.';

  @override
  String get animalBullet3Title => 'Modo Casa ou Clínica Veterinária';

  @override
  String get animalBullet3Subtitle =>
      'Escolha entre uma visão simples para seu pet ou gestão multianimal com boxes.';

  @override
  String get animalActivateButton => 'Ativar Modo Animais';

  @override
  String get animalSectionType => 'Modalidade de Cuidado Animal';

  @override
  String get animalTypeHomeTitle => 'Pet Individual / Casa';

  @override
  String get animalTypeHomeSubtitle =>
      'Para tutores em tratamento domiciliar (ficha simplificada com espécie, raça e peso).';

  @override
  String get animalTypeClinicTitle => 'Clínica Veterinária / Multianimal';

  @override
  String get animalTypeClinicSubtitle =>
      'Para veterinárias, internação ou abrigos com múltiplos animais, boxes e microchip.';

  @override
  String get animalVetPlanBadge => 'Plano Veterinárias';

  @override
  String get animalSectionAlerts => 'Notificações e Alertas Veterinários';

  @override
  String get animalAlertDosesTitle => 'Alertas de medicamentos de animais';

  @override
  String get animalAlertDosesDesc =>
      'Receber alarmes e lembretes programados para as doses dos seus pets ou pacientes.';

  @override
  String get animalIncludeLocationTitle =>
      'Incluir box, gaiola ou espécie no alerta';

  @override
  String get animalIncludeLocationDesc =>
      'Mostra o local (gaiola, box) ou a espécie do animal diretamente na notificação.';

  @override
  String get animalMissedDoseTitle => 'Avisar se a dose não foi administrada';

  @override
  String get animalMissedDoseDesc =>
      'Se ninguém confirmar a dose a tempo, você receberá um alerta para confirmar ou aplicar.';

  @override
  String get animalNotifyAfterLabel => 'Avisar após:';

  @override
  String get animalSectionRecords => 'Fichas de Pets e Pacientes';

  @override
  String get animalHidePersonalTitle =>
      'Ocultar \"Meu Perfil\" (apenas pets/pacientes)';

  @override
  String get animalHidePersonalDesc =>
      'Desativado por padrão para manter suas receitas pessoais acessíveis. Ative para usar apenas no modo veterinário.';

  @override
  String get animalYourPetRecordTitle => 'Ficha do seu Pet';

  @override
  String get animalManageRecordsTitle => 'Gerenciar Pets e Pacientes';

  @override
  String animalPetsConfiguredCount(String count) {
    return '$count pet(s) configurado(s) na sua conta.';
  }

  @override
  String get animalCreatePetPrompt =>
      'Crie a ficha do seu pet para registrar seus medicamentos.';

  @override
  String get animalVetCountOne =>
      '1 animal registrado no seu diretório veterinário.';

  @override
  String animalVetCountMany(String count) {
    return '$count animais registrados no seu diretório veterinário.';
  }

  @override
  String get caregiverGuideTooltip => 'Guia do Modo Cuidador';

  @override
  String get caregiverOverviewTitle => 'O que o Modo Cuidador inclui?';

  @override
  String get caregiverOverviewSubtitle =>
      'Projetado para familiares e profissionais de enfermagem ou geriatria.';

  @override
  String get caregiverBullet1Title => 'Seletor rápido de paciente no Início';

  @override
  String get caregiverBullet1Subtitle =>
      'Alterne entre os tratamentos de cada familiar ou paciente em um toque.';

  @override
  String get caregiverBullet2Title => 'Alarmes identificados por paciente';

  @override
  String get caregiverBullet2Subtitle =>
      'Cada lembrete mostra claramente de quem é a dose e o quarto.';

  @override
  String get caregiverBullet3Title => 'Perfis locais ou vinculados por convite';

  @override
  String get caregiverBullet3Subtitle =>
      'Crie fichas no seu telefone ou sincronize em tempo real com a conta do paciente.';

  @override
  String get caregiverActivateButton => 'Ativar Modo Cuidador';

  @override
  String get caregiverSectionType => 'Modalidade de Cuidado';

  @override
  String get caregiverTypeFamilyTitle => 'Cuidador Familiar';

  @override
  String get caregiverTypeFamilySubtitle =>
      'Ideal para organizar as doses de pais, filhos, avós ou outros familiares em casa.';

  @override
  String get caregiverTypeClinicalTitle => 'Cuidador Clínico / Hospitalar';

  @override
  String get caregiverTypeClinicalSubtitle =>
      'Ativa campos clínicos extras como andar, quarto/leito e tipo sanguíneo.';

  @override
  String get caregiverClinicPlanBadge => 'Clínicas / Hospitais';

  @override
  String get caregiverSectionAlerts => 'Alertas e Notificações de Pacientes';

  @override
  String get caregiverAlertDosesTitle =>
      'Receber alertas de doses de pacientes';

  @override
  String get caregiverAlertDosesDesc =>
      'Ative os alarmes e notificações programadas para todos os seus pacientes.';

  @override
  String get caregiverIncludeLocationTitle =>
      'Mostrar quarto e local nos avisos';

  @override
  String get caregiverIncludeLocationDesc =>
      'Inclui o número do quarto, leito ou andar diretamente no texto do alerta.';

  @override
  String get caregiverMissedDoseTitle => 'Avisar se não tomar a dose';

  @override
  String get caregiverMissedDoseDesc =>
      'Se o familiar não confirmar a dose a tempo, enviaremos uma notificação para registrar ou lembrar.';

  @override
  String get caregiverSectionDirectory => 'Diretório de Pacientes';

  @override
  String get caregiverHidePersonalTitle =>
      'Ocultar \"Meu Perfil\" (apenas pacientes)';

  @override
  String get caregiverHidePersonalDesc =>
      'Desativado por padrão para manter suas receitas pessoais acessíveis. Ative para usar apenas para pacientes.';

  @override
  String get caregiverPatientsCountOne =>
      '1 paciente registrado no seu diretório.';

  @override
  String caregiverPatientsCountMany(String count) {
    return '$count pacientes registrados no seu diretório.';
  }

  @override
  String get drawerSectionMyVet => 'MINHA VETERINÁRIA';

  @override
  String get drawerVetTeamTitle => 'Equipe Veterinária (QR / Link)';

  @override
  String get drawerVetTeamSubMember => 'Ver plano compartilhado e sair';

  @override
  String get drawerVetTeamSubOwner => 'Convide veterinários ou auxiliares';

  @override
  String get qrJoinWithCodeDesc =>
      'Escaneie o QR ou insira o código de convite para ativar seu acesso em um grupo familiar ou organização (hospital, clínica ou veterinária).';

  @override
  String get qrOrEnterManually => 'ou insira o código manualmente';

  @override
  String get qrActivateAccessButton => 'Ativar acesso';

  @override
  String get qrCodeEmptySnack =>
      'Escaneie um QR ou insira o código de convite.';

  @override
  String get qrLoginRequiredSnack =>
      'Entre na sua conta para ativar o acesso compartilhado.';

  @override
  String qrAccessActivatedSnack(String name) {
    return 'Acesso ativado em $name';
  }

  @override
  String get planShortPersonal => 'Pessoal';

  @override
  String get planShortFamily => 'Família';

  @override
  String get planShortVet => 'Veterinárias';

  @override
  String get planShortClinic => 'Clínicas';

  @override
  String get planShortHospital => 'Hospitais';

  @override
  String get reportsChartErrorSnack => 'Erro ao gerar o gráfico do relatório.';

  @override
  String get reportsIntervalThisWeek => 'Esta Semana';

  @override
  String get reportsIntervalThisMonth => 'Este Mês';

  @override
  String get reportsIntervalThisYear => 'Este Ano';

  @override
  String get reportsIntervalHistory => 'Histórico';

  @override
  String get reportsImprovementTitle => 'Continue melhorando!';

  @override
  String reportsImprovementBody(int percent) {
    return 'Sua adesão melhorou $percent% em relação ao período anterior.';
  }

  @override
  String get reportsOmissionNoneTitle => 'Ótima consistência!';

  @override
  String get reportsOmissionNoneSubtitle =>
      'Você não tem doses omitidas registradas.';

  @override
  String get reportsOmissionNoneRec =>
      'Continue com essa excelente disciplina.';

  @override
  String get reportsOmissionMorningTitle =>
      'Você costuma omitir mais doses pela manhã';

  @override
  String get reportsOmissionMorningRange => 'Entre 6:00 e 12:00';

  @override
  String get reportsOmissionMorningRec =>
      'Recomendação: Deixe seu porta-comprimidos perto do café da manhã para não esquecer.';

  @override
  String get reportsOmissionAfternoonTitle =>
      'Você costuma omitir mais doses à tarde';

  @override
  String get reportsOmissionAfternoonRange => 'Entre 12:00 e 18:00';

  @override
  String get reportsOmissionAfternoonRec =>
      'Recomendação: Ative lembretes nesse horário para melhorar sua adesão.';

  @override
  String get reportsOmissionNightTitle =>
      'Você costuma omitir mais doses à noite';

  @override
  String get reportsOmissionNightRange => 'Entre 18:00 e 0:00';

  @override
  String get reportsOmissionNightRec =>
      'Recomendação: Configure um alarme de apoio 15 minutos antes de dormir.';

  @override
  String get reportsOmissionEarlyTitle =>
      'Você costuma omitir mais doses de madrugada';

  @override
  String get reportsOmissionEarlyRange => 'Entre 0:00 e 6:00';

  @override
  String get reportsOmissionEarlyRec =>
      'Recomendação: Ajuste os horários das doses para não interromper seu sono.';

  @override
  String get omissionAnalysisTitle => 'Análise de omissões';

  @override
  String get omissionAnalysisSubtitle =>
      'Padrões e horários críticos detectados';

  @override
  String get omissionTimeDistributionTitle => 'Distribuição por faixa horária';

  @override
  String get omissionSlotMorning => 'Manhã (6:00 - 12:00)';

  @override
  String get omissionSlotAfternoon => 'Tarde (12:00 - 18:00)';

  @override
  String get omissionSlotNight => 'Noite (18:00 - 24:00)';

  @override
  String get omissionSlotEarly => 'Madrugada (0:00 - 6:00)';

  @override
  String get omissionMostMissedTitle => 'Medicamentos mais omitidos';

  @override
  String omissionTimesCount(int count, int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes ($percent%)',
      one: '1 vez ($percent%)',
    );
    return '$_temp0';
  }

  @override
  String get omissionRecommendationHeader => 'Recomendação personalizada';

  @override
  String get omissionRecMorning =>
      'A maioria das suas omissões acontece pela manhã. Tente associar os medicamentos ao café da manhã ou deixá-los perto da cafeteira ou escova de dentes.';

  @override
  String get omissionRecAfternoon =>
      'Você costuma esquecer doses à tarde, provavelmente por trabalho ou saídas. Configure alarmes sonoros ou leve um porta-comprimidos de bolso.';

  @override
  String get omissionRecNight =>
      'O período noturno concentra mais esquecimentos. Associe sua medicação à hora de dormir ou ative um lembrete inteligente antes de se deitar.';

  @override
  String get omissionRecEarly =>
      'Você tem omissões de madrugada. Se o tratamento não exigir doses noturnas rigorosas, consulte seu médico sobre ajustar os horários para não interromper seu descanso.';

  @override
  String treatmentEveryHoursCompact(int hours) {
    return 'A cada ${hours}h';
  }

  @override
  String treatmentEveryHoursSpaced(int hours) {
    return 'A cada $hours h';
  }

  @override
  String get treatmentStartLabel => 'Início';

  @override
  String get treatmentEndLabel => 'Fim';

  @override
  String get treatmentDoseLabel => 'Dose';

  @override
  String get treatmentViewFullDetail => 'Ver detalhes completos do medicamento';

  @override
  String get midiStyleConciseSub => 'Ideal para voz';

  @override
  String get midiStyleBalancedSub => 'Claro e natural';

  @override
  String get midiStyleDetailedSub => 'Mais clínico';

  @override
  String get midiVoicePreviewStop => 'Parar';

  @override
  String get midiVoicePreviewPlay => 'Testar voz';

  @override
  String get alarmCustomCampanaTitle => 'Sino Médico';

  @override
  String get alarmCustomCampanaSubtitle =>
      'Acordes harmônicos suaves de sino duplo';

  @override
  String get alarmCustomClasicaTitle => 'Alarme Clássico';

  @override
  String get alarmCustomClasicaSubtitle =>
      'Toque rítmico tradicional estilo despertador';

  @override
  String get alarmCustomDigitalTitle => 'Pulso Digital';

  @override
  String get alarmCustomDigitalSubtitle =>
      'Sequência eletrônica moderna e nítida';

  @override
  String get alarmCustomSuaveTitle => 'Melodia Suave';

  @override
  String get alarmCustomSuaveSubtitle =>
      'Arpejo tranquilo e suave estilo marimba';

  @override
  String get optTitle => 'Otimização de Alarmes';

  @override
  String get optRefreshTooltip => 'Atualizar status';

  @override
  String get optSectionDiagnosis => 'Diagnóstico e Permissões';

  @override
  String get optStatusCardTitle => 'Status de Permissões e Bateria';

  @override
  String get optStatusCardSubtitle =>
      'Verifique se o sistema permite que o MedDue toque em segundo plano.';

  @override
  String get optBadgeNeedsSetup => 'Requer Ajustes';

  @override
  String get optBatteryTitle => 'Otimização de Bateria';

  @override
  String get optBatteryOk => 'Sem restrições (Ótimo)';

  @override
  String get optBatteryWarn => 'Otimizada (o Android pode atrasar alarmes)';

  @override
  String get optActionReview => 'Revisar';

  @override
  String get optActionDisable => 'Desativar';

  @override
  String get optActionConfigured => 'Configurado';

  @override
  String get optActionAllow => 'Permitir';

  @override
  String get optActionView => 'Ver';

  @override
  String get optActionEnable => 'Ativar';

  @override
  String get optExactTitle => 'Alarmes Exatos';

  @override
  String get optExactOk => 'Permitido (Tocará na hora programada)';

  @override
  String get optExactWarn => 'Restrito (O sistema agrupa avisos)';

  @override
  String get optNotifTitle => 'Notificações do Sistema';

  @override
  String get optNotifOk => 'Ativas e autorizadas';

  @override
  String get optNotifWarn => 'Desativadas (Você não receberá avisos)';

  @override
  String get optFullScreenTitle => 'Alertas em Tela Cheia (Android 14+)';

  @override
  String get optFullScreenOk => 'Autorizado (Acende e exibe o alarme ao tocar)';

  @override
  String get optFullScreenWarn => 'Restrito (Exibirá apenas banner flutuante)';

  @override
  String get optShortcutsTitle => 'Atalhos do Sistema';

  @override
  String get optShortcutsSubtitle =>
      'Abra diretamente as telas de configuração do seu celular.';

  @override
  String get optShortcutBatteryTitle => 'Economia de Bateria';

  @override
  String get optShortcutBatterySub =>
      'Selecione \"Sem restrições\" ou \"Não otimizar\"';

  @override
  String get optShortcutExactTitle => 'Alarmes e Lembretes Exatos';

  @override
  String get optShortcutExactSub =>
      'Permitir agendamento de alarmes no minuto exato';

  @override
  String get optShortcutAutoStartTitle => 'Início Automático (Autostart)';

  @override
  String get optShortcutAutoStartSub =>
      'Permitir execução após reiniciar ou limpar memória';

  @override
  String get optShortcutNotifTitle => 'Configurações de Notificação';

  @override
  String get optShortcutNotifSub =>
      'Gerenciar canais, som e prioridade na tela';

  @override
  String get optShortcutFullScreenTitle => 'Alertas em Tela Cheia';

  @override
  String get optShortcutFullScreenSub =>
      'Permitir ativação direta do alarme (Android 14+)';

  @override
  String get optShortcutAppInfoTitle => 'Informações do App';

  @override
  String get optShortcutAppInfoSub =>
      'Permissões do sistema, armazenamento e tela cheia';

  @override
  String get optSectionGuides => 'Guias por Marca e Ajuda Técnica';

  @override
  String get optReasonsTitle => 'Por que isso acontece no Android?';

  @override
  String get optReasonsSubtitle =>
      'Conheça os motivos técnicos pelos quais o sistema pode silenciar lembretes.';

  @override
  String get optReason1Title => '1. Suspensão e \"Doze Mode\" do Android';

  @override
  String get optReason1Desc =>
      'Quando a tela desliga, o Android suspende processos em segundo plano. Sem a permissão \"Sem restrições\", os alarmes podem ser silenciados até ligar a tela novamente.';

  @override
  String get optReason2Title =>
      '2. Gestão rigorosa de memória (Xiaomi, Samsung, Huawei)';

  @override
  String get optReason2Desc =>
      'As interfaces dos fabricantes fecham apps da RAM automaticamente. Ative o \"Início Automático\" e fixe o MedDue com cadeado nos apps recentes.';

  @override
  String get optReason3Title => '3. Restrição de Alarmes Exatos (Android 12+)';

  @override
  String get optReason3Desc =>
      'Nas versões modernas do Android, os apps exigem autorização explícita para agendar alarmes no minuto exato. Sem isso, o sistema pode atrasá-los de 10 a 30 minutos.';

  @override
  String get optReason4Title => '4. Tela de Bloqueio e Alarme Completo';

  @override
  String get optReason4Desc =>
      'Para que o alarme acorde e exiba a tela cheia com botões de tomar e adiar, o app precisa de permissão de exibição sobre a tela de bloqueio.';

  @override
  String get optBrandGuideTitle => 'Guia por Fabricante';

  @override
  String optBrandGuideSubtitle(String manufacturer) {
    return 'Dispositivo detectado: $manufacturer. Passos específicos por marca:';
  }

  @override
  String get optBrandXiaomiStep1 =>
      '1. Toque em \"Início Automático\" acima e ative o MedDue.';

  @override
  String get optBrandXiaomiStep2 =>
      '2. Em Configurações > Apps > Gerenciar apps > MedDue > Economia de bateria, escolha \"Sem restrições\".';

  @override
  String get optBrandXiaomiStep3 =>
      '3. Em \"Outras permissões\", ative \"Mostrar na tela de bloqueio\" e \"Janelas pop-up\".';

  @override
  String get optBrandXiaomiStep4 =>
      '4. Nos apps recentes, pressione e segure o cartão do MedDue e toque no cadeado 🔒.';

  @override
  String get optBrandSamsungStep1 =>
      '1. Em \"Economia de Bateria\", procure o MedDue e selecione \"Não restrito\".';

  @override
  String get optBrandSamsungStep2 =>
      '2. Vá em Configurações > Assistência do aparelho > Bateria > Limites de uso em segundo plano.';

  @override
  String get optBrandSamsungStep3 =>
      '3. Em \"Aplicativos nunca suspensos\", toque em \"+\" e adicione o MedDue.';

  @override
  String get optBrandHuaweiStep1 =>
      '1. Vá em Configurações > Bateria > Inicialização de apps > MedDue.';

  @override
  String get optBrandHuaweiStep2 =>
      '2. Desative \"Gerenciar automaticamente\".';

  @override
  String get optBrandHuaweiStep3 =>
      '3. Ative as 3 opções: Início automático, Início secundário e Executar em segundo plano.';

  @override
  String get optBrandOppoStep1 =>
      '1. Vá em Configurações > Bateria > Mais configurações > Uso de bateria do app > MedDue.';

  @override
  String get optBrandOppoStep2 =>
      '2. Ative \"Permitir atividade em segundo plano\" e \"Início automático\".';

  @override
  String get optBrandOppoStep3 =>
      '3. Bloqueie o app com cadeado em Aplicativos recentes.';

  @override
  String get optBrandGenericTitle => 'Motorola / Google Pixel / Genérico';

  @override
  String get optBrandGenericStep1 =>
      '1. Vá em Informações do App > Uso da bateria > \"Sem restrições\".';

  @override
  String get optBrandGenericStep2 =>
      '2. Vá em Informações do App > Alarmes e lembretes > \"Permitido\".';

  @override
  String get optBrandGenericStep3 =>
      '3. Desative \"Pausar atividade do app se não for usado\".';

  @override
  String get optDontKillTitle => 'Banco de Dados DontKillMyApp';

  @override
  String get optDontKillSubtitle =>
      'Confira dicas adicionais para qualquer modelo.';

  @override
  String get optDontKillVisit => 'Visitar';

  @override
  String get optDoneButton => 'Entendido e Configurado';

  @override
  String get privacyHistoryDeletedSnack =>
      'Histórico de medicamentos excluído com sucesso.';

  @override
  String privacyHistoryDeleteErrorSnack(String error) {
    return 'Erro ao excluir histórico: $error';
  }

  @override
  String get privacyClearHistoryDialogTitle => 'Excluir histórico médico?';

  @override
  String get privacyClearHistoryDialogBody =>
      'Esta ação excluirá permanentemente todos os seus medicamentos registrados e seus lembretes agendados. Esta ação não pode ser desfeita.\n\nDeseja continuar?';

  @override
  String get privacyDeleteAllButton => 'Excluir Tudo';

  @override
  String get privacyChatsDeletedSnack =>
      'Histórico de conversas com a Midi excluído com sucesso.';

  @override
  String privacyChatsDeleteErrorSnack(String error) {
    return 'Erro ao excluir conversas: $error';
  }

  @override
  String get privacyClearChatsDialogTitle => 'Excluir conversas com a Midi?';

  @override
  String get privacyClearChatsDialogBody =>
      'Esta ação excluirá permanentemente todo o seu histórico de conversas com a assistente Midi. Esta ação não pode ser desfeita.\n\nDeseja continuar?';

  @override
  String get privacyAccountDeletedSnack =>
      'Sua conta e todos os seus dados foram excluídos corretamente.';

  @override
  String get privacyAccountDeleteErrorFallback => 'Erro ao excluir a conta.';

  @override
  String get privacyGoogleReauthErrorFallback =>
      'Erro ao reautenticar com o Google.';

  @override
  String get privacyReauthTitle => 'Confirme sua senha';

  @override
  String get privacyReauthBody =>
      'Por motivos de segurança, digite sua senha atual para confirmar a exclusão definitiva da sua conta:';

  @override
  String get privacyReauthPasswordLabel => 'Senha';

  @override
  String get privacyReauthConfirmButton => 'Confirmar Exclusão';

  @override
  String get privacyDeleteAccountDialogTitle =>
      'Excluir conta permanentemente?';

  @override
  String get privacyDeleteAccountDialogBody =>
      'Esta ação é definitiva e IRREVERSÍVEL.\n\nOs seguintes dados serão excluídos permanentemente do MedDue:\n• Sua conta e credenciais de acesso\n• Todos os seus tratamentos e lembretes\n• Seus perfis gerenciados de cuidadores ou pets\n• Seu histórico médico e de consultas com a Midi\n\nTem certeza de que deseja continuar?';

  @override
  String get privacyDeleteMyAccountButton => 'Excluir Minha Conta';

  @override
  String get tutorialGuideCloseTooltip => 'Fechar guia';

  @override
  String get tutorialIllusCoreLosartan => 'Losartana 50 mg';

  @override
  String get tutorialIllusCoreVitaminD => 'Vitamina D3';

  @override
  String get tutorialIllusCoreCalendarSync =>
      'Visualização semanal e mensal sincronizada';

  @override
  String get tutorialIllusCoreOptimalAdh => 'Adesão ideal';

  @override
  String get tutorialIllusCoreStreak =>
      'Sequência de 14 dias sem esquecer suas doses.';

  @override
  String get tutorialIllusCoreMidiQ =>
      '“Posso tomar este medicamento no café da manhã?”';

  @override
  String get tutorialIllusCaregiverGrandpa => 'Vovô Carlos';

  @override
  String get tutorialIllusCaregiverMyProfile => 'Meu Perfil';

  @override
  String get tutorialIllusCaregiverAll => 'Todos';

  @override
  String get tutorialIllusCaregiverShortName => 'Vovô';

  @override
  String get tutorialIllusCaregiverLinked => 'Vovô Carlos · Familiar vinculado';

  @override
  String get tutorialIllusCaregiverLiveQr => 'Vinculado ao vivo por QR ou link';

  @override
  String get tutorialIllusAnimalAlert => '⚠️ Dose pendente para Michi';

  @override
  String get tutorialIllusCaregiverAlert =>
      '⚠️ Vovô Carlos ainda não registrou sua dose';

  @override
  String get tutorialIllusAlertDelay =>
      'Passaram 5 min. Você pode registrar ou avisá-lo.';

  @override
  String get tutorialIllusActionTake => 'Tomar';

  @override
  String get tutorialIllusActionSkip => 'Omitir';

  @override
  String get tutorialIllusActionSnooze => 'Adiar';

  @override
  String get tutorialIllusHideMyProfile =>
      'Ocultar \"Meu Perfil\": Desativado (suas receitas seguem visíveis)';

  @override
  String get tutorialIllusAnimalCardTitle => 'Michi · Felino';

  @override
  String get tutorialIllusAnimalCardSub => '4.2 kg · Box 3 · Chip ativo';

  @override
  String get tutorialIllusFamilyChip => 'Família';

  @override
  String get tutorialIllusPetsChip => 'Pets';

  @override
  String get tutorialIllusVetTeamSync =>
      'Equipe veterinária sincronizada em tempo real';

  @override
  String get tutorialIllusProUnlimited => 'Receitas e perfis ilimitados';

  @override
  String get tutorialIllusProWidgets => 'Widgets interativos na tela inicial';

  @override
  String get tutorialIllusProMidiVoice =>
      'Assistente Midi IA com voz em tempo real';

  @override
  String get tutorialIllusProPdfReady =>
      'Relatório clínico de adesão pronto em PDF';

  @override
  String get tutorialIllusProShareTitle => 'Compartilhe por QR ou link';

  @override
  String get tutorialIllusProShareSub =>
      'Até 5 familiares ou 50 membros da equipe.';

  @override
  String get qrTeamSheetTitle => 'Equipe e Acesso Compartilhado';

  @override
  String get qrPlanSeatsTitle => 'Vagas do plano';

  @override
  String qrPlanSeatsCount(int used, int total) {
    return '$used de $total usuários';
  }

  @override
  String qrLinkedMembersTitle(int count) {
    return 'Membros vinculados ($count)';
  }

  @override
  String get qrEmptyMembersCaregiver =>
      'Ainda não há membros vinculados. Quando escanearem seu QR, aparecerão aqui e no Modo Cuidador automaticamente.';

  @override
  String get qrEmptyMembersSimple =>
      'Ainda não há membros vinculados. Quando escanearem seu QR, aparecerão aqui.';

  @override
  String get qrMemberStatusActive => 'Ativo';

  @override
  String get qrMemberStatusInvited => 'Convidado';

  @override
  String get qrCaregiverModeBadge => 'Modo Cuidador';

  @override
  String qrAlertDelayBadge(int minutes) {
    return 'Alerta +${minutes}m';
  }

  @override
  String get qrEditMemberTooltip => 'Editar membro';

  @override
  String get qrRemoveAccessTooltip => 'Remover acesso';

  @override
  String get qrScanInstruction =>
      'Peça à sua equipe ou família para escanear este QR ou inserir o código no MedDue Pro.';

  @override
  String get qrRegenerateTooltip => 'Gerar novo código QR';

  @override
  String get qrCopyCodeButton => 'Copiar código';

  @override
  String get qrCopyLinkButton => 'Copiar link';

  @override
  String get qrShareInviteButton => 'Compartilhar convite';

  @override
  String get qrInviteByEmailHeader => 'Convidar por e-mail';

  @override
  String get qrEmailHint => 'email@clinica.com';

  @override
  String get qrAddMemberButton => 'Adicionar';

  @override
  String qrShareMessageBody(String groupName, String inviteLink, String code) {
    return 'Entre no meu plano $groupName no MedDue! 🎉\n\nAbra ou copie este link no MedDue Pro:\n$inviteLink\n\nOu insira o código: $code';
  }

  @override
  String qrShareSubject(String groupName) {
    return 'Convite para $groupName no MedDue';
  }

  @override
  String get qrFamilyNameDialogTitle => 'Nome da família';

  @override
  String get qrOrgNameDialogTitle => 'Nome da equipe / organização';

  @override
  String get qrFamilyNameHint => 'Ex.: Família Silva';

  @override
  String get qrOrgNameHint => 'Ex.: Clínica São Rafael';

  @override
  String get qrOrgNameResetSnack => 'Nome restaurado para o padrão do plano';

  @override
  String qrOrgNameUpdatedSnack(String name) {
    return 'Nome atualizado para \"$name\"';
  }

  @override
  String qrOrgNameErrorSnack(String error) {
    return 'Não foi possível atualizar o nome: $error';
  }

  @override
  String get qrEditMemberTitle => 'Editar membro';

  @override
  String get qrMemberNameLabel => 'Nome ou apelido';

  @override
  String get qrMemberNameHint => 'Ex.: Vovô Carlos';

  @override
  String get qrMemberRoleLabel => 'Função no grupo';

  @override
  String get qrMissedAlertTitle => 'Avisar se não tomar a dose';

  @override
  String get qrMissedAlertDesc =>
      'Receba uma notificação se o horário passar sem registro, para lembrar ou marcar por ele.';

  @override
  String get qrMemberUpdatedSnack => 'Membro atualizado com sucesso';

  @override
  String qrMemberUpdateErrorSnack(String error) {
    return 'Não foi possível atualizar o membro: $error';
  }

  @override
  String get qrInvalidEmailSnack => 'Insira um e-mail válido.';

  @override
  String qrInviteRegisteredSnack(String email) {
    return 'Convite registrado para $email';
  }

  @override
  String qrRemoveMemberTitle(String name) {
    return 'Remover $name do grupo?';
  }

  @override
  String get qrRemoveMemberBody =>
      'Esta pessoa perderá o acesso compartilhado ao MedDue Pro até ser convidada novamente.';

  @override
  String get qrRemoveButton => 'Remover';

  @override
  String qrMemberRemovedSnack(String name) {
    return '$name foi removido do grupo';
  }

  @override
  String qrMemberRemoveErrorSnack(String error) {
    return 'Não foi possível remover o usuário: $error';
  }

  @override
  String get qrRegeneratedSnack =>
      'Novo código QR gerado. O anterior foi desativado.';

  @override
  String qrRegenerateErrorSnack(String error) {
    return 'Erro ao gerar novo código: $error';
  }

  @override
  String get qrScannerCloseTooltip => 'Fechar scanner';

  @override
  String get qrScannerTorchTooltip => 'Lanterna';

  @override
  String get qrScannerHint =>
      'Aponte para o código QR da sua família, clínica, veterinária ou hospital para ativar seu acesso.';

  @override
  String get planFullPersonal => 'MedDue Pro Pessoal';

  @override
  String get planFullFamily => 'MedDue Pro Família';

  @override
  String get planFullVet => 'MedDue Veterinárias';

  @override
  String get planFullClinic => 'MedDue Clínicas';

  @override
  String get planFullHospital => 'MedDue Hospitais';

  @override
  String get cgManagePatientsTitle => 'Gestão de Pacientes';

  @override
  String get cgManagePetsTitle => 'Gestão de Pets / Pacientes';

  @override
  String get cgAddPatientButton => 'Adicionar Paciente';

  @override
  String get cgAddPetButton => 'Adicionar Pet';

  @override
  String get cgSummaryPatientsTitle => 'Resumo de Pacientes';

  @override
  String get cgSummaryPetsTitle => 'Resumo de Pets';

  @override
  String get cgModeBadgeAnimals => 'Modo Animais';

  @override
  String get cgModeBadgeClinical => 'Modo Clínico';

  @override
  String get cgModeBadgeFamily => 'Modo Familiar';

  @override
  String get cgStatTotal => 'Total';

  @override
  String get cgStatMicrochip => 'Com Microchip';

  @override
  String get cgStatInRoom => 'No Quarto';

  @override
  String get cgStatLinked => 'Vinculados';

  @override
  String get cgListPatientsTitle => 'Lista de Pacientes';

  @override
  String get cgListPetsTitle => 'Lista de Pets';

  @override
  String get cgEmptyPatientsTitle => 'Você não tem pacientes registrados';

  @override
  String get cgEmptyPetsTitle => 'Você não tem pets registrados';

  @override
  String get cgEmptyPatientsDesc =>
      'Adicione pacientes familiares ou hospitalares para gerenciar seus medicamentos.';

  @override
  String get cgEmptyPetsDesc =>
      'Adicione seus pets ou pacientes veterinários para gerenciar seus medicamentos e doses.';

  @override
  String get cgAddFirstPatient => 'Adicionar Primeiro Paciente';

  @override
  String get cgAddFirstPet => 'Adicionar Primeiro Pet';

  @override
  String cgBadgeRoom(String room) {
    return 'Quarto: $room';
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
  String get cgBadgeHasNotes => 'Com notas';

  @override
  String get cgDeletePatientTitle => 'Excluir Paciente';

  @override
  String get cgDeletePetTitle => 'Excluir Pet';

  @override
  String cgDeletePatientBody(String name) {
    return 'Tem certeza de que deseja excluir \"$name\"?\n\nIsso removerá permanentemente seus medicamentos e histórico associados.';
  }

  @override
  String cgDeletePetBody(String name) {
    return 'Tem certeza de que deseja excluir \"$name\"?\n\nIsso removerá permanentemente seus medicamentos e tratamentos associados.';
  }

  @override
  String get cgDeletedPatientSnack => 'Paciente excluído com sucesso.';

  @override
  String get cgDeletedPetSnack => 'Pet excluído com sucesso.';

  @override
  String cgDeleteErrorSnack(String error) {
    return 'Erro ao excluir: $error';
  }

  @override
  String get cgEditPatientTitle => 'Editar Paciente';

  @override
  String get cgEditPetTitle => 'Editar Pet / Animal';

  @override
  String get cgAddPetPageTitle => 'Adicionar Pet / Animal';

  @override
  String get cgTabManagedProfile => 'Perfil Gerenciado';

  @override
  String get cgTabPetProfile => 'Perfil do Pet';

  @override
  String get cgTabLinkEmail => 'Vincular por E-mail';

  @override
  String get cgTabLinkTutor => 'Vincular Tutor';

  @override
  String get cgLinkExistingTitle => 'Vincular Conta Existente';

  @override
  String get cgLinkExistingSubtitle =>
      'O usuário deve ter uma conta registrada no MedDue';

  @override
  String get cgLinkEmailLabel => 'E-mail do usuário';

  @override
  String get cgLinkEmailHint => 'exemplo@email.com';

  @override
  String get cgLinkUserButton => 'Vincular Usuário';

  @override
  String get cgSectionMainInfo => 'Informações Principais';

  @override
  String get cgSectionPetInfo => 'Informações do Pet';

  @override
  String get cgPatientNameLabel => 'Nome / Apelido do Paciente';

  @override
  String get cgPetNameLabel => 'Nome do Pet / Animal';

  @override
  String get cgPatientNameHint => 'Ex.: João Silva';

  @override
  String get cgPetNameHint => 'Ex.: Max, Luna, Toby';

  @override
  String get cgSpeciesLabel => 'Espécie';

  @override
  String get cgSpecifySpeciesLabel => 'Especificar Espécie';

  @override
  String get cgSpecifySpeciesHint => 'Ex.: Furão, Papagaio, Ouriço';

  @override
  String get cgBreedLabel => 'Raça / Mistura (Opcional)';

  @override
  String get cgBreedHint => 'Ex.: Golden Retriever, Siamês, SRD';

  @override
  String get cgWeightLabel => 'Peso em kg (Opcional)';

  @override
  String get cgWeightHint => 'Ex.: 14.5';

  @override
  String get cgMicrochipLabel => 'Microchip / ID (Opcional)';

  @override
  String get cgMicrochipHint => 'Ex.: 981098...';

  @override
  String get cgRoleStatusLabel => 'Função / Status';

  @override
  String get cgRelationshipRoleLabel => 'Parentesco / Função';

  @override
  String get cgFamilyRelationLabel => 'Parentesco Familiar';

  @override
  String get cgSpecifyRelLabel => 'Especificar Parentesco / Função';

  @override
  String get cgSpecifyRelHintAnimal => 'Ex.: Em lar temporário';

  @override
  String get cgSpecifyRelHintHuman => 'Ex.: Tio, Cuidador';

  @override
  String get cgVetAreaLabel => 'Área / Sala Veterinária';

  @override
  String get cgCategoryFloorLabel => 'Categoria / Andar';

  @override
  String get cgSpecifyAreaLabel => 'Especificar Área / Sala';

  @override
  String get cgSpecifyCategoryLabel => 'Especificar Categoria / Andar';

  @override
  String get cgSpecifyAreaHint => 'Ex.: Cirurgia, Internação';

  @override
  String get cgSpecifyCategoryHint => 'Ex.: Ala Sul, UTI';

  @override
  String get cgCageBoxLabel => 'Gaiola / Box / Canil (Opcional)';

  @override
  String get cgRoomBedLabel => 'Quarto / Leito';

  @override
  String get cgCageBoxHint => 'Ex.: Box 3, Gaiola B';

  @override
  String get cgRoomBedHint => 'Ex.: 204B';

  @override
  String get cgSectionMedInfo => 'Informações Médicas (Opcional)';

  @override
  String get cgSectionVetInfo => 'Informações Veterinárias (Opcional)';

  @override
  String get cgBloodTypeLabel => 'Tipo Sanguíneo';

  @override
  String get cgSpecifyBloodLabel => 'Especificar Tipo Sanguíneo';

  @override
  String get cgAllergiesLabelHuman => 'Alergias ou Observações';

  @override
  String get cgAllergiesLabelAnimal => 'Alergias ou Contraindicações';

  @override
  String get cgAllergiesHintHuman => 'Ex.: Penicilina, Intolerância à lactose';

  @override
  String get cgAllergiesHintAnimal => 'Ex.: Ivermectina, Alergia a frango';

  @override
  String get cgVetNotesLabel => 'Notas Clínicas / Orientações do Veterinário';

  @override
  String get cgVetNotesHint =>
      'Ex.: Não dar banho por 10 dias, oferecer comprimidos com ração úmida...';

  @override
  String get cgColorIdentifier => 'Cor Identificadora';

  @override
  String get cgSaveChanges => 'Salvar Alterações';

  @override
  String get cgSavePatient => 'Salvar Paciente';

  @override
  String get cgSavePet => 'Salvar Pet';

  @override
  String get cgEmailRequiredSnack => 'Por favor, insira um e-mail.';

  @override
  String get cgUserNotFoundSnack =>
      'Nenhum usuário encontrado com esse e-mail.';

  @override
  String get cgCannotLinkSelfSnack => 'Você não pode vincular a si mesmo.';

  @override
  String cgUserLinkedSnack(String name) {
    return 'Usuário $name vinculado com sucesso!';
  }

  @override
  String cgLinkErrorSnack(String error) {
    return 'Erro ao vincular: $error';
  }

  @override
  String get cgPatientNameRequiredSnack => 'O nome do paciente é obrigatório.';

  @override
  String get cgPetNameRequiredSnack => 'O nome do pet é obrigatório.';

  @override
  String get cgPatientUpdatedSnack => 'Paciente atualizado com sucesso!';

  @override
  String get cgPetUpdatedSnack => 'Pet/Animal atualizado com sucesso!';

  @override
  String get cgPatientAddedSnack => 'Paciente adicionado com sucesso!';

  @override
  String get cgPetAddedSnack => 'Pet/Animal adicionado com sucesso!';

  @override
  String cgSaveErrorSnack(String error) {
    return 'Erro ao salvar: $error';
  }

  @override
  String get cgOptUnknown => 'Não sei';

  @override
  String get cgOptCustom => 'Personalizado';

  @override
  String get cgRelChild => 'Filho(a)';

  @override
  String get cgRelParent => 'Pai/Mãe';

  @override
  String get cgRelGrandparent => 'Avô/Avó';

  @override
  String get cgRelPartner => 'Parceiro(a)';

  @override
  String get cgRelSibling => 'Irmão(ã)';

  @override
  String get cgRelPatient => 'Paciente';

  @override
  String get cgRelResident => 'Residente';

  @override
  String get cgRelLinkedFamily => 'Familiar Vinculado';

  @override
  String get cgRelLinkedTutor => 'Tutor Vinculado';

  @override
  String get cgRelOwnPet => 'Pet próprio';

  @override
  String get cgRelClinicPet => 'Paciente na clínica';

  @override
  String get cgRelObservation => 'Em observação';

  @override
  String get cgRelAdoption => 'Para adoção';

  @override
  String cgCatFloor(String num) {
    return 'Andar $num';
  }

  @override
  String cgCatWing(String wing) {
    return 'Ala $wing';
  }

  @override
  String get cgSpecDog => 'Canino (Cão)';

  @override
  String get cgSpecCat => 'Felino (Gato)';

  @override
  String get cgSpecHorse => 'Equino (Cavalo)';

  @override
  String get cgSpecBovine => 'Bovino';

  @override
  String get cgSpecBird => 'Ave';

  @override
  String get cgSpecRodent => 'Roedor / Coelho';

  @override
  String get cgSpecPorcine => 'Suíno';

  @override
  String get cgSpecExotic => 'Exótico';

  @override
  String get cgDialogEditPerson => 'Editar Pessoa';

  @override
  String get cgDialogAddPerson => 'Adicionar Pessoa';

  @override
  String get cgDialogTabLinkEmail => 'Vincular (E-mail)';

  @override
  String get cgDialogTabCreateLocal => 'Criar Local';

  @override
  String get cgDialogSaveProfile => 'Salvar Perfil';

  @override
  String get cgDialogLinkDesc => 'Vincular com um usuário existente do MedDue.';

  @override
  String get cgDialogLocalDesc =>
      'Criar um perfil gerenciado inteiramente por você.';

  @override
  String get cgDialogEmailLabel => 'E-mail';

  @override
  String get cgDialogNameAliasLabel => 'Nome / Apelido';

  @override
  String get cgDialogNameAliasHint => 'Ex.: Mãe, João';

  @override
  String get cgDialogRelIdLabel => 'Parentesco / Identificador';

  @override
  String get cgDialogKinshipLabel => 'Parentesco';

  @override
  String get cgDialogSpecifyRelLabel => 'Especificar Parentesco';

  @override
  String get cgDialogBloodOptLabel => 'Tipo Sanguíneo (Opcional)';

  @override
  String get cgDialogAllergiesOptLabel => 'Alergias (Opcional)';

  @override
  String get cgDialogAllergiesShortHint => 'Ex.: Penicilina';

  @override
  String get cgDialogLinkedSuccess => 'Perfil vinculado com sucesso';

  @override
  String get cgDialogUpdatedSuccess => 'Perfil atualizado com sucesso';

  @override
  String get cgDialogCreatedSuccess => 'Perfil criado com sucesso';

  @override
  String get cgDialogUserNotFound => 'Usuário não encontrado.';

  @override
  String get cgDialogCannotLinkOwn =>
      'Você não pode vincular sua própria conta.';

  @override
  String get onbPrevStepTooltip => 'Passo anterior';

  @override
  String get onbCloseTooltip => 'Fechar assistente';

  @override
  String get onbRemovePhoto => 'Remover foto';

  @override
  String get onbWelcomeHeading => 'Bem-vindo ao MedDue';

  @override
  String get onbWelcomeSub =>
      'Seu assistente inteligente para nunca esquecer uma dose e cuidar de quem você ama.';

  @override
  String get onbPillar1Title => 'Pontualidade offline';

  @override
  String get onbPillar1Sub =>
      'Alarmes exatos mesmo sem sinal ou em modo avião.';

  @override
  String get onbPillar2Title => 'Privacidade médica protegida';

  @override
  String get onbPillar2Sub =>
      'Seus tratamentos e receitas ficam protegidos e isolados.';

  @override
  String get onbPillar3Title => 'Pessoal, cuidador e pets';

  @override
  String get onbPillar3Sub =>
      'Gerencie suas doses ou as de quem você ama em um só lugar.';

  @override
  String get onbMedicalNotice =>
      'Aviso médico: o MedDue é uma ferramenta de lembrete e registro. Não é um dispositivo médico nem substitui a orientação do seu médico.';

  @override
  String get onbTermsPill => 'Termos de Uso';

  @override
  String get onbPrivacyPill => 'Privacidade';

  @override
  String get onbAcceptPrefix => 'Li e aceito os ';

  @override
  String get onbAcceptTermsLink => 'Termos de Serviço';

  @override
  String get onbAcceptAnd => ' e a ';

  @override
  String get onbAcceptPrivacyLink => 'Política de Privacidade';

  @override
  String get onbAcceptSuffix => ' do MedDue.';

  @override
  String get onbTrustFooter =>
      'Google Play • LGPD/RGPD • Sem venda de dados médicos';

  @override
  String get onbPurposeHeaderTitle => 'Para que você usará o MedDue?';

  @override
  String get onbPurposeHeaderSub =>
      'Adaptaremos as cores, a tela inicial e os recursos à sua rotina.';

  @override
  String get onbPurposePersonalTitle => 'Para mim (Uso Pessoal)';

  @override
  String get onbPurposePersonalSub =>
      'Registre seus próprios medicamentos, receitas e acompanhe sua adesão diária.';

  @override
  String get onbPurposeCaregiverTitle => 'Sou Cuidador / Familiar';

  @override
  String get onbPurposeCaregiverSub =>
      'Gerencie as doses de pais, filhos ou pacientes em perfis separados.';

  @override
  String get onbCareTypeLabel => 'Tipo de cuidado';

  @override
  String get onbCareTypeFamily => 'Familiar';

  @override
  String get onbCareTypeClinical => 'Clínico';

  @override
  String get onbPurposeAnimalTitle => 'Pets e Animais';

  @override
  String get onbPurposeAnimalSub =>
      'Controle doses, vacinas e tratamentos veterinários em um espaço dedicado.';

  @override
  String get onbAnimalModeLabel => 'Modalidade';

  @override
  String get onbAnimalModeHome => 'Casa';

  @override
  String get onbAnimalModeVet => 'Veterinária';

  @override
  String get onbStyleHeaderTitle => 'Escolha seu estilo visual';

  @override
  String get onbStyleHeaderSub =>
      'Assim ficará sua tela de Receitas e a barra de navegação.';

  @override
  String get onbStyleModern => 'Moderna';

  @override
  String get onbStyleClassic => 'Clássica';

  @override
  String get onbStyleAccessible => 'Acessível';

  @override
  String get onbStyleModernDesc =>
      'Barra flutuante tipo cápsula e botão + integrado.';

  @override
  String get onbStyleClassicDesc =>
      'Barra inferior sólida e botão + à direita.';

  @override
  String get onbStyleAccessibleDesc =>
      'Máxima legibilidade e conforto tátil para uso diário simples.';

  @override
  String get onbTagLargeText => 'Texto grande';

  @override
  String get onbTagLargeButtons => 'Botões grandes';

  @override
  String get onbTagHighContrast => 'Alto contraste';

  @override
  String get onbCalHeaderTitle => 'Visualização do calendário';

  @override
  String get onbCalHeaderSub =>
      'Escolha quantos dias ver por vez no seu calendário de doses.';

  @override
  String get onbCalWeekly => 'Semanal';

  @override
  String get onbCalBiweekly => 'Quinzenal';

  @override
  String get onbCalMonthly => 'Mensal';

  @override
  String get onbCalWeeklyDesc =>
      'Mostra 1 semana e deixa mais espaço para suas doses.';

  @override
  String get onbCalBiweeklyDesc =>
      'Mostra 2 semanas seguidas para planejar melhor.';

  @override
  String get onbCalMonthlyDesc => 'Visão completa do mês com status por dia.';

  @override
  String get onbThemeHeaderTitle => 'Tema da tela';

  @override
  String get onbThemeHeaderSub =>
      'Ajuste o brilho do MedDue conforme sua preferência ou horário.';

  @override
  String get onbThemeLight => 'Claro';

  @override
  String get onbThemeDark => 'Escuro';

  @override
  String get onbThemeSystem => 'Sistema';

  @override
  String get onbThemeLightDesc =>
      'Superfícies claras e leves para usar de dia.';

  @override
  String get onbThemeDarkDesc =>
      'Confortável para os olhos em ambientes com pouca luz.';

  @override
  String get onbThemeSystemDesc =>
      'Segue o modo claro ou escuro configurado no seu celular.';

  @override
  String get onbRemHeaderTitle => 'Como quer receber os avisos?';

  @override
  String get onbRemHeaderSub =>
      'Escolha a intensidade do alerta para suas doses.';

  @override
  String get onbRemAlarm => 'Alarme';

  @override
  String get onbRemActive => 'Ativo';

  @override
  String get onbRemInfo => 'Informativo';

  @override
  String get onbRemAlarmDesc =>
      'Toca continuamente como despertador e acende a tela.';

  @override
  String get onbRemActiveDesc =>
      'Notificação interativa para Tomar, Omitir ou Adiar.';

  @override
  String get onbRemInfoDesc =>
      'Aviso discreto ideal se você já tem uma rotina diária fixa.';

  @override
  String get onbSnoozeLabel => 'Adiar:';

  @override
  String get onbHideNamesOnLock => 'Ocultar nomes na tela de bloqueio';

  @override
  String get onbPermHeaderTitle => 'Ative as permissões essenciais';

  @override
  String get onbPermHeaderSub =>
      'Para que seus lembretes toquem na hora certa mesmo com o celular bloqueado.';

  @override
  String get onbPermAllReadyTitle => 'Tudo pronto para avisar na hora certa';

  @override
  String get onbPermAllReadySub =>
      'Suas notificações e alarmes estão configurados corretamente.';

  @override
  String get onbPermQuickTitle => 'Configuração rápida';

  @override
  String get onbPermQuickSub =>
      'Conceda os alertas básicos em um toque antes de ajustar o sistema.';

  @override
  String get onbPermRequestBtn => 'Solicitar permissões do sistema';

  @override
  String get onbPermNotifTitle => 'Notificações';

  @override
  String get onbPermNotifSub =>
      'Receba avisos pontuais e botões rápidos para suas doses.';

  @override
  String get onbPermNotifSubIos =>
      'Receba avisos pontuais e lembretes dos seus medicamentos.';

  @override
  String get onbPermExactTitle => 'Alarmes exatos';

  @override
  String get onbPermExactSub => 'Toca no minuto exato sem atrasos do sistema.';

  @override
  String get onbPermBatteryTitle => 'Bateria sem restrições';

  @override
  String get onbPermBatterySub =>
      'Evita que o celular silencie o MedDue em segundo plano.';

  @override
  String get onbPermFullTitle => 'Alertas em tela cheia';

  @override
  String get onbPermFullSub =>
      'Acende a tela como despertador quando chegar a hora da dose.';

  @override
  String get onbPermLaterHint =>
      'Você pode continuar e ajustá-los depois em Configurações.';

  @override
  String get onbPermPillReady => 'Pronto';

  @override
  String get onbPermPillEnable => 'Ativar';

  @override
  String onbSummaryGreeting(String name) {
    return 'Tudo pronto, $name!';
  }

  @override
  String get onbSummarySub =>
      'Toque em qualquer linha para ajustar um detalhe antes de salvar.';

  @override
  String get onbSummaryRowProfile => 'Perfil';

  @override
  String get onbSummaryRowPurpose => 'Objetivo';

  @override
  String get onbSummaryRowStyle => 'Estilo';

  @override
  String get onbSummaryRowCalendar => 'Calendário';

  @override
  String get onbSummaryRowTheme => 'Tema';

  @override
  String get onbSummaryRowAlerts => 'Alertas';

  @override
  String get onbSummaryRowPerms => 'Permissões';

  @override
  String get onbSummaryPrivate => 'Privado';

  @override
  String get onbSummaryVisible => 'Visível';

  @override
  String get onbSummaryPermsPending => 'Pendentes de ativação';

  @override
  String get onbSummaryPermsActive => 'Todos ativos';

  @override
  String get onbSummaryPermWarn =>
      'Há permissões de alerta pendentes. Toque aqui para ativá-las quando quiser.';

  @override
  String get onbSummaryAnimalsPrefix => 'Pets';

  @override
  String get onbSummaryCaregiverPrefix => 'Cuidador';

  @override
  String get onbMockPlanToday => 'Aqui está seu plano para hoje';

  @override
  String get onbMockSampleDate => 'Quinta, 22 de out';

  @override
  String get onbMockSampleDateShort => 'Qui, 22 de outubro';

  @override
  String get onbMockSampleMonth => 'outubro de 2026';

  @override
  String get onbMockDaySummary => 'Resumo do dia';

  @override
  String get onbMockStatPend => 'PEND.';

  @override
  String get onbMockStatTaken => 'TOMADAS';

  @override
  String get onbMockStatAdh => 'ADES.';

  @override
  String get onbMockDosesOfDay => 'Doses do dia';

  @override
  String get onbMockMedsOfDay => 'Medicamentos do dia';

  @override
  String get onbMockDoseProgress => '3 de 5 doses';

  @override
  String get onbMockDoseDetail1 => 'A cada 8h • 1 Emulsão';

  @override
  String get onbMockDoseDetail2 => 'A cada 8h • 1 Sachê';

  @override
  String get onbMockOverallPerf => 'Seu desempenho geral';

  @override
  String get onbMockDoseRatio => '211 / 337 doses';

  @override
  String get onbMockOnTimeDesc => 'Doses tomadas no horário';

  @override
  String get onbMockClinicalGoal => 'Meta clínica: 80%';

  @override
  String get onbMockCapTaken => '63% no prazo';

  @override
  String get onbMockCapMissed => '33% omitidas';

  @override
  String get onbMockCapSnoozed => 'Adiadas';

  @override
  String get onbMockCapNotified => 'A confirmar';

  @override
  String get onbMockZeroDays => '0 dias';

  @override
  String get onbMockNoStreak => 'Sem sequência';

  @override
  String get onbMockMorningMiss => 'Esquecimentos matinais';

  @override
  String get onbMockViewAnalysis => 'Ver análise →';

  @override
  String get onbMockIntWeek => 'Sem';

  @override
  String get onbMockIntMonth => 'Mês';

  @override
  String get onbMockIntYear => 'Ano';

  @override
  String get onbMockIntAll => 'Tudo';

  @override
  String get onbMockNavRx => 'Receita';

  @override
  String get onbMockNavCal => 'Cal.';

  @override
  String get onbMockNavProg => 'Prog.';

  @override
  String get onbMockAlarmBanner => 'ALARME DE MEDICAMENTO';

  @override
  String get onbMockHiddenTitle => 'Medicamento agendado';

  @override
  String get onbMockHiddenSub => 'Oculto por privacidade';

  @override
  String get onbMockMedDetail => '1 comprimido • Hora da dose';

  @override
  String get onbMockTakeDose => 'Tomar Dose';

  @override
  String onbMockSnoozeBtn(int minutes) {
    return 'Adiar ${minutes}m';
  }

  @override
  String get onbMockNow => 'agora';

  @override
  String get loadingUserData => 'Carregando dados do usuário...';

  @override
  String get registerTermsPrefix =>
      'Ao se cadastrar, você poderá personalizar sua experiência e aceitar os ';

  @override
  String get registerTermsAnd => ' e a ';

  @override
  String registerGoogleUnexpectedError(String error) {
    return 'Erro inesperado ao se cadastrar com o Google: $error';
  }

  @override
  String get authNoActiveSession => 'Não há nenhuma sessão ativa.';

  @override
  String authSignInError(String error) {
    return 'Erro ao entrar: $error';
  }

  @override
  String authSignUpError(String error) {
    return 'Erro ao criar a conta: $error';
  }

  @override
  String authSignOutError(String error) {
    return 'Erro ao sair: $error';
  }

  @override
  String get authGoogleCancelled =>
      'Login com o Google cancelado ou sem resposta.';

  @override
  String get authGoogleReauthCancelled =>
      'Reautenticação com o Google cancelada.';

  @override
  String authGoogleReauthError(String error) {
    return 'Erro de reautenticação com o Google: $error';
  }

  @override
  String get authGoogleNoToken =>
      'Não foi possível obter o token do Google. Verifique o Play Services e a configuração OAuth/SHA-1 no Firebase.';

  @override
  String get authGoogleDevError =>
      'Login do Google rejeitado (Erro 10 / DEVELOPER_ERROR). Falta registrar a impressão SHA-1 ou SHA-256 no Firebase Console para com.meditime.app.';

  @override
  String authGoogleUnexpectedError(String error) {
    return 'Erro inesperado ao entrar com o Google: $error';
  }

  @override
  String authGoogleSignInError(String error) {
    return 'Erro ao entrar com o Google: $error';
  }

  @override
  String get authGoogleAuthError => 'Erro de autenticação com o Google';

  @override
  String get authWrongPasswordReauth =>
      'Senha incorreta. Por favor, verifique suas credenciais.';

  @override
  String authDeleteAccountError(String error) {
    return 'Erro ao excluir a conta: $error';
  }

  @override
  String authDeleteAccountCodeError(String code, String message) {
    return 'Erro ao excluir a conta ($code): $message';
  }

  @override
  String get authGenericPlatformError => 'Erro de plataforma';

  @override
  String get authGenericFailure => 'Falha de autenticação';

  @override
  String get midiReportTitle => 'Reportar erro no Midi';

  @override
  String get midiReportSubtitle =>
      'Seu relato nos ajuda a melhorar a precisão e a segurança.';

  @override
  String get midiReportQuestion => 'O que deu errado?';

  @override
  String get midiReportDetailsLabel => 'Detalhes adicionais (opcional)';

  @override
  String get midiReportDetailsHint =>
      'Descreva brevemente o que aconteceu ou o que você esperava...';

  @override
  String get midiReportSubmitButton => 'Enviar relato';

  @override
  String get midiReportErrorSnack =>
      'Não foi possível enviar o relato. Verifique sua conexão e tente novamente.';

  @override
  String get midiReportSuccessSnack =>
      'Obrigado! Recebemos seu relato sobre o Midi.';

  @override
  String get midiCatIncorrectInfo => 'Informação incorreta';

  @override
  String get midiCatDoseError => 'Erro de dose / horário';

  @override
  String get midiCatVoiceIssue => 'Problema de voz';

  @override
  String get midiCatAppBug => 'Falha no app';

  @override
  String get midiCatOther => 'Outro';

  @override
  String get chatBubbleStopTooltip => 'Parar';

  @override
  String get chatBubbleListenTooltip => 'Ouvir';

  @override
  String get chatBubbleStopLabel => 'Parar leitura de voz';

  @override
  String get chatBubbleListenLabel => 'Ouvir resposta';

  @override
  String get chatBubbleRegenerateTooltip => 'Regenerar';

  @override
  String get chatBubbleRegenerateLabel => 'Regenerar resposta';

  @override
  String get chatBubbleReportTooltip => 'Reportar erro';

  @override
  String get chatBubbleReportLabel => 'Reportar erro na resposta';

  @override
  String get chatBubbleCopiedTooltip => 'Copiado';

  @override
  String get chatBubbleCopyTooltip => 'Copiar';

  @override
  String get chatBubbleCopyLabel => 'Copiar mensagem';

  @override
  String get chatHistoryBackTooltip => 'Voltar ao chat';

  @override
  String get chatHistoryTooltip => 'Histórico';

  @override
  String get chatHistoryTitle => 'Histórico de Chats';

  @override
  String get chatHistorySearchHint => 'Buscar no histórico...';

  @override
  String get chatHistoryLoginRequired => 'Entre para ver seu histórico.';

  @override
  String get chatHistoryEmpty => 'Não há chats anteriores.';

  @override
  String get chatHistoryNoMatches => 'Nenhuma correspondência encontrada.';

  @override
  String get chatHistoryUntitled => 'Sem título';

  @override
  String get chatHistoryDeleteTitle => 'Excluir chat';

  @override
  String get chatHistoryDeleteConfirm =>
      'Tem certeza de que deseja excluir esta conversa?';

  @override
  String get chatHistoryNewChat => 'Novo Chat';

  @override
  String get chatMidiSpeaking => 'Midi está falando...';

  @override
  String chatRecordingStartError(String error) {
    return 'Erro ao iniciar gravação: $error';
  }

  @override
  String chatTranscribeError(String error) {
    return 'Erro ao transcrever: $error';
  }

  @override
  String chatSaveError(String error) {
    return 'Erro ao salvar: $error';
  }

  @override
  String get chatErrMissingGroqKey =>
      'Falta configurar a chave da API Groq (--dart-define=GROQ_API_KEY=sua_chave).';

  @override
  String get chatErrInvalidGroqKey =>
      'A chave da Groq é inválida ou expirou (Erro 401). Verifique sua chave em console.groq.com.';

  @override
  String get chatErrTooLarge =>
      'A mensagem foi longa demais (Erro 413). Tente uma pergunta mais curta ou inicie uma nova conversa para limpar o contexto.';

  @override
  String get chatErrRateLimit =>
      'O limite gratuito temporário da Groq foi atingido (Erro 429). Aguarde um minuto e tente novamente.';

  @override
  String get chatErrModelNotFound =>
      'O modelo de IA solicitado está temporariamente indisponível na sua conta Groq (Erro 404).';

  @override
  String get chatErrTimeout =>
      'A resposta demorou demais. Verifique sua conexão com a internet e tente novamente.';

  @override
  String chatErrGeneric(String error) {
    return 'Não foi possível gerar uma resposta. Detalhe técnico: $error';
  }

  @override
  String get chatQuotaExceededTitle => 'Limite diário atingido';

  @override
  String chatQuotaExceededPremium(int limit) {
    return 'Você atingiu o limite de segurança de $limit consultas diárias com o Midi. Sua cota será reiniciada automaticamente às 00:00.';
  }

  @override
  String chatQuotaExceededFree(int freeLimit, int premiumLimit) {
    return 'Você completou suas $freeLimit consultas diárias gratuitas com o Midi. Sua cota será renovada automaticamente à meia-noite.\n\nVocê pode atualizar para o MedDue Premium para ter até $premiumLimit consultas diárias e respostas prioritárias.';
  }

  @override
  String get chatQuotaUnderstood => 'Entendi';

  @override
  String get chatQuotaViewPremium => 'Ver Planos Premium';

  @override
  String get chatQuotaSourceExpanded =>
      'consultas ampliadas com o assistente de IA Midi';

  @override
  String chatQuotaSourceUpTo(int limit) {
    return 'até $limit consultas diárias com o assistente Midi';
  }

  @override
  String get chatLimitsBadgeFree => 'Gratuito';

  @override
  String get chatLimitsTitle => 'Limites de uso e configurações rápidas';

  @override
  String get chatLimitsUsedToday => 'Consultas usadas hoje';

  @override
  String chatLimitsAvailable(int count) {
    return '$count consultas disponíveis';
  }

  @override
  String get chatLimitsResetAt => 'Reinicia às 00:00';

  @override
  String get chatLimitsUpgradeButton => 'Ampliar limite com Premium';

  @override
  String get chatLimitsStyleLabel => 'Estilo de resposta';

  @override
  String get chatLimitsVoiceTitle => 'Voz neural e velocidade';

  @override
  String get chatLimitsVoiceSubtitle => 'Escolha e teste as vozes disponíveis';

  @override
  String chatLimitsTooltip(int remaining, int limit) {
    return 'Limites e configurações do Midi ($remaining/$limit disponíveis)';
  }

  @override
  String chatBannerPetAssisting(String name, String species, String weight) {
    return 'Modo Pets • Assistindo $name ($species$weight)';
  }

  @override
  String get chatBannerPetDefaultSpecies => 'Pet';

  @override
  String chatBannerPetGeneral(int count) {
    return 'Modo Pets • Visão Geral ($count pets cadastrados)';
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
    return 'Quarto $room';
  }

  @override
  String chatBannerCaregiverGeneral(String mode, int count) {
    return '$mode • Visão Geral ($count pacientes sob cuidado)';
  }

  @override
  String chatWelcomeAnimalProfile(String name, String species) {
    return 'Olá! Sou o Midi, seu assistente veterinário do MedDue 🐾. Ajudo você a organizar os tratamentos de **$name**$species, consultar quando cada medicação termina, lembrar as doses prescritas pelo veterinário e prevenir intoxicações com alimentos ou fármacos humanos perigosos. Como posso ajudar hoje?';
  }

  @override
  String chatWelcomeAnimalGeneral(String countText) {
    return 'Olá! Sou o Midi, seu assistente veterinário na **visão geral** 🐾$countText. Ajudo você a supervisionar os tratamentos de todos os seus pets, saber quando cada um termina e cuidar da saúde deles sem confusões. Sobre qual pet ou dose deseja consultar?';
  }

  @override
  String chatWelcomeAnimalCount(int count) {
    return ' ($count pets cadastrados)';
  }

  @override
  String chatWelcomeCaregiverProfile(String name, String room) {
    return 'Olá! Sou o Midi, seu assistente de cuidado do MedDue 🩺. Estou focado nos tratamentos e na segurança de **$name**$room. Ajudo você verificando doses pelos 5 certos, alertando sobre alergias e consultando quando cada tratamento termina. Como posso ajudar hoje?';
  }

  @override
  String chatWelcomeCaregiverGeneral(String countText) {
    return 'Olá! Sou o Midi, seu assistente de cuidado na **visão geral de pacientes** 🩺$countText. Você supervisiona vários pacientes e eu ajudo a organizar suas doses, revisar quais vencem hoje por paciente e saber quando os tratamentos terminam. Como posso ajudar hoje?';
  }

  @override
  String chatWelcomeCaregiverCount(int count) {
    return ' ($count pacientes atribuídos)';
  }

  @override
  String get chatDisclaimerAnimal =>
      'O Midi não substitui a consulta com um médico veterinário. Em caso de suspeita de intoxicação por medicamentos humanos ou emergência, procure imediatamente uma clínica veterinária.';

  @override
  String get chatDisclaimerCaregiver =>
      'O Midi é um assistente de apoio ao cuidado. A administração de medicamentos deve ser verificada conforme as prescrições médicas e a regra dos 5 certos.';

  @override
  String chatQuickPlanOf(String name) {
    return 'Plano de $name';
  }

  @override
  String get chatQuickDosesSchedules => 'Doses e horários';

  @override
  String chatPromptPetActive(String name) {
    return 'Quais são os tratamentos ativos de $name?';
  }

  @override
  String get chatQuickWhenEndsShort => 'Dias restantes e fim';

  @override
  String chatPromptPetWhenEnds(String name) {
    return 'Quando termina o tratamento de $name e quantos dias faltam?';
  }

  @override
  String get chatQuickDoseByWeightTitle => 'Dose por peso';

  @override
  String chatQuickDoseByWeightSub(String name) {
    return 'Cálculo para $name';
  }

  @override
  String chatPromptPetDoseWeight(String name) {
    return 'Como são calculadas as doses por peso para $name e por que é perigoso usar doses humanas?';
  }

  @override
  String get chatQuickToxicDrugsTitle => 'Fármacos tóxicos';

  @override
  String get chatQuickToxicDrugsSub => 'Perigos para pets';

  @override
  String get chatPromptToxicDrugs =>
      'Quais medicamentos humanos comuns são tóxicos ou mortais para cães e gatos?';

  @override
  String get chatQuickTreatmentsTitle => 'Tratamentos';

  @override
  String get chatQuickAllPetsSub => 'Ver todos os pets';

  @override
  String get chatPromptAllPetsActive =>
      'Quais são os tratamentos ativos de cada um dos meus pets?';

  @override
  String get chatQuickWhenTheyEndTitle => 'Quando terminam?';

  @override
  String get chatQuickEndPerPetSub => 'Fim por pet';

  @override
  String get chatPromptAllPetsWhenEnds =>
      'Quando termina o tratamento de cada um dos meus pets e quantos dias faltam para cada um?';

  @override
  String get chatQuickToxicDrugsDeadlySub => 'Perigos mortais';

  @override
  String get chatQuickForbiddenFoodsTitle => 'Alimentos proibidos';

  @override
  String get chatQuickForbiddenFoodsSub => 'Comidas e plantas tóxicas';

  @override
  String get chatPromptForbiddenFoods =>
      'Quais alimentos e plantas comuns em casa são tóxicos para cães e gatos?';

  @override
  String get chatQuickMedsSchedulesSub => 'Medicamentos e horários';

  @override
  String chatPromptPatientActive(String name) {
    return 'Quais são os tratamentos e horários programados para $name?';
  }

  @override
  String chatPromptPatientWhenEnds(String name) {
    return 'Quando termina o tratamento de $name e quantos dias faltam?';
  }

  @override
  String get chatQuickFiveRightsTitle => 'Os 5 certos';

  @override
  String get chatQuickFiveRightsSub => 'Segurança na administração';

  @override
  String chatPromptFiveRightsPatient(String name) {
    return 'Lembre-me da regra dos 5 certos para a administração segura de medicamentos a $name.';
  }

  @override
  String get chatQuickAlertsCareTitle => 'Alertas e cuidados';

  @override
  String get chatQuickAlertsCareSub => 'Alergias e notas';

  @override
  String chatPromptPatientAlerts(String name) {
    return 'Quais precauções e possíveis alergias devo observar nos tratamentos de $name?';
  }

  @override
  String get chatQuickPatientDosesTitle => 'Doses de pacientes';

  @override
  String get chatQuickTodaySummarySub => 'Resumo de hoje';

  @override
  String get chatPromptPatientsDosesToday =>
      'Quais são as doses programadas para hoje agrupadas por paciente?';

  @override
  String get chatQuickEndPerPatientSub => 'Fim do tratamento por paciente';

  @override
  String get chatPromptPatientsWhenEnds =>
      'Quando termina o tratamento de cada paciente e quantos dias faltam para cada um?';

  @override
  String get chatQuickClinicalSafetySub => 'Segurança clínica';

  @override
  String get chatPromptFiveRightsGeneral =>
      'Lembre-me da regra dos 5 certos para a administração segura de medicamentos.';

  @override
  String get chatQuickDoseLogTitle => 'Registro de doses';

  @override
  String get chatQuickPendingPerPatientSub => 'Pendentes por paciente';

  @override
  String get chatPromptPatientsPending =>
      'Quais doses de hoje estão marcadas como tomadas ou pendentes por paciente?';

  @override
  String editTreatScheduleAdjusted(String time) {
    return 'Horário ajustado. Primeira dose programada para $time.';
  }

  @override
  String editTreatUpdateError(String error) {
    return 'Erro ao atualizar o tratamento: $error';
  }

  @override
  String get editTreatSectionMed => 'Medicamento';

  @override
  String get editTreatMedNameLabel => 'Nome do medicamento';

  @override
  String get editTreatPresentationLabel => 'Apresentação';

  @override
  String get editTreatSectionDoses => 'Doses e Horários';

  @override
  String editTreatDosesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses/dia',
      one: '1 dose/dia',
    );
    return '$_temp0';
  }

  @override
  String get editTreatDosePerIntakeTitle => 'Dose por tomada';

  @override
  String get editTreatDosePerIntakeSub =>
      'Quantidade administrada em cada horário';

  @override
  String get editTreatFrequencyLabel => 'Frequência entre doses';

  @override
  String editTreatEveryHours(int hours) {
    return 'A cada $hours h';
  }

  @override
  String get editTreatOther => 'Outro';

  @override
  String get editTreatCustomIntervalLabel => 'Intervalo em horas';

  @override
  String get editTreatCustomIntervalHint => 'Ex: 5';

  @override
  String get editTreatCustomIntervalSuffix => 'horas';

  @override
  String get editTreatScheduledHeader => 'Horário das doses programadas';

  @override
  String get editTreatTapToAdjust => 'Toque para ajustar';

  @override
  String editTreatDoseNumber(int number) {
    return 'Dose $number';
  }

  @override
  String get editTreatSectionDuration => 'Duração do Tratamento';

  @override
  String get editTreatContinuousTitle => 'Tratamento contínuo / indefinido';

  @override
  String get editTreatContinuousSub =>
      'Para medicamentos crônicos ou sem data de término fixa';

  @override
  String get editTreatQuantityLabel => 'Quantidade';

  @override
  String get editTreatUnitLabel => 'Unidade';

  @override
  String get editTreatUnitDays => 'Dias';

  @override
  String get editTreatUnitMonths => 'Meses';

  @override
  String get editTreatUnitYears => 'Anos';

  @override
  String editTreatEndsOn(String date) {
    return 'Termina em: $date';
  }

  @override
  String get editTreatDateToday => 'Hoje';

  @override
  String get editTreatDateYesterday => 'Ontem';

  @override
  String get editTreatDateTomorrow => 'Amanhã';

  @override
  String get editTreatSectionInventory => 'Controle de Estoque';

  @override
  String get editTreatInventoryToggleTitle =>
      'Controlar estoque deste medicamento';

  @override
  String get editTreatInventoryToggleSub =>
      'Desconta doses automaticamente e alerta quando o estoque está baixo';

  @override
  String get editTreatInventoryCurrentLabel => 'Quantidade atual';

  @override
  String get editTreatInventoryCurrentHint => 'Ex: 30';

  @override
  String get editTreatInventoryTotalLabel => 'Total por caixa';

  @override
  String get editTreatInventoryTotalHint => 'Ex: 60';

  @override
  String get editTreatSectionNotes => 'Notas e Orientações Médicas';

  @override
  String get editTreatNotesHint =>
      'Ex: Tomar com as refeições, evitar tomar com antiácidos...';

  @override
  String get editTreatSavingButton => 'Salvando...';

  @override
  String get editTreatSaveChangesButton => 'Salvar Alterações';

  @override
  String get instrStep1Title => 'Passo 1: Insira os dados do usuário';

  @override
  String get instrStep1Body =>
      'Na tela inicial, insira o nome do usuário que receberá a receita. Certifique-se de escrever o nome completo e correto do paciente.';

  @override
  String get instrStep2Title => 'Passo 2: Adicione o medicamento';

  @override
  String get instrStep2Body =>
      'No campo \"Nome do medicamento\", digite o nome do medicamento receitado. Você pode inserir o nome comercial ou o nome genérico.';

  @override
  String get instrStep3Title => 'Passo 3: Selecione o horário da dose';

  @override
  String get instrStep3Body =>
      'Toque no campo \"Horário do medicamento\". Um seletor de hora será aberto. Ajuste a hora e os minutos em que o paciente deve tomar o medicamento.';

  @override
  String get instrStep4Title => 'Passo 4: Escolha o número de doses';

  @override
  String get instrStep4Body =>
      'No menu suspenso \"Número de doses\", selecione quantas vezes por dia o paciente deve tomar o medicamento. As opções disponíveis geralmente vão de 1 a 10 doses.';

  @override
  String get instrStep5Title => 'Passo 5: Revise e confirme';

  @override
  String get instrStep5Body =>
      'Revise cuidadosamente todos os dados inseridos: nome do usuário, nome do medicamento, horário e número de doses. Certifique-se de que todas as informações estejam corretas e completas.';

  @override
  String get instrStep6Title => 'Passo 6: Adicione a receita';

  @override
  String get instrStep6Body =>
      'Pressione o botão \"Adicionar\". O aplicativo validará as informações inseridas. Se estiver tudo correto, será exibida uma mensagem de confirmação indicando que a receita foi adicionada com sucesso. A nova receita ficará salva e disponível na seção de receitas do aplicativo.';

  @override
  String get helpTutorialsInteractiveTitle => 'Tutoriais e Guias Interativos';

  @override
  String get helpTutorialsInteractiveSubtitle =>
      'Aprenda a usar receitas, Modo Cuidador, Veterinária e recursos Pro.';

  @override
  String get homeTipCatVet => 'VETERINÁRIA';

  @override
  String get homeTipCatCaregiver => 'MODO CUIDADOR';

  @override
  String get homeTipPetsSelectorTitle => 'Seletor de Pets e Meu Perfil';

  @override
  String get homeTipPatientsSelectorTitle => 'Seletor de Perfil e Pacientes';

  @override
  String get homeTipPetsSelectorDesc =>
      'Alterne com um toque entre seus pets, Visão Geral ou Meu Perfil (Minhas Receitas).';

  @override
  String get homeTipPatientsSelectorDesc =>
      'Alterne com um toque entre Meu Perfil (Minhas Receitas), Visão Geral ou cada familiar/paciente.';

  @override
  String get selectPatient => 'Selecionar Paciente';

  @override
  String get tutorialCtaStartTour => 'Iniciar tour na tela';

  @override
  String get tutorialCtaManagePatients => 'Gerenciar Pacientes';

  @override
  String get tutorialCtaViewProFamily => 'Ver MedDue Pro Família';

  @override
  String get tutorialCtaSourceCaregiver => 'o Modo Cuidador Familiar e alertas';

  @override
  String get tutorialCtaManagePets => 'Gerenciar Pets';

  @override
  String get tutorialCtaViewPetPlans => 'Ver Planos com Pets';

  @override
  String get tutorialCtaSourceAnimal => 'o Modo Pets e Veterinária';

  @override
  String get tutorialCtaManageMyPlan => 'Gerenciar meu plano';

  @override
  String get tutorialCtaExplorePro => 'Explorar MedDue Pro';

  @override
  String get selectorTabFamily => 'Família';

  @override
  String get selectorTabPets => 'Pets';

  @override
  String get selectorSearchPetHint => 'Buscar pet, espécie ou baia...';

  @override
  String get selectorSearchPatientHint => 'Buscar paciente ou quarto...';

  @override
  String get selectorMyProfileTitle => 'Meu Perfil (Minhas Receitas)';

  @override
  String get selectorMyProfileSub => 'Meus medicamentos e lembretes pessoais';

  @override
  String get selectorAllPetsTitle => 'Todos os pets';

  @override
  String get selectorAllPetsSub => 'Ver o plano de todos os seus pets';

  @override
  String get selectorAllPatientsSub => 'Ver o plano de todos os seus pacientes';

  @override
  String get selectorSectionPets => 'PETS E ANIMAIS';

  @override
  String get selectorSectionPatients => 'PACIENTES';

  @override
  String get selectorSortAZ => 'Nome (A-Z)';

  @override
  String get selectorSortZA => 'Nome (Z-A)';

  @override
  String get selectorNoPetsFound => 'Nenhum pet encontrado';

  @override
  String get selectorNoPatientsFound => 'Nenhum paciente encontrado';

  @override
  String get selectorDosesToday => 'Doses hoje';

  @override
  String get selectorManagePetsTitle => 'Gerenciar pets e animais';

  @override
  String get selectorManagePatientsTitle => 'Gerenciar pacientes';

  @override
  String get selectorManagePetsSub => 'Adicionar, editar ou dar alta a pets';

  @override
  String get selectorManagePatientsSub =>
      'Adicionar, editar ou remover pacientes';

  @override
  String get pharmTitle => 'Localizador de Farmácias';

  @override
  String get pharmLocDialogTitle => 'Uso de Localização';

  @override
  String get pharmLocDialogIntro =>
      'O MedDue solicita acesso à localização do seu dispositivo enquanto você usa o Localizador de Farmácias para:';

  @override
  String get pharmLocDialogBullets =>
      '• Detectar sua posição atual e posicioná-lo no mapa.\n• Buscar e calcular a distância até farmácias e centros de saúde próximos.';

  @override
  String get pharmLocDialogPrivacyTitle => '🔒 Compromisso de Privacidade:';

  @override
  String get pharmLocDialogPrivacyBullets =>
      '• Sua localização não é armazenada em nossos servidores nem em bancos de dados externos.\n• Não coletamos localização em segundo plano.\n• Não compartilhamos com redes de anúncios ou terceiros.';

  @override
  String get pharmLocNotNow => 'Agora não';

  @override
  String get pharmLocContinue => 'Entendi e Continuar';

  @override
  String get pharmErrGpsOff =>
      'Os serviços de localização (GPS) estão desativados no seu dispositivo. Por favor, ative-os.';

  @override
  String get pharmErrPermRequired =>
      'A permissão de localização é necessária para mostrar farmácias próximas.';

  @override
  String get pharmErrPermDenied =>
      'Ative a permissão de localização para buscar farmácias próximas.';

  @override
  String get pharmErrPermForever =>
      'A permissão de localização foi negada permanentemente. Ative-a nas configurações.';

  @override
  String get pharmErrNoLocation =>
      'Não foi possível obter sua localização atual.';

  @override
  String pharmErrLoadFailed(String error) {
    return 'Não foi possível carregar o localizador: $error';
  }

  @override
  String get pharmErrOpenMaps =>
      'Não foi possível abrir o aplicativo de mapas.';

  @override
  String get pharmErrMapLoad => 'Não foi possível carregar o mapa.';

  @override
  String get pharmRadiusLabel => 'Raio:';

  @override
  String get pharmRetry => 'Tentar novamente';

  @override
  String get pharmOpenSettings => 'Abrir configurações';

  @override
  String get pharmEmptyRadius =>
      'Nenhuma farmácia encontrada dentro do raio selecionado.';

  @override
  String get pharmFoundTitle => 'Farmácias encontradas';

  @override
  String get rxCardSavedTitle => 'Receita Salva';

  @override
  String get rxCardExtractedTitle => 'Dados Extraídos da Receita';

  @override
  String get rxCardPetPatientLabel => 'Pet / Paciente';

  @override
  String get rxCardPetToTreatLabel => 'Paciente / Pet a tratar';

  @override
  String get rxCardAssignedPatientLabel => 'Paciente atribuído';

  @override
  String get rxCardPersonalMe => 'Meu Perfil Pessoal (Eu)';

  @override
  String get rxCardMedNameLabel => 'Nome do Medicamento';

  @override
  String get rxCardDosePerIntake => 'Dose por tomada';

  @override
  String get rxCardIntervalHours => 'Intervalo (horas)';

  @override
  String get rxCardDurationDays => 'Duração (dias)';

  @override
  String get rxCardExtraNotes => 'Notas adicionais';

  @override
  String get rxCardValidationName => 'O nome do medicamento é obrigatório.';

  @override
  String get rxCardValidationPositive =>
      'Dose, intervalo e duração devem ser maiores que 0.';

  @override
  String get rxCardConfirmSave => 'Confirmar e Salvar';

  @override
  String adhCardPeriodToday(String date) {
    return '$date (Hoje)';
  }

  @override
  String adhCardPeriodThisMonth(String range) {
    return '$range (Mês atual)';
  }

  @override
  String adhCardPeriodThisYear(String year) {
    return '$year (Ano atual)';
  }

  @override
  String adhCardPeriodLastDays(String range, int days) {
    return '$range (Últimos $days dias)';
  }

  @override
  String get adhCardGreatConsistency => 'Ótima constância!';

  @override
  String get adhCardNoOmissions =>
      'Você não tem omissões registradas no período avaliado.';

  @override
  String get adhCardMostMissedMorning => 'Maior omissão: Manhã';

  @override
  String get adhCardTipMorning =>
      'Dica: Deixe seu porta-comprimidos perto do café da manhã.';

  @override
  String get adhCardMostMissedAfternoon => 'Maior omissão: Tarde';

  @override
  String get adhCardTipAfternoon =>
      'Dica: Ative lembretes extras nesse horário.';

  @override
  String get adhCardMostMissedNight => 'Maior omissão: Noite';

  @override
  String get adhCardTipNight => 'Dica: Alarme 15 min antes de dormir.';

  @override
  String get adhCardMostMissedEarly => 'Maior omissão: Madrugada';

  @override
  String get adhCardTipEarly =>
      'Dica: Ajuste os horários para não interromper o sono.';

  @override
  String get adhCardRoomToImprove => 'Oportunidade de melhoria';

  @override
  String adhCardPendingCount(int count) {
    return 'Você tem $count doses pendentes ou não confirmadas neste período.';
  }

  @override
  String get adhCardLoginRequired => 'Entre para ver seu progresso.';

  @override
  String get adhCardEmptyActive =>
      'Você ainda não tem medicamentos ativos cadastrados para calcular seu progresso de adesão.';

  @override
  String get adhCardTitle => 'Relatório de Adesão';

  @override
  String get adhCardBadgeGood => '✓ Boa';

  @override
  String get adhCardBadgeFair => '⚠ Melhorável';

  @override
  String get adhCardTaken => 'Tomadas';

  @override
  String get adhCardMissed => 'Omitidas';

  @override
  String get adhCardNotified => 'Notificadas';

  @override
  String get adhCardScheduled => 'Programadas';

  @override
  String get adhCardBreakdownTitle => 'Detalhamento por tratamento';

  @override
  String adhCardBreakdownStats(int taken, int missed, int notified) {
    return 'Tomadas $taken · Omitidas $missed · Notif. $notified';
  }

  @override
  String get adhCardRecentHistory => 'Histórico recente';

  @override
  String get adhCardStatusTaken => 'Tomada';

  @override
  String get adhCardStatusMissed => 'Omitida';

  @override
  String get adhCardStatusNotified => 'Notificada';

  @override
  String get adhCardStatusPending => 'Pendente';

  @override
  String get adhCardBannerGood =>
      'Ótimo trabalho! Mantenha essa constância com seus medicamentos.';

  @override
  String get adhCardBannerFair =>
      'Sua adesão pode melhorar. Tente ativar lembretes 15 min antes de cada dose.';

  @override
  String get adhCardTapFooter =>
      'Toque para ver o relatório completo e tendências';

  @override
  String get chatRxAnalyzedPrompt =>
      'Analisei sua receita. Por favor, confirme os dados extraídos para salvá-la:';

  @override
  String get chatRxExtractFailed =>
      'Não consegui extrair as informações da receita. Certifique-se de que a foto esteja nítida e tente novamente, ou digite os dados.';

  @override
  String get chatAdhIntroToday => 'de hoje';

  @override
  String get chatAdhIntroMonth => 'deste mês';

  @override
  String get chatAdhIntroYear => 'deste ano';

  @override
  String get chatAdhIntroPeriod => 'do período consultado';

  @override
  String chatAdhIntroMessage(String period) {
    return 'Aqui está seu relatório de adesão $period com o progresso dos seus tratamentos e doses:';
  }

  @override
  String get chatReportLoginRequired => 'Entre para poder enviar relatos.';

  @override
  String chatDoseBulkUpdated(int count, String profile, String status) {
    return '**$count** doses dos seus medicamentos ativos$profile foram atualizadas para **$status** com sucesso!';
  }

  @override
  String get chatDoseNoneFound =>
      'Não encontrei nenhuma dose programada ou pendente próxima para atualizar.';

  @override
  String chatDoseMedNotFound(String med) {
    return 'O medicamento \"$med\" não foi encontrado.';
  }

  @override
  String chatDoseNoneForMed(String med, String profile) {
    return 'Não encontrei nenhuma dose pendente ou programada próxima para **$med**$profile.';
  }

  @override
  String chatDoseBulkUpdatedMed(
    int count,
    String med,
    String profile,
    String status,
  ) {
    return '**$count** doses de **$med**$profile foram atualizadas para **$status** com sucesso!';
  }

  @override
  String chatDoseSnoozed(String med, String profile, int minutes) {
    return 'Dose de **$med**$profile adiada por **$minutes minutos** com sucesso!';
  }

  @override
  String chatDoseMarked(String med, String profile, String status) {
    return 'Dose de **$med**$profile marcada como **$status** com sucesso!';
  }

  @override
  String chatDoseLowStockWarn(int remaining) {
    return '\n⚠️ *Aviso: Estoque baixo deste medicamento. Restam $remaining doses.*';
  }

  @override
  String chatDoseUpdateError(String error) {
    return 'Não consegui concluir a atualização: $error';
  }

  @override
  String get chatInteractionFallback =>
      'Uma possível interação medicamentosa foi detectada.';

  @override
  String get chatSavingTreatmentDialog => 'Salvando tratamento no MedDue...';

  @override
  String chatTreatmentSavedAnimal(String med, String name) {
    return 'Tratamento de **$med** atribuído e salvo para **$name** 🐾! Os alarmes e doses foram programados.';
  }

  @override
  String chatTreatmentSavedCaregiver(String med, String name) {
    return 'Tratamento de **$med** atribuído com sucesso a **$name** 🩺! Os alertas de administração estão ativos.';
  }

  @override
  String chatTreatmentSavedPersonal(String med) {
    return 'Tratamento de **$med** adicionado com sucesso à sua conta MedDue! Os alarmes e notificações foram configurados.';
  }

  @override
  String get evoDetailsSubtitle => 'Detalhes de adesão por período';

  @override
  String get evoKpiAverage => 'Média';

  @override
  String get evoKpiHighest => 'Maior';

  @override
  String get evoKpiLowest => 'Menor';

  @override
  String get evoBreakdownTitle => 'Detalhamento por data / período';

  @override
  String get evoEmptyPeriod => 'Não há dados registrados neste período.';

  @override
  String get evoNoDoses => 'Sem doses';

  @override
  String evoDosesTakenRatio(int taken, int total) {
    return '$taken de $total doses tomadas';
  }

  @override
  String get evoZeroScheduled => '0 doses programadas';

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
    return '$count adiadas';
  }

  @override
  String get histSheetTitle => 'Histórico de doses';

  @override
  String histDosesRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses registradas',
      one: '1 dose registrada',
    );
    return '$_temp0';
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
  String get histFilterSnoozed => 'Adiadas';

  @override
  String get histEmptyFilter => 'Não há doses registradas com este filtro.';

  @override
  String get histStatusSnoozed => 'Adiada';

  @override
  String breakdownCountPeriod(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tratamentos neste período',
      one: '1 tratamento neste período',
    );
    return '$_temp0';
  }

  @override
  String get breakdownTierHigh => 'Alta (≥80%)';

  @override
  String get breakdownTierMedium => 'Média (50-79%)';

  @override
  String get breakdownTierLow => 'Baixa (<50%)';

  @override
  String get breakdownSearchHint => 'Buscar medicamento...';

  @override
  String get breakdownEmptyFilter =>
      'Não há tratamentos registrados com este filtro.';

  @override
  String get streakMilestone7 => 'Semana Impecável';

  @override
  String get streakMilestone14 => 'Hábito de Ferro';

  @override
  String get streakMilestone30 => 'Mês Perfeito';

  @override
  String get streakMilestoneMastery => 'Maestria Clínica';

  @override
  String get streakBadgeActive => 'SEQUÊNCIA ATIVA';

  @override
  String get streakBadgeNone => 'SEM SEQUÊNCIA';

  @override
  String streakDaysHeadline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DIAS',
      one: '1 DIA',
    );
    return '$_temp0';
  }

  @override
  String get streakMsgOnFire => 'Sua sequência está pegando fogo!';

  @override
  String get streakMsgStarted => 'Constância acesa!';

  @override
  String get streakMsgZero => 'Hoje é o dia ideal para iniciar sua sequência!';

  @override
  String get streakBodyMotivation =>
      'Tomar cada medicamento na hora fortalece sua saúde e cria hábitos duradouros de bem-estar.';

  @override
  String get streakWeekChainTitle => 'Sequência desta semana';

  @override
  String streakWeekCompleted(int done) {
    return '$done/7 concluídos';
  }

  @override
  String streakNextMilestone(String name, int days) {
    return 'Próxima meta: $name ($days dias)';
  }

  @override
  String streakDaysRemaining(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltam $days dias consecutivos para desbloquear',
      one: 'Falta 1 dia consecutivo para desbloquear',
    );
    return '$_temp0';
  }

  @override
  String get streakGoalAchieved => 'Meta superada com honras!';

  @override
  String get streakContinueBtn => 'CONTINUAR!';

  @override
  String get rolePersonal => 'Pessoal';

  @override
  String get roleFamily => 'Familiar';

  @override
  String get roleCaregiver => 'Cuidador';

  @override
  String get rolePets => 'Pets';

  @override
  String get roleVeterinarian => 'Veterinário';

  @override
  String get roleAssistant => 'Auxiliar';

  @override
  String get roleReception => 'Recepção';

  @override
  String get roleDoctor => 'Médico';

  @override
  String get roleNurse => 'Enfermeiro(a)';

  @override
  String get roleCoordinator => 'Coordenador';

  @override
  String get genCgLoginRequired => 'Entre para ver as receitas.';

  @override
  String get genCgEmptyPets =>
      'Você não tem pets cadastrados. Adicione um pelo seletor.';

  @override
  String get genCgEmptyPatients =>
      'Você não tem pacientes atribuídos. Adicione um pelo menu suspenso.';

  @override
  String get genCgLoadError => 'Ocorreu um erro ao carregar as receitas.';

  @override
  String get genCgNoData => 'Não há dados disponíveis.';

  @override
  String get genCgTitle => 'Visão Geral';

  @override
  String get genCgSubtitlePets => 'Tratamentos de todos os pets';

  @override
  String get genCgSubtitlePatients => 'Medicamentos de todos os pacientes';

  @override
  String get genCgUpcomingPets => 'Próximas doses (Todos os pets)';

  @override
  String get genCgUpcomingAll => 'Próximas doses (Todos)';

  @override
  String get genCgDayPets => 'Doses do dia (Todos os pets)';

  @override
  String get genCgDayAll => 'Doses do dia (Todos)';

  @override
  String get genCgNoDosesTodayPets =>
      'Não há doses programadas para hoje para nenhum pet.';

  @override
  String get genCgNoDosesTodayPatients =>
      'Não há doses programadas para hoje para nenhum paciente.';

  @override
  String get genCgNoDosesDayPets =>
      'Não há doses programadas para este dia para nenhum pet.';

  @override
  String get genCgNoDosesDayPatients =>
      'Não há doses programadas para este dia para nenhum paciente.';

  @override
  String genCgDoseLine(int amount, String form) {
    return 'Dose: $amount $form';
  }

  @override
  String get genCgConfirmDoseTitle => 'Confirmar dose';

  @override
  String genCgConfirmDoseBody(String med, String name) {
    return 'Marcar a dose de $med de $name como tomada?';
  }

  @override
  String get genCgDoseMarkedTaken => 'Dose marcada como tomada.';

  @override
  String get genCgMarkAsTakenBtn => 'Marcar como tomada';

  @override
  String get calDoseOptionsTitle => 'Opções da Dose';

  @override
  String calLowStockSnack(int count) {
    return 'Estoque baixo: restam $count doses';
  }

  @override
  String get calMarkTakenSub => 'Desconta do estoque automaticamente';

  @override
  String get calMarkMissedTitle => 'Marcar como omitida';

  @override
  String get calMarkMissedSub =>
      'Não descontará do estoque, mas registra a omissão';

  @override
  String get calDoseMarkedMissed => 'Dose marcada como omitida.';

  @override
  String get calSnoozeTitle => 'Adiar dose';

  @override
  String get calSnoozeSub => 'Adie a dose por 10, 15, 30 ou 60 minutos';

  @override
  String get calSnoozePrompt => 'Escolha por quanto tempo deseja adiar a dose:';

  @override
  String get calSnoozeOneHour => '+1 hora';

  @override
  String calDoseSnoozedSnack(int minutes) {
    return 'Dose adiada por $minutes minutos.';
  }

  @override
  String get calEditTreatmentTitle => 'Editar tratamento';

  @override
  String get calEditTreatmentSub =>
      'Editar apenas esta dose ou o tratamento completo';

  @override
  String get calDeleteTreatmentTitle => 'Excluir tratamento';

  @override
  String get calDeleteTreatmentSub =>
      'Remove este tratamento e todos os seus alarmes';

  @override
  String get calConfirmDeleteTitle => 'Confirmar exclusão';

  @override
  String get calConfirmDeleteBody =>
      'Tem certeza de que deseja excluir este tratamento?';

  @override
  String get calTreatmentDeletedSnack => 'Tratamento excluído.';

  @override
  String get calWhatToEditTitle => 'O que você deseja editar?';

  @override
  String get calEditOnlyThisDoseTitle => 'Editar apenas esta dose';

  @override
  String calEditOnlyThisDoseSub(String time) {
    return 'Alterar o horário programado para esta dose ($time)';
  }

  @override
  String get calEditFullTreatmentTitle => 'Editar tratamento completo';

  @override
  String get calEditFullTreatmentSub =>
      'Modificar medicamento, horários, duração e estoque';

  @override
  String get indefInfoTitle => 'Tratamento Indefinido';

  @override
  String get indefInfoBody =>
      'Este tratamento será executado continuamente até que você o marque como concluído ou o exclua.';

  @override
  String get indefInfoBullets =>
      '• As doses são geradas automaticamente conforme necessário\n• Você pode pausar ou interromper o tratamento a qualquer momento\n• O calendário exibe as doses mês a mês para melhor desempenho';

  @override
  String get stateErrorGeneric =>
      'Ocorreu um erro inesperado. Por favor, tente novamente.';

  @override
  String get stateEmptyGeneric => 'Nenhum dado encontrado.';

  @override
  String patientRxTitle(String email) {
    return 'Receitas de $email';
  }

  @override
  String get patientRxLoadError =>
      'Ocorreu um erro ao carregar as receitas do paciente.';

  @override
  String get patientRxEmptyMeds =>
      'Este paciente ainda não tem medicamentos cadastrados.';

  @override
  String get patientRxEmptyFuture =>
      'Este paciente não tem doses futuras programadas.';

  @override
  String patientRxSubtitle(int amount, String form, String time) {
    return 'Dose: $amount $form\nPróxima dose: $time';
  }

  @override
  String get guardMoreTreatments =>
      'mais de 3 tratamentos ativos ao mesmo tempo';

  @override
  String get guardPetProfiles =>
      'perfis de pets (Pro Pessoal, Família ou Veterinárias)';

  @override
  String get guardPatientProfiles =>
      'perfis de pacientes (Pro Família, Clínicas ou Hospitais)';

  @override
  String get guardExportPdf => 'exportação de relatórios em PDF para o médico';

  @override
  String get guardVoiceAssistant =>
      'o assistente de voz com Inteligência Artificial';

  @override
  String get guardCaregiverMode =>
      'o Modo Cuidador (planos Família, Clínicas ou Hospitais)';

  @override
  String get guardCaregiverClinical => 'o Modo Cuidador Clínico / Hospitalar';

  @override
  String get guardAnimalMode =>
      'o Modo Pets (Pro Pessoal, Família ou Veterinárias)';

  @override
  String get guardAnimalClinic => 'o Modo Clínica Veterinária';

  @override
  String reportsDaysRangeShort(int start, int end) {
    return 'Dias $start-$end';
  }

  @override
  String reportsDaysRangeFull(int start, int end, String month) {
    return 'Dias $start a $end de $month';
  }

  @override
  String get chatRateLimitWait =>
      'Por favor, aguarde um momento antes de enviar outra consulta.';

  @override
  String get alarmDoseRecorded => 'Dose registrada!';

  @override
  String get chatMidiNamePersonal => 'Midi';

  @override
  String get chatMidiNamePatients => 'Midi Pacientes';

  @override
  String get chatMidiNameVet => 'Midi Veterinário';

  @override
  String chatHeaderOverviewPatients(int count) {
    return 'Visão geral • $count pacientes';
  }

  @override
  String chatHeaderOverviewPets(int count) {
    return 'Visão geral • $count pets';
  }

  @override
  String get notifChannelDosesName => 'MedDue Lembretes de Dose';

  @override
  String get notifChannelDosesDesc =>
      'Canal para lembretes de doses de medicamentos.';

  @override
  String get notifChannelActiveName => 'MedDue Doses Ativas';

  @override
  String get notifChannelActiveDesc =>
      'Canal para notificações de doses que exigem ação do usuário.';

  @override
  String get notifChannelSnoozeName => 'MedDue Doses Adiadas';

  @override
  String get notifChannelSnoozeDesc => 'Canal para lembretes adiados.';

  @override
  String get notifChannelAlarmName => 'MedDue Alarme';

  @override
  String get notifChannelAlarmDesc =>
      'Canal de máxima prioridade para alarmes sonoros contínuos de medicamentos.';

  @override
  String get notifSummaryDoses => 'MedDue Doses';

  @override
  String get notifSummaryAlarm => 'MedDue Alarme';

  @override
  String get notifSummarySnoozed => 'MedDue Adiado';

  @override
  String get notifMissedDefaultPet => 'seu pet';

  @override
  String get notifMissedDefaultFamily => 'Seu familiar';

  @override
  String notifMissedAnimalTitle(String name) {
    return '⚠️ Dose pendente para $name';
  }

  @override
  String notifMissedHumanTitle(String name) {
    return '⚠️ $name ainda não registrou a dose';
  }

  @override
  String notifMissedAnimalBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  ) {
    return 'Passaram-se $minutes min desde as $time ($med • $dose $presentation). Confirme se já foi administrada.';
  }

  @override
  String notifMissedHumanBody(
    int minutes,
    String time,
    String med,
    String dose,
    String presentation,
  ) {
    return 'Passaram-se $minutes min desde as $time ($med • $dose $presentation). Você pode registrá-la ou avisar.';
  }

  @override
  String notifMissedFallbackTitle(String med) {
    return '⚠️ Dose pendente: $med';
  }

  @override
  String get notifMissedFallbackBody =>
      'Confirme se a dose já foi administrada.';

  @override
  String notifMissedFallbackProfileBody(String med) {
    return 'Verifique se $med já foi administrado.';
  }

  @override
  String get notifFallbackMedName => 'Medicamento';

  @override
  String get notifEmergencyBody => 'Confirme sua dose no aplicativo.';

  @override
  String get notifSnoozeAlarmTitle => 'ALARME ADIADO!';

  @override
  String get notifSnoozeReminderTitle => 'Lembrete Adiado';

  @override
  String notifSnoozeBody(String time) {
    return 'É hora de tomar sua dose das $time';
  }

  @override
  String get notifFallbackTakeMed => 'Hora de tomar seu medicamento.';

  @override
  String notifFallbackGiveDoseTo(String name) {
    return 'Administrar dose a $name.';
  }

  @override
  String notifFallbackGiveDoseDetail(
    String dose,
    String presentation,
    String name,
  ) {
    return 'Administrar $dose $presentation a $name.';
  }

  @override
  String get notifFallbackConfirmDose =>
      'Por favor, confirme se você tomou sua dose.';

  @override
  String get notifOfflineTitle => 'Ação registrada';

  @override
  String get notifOfflineTaken => 'Dose marcada como tomada (offline)';

  @override
  String get notifOfflineSkipped => 'Dose pulada (offline)';

  @override
  String get notifOfflineSnoozed => 'Dose adiada (offline)';

  @override
  String get notifOfflineProcessed => 'Ação processada (offline)';

  @override
  String notifOfflineSyncLater(String message) {
    return '$message. Será sincronizada quando você estiver online.';
  }

  @override
  String get notifTestTitle => 'TESTE: Notificação de Teste';

  @override
  String get notifTestBody => 'Toque em um botão para testar a ação';

  @override
  String get notifTestCallbackTitle => 'Teste de Callback';

  @override
  String get notifTestCallbackBody => 'Toque nesta notificação para testar';

  @override
  String get notifTestAction => 'Testar';
}
