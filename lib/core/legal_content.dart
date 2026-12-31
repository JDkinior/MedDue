import 'package:meditime/core/app_icons.dart';

/// Modelo de sección legal para estructurar los términos y la política de privacidad.
class LegalSection {
  final String title;
  final String content;
  final AppIconData? icon;
  final bool isHighlight;

  const LegalSection({
    required this.title,
    required this.content,
    this.icon,
    this.isHighlight = false,
  });
}

/// Repositorio oficial y completo de Términos de Servicio y Política de Privacidad de MedDue.
///
/// Redactado con rigor técnico-jurídico cumpliendo:
/// - Directivas de Google Play para aplicaciones de salud (Health Apps Policy).
/// - Principios de protección de datos de salud (RGPD/GDPR Art. 9 y 17, Ley 1581 de 2012 / Habeas Data, HIPAA).
/// - Deslinde explícito de responsabilidad clínica y farmacológica.
class LegalContent {
  static const String version = '2.41.0';
  static const String lastUpdated = '11 de Octubre de 2026';
  static const String legalEntity = 'MedDue App';
  static const String contactEmail = 'privacidad@meddue.app';
  static const String supportEmail = 'soporte@meddue.app';

  static String lastUpdatedFor(String languageCode) {
    if (languageCode.startsWith('en')) return 'October 11, 2026';
    if (languageCode.startsWith('pt')) return '11 de Outubro de 2026';
    return lastUpdated;
  }

  static List<LegalSection> termsOfServiceFor(String languageCode) {
    if (languageCode.startsWith('en')) return _termsOfServiceEn;
    if (languageCode.startsWith('pt')) return _termsOfServicePt;
    return termsOfService;
  }

  static List<LegalSection> privacyPolicyFor(String languageCode) {
    if (languageCode.startsWith('en')) return _privacyPolicyEn;
    if (languageCode.startsWith('pt')) return _privacyPolicyPt;
    return privacyPolicy;
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // TÉRMINOS DE SERVICIO Y CONDICIONES DE USO
  // ═══════════════════════════════════════════════════════════════════════════

  static const List<LegalSection> termsOfService = [
    LegalSection(
      title: '1. Aceptación y Naturaleza del Servicio',
      content:
          'El presente documento establece los Términos de Servicio y Condiciones de Uso '
          'que rigen la descarga, instalación, acceso y uso de la aplicación móvil MedDue (en adelante, "la Aplicación"). '
          'Al registrarse, acceder o continuar utilizando la Aplicación, usted (en adelante, "el Usuario") declara ser '
          'mayor de edad en su jurisdicción o contar con la autorización legal correspondiente, y acepta quedar vinculado '
          'de forma expresa, plena e incondicional por las presentes cláusulas.\n\n'
          'Si no está de acuerdo con la totalidad de estos términos, debe abstenerse de usar la Aplicación y desinstalarla '
          'de inmediato de su dispositivo.',
      icon: HugeIcons.strokeRoundedGavel,
    ),
    LegalSection(
      title: '2. Deslinde de Responsabilidad Médica (Aviso Clínico Esencial)',
      content:
          'MEDDUE ES EXCLUSIVAMENTE UNA HERRAMIENTA INFORMÁTICA DE REGISTRO, ORGANIZACIÓN Y RECORDATORIO DIGITAL DE HORARIOS '
          'DE TOMA DE MEDICAMENTOS. LA APLICACIÓN NO ES UN DISPOSITIVO MÉDICO (SOFTWARE AS A MEDICAL DEVICE), NO POSEE ACREDITACIÓN '
          'DIAGNÓSTICA CLÍNICA NI SUSTITUYE EN NINGÚN CASO EL JUICIO, DIAGNÓSTICO, PRESCRIPCIÓN O TRATAMIENTO DE UN PROFESIONAL '
          'MÉDICO O FARMACÉUTICO COLEGIADO.\n\n'
          '• Sin Asesoramiento Clínico: Ningún contenido, cálculo de dosis, alerta, gráfico o respuesta provista por la Aplicación '
          'o su Asistente de IA (Midi) debe interpretarse como consejo médico personalizado.\n'
          '• Emergencias y Urgencias: Ante cualquier sintomatología aguda, sospecha de intoxicación, reacción adversa farmacológica, '
          'sobredosis o duda grave, el Usuario debe comunicarse inmediatamente con los servicios de emergencia médica de su país '
          '(p. ej., 911, 112) o acudir al centro asistencial más cercano.\n'
          '• Prevalencia de la Receta Física: El Usuario es el único responsable de confrontar en todo momento las instrucciones de la '
          'receta médica emitida por su facultativo con los datos ingresados en la Aplicación.',
      icon: HugeIcons.strokeRoundedAlert02,
      isHighlight: true,
    ),
    LegalSection(
      title: '3. Responsabilidad sobre Fármacos, Dosificación e Inventario',
      content:
          'El Usuario asume la responsabilidad exclusiva por la exactitud, veracidad y actualización de toda la información '
          'ingresada en la Aplicación, incluyendo pero no limitándose a: nombres comerciales y genéricos de medicamentos, '
          'concentraciones, dosis por toma, intervalos horarios, inventario de pastillas restante y fechas de caducidad.\n\n'
          'MedDue ofrece alertas orientativas de posibles interacciones farmacológicas de referencia general, pero no verifica '
          'químicamente ni garantiza la ausencia total de interacciones entre medicamentos registrados, ni responde por errores '
          'humanos de transcripción o administración de dosis incorrectas por parte del Usuario.',
      icon: HugeIcons.strokeRoundedMedicine02,
    ),
    LegalSection(
      title: '4. Modos Especiales: Cuidador y Animales (Veterinario)',
      content:
          'La Aplicación permite habilitar funcionalidades avanzadas para la gestión de terceros:\n\n'
          '• Modo Cuidador: Permite organizar tomas para familiares, dependientes o pacientes asignados. El cuidador registrado '
          'declara contar con la autorización o consentimiento informado del paciente o de su representante legal para almacenar '
          'sus datos en la Aplicación, y asume la responsabilidad directa en el suministro oportuno y seguro de los medicamentos.\n\n'
          '• Modo Animales (Veterinario): Diseñado para el seguimiento de prescripciones veterinarias en mascotas. MedDue no '
          'constituye un servicio veterinario; la dosificación debe responder con exclusividad a las indicaciones de un '
          'médico veterinario certificado.',
      icon: HugeIcons.strokeRoundedUserGroup,
    ),
    LegalSection(
      title: '5. Asistente con Inteligencia Artificial (Midi)',
      content:
          'La Aplicación incluye un asistente conversacional ("Midi") potenciado por modelos de lenguaje de última generación (Google Gemini) '
          'y reconocimiento de voz (Groq / Whisper). El Usuario reconoce y acepta que:\n\n'
          '• Las respuestas de Midi tienen carácter exclusivamente informativo, pedagógico y de apoyo general basado en bibliografía '
          'pública sobre salud.\n'
          '• Los modelos de IA pueden generar imprecisiones u omisiones involuntarias ("alucinaciones"). NUNCA suspenda, modifique '
          'ni inicie un tratamiento médico basándose en respuestas de Midi sin consultar a su médico tratante.\n'
          '• Las notas de voz y consultas no se conservan para entrenamiento público de modelos, procesándose de forma segura y efímera.',
      icon: HugeIcons.strokeRoundedBrain02,
    ),
    LegalSection(
      title: '6. Fiabilidad Técnica de Alarmas y Limitaciones del Sistema Operativo',
      content:
          'MedDue implementa arquitecturas de alta prioridad (Android AlarmManager, alarmas exactas, flags insistentes y servicios '
          'en segundo plano con soporte offline). No obstante, el Usuario reconoce que la activación y puntualidad de las alarmas '
          'dependen de factores técnicos ajenos a nuestro control directo:\n\n'
          '• Restricciones de fabricantes de hardware (p. ej., políticas agresivas de ahorro de batería de Xiaomi MIUI/HyperOS, '
          'Samsung One UI, Huawei EMUI).\n'
          '• Estado de la batería del dispositivo (agotamiento, apagado o reinicio pendiente).\n'
          '• Revocación de permisos por parte del usuario (permisos de notificaciones, alarmas exactas o exención de optimización de batería).\n\n'
          'MedDue no será responsable patrimonial ni legalmente por tomas omitidas o demoradas a causa de restricciones del sistema operativo.',
      icon: HugeIcons.strokeRoundedAlarmClock,
    ),
    LegalSection(
      title: '7. Cuentas de Usuario, Seguridad y Acceso',
      content:
          'El acceso a las funciones de sincronización requiere autenticación mediante correo electrónico o proveedores federados (Google). '
          'El Usuario es responsable de mantener la confidencialidad de sus credenciales. La Aplicación implementa mecanismos de seguridad '
          'adicionales (como la protección de pantalla contra capturas no autorizadas y ocultamiento de nombres en pantalla bloqueada), '
          'cuya activación queda a discreción del Usuario.',
      icon: HugeIcons.strokeRoundedSecurityLock,
    ),
    LegalSection(
      title: '8. Propiedad Intelectual y Licencia de Uso',
      content:
          'Todos los derechos de propiedad intelectual sobre el código fuente, diseño, logotipos, nombres comerciales ("MedDue", "Midi"), '
          'iconografía y materiales multimedia pertenecen a los desarrolladores de MedDue. Se otorga al Usuario una licencia personal, '
          'no exclusiva, revocable e intransferible para usar la Aplicación conforme a su finalidad prevista.',
      icon: HugeIcons.strokeRoundedCopyright,
    ),
    LegalSection(
      title: '9. Terminación y Modificaciones del Servicio',
      content:
          'Nos reservamos el derecho de actualizar, suspender o discontinuar características de la Aplicación por razones técnicas, '
          'regulatorias o de mantenimiento. El Usuario puede cancelar su cuenta y dejar de usar la Aplicación en cualquier momento, '
          'pudiendo solicitar la eliminación definitiva e inmediata de sus datos desde las opciones de la Aplicación.',
      icon: HugeIcons.strokeRoundedCancelCircle,
    ),
    LegalSection(
      title: '10. Legislación Aplicable y Resolución de Controversias',
      content:
          'Los presentes Términos se rigen por los principios generales de derecho contractual y de protección al consumidor y de datos '
          'personales (incluyendo la Ley 1581 de 2012, Decreto 1377 de 2013 y normativas concordantes de Habeas Data). Cualquier desacuerdo '
          'se intentará resolver en primera instancia de buena fe mediante contacto directo con nuestro equipo de soporte legal.',
      icon: HugeIcons.strokeRoundedBalanceScale,
    ),
  ];

  // ═══════════════════════════════════════════════════════════════════════════
  // POLÍTICA DE PRIVACIDAD Y PROTECCIÓN DE DATOS DE SALUD
  // ═══════════════════════════════════════════════════════════════════════════

  static const List<LegalSection> privacyPolicy = [
    LegalSection(
      title: '1. Compromiso Ético y Marco Regulatorio de Salud',
      content:
          'En MedDue reconocemos la naturaleza altamente sensible de los datos relativos a la salud personal. Nuestra política '
          'está diseñada bajo los estándares más exigentes de privacidad digital, en estricto cumplimiento con la Política de Aplicaciones '
          'de Salud de Google Play (Health Apps Policy), los principios de minimización y privacidad desde el diseño del RGPD/GDPR '
          '(Reglamento General de Protección de Datos, Art. 9 y Art. 17), la Ley Estatutaria 1581 de 2012 y Decreto 1377 de 2013 (Habeas Data), '
          'los estándares técnicos de seguridad para información médica protegida (HIPAA Security Rule) y normas análogas en Latinoamérica y el mundo.',
      icon: HugeIcons.strokeRoundedShield01,
      isHighlight: true,
    ),
    LegalSection(
      title: '2. Datos que Recopilamos y Finalidad Específica',
      content:
          'Recopilamos únicamente los datos indispensables para ofrecer las funcionalidades centrales de la Aplicación:\n\n'
          '• Datos de Salud y Prescripciones: Nombres de medicamentos, presentación, dosis por toma, intervalos horarios, inventario '
          'restante, registros de cumplimiento (tomada, omitida, aplazada), notas clínicas, tipo de sangre y alergias opcionales. '
          'Finalidad: Programación de alarmas locales, cálculo de adherencia al tratamiento y generación de reportes médicos.\n\n'
          '• Datos de Identidad y Cuenta: Nombre o alias, dirección de correo electrónico y fotografía de perfil (opcional, alojada de forma segura '
          'mediante Cloudinary y caché local cifrada por el sistema). Finalidad: Autenticación segura y sincronización multi-dispositivo.\n\n'
          '• Datos de Pacientes y Mascotas (Terceros): Nombres, parentesco, habitación y categoría asignada. Finalidad: Gestión '
          'organizada en Modo Cuidador y Animales.\n\n'
          '• Consultas al Asistente Midi: Texto, imágenes de recetas y grabaciones de audio enviadas voluntariamente. Finalidad: Procesamiento '
          'conversacional puntual para responder dudas de salud y transcribir indicaciones.\n\n'
          '• Datos Técnicos del Dispositivo: Marca, modelo, versión de sistema operativo y huso horario (Timezone). Finalidad: Configurar '
          'canales de alarma con volumen y sonido correcto según el hardware.',
      icon: HugeIcons.strokeRoundedFolderShared01,
    ),
    LegalSection(
      title: '3. Prohibición Absoluta de Venta y Monetización de Datos Médicos',
      content:
          'NUESTRO COMPROMISO ES CATEGÓRICO E INNEGOCIABLE:\n\n'
          '• MedDue NUNCA venderá, comercializará, alquilará ni cederá datos de salud ni información personal del Usuario a corredores '
          'de datos (data brokers), aseguradoras, empresas farmacéuticas ni redes publicitarias de terceros.\n'
          '• La Aplicación no incluye rastreadores de publicidad comportamental ni bibliotecas de monetización basadas en perfiles médicos.\n'
          '• Sus registros clínicos nunca serán utilizados para entrenar modelos públicos de inteligencia artificial.',
      icon: HugeIcons.strokeRoundedCheckmarkBadge01,
      isHighlight: true,
    ),
    LegalSection(
      title: '4. Tratamiento del Asistente IA (Midi) y Notas de Voz',
      content:
          'Cuando el Usuario interactúa con Midi:\n'
          '• Los mensajes de texto, imágenes y fragmentos de voz se transmiten mediante canales cifrados (HTTPS/TLS) hacia los subencargados '
          'tecnológicos de procesamiento de IA: Google Gemini API (generación y análisis multimodal) y Groq Cloud Whisper API (transcripción '
          'de voz a texto).\n'
          '• Dichos envíos se procesan bajo acuerdos de computación en la nube empresarial sin retención para fines de entrenamiento de modelos.\n'
          '• El almacenamiento local del historial de chat reside exclusivamente en su dispositivo y puede ser eliminado en cualquier '
          'momento con un solo toque desde las opciones de la app.',
      icon: HugeIcons.strokeRoundedVoice,
    ),
    LegalSection(
      title: '5. Geolocalización y Búsqueda de Farmacias Cercanas',
      content:
          'La Aplicación requiere acceso al GPS únicamente cuando el Usuario pulsa voluntariamente la función "Buscar Farmacias Cercanas".\n\n'
          '• No se realiza rastreo de ubicación en segundo plano.\n'
          '• Las coordenadas geográficas no se almacenan en nuestros servidores ni se vinculan a su perfil médico; se utilizan de forma '
          'efímera únicamente para consultar directorios públicos cartográficos (OpenStreetMap Overpass API y Nominatim) y calcular '
          'distancias a establecimientos farmacéuticos cercanos.',
      icon: HugeIcons.strokeRoundedLocation01,
    ),
    LegalSection(
      title: '6. Almacenamiento, Cifrado y Medidas de Seguridad',
      content:
          'Implementamos salvaguardas técnicas y organizativas de nivel empresarial:\n\n'
          '• Cifrado en Tránsito: Todas las comunicaciones con servidores se protegen mediante protocolos criptográficos modernos (TLS 1.3 / HTTPS).\n'
          '• Cifrado en Reposo y Control de Acceso: Los datos alojados en Google Cloud / Firebase Firestore cuentan con cifrado AES-256 y reglas '
          'de seguridad estrictas basadas en identidad verificada (RBAC) que impiden accesos cruzados no autorizados.\n'
          '• Soporte Offline y Resguardo Local: Las alarmas y datos de emergencia se almacenan localmente en el dispositivo protegido por '
          'la sandbox de seguridad del sistema operativo Android, sin exponer información médica sensible en registros del sistema (Logcat) en producción.\n'
          '• Protección en Pantalla: La Aplicación ofrece la opción de bloquear capturas de pantalla indebidas (FLAG_SECURE) y ocultar '
          'los nombres de medicamentos de la vista de bloqueo y del widget de pantalla de inicio.',
      icon: HugeIcons.strokeRoundedSecurityCheck,
    ),
    LegalSection(
      title: '7. Derechos del Usuario y Eliminación Total (Derecho al Olvido)',
      content:
          'El Usuario ejerce el control absoluto sobre su información (Derechos ARCO y Habeas Data):\n\n'
          '• Derecho de Acceso y Portabilidad: Puede consultar, revisar y exportar su historial de recetas y adherencia en formato PDF.\n'
          '• Derecho de Rectificación y Revocación: Puede editar cualquier receta, dosis o perfil, o revocar permisos en cualquier momento.\n'
          '• DERECHO DE ELIMINACIÓN DEFINITIVA: Desde la pantalla "Opciones -> Datos y Privacidad -> Eliminar mi cuenta y datos personales", '
          'el Usuario puede solicitar en cualquier momento la supresión total e irreversible de su cuenta, perfiles gestionados, cachés locales, '
          'widgets y todos sus registros médicos. El borrado en bases de datos y en el dispositivo es completo, definitivo y no requiere trámites adicionales.',
      icon: HugeIcons.strokeRoundedDelete02,
      isHighlight: true,
    ),
    LegalSection(
      title: '8. Protección de Datos de Menores y Pacientes Tutelados',
      content:
          'MedDue no recopila conscientemente datos de menores de edad sin la supervisión y autorización directa de sus padres o tutores '
          'legales. En el Modo Cuidador, el adulto responsable es quien administra y custodia las recetas asignadas al menor o dependiente.',
      icon: HugeIcons.strokeRoundedUserGroup,
    ),
    LegalSection(
      title: '9. Notificación de Cambios en la Política',
      content:
          'Cualquier modificación sustancial a esta Política de Privacidad será notificada oportunamente a través de la Aplicación o de '
          'un aviso visible en la pantalla principal antes de su entrada en vigencia, solicitando la renovación del consentimiento informado '
          'cuando la normativa aplicable así lo exija.',
      icon: HugeIcons.strokeRoundedRefresh,
    ),
    LegalSection(
      title: '10. Contacto y Delegado de Protección de Datos',
      content:
          'Para ejercer cualquiera de sus derechos, formular inquietudes legales o reportar cualquier asunto vinculado con la privacidad '
          'de sus datos de salud, puede comunicarse formalmente con nuestro equipo a:\n\n'
          '• Correo de Privacidad: privacidad@meddue.app\n'
          '• Soporte Técnico General: soporte@meddue.app',
      icon: HugeIcons.strokeRoundedContactBook,
    ),
  ];

  // ═══════════════════════════════════════════════════════════════════════════
  // ENGLISH — TERMS OF SERVICE & PRIVACY POLICY
  // ═══════════════════════════════════════════════════════════════════════════

  static const List<LegalSection> _termsOfServiceEn = [
    LegalSection(
      title: '1. Acceptance and Nature of the Service',
      content:
          'This document sets forth the Terms of Service and Conditions of Use governing the download, installation, access, '
          'and use of the MedDue mobile application ("the Application"). By registering, accessing, or continuing to use '
          'the Application, you ("the User") declare that you are of legal age in your jurisdiction or hold proper legal '
          'authorization, and agree to be expressly, fully, and unconditionally bound by these clauses.\n\n'
          'If you do not agree with all of these terms, you must refrain from using the Application and uninstall it immediately.',
      icon: HugeIcons.strokeRoundedGavel,
    ),
    LegalSection(
      title: '2. Medical Disclaimer (Essential Clinical Notice)',
      content:
          'MEDDUE IS EXCLUSIVELY A DIGITAL TOOL FOR LOGGING, ORGANIZING, AND REMINDING MEDICATION SCHEDULES. '
          'THE APPLICATION IS NOT A MEDICAL DEVICE (SOFTWARE AS A MEDICAL DEVICE), HOLDS NO CLINICAL DIAGNOSTIC ACCREDITATION, '
          'AND DOES NOT REPLACE THE JUDGMENT, DIAGNOSIS, PRESCRIPTION, OR TREATMENT OF A LICENSED PHYSICIAN OR PHARMACIST.\n\n'
          '• No Clinical Advice: No content, dosage calculation, alert, chart, or response provided by the Application or its '
          'AI Assistant (Midi) should be interpreted as personalized medical advice.\n'
          '• Emergencies: In case of acute symptoms, suspected poisoning, adverse drug reaction, overdose, or serious doubt, '
          'immediately contact emergency medical services in your country (e.g., 911, 112) or visit the nearest healthcare facility.\n'
          '• Physical Prescription Precedence: You remain solely responsible for verifying the instructions on your physician’s '
          'written prescription against the data entered in the Application.',
      icon: HugeIcons.strokeRoundedAlert02,
      isHighlight: true,
    ),
    LegalSection(
      title: '3. Responsibility for Medications, Dosage, and Inventory',
      content:
          'You assume exclusive responsibility for the accuracy, truthfulness, and updating of all information entered in the '
          'Application, including brand and generic medication names, strengths, doses per intake, schedule intervals, '
          'remaining pill inventory, and expiration dates.\n\n'
          'MedDue provides informational reference alerts for potential drug interactions, but does not chemically verify '
          'or guarantee the absence of interactions between registered medications, nor is it liable for human transcription '
          'errors or incorrect dose administration.',
      icon: HugeIcons.strokeRoundedMedicine02,
    ),
    LegalSection(
      title: '4. Special Modes: Caregiver and Animals (Veterinary)',
      content:
          'The Application allows enabling advanced features for managing third parties:\n\n'
          '• Caregiver Mode: Lets you organize doses for family members, dependents, or assigned patients. The registered '
          'caregiver declares having the patient’s or legal representative’s authorization or informed consent to store their '
          'data and assumes direct responsibility for safe, timely medication administration.\n\n'
          '• Animals (Veterinary) Mode: Designed to track veterinary prescriptions for pets. MedDue is not a veterinary '
          'service; dosages must follow exclusively the instructions of a licensed veterinarian.',
      icon: HugeIcons.strokeRoundedUserGroup,
    ),
    LegalSection(
      title: '5. AI Assistant (Midi)',
      content:
          'The Application includes a conversational assistant ("Midi") powered by language models (Google Gemini) and speech '
          'recognition (Groq / Whisper). You acknowledge and agree that:\n\n'
          '• Midi’s responses are strictly informational, educational, and general support based on public health literature.\n'
          '• AI models may produce unintentional inaccuracies or omissions ("hallucinations"). NEVER stop, change, or start '
          'a medical treatment based on Midi’s responses without consulting your physician.\n'
          '• Voice notes and queries are not kept to train public models and are processed securely and ephemerally.',
      icon: HugeIcons.strokeRoundedBrain02,
    ),
    LegalSection(
      title: '6. Technical Reliability of Alarms and OS Limitations',
      content:
          'MedDue implements high-priority architectures (Android AlarmManager, exact alarms, insistent flags, and offline '
          'background services). However, you acknowledge that alarm delivery and timing depend on technical factors outside '
          'our direct control:\n\n'
          '• Hardware manufacturer restrictions (e.g., aggressive battery-saving policies on Xiaomi MIUI/HyperOS, Samsung One UI, Huawei EMUI).\n'
          '• Device battery state (depleted battery, powered off, or pending reboot).\n'
          '• Revoked permissions by the user (notifications, exact alarms, or battery optimization exemption).\n\n'
          'MedDue is not legally or financially liable for missed or delayed doses caused by operating system restrictions.',
      icon: HugeIcons.strokeRoundedAlarmClock,
    ),
    LegalSection(
      title: '7. User Accounts, Security, and Access',
      content:
          'Sync features require authentication via email or federated providers (Google). You are responsible for keeping your '
          'credentials confidential. The Application offers optional security mechanisms (such as screenshot protection and hiding '
          'medication names on the lock screen) that you may enable at your discretion.',
      icon: HugeIcons.strokeRoundedSecurityLock,
    ),
    LegalSection(
      title: '8. Intellectual Property and License',
      content:
          'All intellectual property rights over the source code, design, logos, trademarks ("MedDue", "Midi"), icons, and media '
          'belong to the MedDue developers. You are granted a personal, non-exclusive, revocable, non-transferable license to '
          'use the Application for its intended purpose.',
      icon: HugeIcons.strokeRoundedCopyright,
    ),
    LegalSection(
      title: '9. Termination and Service Changes',
      content:
          'We reserve the right to update, suspend, or discontinue features of the Application for technical, regulatory, or '
          'maintenance reasons. You may close your account and stop using the Application at any time, and request immediate, '
          'permanent deletion of your data from the Application settings.',
      icon: HugeIcons.strokeRoundedCancelCircle,
    ),
    LegalSection(
      title: '10. Governing Law and Dispute Resolution',
      content:
          'These Terms are governed by general principles of contract law, consumer protection, and personal data protection '
          '(including Colombia Law 1581 of 2012, Decree 1377 of 2013, and comparable Habeas Data regulations). Any dispute '
          'shall first be addressed in good faith by contacting our legal support team directly.',
      icon: HugeIcons.strokeRoundedBalanceScale,
    ),
  ];

  static const List<LegalSection> _privacyPolicyEn = [
    LegalSection(
      title: '1. Ethical Commitment and Health Regulatory Framework',
      content:
          'At MedDue, we recognize the highly sensitive nature of personal health data. Our policy is designed under rigorous '
          'digital privacy standards in alignment with Google Play’s Health Apps Policy, GDPR data minimization and privacy-by-design '
          'principles (Art. 9 and Art. 17), Law 1581 of 2012 and Decree 1377 of 2013 (Habeas Data), HIPAA Security Rule safeguards, '
          'and comparable international frameworks.',
      icon: HugeIcons.strokeRoundedShield01,
      isHighlight: true,
    ),
    LegalSection(
      title: '2. Data We Collect and Specific Purpose',
      content:
          'We collect only the data essential to deliver the Application’s core features:\n\n'
          '• Health & Prescription Data: Medication names, form, dose per intake, schedule intervals, remaining inventory, '
          'adherence logs (taken, skipped, snoozed), clinical notes, optional blood type and allergies. Purpose: local alarm '
          'scheduling, adherence tracking, and medical report generation.\n\n'
          '• Identity & Account Data: Name or alias, email address, and optional profile photo (securely hosted via Cloudinary '
          'with local OS-protected caching). Purpose: secure authentication and multi-device sync.\n\n'
          '• Patient & Pet Data (Third Parties): Names, relationship, room, and category. Purpose: organized Caregiver and Animal mode management.\n\n'
          '• Midi AI Queries: Text, prescription images, and voice recordings submitted voluntarily. Purpose: on-demand '
          'conversational assistance and speech transcription.\n\n'
          '• Technical Device Data: Brand, model, OS version, and timezone. Purpose: reliable alarm channel volume and scheduling.',
      icon: HugeIcons.strokeRoundedFolderShared01,
    ),
    LegalSection(
      title: '3. Strict Prohibition on Selling Medical Data',
      content:
          'OUR COMMITMENT IS CATEGORICAL AND NON-NEGOTIABLE:\n\n'
          '• MedDue will NEVER sell, trade, rent, or transfer your health data or personal information to data brokers, insurers, '
          'pharmaceutical companies, or third-party advertising networks.\n'
          '• The Application contains no behavioral ad trackers or monetization libraries based on medical profiles.\n'
          '• Your clinical records are never used to train public artificial intelligence models.',
      icon: HugeIcons.strokeRoundedCheckmarkBadge01,
      isHighlight: true,
    ),
    LegalSection(
      title: '4. AI Assistant (Midi) and Voice Note Processing',
      content:
          'When you interact with Midi:\n'
          '• Text, images, and audio clips are transmitted over encrypted channels (HTTPS/TLS) to our AI processors: Google Gemini API '
          '(multimodal generation and analysis) and Groq Cloud Whisper API (speech-to-text).\n'
          '• Requests are processed under enterprise cloud agreements without retention for model training.\n'
          '• Local chat history resides exclusively on your device and can be deleted at any time in one tap from app settings.',
      icon: HugeIcons.strokeRoundedVoice,
    ),
    LegalSection(
      title: '5. Geolocation and Nearby Pharmacy Search',
      content:
          'The Application requests GPS access only when you voluntarily tap "Find Nearby Pharmacies".\n\n'
          '• No background location tracking is performed.\n'
          '• Coordinates are neither stored on our servers nor linked to your medical profile; they are used ephemerally to query '
          'public mapping directories (OpenStreetMap Overpass API and Nominatim) and compute distances to nearby pharmacies.',
      icon: HugeIcons.strokeRoundedLocation01,
    ),
    LegalSection(
      title: '6. Storage, Encryption, and Security Safeguards',
      content:
          'We apply enterprise-grade technical and organizational safeguards:\n\n'
          '• Encryption in Transit: All server communications use modern cryptographic protocols (TLS 1.3 / HTTPS).\n'
          '• Encryption at Rest & Access Control: Data hosted on Google Cloud / Firebase Firestore is AES-256 encrypted and protected '
          'by strict role-based identity rules (RBAC) preventing unauthorized cross-account access.\n'
          '• Offline Protection: Alarms and emergency caches are stored locally inside the Android OS sandbox without exposing '
          'sensitive medical info in production logs.\n'
          '• Screen Privacy: Optional screenshot blocking (FLAG_SECURE) and lock-screen/home-widget medication name hiding.',
      icon: HugeIcons.strokeRoundedSecurityCheck,
    ),
    LegalSection(
      title: '7. User Rights and Full Deletion (Right to Be Forgotten)',
      content:
          'You retain full control over your information (ARCO and Habeas Data rights):\n\n'
          '• Access & Portability: Review and export your prescription history and adherence report in PDF format.\n'
          '• Rectification & Revocation: Edit any prescription, dose, or profile, or revoke permissions at any time.\n'
          '• PERMANENT DELETION: From "Options -> Data & Privacy -> Delete my account and personal data", you can trigger '
          'complete, irreversible deletion of your account, managed profiles, local caches, widgets, and medical records.',
      icon: HugeIcons.strokeRoundedDelete02,
      isHighlight: true,
    ),
    LegalSection(
      title: '8. Protection of Minors and Dependent Patients',
      content:
          'MedDue does not knowingly collect data from minors without direct supervision and authorization from parents or legal '
          'guardians. In Caregiver Mode, the responsible adult manages prescriptions assigned to the minor or dependent.',
      icon: HugeIcons.strokeRoundedUserGroup,
    ),
    LegalSection(
      title: '9. Notice of Policy Changes',
      content:
          'Any material change to this Privacy Policy will be communicated promptly through the Application or a prominent notice '
          'on the home screen before taking effect, requesting renewed consent where required by applicable law.',
      icon: HugeIcons.strokeRoundedRefresh,
    ),
    LegalSection(
      title: '10. Contact and Data Protection Officer',
      content:
          'To exercise your rights, raise legal inquiries, or report any privacy concern regarding your health data, please contact:\n\n'
          '• Privacy Email: privacidad@meddue.app\n'
          '• General Technical Support: soporte@meddue.app',
      icon: HugeIcons.strokeRoundedContactBook,
    ),
  ];

  // ═══════════════════════════════════════════════════════════════════════════
  // PORTUGUÊS — TERMOS DE SERVIÇO E POLÍTICA DE PRIVACIDADE
  // ═══════════════════════════════════════════════════════════════════════════

  static const List<LegalSection> _termsOfServicePt = [
    LegalSection(
      title: '1. Aceitação e Natureza do Serviço',
      content:
          'Este documento estabelece os Termos de Serviço e Condições de Uso que regem o download, instalação, acesso e uso do '
          'aplicativo móvel MedDue ("o Aplicativo"). Ao se cadastrar, acessar ou continuar usando o Aplicativo, você ("o Usuário") '
          'declara ser maior de idade em sua jurisdição ou possuir autorização legal e aceita ficar vinculado integralmente a estas cláusulas.\n\n'
          'Se você não concordar com todos estes termos, deve deixar de usar o Aplicativo e desinstalá-lo imediatamente.',
      icon: HugeIcons.strokeRoundedGavel,
    ),
    LegalSection(
      title: '2. Isenção de Responsabilidade Médica (Aviso Clínico Essencial)',
      content:
          'O MEDDUE É EXCLUSIVAMENTE UMA FERRAMENTA DIGITAL DE REGISTRO, ORGANIZAÇÃO E LEMBRETE DE HORÁRIOS DE MEDICAMENTOS. '
          'O APLICATIVO NÃO É UM DISPOSITIVO MÉDICO (SOFTWARE AS A MEDICAL DEVICE), NÃO POSSUI ACREDITAÇÃO DIAGNÓSTICA CLÍNICA E '
          'NÃO SUBSTITUI O JULGAMENTO, DIAGNÓSTICO, PRESCRIÇÃO OU TRATAMENTO DE UM MÉDICO OU FARMACÊUTICO HABILITADO.\n\n'
          '• Sem Aconselhamento Clínico: Nenhum conteúdo, cálculo de dose, alerta, gráfico ou resposta do Aplicativo ou do '
          'Assistente de IA (Midi) deve ser interpretado como orientação médica personalizada.\n'
          '• Emergências: Diante de sintomas agudos, suspeita de intoxicação, reação adversa, superdosagem ou dúvida grave, '
          'entre imediatamente em contato com os serviços de emergência (ex.: 192, 112, 911) ou procure a unidade de saúde mais próxima.\n'
          '• Prevalência da Receita Física: Você é o único responsável por conferir as instruções da receita médica física com os '
          'dados cadastrados no Aplicativo.',
      icon: HugeIcons.strokeRoundedAlert02,
      isHighlight: true,
    ),
    LegalSection(
      title: '3. Responsabilidade sobre Medicamentos, Dosagem e Estoque',
      content:
          'O Usuário assume responsabilidade exclusiva pela precisão, veracidade e atualização de todas as informações inseridas no '
          'Aplicativo, incluindo nomes de medicamentos, concentrações, doses por tomada, intervalos, estoque restante e validade.\n\n'
          'O MedDue oferece alertas informativos de referência sobre possíveis interações medicamentosas, mas não verifica '
          'quimicamente nem garante a ausência total de interações, nem responde por erros humanos de transcrição ou administração.',
      icon: HugeIcons.strokeRoundedMedicine02,
    ),
    LegalSection(
      title: '4. Modos Especiais: Cuidador e Animais (Veterinário)',
      content:
          'O Aplicativo permite habilitar recursos avançados para gestão de terceiros:\n\n'
          '• Modo Cuidador: Permite organizar doses de familiares, dependentes ou pacientes. O cuidador declara possuir '
          'autorização ou consentimento informado do paciente ou representante legal e assume responsabilidade direta pela administração.\n\n'
          '• Modo Animais (Veterinário): Desenvolvido para acompanhar prescrições veterinárias de pets. O MedDue não é um serviço '
          'veterinário; a dosagem deve seguir exclusivamente as orientações de um médico veterinário certificado.',
      icon: HugeIcons.strokeRoundedUserGroup,
    ),
    LegalSection(
      title: '5. Assistente de Inteligência Artificial (Midi)',
      content:
          'O Aplicativo inclui um assistente conversacional ("Midi") alimentado por modelos de linguagem (Google Gemini) e '
          'reconhecimento de voz (Groq / Whisper). Você reconhece e concorda que:\n\n'
          '• As respostas do Midi têm caráter exclusivamente informativo, educativo e de apoio geral.\n'
          '• Modelos de IA podem gerar imprecisões ou omissões involuntárias ("alucinações"). NUNCA interrompa, altere ou inicie '
          'tratamentos com base nas respostas do Midi sem consultar seu médico.\n'
          '• Notas de voz e consultas não são mantidas para treinamento público de modelos, sendo processadas de forma segura.',
      icon: HugeIcons.strokeRoundedBrain02,
    ),
    LegalSection(
      title: '6. Confiabilidade Técnica dos Alarmes e Limitações do Sistema',
      content:
          'O MedDue utiliza arquiteturas de alta prioridade (Android AlarmManager, alarmes exatos, flags insistentes e serviços '
          'offline em segundo plano). Contudo, a pontualidade dos alarmes depende de fatores externos ao nosso controle direto:\n\n'
          '• Restrições de fabricantes (ex.: economia agressiva de bateria em Xiaomi MIUI/HyperOS, Samsung One UI, Huawei EMUI).\n'
          '• Estado da bateria do aparelho (descarga, desligamento ou reinicialização pendente).\n'
          '• Revogação de permissões pelo usuário (notificações, alarmes exatos ou otimização de bateria).\n\n'
          'O MedDue não se responsabiliza por doses esquecidas ou atrasadas causadas por restrições do sistema operacional.',
      icon: HugeIcons.strokeRoundedAlarmClock,
    ),
    LegalSection(
      title: '7. Contas de Usuário, Segurança e Acesso',
      content:
          'A sincronização requer autenticação por e-mail ou provedor federado (Google). Você é responsável pela confidencialidade '
          'de suas credenciais. O Aplicativo disponibiliza proteções adicionais (bloqueio de capturas de tela e ocultação do nome '
          'de medicamentos na tela de bloqueio) ativáveis a seu critério.',
      icon: HugeIcons.strokeRoundedSecurityLock,
    ),
    LegalSection(
      title: '8. Propriedade Intelectual e Licença de Uso',
      content:
          'Todos os direitos de propriedade intelectual sobre código-fonte, design, logotipos, marcas ("MedDue", "Midi"), ícones e '
          'mídias pertencem aos desenvolvedores do MedDue. É concedida licença pessoal, não exclusiva, revogável e intransferível '
          'para uso conforme a finalidade do Aplicativo.',
      icon: HugeIcons.strokeRoundedCopyright,
    ),
    LegalSection(
      title: '9. Encerramento e Modificações do Serviço',
      content:
          'Reservamo-nos o direito de atualizar, suspender ou descontinuar recursos por motivos técnicos, regulatórios ou de '
          'manutenção. Você pode encerrar sua conta a qualquer momento e solicitar a exclusão definitiva imediata dos seus dados.',
      icon: HugeIcons.strokeRoundedCancelCircle,
    ),
    LegalSection(
      title: '10. Legislação Aplicável e Resolução de Conflitos',
      content:
          'Estes Termos são regidos pelos princípios gerais de direito contratual, proteção ao consumidor e proteção de dados '
          'pessoais (incluindo LGPD, RGPD e Lei 1581 de 2012 / Habeas Data). Eventuais divergências serão tratadas inicialmente '
          'de boa-fé por meio do contato direto com nossa equipe de suporte.',
      icon: HugeIcons.strokeRoundedBalanceScale,
    ),
  ];

  static const List<LegalSection> _privacyPolicyPt = [
    LegalSection(
      title: '1. Compromisso Ético e Marco Regulatório de Saúde',
      content:
          'No MedDue reconhecemos a natureza altamente sensível dos dados de saúde pessoal. Nossa política segue os padrões mais '
          'rigorosos de privacidade digital, alinhada à Política de Apps de Saúde do Google Play, princípios de minimização do '
          'RGPD/GDPR (Art. 9 e Art. 17), LGPD, Lei 1581 de 2012 (Habeas Data) e padrões técnicos HIPAA Security Rule.',
      icon: HugeIcons.strokeRoundedShield01,
      isHighlight: true,
    ),
    LegalSection(
      title: '2. Dados Coletados e Finalidade Específica',
      content:
          'Coletamos apenas os dados indispensáveis para oferecer as funcionalidades centrais:\n\n'
          '• Dados de Saúde e Receitas: Nomes de medicamentos, apresentação, dose, intervalos, estoque, registros de adesão '
          '(tomada, ignorada, adiada), notas clínicas, tipo sanguíneo e alergias opcionais. Finalidade: alarmes locais, cálculo de '
          'adesão e relatórios médicos.\n\n'
          '• Dados de Identidade e Conta: Nome ou apelido, e-mail e foto de perfil opcional (hospedada com segurança no Cloudinary '
          'com cache local protegido). Finalidade: autenticação e sincronização.\n\n'
          '• Dados de Pacientes e Pets (Terceiros): Nomes, parentesco, quarto e categoria. Finalidade: organização nos modos '
          'Cuidador e Animais.\n\n'
          '• Consultas ao Assistente Midi: Textos, imagens de receitas e áudios enviados voluntariamente. Finalidade: atendimento '
          'conversacional e transcrição de voz.\n\n'
          '• Dados Técnicos do Dispositivo: Marca, modelo, versão do sistema e fuso horário. Finalidade: funcionamento confiável '
          'dos canais de alarme.',
      icon: HugeIcons.strokeRoundedFolderShared01,
    ),
    LegalSection(
      title: '3. Proibição Absoluta de Venda de Dados Médicos',
      content:
          'NOSSO COMPROMISSO É CATEGÓRICO E INEGOCIÁVEL:\n\n'
          '• O MedDue NUNCA venderá, comercializará, alugará ou cederá seus dados de saúde a corretores de dados, seguradoras, '
          'farmacêuticas ou redes de anúncios.\n'
          '• O Aplicativo não inclui rastreadores de publicidade comportamental baseados em perfis médicos.\n'
          '• Seus registros clínicos nunca serão usados para treinar modelos públicos de inteligência artificial.',
      icon: HugeIcons.strokeRoundedCheckmarkBadge01,
      isHighlight: true,
    ),
    LegalSection(
      title: '4. Tratamento do Assistente IA (Midi) e Notas de Voz',
      content:
          'Ao interagir com o Midi:\n'
          '• Mensagens, imagens e áudios são transmitidos via canais criptografados (HTTPS/TLS) para os processadores de IA: '
          'Google Gemini API e Groq Cloud Whisper API.\n'
          '• As requisições são processadas sob acordos empresariais sem retenção para treinamento de modelos.\n'
          '• O histórico local de chat fica exclusivamente no seu dispositivo e pode ser apagado com um toque nas configurações.',
      icon: HugeIcons.strokeRoundedVoice,
    ),
    LegalSection(
      title: '5. Geolocalização e Busca de Farmácias Próximas',
      content:
          'O Aplicativo solicita GPS apenas quando você toca voluntariamente em "Buscar Farmácias Próximas".\n\n'
          '• Não há rastreamento de localização em segundo plano.\n'
          '• As coordenadas não são salvas em nossos servidores nem vinculadas ao seu perfil médico; são usadas apenas de forma '
          'efêmera para consultar diretórios públicos (OpenStreetMap Overpass API e Nominatim).',
      icon: HugeIcons.strokeRoundedLocation01,
    ),
    LegalSection(
      title: '6. Armazenamento, Criptografia e Segurança',
      content:
          'Aplicamos salvaguardas técnicas e organizacionais de nível empresarial:\n\n'
          '• Criptografia em Trânsito: Todas as comunicações utilizam TLS 1.3 / HTTPS.\n'
          '• Criptografia em Repouso e Controle de Acesso: Dados no Google Cloud / Firebase Firestore possuem criptografia AES-256 '
          'e regras estritas baseadas em identidade (RBAC).\n'
          '• Proteção Offline: Alarmes e caches de emergência ficam protegidos na sandbox do Android sem expor dados sensíveis '
          'em logs de produção.\n'
          '• Privacidade de Tela: Opções de bloquear capturas de tela (FLAG_SECURE) e ocultar nomes de medicamentos na tela de '
          'bloqueio e no widget.',
      icon: HugeIcons.strokeRoundedSecurityCheck,
    ),
    LegalSection(
      title: '7. Direitos do Usuário e Exclusão Total (Direito ao Esquecimento)',
      content:
          'Você tem controle absoluto sobre suas informações:\n\n'
          '• Acesso e Portabilidade: Consulte e exporte seu histórico de receitas e adesão em PDF.\n'
          '• Retificação e Revogação: Edite qualquer receita, dose ou perfil e revogue permissões a qualquer momento.\n'
          '• EXCLUSÃO DEFINITIVA: Em "Opções -> Dados e Privacidade -> Excluir minha conta e dados pessoais", você pode solicitar '
          'a exclusão completa e irreversível da sua conta, perfis gerenciados, caches locais, widgets e registros médicos.',
      icon: HugeIcons.strokeRoundedDelete02,
      isHighlight: true,
    ),
    LegalSection(
      title: '8. Proteção de Menores e Pacientes Tutelados',
      content:
          'O MedDue não coleta conscientemente dados de menores sem supervisão e autorização direta dos pais ou responsáveis '
          'legais. No Modo Cuidador, o adulto responsável administra as receitas atribuídas ao menor ou dependente.',
      icon: HugeIcons.strokeRoundedUserGroup,
    ),
    LegalSection(
      title: '9. Notificação de Alterações na Política',
      content:
          'Qualquer alteração relevante nesta Política de Privacidade será comunicada oportunamente no Aplicativo ou em aviso '
          'visível na tela inicial antes de entrar em vigor, solicitando novo consentimento quando exigido por lei.',
      icon: HugeIcons.strokeRoundedRefresh,
    ),
    LegalSection(
      title: '10. Contato e Encarregado de Proteção de Dados',
      content:
          'Para exercer seus direitos, enviar dúvidas jurídicas ou reportar questões sobre privacidade dos seus dados de saúde, '
          'fale com nossa equipe:\n\n'
          '• E-mail de Privacidade: privacidad@meddue.app\n'
          '• Suporte Técnico Geral: soporte@meddue.app',
      icon: HugeIcons.strokeRoundedContactBook,
    ),
  ];
}
