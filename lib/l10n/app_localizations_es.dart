// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'SkillSwap Verificador';

  @override
  String get verifierRole => 'Verificador';

  @override
  String verifierWithRank(String rank) {
    return 'Verificador · Rango $rank';
  }

  @override
  String get logoSemantics => 'Logo de SkillSwap';

  @override
  String get loading => 'Cargando';

  @override
  String get cancel => 'Cancelar';

  @override
  String get retry => 'Reintentar';

  @override
  String get gotIt => 'Entendido';

  @override
  String get back => 'Volver';

  @override
  String get close => 'Cerrar';

  @override
  String get approve => 'Aprobar';

  @override
  String get reject => 'Rechazar';

  @override
  String get approved => 'Aprobado';

  @override
  String get rejected => 'Rechazado';

  @override
  String get justificationLabel => 'Justificación';

  @override
  String get justificationRequired => 'Escribe la justificación';

  @override
  String justificationTooLong(int max) {
    return 'La justificación no puede pasar de $max caracteres';
  }

  @override
  String get seniorOnlyTitle => 'Solo para Verificadores senior';

  @override
  String get serverTimeout => 'El servidor tardó demasiado en responder';

  @override
  String get serverUnreachable => 'No se pudo conectar con el servidor';

  @override
  String get navCases => 'Casos';

  @override
  String get navMetrics => 'Métricas';

  @override
  String pendingCasesTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count casos pendientes',
      one: '1 caso pendiente',
    );
    return '$_temp0';
  }

  @override
  String get loginTagline => 'Revisa casos y cuida la calidad de la plataforma';

  @override
  String get loginTitle => 'Inicia sesión';

  @override
  String get usernameLabel => 'Usuario';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get showPassword => 'Ver';

  @override
  String get hidePassword => 'Ocultar';

  @override
  String get showPasswordSemantics => 'Mostrar contraseña';

  @override
  String get hidePasswordSemantics => 'Ocultar contraseña';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signingIn => 'Ingresando…';

  @override
  String get serverWakingUp => 'Puede tardar si el servidor estaba dormido';

  @override
  String get enterCredentials => 'Ingrese usuario y contraseña';

  @override
  String get signInError => 'No se pudo iniciar sesión';

  @override
  String get sessionExpired => 'Tu sesión venció. Inicia sesión de nuevo';

  @override
  String get wrongCredentials => 'Usuario o contraseña incorrectos';

  @override
  String get verifyEmailFirst =>
      'Verifica tu correo institucional antes de ingresar';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String greeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get checkAgain => 'Volver a revisar';

  @override
  String get casesLoadError => 'No se pudieron cargar tus casos';

  @override
  String get assignedCases => 'Casos asignados';

  @override
  String pendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pendientes',
      one: '1 pendiente',
    );
    return '$_temp0';
  }

  @override
  String get noAssignedCases =>
      'No tienes casos asignados por ahora. Te avisaremos cuando llegue uno.';

  @override
  String get availabilitySuspended => 'Suspendido';

  @override
  String get availabilityAvailable => 'Disponible para casos';

  @override
  String get availabilityPaused => 'En pausa';

  @override
  String get openAvailabilityHint => 'abrir tu disponibilidad';

  @override
  String get reliability => 'Confiabilidad';

  @override
  String get resolvedCases => 'Resueltos';

  @override
  String anonymousStudentCase(String code) {
    return '$code · Estudiante anónimo';
  }

  @override
  String get openCaseHint => 'abrir el caso';

  @override
  String get caseTypeMiniProject => 'Miniproyecto';

  @override
  String get caseTypeAppeal => 'Apelación';

  @override
  String get caseTypeFailedQuiz => 'Quiz no aprobado';

  @override
  String get dueOverdue => 'Vencido';

  @override
  String dueInMinutes(int minutes) {
    return 'Vence en $minutes min';
  }

  @override
  String dueInHours(int hours) {
    return 'Vence en $hours h';
  }

  @override
  String dueInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vence en $days días',
      one: 'Vence en 1 día',
    );
    return '$_temp0';
  }

  @override
  String get verifierProfileLoadError =>
      'No se pudo cargar tu perfil de Verificador';

  @override
  String get availabilityUpdateError =>
      'No se pudo actualizar tu disponibilidad';

  @override
  String get availabilityTitle => 'Disponibilidad';

  @override
  String get profileLoadError => 'No se pudo cargar tu perfil';

  @override
  String get availabilitySuspendedSubtitle =>
      'Suspendido: no se te asignan casos nuevos';

  @override
  String get availabilityActiveSubtitle =>
      'Estás en el proceso de asignación de casos';

  @override
  String get availabilityPausedSubtitle =>
      'En pausa: no se te asignan casos nuevos';

  @override
  String get availabilitySuspendedNotice =>
      'Tu cuenta de Verificador está suspendida, por eso no puedes cambiar tu disponibilidad.';

  @override
  String get receiveNewCases => 'Recibir casos nuevos';

  @override
  String get availabilityOnHelp =>
      'Al activarla, entras al proceso de asignación y recibes casos de las habilidades que tienes habilitadas.';

  @override
  String get availabilityOffHelp =>
      'Al pausarla, dejas de recibir casos nuevos. Los que ya tienes asignados se mantienen.';

  @override
  String get reviewedSkills => 'Habilidades que revisas';

  @override
  String get noEnabledSkills => 'Todavía no tienes habilidades habilitadas.';

  @override
  String get approveCaseQuestion => '¿Aprobar este caso?';

  @override
  String get rejectCaseQuestion => '¿Rechazar este caso?';

  @override
  String get approveCaseWarning => 'El nodo del Estudiante quedará completado.';

  @override
  String get rejectCaseWarning =>
      'El Estudiante verá tus notas de la rúbrica y podrá apelar una vez.';

  @override
  String get caseApproved => 'Caso aprobado';

  @override
  String get caseRejected => 'Caso rechazado';

  @override
  String get caseDecisionRecorded =>
      'Registramos tu decisión. Los SkillCredits del caso se acreditan en tu billetera.';

  @override
  String get caseOpenError => 'No se pudo abrir el caso';

  @override
  String caseTitle(String code) {
    return 'Caso $code';
  }

  @override
  String get appealedByStudent => 'Apelado por el Estudiante';

  @override
  String get failedQuestions => 'Preguntas que falló';

  @override
  String get evaluationRubric => 'Rúbrica de evaluación';

  @override
  String ratedCount(int rated, int total) {
    return '$rated de $total calificados';
  }

  @override
  String get commentForStudent => 'Comentario para el Estudiante';

  @override
  String get commentHint => 'Qué hizo bien y qué debe reforzar';

  @override
  String get rubricSuggestsApproval =>
      'Según la rúbrica, el caso cumple para aprobarse.';

  @override
  String get rubricSuggestsRejection =>
      'Según la rúbrica, hay criterios por debajo de lo esperado.';

  @override
  String get sending => 'Enviando…';

  @override
  String get approveCase => 'Aprobar caso';

  @override
  String get studentEvidence => 'EVIDENCIA DEL ESTUDIANTE';

  @override
  String get noEvidenceLink => 'El Estudiante no adjuntó un enlace.';

  @override
  String openEvidenceSemantics(String url) {
    return 'Abrir la evidencia del Estudiante: $url';
  }

  @override
  String attemptSummary(int score, int total) {
    return 'Obtuvo $score/$total en el quiz. Por eso el caso requiere tu revisión.';
  }

  @override
  String attemptSummaryWeak(int score, int total, String subTopic) {
    return 'Obtuvo $score/$total en el quiz; su sub-tema más débil es \"$subTopic\". Por eso el caso requiere tu revisión.';
  }

  @override
  String answeredWith(String answer) {
    return 'Respondió: $answer';
  }

  @override
  String get rubricInsufficient => 'Insuficiente';

  @override
  String get rubricBasic => 'Básico';

  @override
  String get rubricGood => 'Bueno';

  @override
  String get rubricExcellent => 'Excelente';

  @override
  String get criterionFunctionality => 'Funcionamiento';

  @override
  String get criterionFunctionalityHint =>
      'El repositorio se ejecuta y resuelve el enunciado';

  @override
  String get criterionSkillUse => 'Uso de la habilidad';

  @override
  String get criterionSkillUseHint =>
      'Aplica correctamente las técnicas del nodo';

  @override
  String get criterionCodeQuality => 'Calidad del código';

  @override
  String get criterionCodeQualityHint =>
      'Código ordenado, legible y sin duplicación';

  @override
  String get criterionCommunication => 'Comunicación';

  @override
  String get criterionCommunicationHint =>
      'README claro con los pasos y los hallazgos';

  @override
  String get criterionWeakSubTopic => 'Dominio del sub-tema débil';

  @override
  String get criterionWeakSubTopicHint => 'Entiende el tema donde más falló';

  @override
  String get criterionConceptual => 'Comprensión conceptual';

  @override
  String get criterionConceptualHint =>
      'Explica por qué su respuesta es o no correcta';

  @override
  String get criterionPractical => 'Aplicación práctica';

  @override
  String get criterionPracticalHint =>
      'Puede aplicar la habilidad en un caso real';

  @override
  String rubricNotesComment(String comment) {
    return 'Comentario: $comment';
  }

  @override
  String get rateRubricFirst => 'Califica la rúbrica antes de decidir';

  @override
  String get decisionSubmitError => 'No se pudo registrar tu decisión';

  @override
  String get caseAlreadyResolved => 'Este caso ya fue resuelto';

  @override
  String reevaluateSkill(String skill) {
    return 'Reevaluar $skill';
  }

  @override
  String get reevaluateDescription =>
      'El Estudiante tendrá que demostrar la habilidad de nuevo. Cuéntanos por qué dudas del resultado.';

  @override
  String get orderAction => 'Ordenar';

  @override
  String get reevaluateResults => 'Reevaluar resultados';

  @override
  String get reevaluationForbiddenMessage =>
      'La reevaluación de resultados la ordena un Verificador senior.';

  @override
  String get resultsLoadError => 'No se pudieron cargar los resultados';

  @override
  String get reevaluationIntro =>
      'Resultados aprobados de otros Estudiantes, del más reciente al más antiguo. Si dudas de uno, el Estudiante tendrá que demostrar la habilidad de nuevo.';

  @override
  String get noResultsToReevaluate =>
      'No hay resultados para reevaluar por ahora.';

  @override
  String approvedBy(String name) {
    return 'Aprobó $name';
  }

  @override
  String get orderReevaluation => 'Ordenar reevaluación';

  @override
  String get kindMiniProjectApproved => 'Mini proyecto aprobado';

  @override
  String get kindQuizApprovedWithReview => 'Quiz aprobado con revisión';

  @override
  String get kindQuizApproved => 'Quiz aprobado';

  @override
  String get reevaluationJustificationRequired =>
      'Escribe la justificación de la reevaluación';

  @override
  String get reevaluationOrdered => 'Reevaluación ordenada';

  @override
  String get reevaluationOrderError => 'No se pudo ordenar la reevaluación';

  @override
  String get reviewDeadlineTitle => 'Plazo de actividad';

  @override
  String get deadlineShortLoadError => 'No se pudo cargar el plazo';

  @override
  String get deadlineIntro =>
      'Define en cuánto tiempo se resuelven los casos de cada plan. Aplica a los casos que se abran desde ahora; si un caso vence, pasa a otro Verificador.';

  @override
  String get premiumHoursLabel => 'Plan mensual · horas';

  @override
  String premiumHoursHelper(int max) {
    return 'De 1 a $max horas';
  }

  @override
  String get freeDaysLabel => 'Plan gratuito · días hábiles';

  @override
  String freeDaysHelper(int max) {
    return 'De 1 a $max días hábiles (lunes a viernes)';
  }

  @override
  String get saveDeadline => 'Guardar plazo';

  @override
  String currentDeadlineBySenior(String amount, String date) {
    return 'Plazo vigente: $amount · definido por un Verificador senior el $date';
  }

  @override
  String currentDeadlineDefault(String amount) {
    return 'Plazo vigente: $amount · el que trae el plan por defecto';
  }

  @override
  String get deadlineLoadError => 'No se pudo cargar el plazo de actividad';

  @override
  String get deadlineSaveError => 'No se pudo guardar el plazo de actividad';

  @override
  String get deadlineSaved => 'Plazo de actividad guardado';

  @override
  String premiumHoursRange(int max) {
    return 'Las horas del plan mensual van de 1 a $max';
  }

  @override
  String freeDaysRange(int max) {
    return 'Los días hábiles del plan gratuito van de 1 a $max';
  }

  @override
  String get planMonthly => 'Plan mensual';

  @override
  String get planFree => 'Plan gratuito';

  @override
  String hoursAmount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String businessDaysAmount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días hábiles',
      one: '1 día hábil',
    );
    return '$_temp0';
  }

  @override
  String get pendingDisputes => 'Disputas pendientes';

  @override
  String get enabledVerifiersOnlyTitle => 'Solo para Verificadores habilitados';

  @override
  String get disputesForbiddenMessage =>
      'Las disputas las revisa un Verificador habilitado.';

  @override
  String get disputesLoadError => 'No se pudieron cargar las disputas';

  @override
  String get disputesIntro =>
      'Certificados sospechosos y decisiones reportadas que te tocan decidir. La revisión es ciega: no ves quién es el Estudiante.';

  @override
  String get filterPending => 'Pendientes';

  @override
  String get filterResolved => 'Resueltas';

  @override
  String get noResolvedDisputes => 'Todavía no resolviste ninguna disputa.';

  @override
  String get noPendingDisputes => 'No tienes disputas pendientes.';

  @override
  String get disputePending => 'Pendiente';

  @override
  String openedOn(String date) {
    return 'Abierta el $date';
  }

  @override
  String resolvedOn(String date) {
    return 'Resuelta el $date';
  }

  @override
  String get whySuspicious => 'Por qué es sospechoso';

  @override
  String get yourObservations => 'Tus observaciones';

  @override
  String get openDisputeHint => 'abrir la disputa';

  @override
  String get sourceSuspiciousCertificate => 'Certificado sospechoso';

  @override
  String get sourceDispute => 'Disputa';

  @override
  String get outcomeVerified => 'Certificado verificado';

  @override
  String get outcomeRejected => 'Certificado rechazado';

  @override
  String get reasonDuplicateFile =>
      'Este archivo es idéntico a uno ya registrado por otro Estudiante';

  @override
  String get reasonDuplicateCertificateNumber =>
      'El número de certificado ya fue registrado por otro Estudiante';

  @override
  String get reasonDuplicateVerificationCode =>
      'El código de verificación ya fue registrado por otro Estudiante';

  @override
  String get reasonHolderNameMismatch =>
      'El titular del certificado no coincide con el nombre real de la cuenta';

  @override
  String get reasonOcrInconsistencies =>
      'El OCR no pudo leer todos los datos del certificado';

  @override
  String get verifyCertificateQuestion => '¿Verificar este certificado?';

  @override
  String get rejectCertificateQuestion => '¿Rechazar este certificado?';

  @override
  String get verifyCertificateWarning =>
      'El certificado quedará verificado y contará como habilidad demostrada. No se puede deshacer. Escribe tus observaciones.';

  @override
  String get rejectCertificateWarning =>
      'El certificado quedará rechazado. No se puede deshacer. Escribe tus observaciones.';

  @override
  String get verifyAction => 'Verificar';

  @override
  String get disputeDecisionRecorded =>
      'Registramos tu decisión y guardamos tus observaciones.';

  @override
  String get disputeOpenError => 'No se pudo abrir la disputa';

  @override
  String get blindReview =>
      'La revisión es ciega: no ves de quién es el certificado.';

  @override
  String get certificateSection => 'Certificado';

  @override
  String get certificateGone =>
      'El certificado ya no existe, así que no hay evidencia que revisar.';

  @override
  String get verifyCertificate => 'Verificar certificado';

  @override
  String get rejectCertificate => 'Rechazar certificado';

  @override
  String get certificateUnderReview => 'Certificado en revisión';

  @override
  String get fieldInstitution => 'Institución';

  @override
  String get fieldHolderOcr => 'Titular leído por el OCR';

  @override
  String get fieldIssueDate => 'Fecha de emisión';

  @override
  String get fieldCertificateNumber => 'N.º de certificado';

  @override
  String get fieldVerificationCode => 'Código de verificación';

  @override
  String get fieldRegisteredOn => 'Registrado el';

  @override
  String get openOfficialVerification => 'Abrir la verificación oficial';

  @override
  String get viewCertificateFile => 'Ver archivo del certificado';

  @override
  String get couldNotRead => 'No se pudo leer';

  @override
  String get yourDecision => 'Tu decisión';

  @override
  String get disputeResolved => 'Resuelta';

  @override
  String ocrUnread(String fields) {
    return 'El OCR no pudo leer: $fields.';
  }

  @override
  String get holderUnreadHint =>
      'Revisa en el archivo que el nombre del titular sea coherente.';

  @override
  String get holderMatch => 'El titular coincide con el nombre registrado';

  @override
  String get holderMismatch =>
      'El titular no coincide con el nombre registrado';

  @override
  String get holderNotComparable =>
      'No se pudo comparar el titular con la cuenta';

  @override
  String get alreadyRegisteredCertificates => 'Certificados ya registrados';

  @override
  String get matchesIntro =>
      'Otras cuentas ya registraron estos certificados. Ábrelos y compáralos con el que estás revisando.';

  @override
  String certificateWithId(int id) {
    return 'Certificado #$id';
  }

  @override
  String get fileNotAvailable => 'Archivo no disponible';

  @override
  String get riskLow => 'Riesgo bajo';

  @override
  String get riskHigh => 'Riesgo alto';

  @override
  String get riskNeedsReview => 'Requiere revisión';

  @override
  String get unreadHolder => 'titular';

  @override
  String get unreadInstitution => 'institución';

  @override
  String get unreadCourse => 'curso';

  @override
  String get unreadIssueDate => 'fecha de emisión';

  @override
  String get unreadCertificateNumber => 'número de certificado';

  @override
  String get unreadVerificationCode => 'código de verificación';

  @override
  String get matchSameFile => 'Mismo archivo';

  @override
  String get matchSameCertificateNumber => 'Mismo número de certificado';

  @override
  String get matchSameVerificationCode => 'Mismo código de verificación';

  @override
  String get certStatusVerified => 'Verificado';

  @override
  String get certStatusRejected => 'Rechazado';

  @override
  String get certStatusSuspicious => 'Sospechoso';

  @override
  String get certStatusUnverified => 'Sin verificar';

  @override
  String get observationsRequired =>
      'Escribe tus observaciones antes de decidir';

  @override
  String observationsTooLong(int max) {
    return 'Las observaciones no pueden pasar de $max caracteres';
  }

  @override
  String get shareAchievement => 'Compartir logro';

  @override
  String get noCredentialTitle => 'Aún no tienes una credencial';

  @override
  String get noCredentialMessage =>
      'Completa la ruta de una habilidad y habilítate como Verificador para poder compartir tu logro.';

  @override
  String get credentialPrepareError => 'No se pudo preparar tu credencial';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String shareSubject(String skill) {
    return 'Mi credencial verificada: $skill';
  }

  @override
  String get shareHeadline => 'Comparte tu credencial verificable';

  @override
  String get shareSubheadline =>
      'Incluye un enlace público para que cualquiera compruebe tu experiencia.';

  @override
  String get postPreview => 'VISTA PREVIA DE LA PUBLICACIÓN';

  @override
  String get verifiedCredential => 'CREDENCIAL VERIFICADA';

  @override
  String credentialStats(String cases, String rating, int balance) {
    return '$cases · $rating / 5 · $balance SkillCredits';
  }

  @override
  String get skillsToHighlight => 'Habilidades a destacar';

  @override
  String get copyPublicLink => 'Copiar enlace público';

  @override
  String get shareOnLinkedIn => 'Compartir en LinkedIn';

  @override
  String get linkGenerateError => 'No se pudo generar el enlace';

  @override
  String get publicLinkError => 'No se pudo generar el enlace público';

  @override
  String get skillNotVerified => 'Esa habilidad todavía no está verificada';

  @override
  String get credentialsLoadError => 'No se pudieron cargar tus credenciales';

  @override
  String get walletLoadError => 'No se pudo cargar tu billetera';

  @override
  String get transactionsLoadError => 'No se pudieron cargar tus movimientos';

  @override
  String get transactionsTitle => 'Movimientos';

  @override
  String get noTransactions =>
      'Todavía no tienes movimientos. Ganas SkillCredits al resolver casos.';

  @override
  String get availableBalance => 'SALDO DISPONIBLE';

  @override
  String get benefitsStore => 'Tienda de beneficios';

  @override
  String get txRedeemGeneric => 'Canje de SkillCredits';

  @override
  String txRedeem(String benefit) {
    return 'Canje: $benefit';
  }

  @override
  String txCaseResolved(String code) {
    return 'Caso $code resuelto';
  }

  @override
  String get txDemonstrationReviewed => 'Demostración final revisada';

  @override
  String get txEarned => 'SkillCredits ganados';

  @override
  String get txCreditSemantics => 'Ingreso';

  @override
  String get txDebitSemantics => 'Egreso';

  @override
  String redeemBenefit(String benefit) {
    return 'Canjear $benefit';
  }

  @override
  String redeemCostNotice(int cost, int remaining) {
    return 'Se descontarán $cost SkillCredits de tu saldo; te quedarán $remaining.';
  }

  @override
  String get deviceConfirmNotice =>
      'Para continuar vamos a confirmar tu identidad con el dispositivo.';

  @override
  String get redeemAction => 'Canjear';

  @override
  String get balanceLoadError => 'No se pudo cargar tu saldo';

  @override
  String get yourBalance => 'Tu saldo';

  @override
  String get alreadyRedeemed => 'Ya canjeada';

  @override
  String missingCredits(int count) {
    return 'Te faltan $count SkillCredits';
  }

  @override
  String get benefitBadgeTitle => 'Insignia';

  @override
  String get benefitBadgeDescription =>
      'Insignia en tu perfil de Verificador. Se canjea una sola vez.';

  @override
  String get benefitBadgeSuccess => 'Insignia canjeada. Ya es tuya.';

  @override
  String get benefitCertificateTitle => 'Certificado de contribución';

  @override
  String get benefitCertificateDescription =>
      'Certificado exportable que acredita tu labor como Verificador.';

  @override
  String get benefitCertificateSuccess =>
      'Canje registrado. La entrega del certificado aún no está disponible en esta versión.';

  @override
  String get benefitCertificateConfirmNote =>
      'La entrega del certificado aún no está disponible en esta versión.';

  @override
  String get benefitAdvancedPathTitle => 'Ruta avanzada';

  @override
  String get benefitAdvancedPathDescription =>
      'Desbloquea una ruta avanzada que no cuenta para los límites de tu plan.';

  @override
  String get benefitAdvancedPathSuccess =>
      'Ruta avanzada desbloqueada. Ya la tienes disponible en tu cuenta.';

  @override
  String get benefitSponsoredTitle => 'Certificación patrocinada';

  @override
  String get benefitSponsoredDescription =>
      'Cubre el costo o el derecho a rendir el examen de una certificación externa. No garantiza aprobarla; Innovify te la entrega manualmente.';

  @override
  String get benefitSponsoredSuccess =>
      'Canje registrado. Innovify te entregará la certificación manualmente.';

  @override
  String confirmIdentityReason(String benefit) {
    return 'Confirma tu identidad para canjear $benefit';
  }

  @override
  String get identityCheckFailed =>
      'No se pudo confirmar tu identidad. Inténtalo de nuevo.';

  @override
  String get screenLockRequired =>
      'Configura un bloqueo de pantalla (huella, PIN o patrón) en tu dispositivo para canjear.';

  @override
  String get identityNotConfirmed =>
      'No se confirmó tu identidad, así que no se hizo el canje.';

  @override
  String get redeemError => 'No se pudo canjear el beneficio';

  @override
  String get metricsForbiddenMessage =>
      'Las métricas de la plataforma las consulta un Verificador senior.';

  @override
  String get metricsLoadError => 'No se pudieron cargar las métricas';

  @override
  String get mostDemandedSkills => 'Habilidades más demandadas';

  @override
  String get pathsPerSkill => 'Rutas por habilidad';

  @override
  String get noPathsInPeriod => 'Aún no hay rutas en este periodo.';

  @override
  String get approvalRateBySkill => 'Tasa de aprobación por habilidad';

  @override
  String approvalRateSubtitle(int goal) {
    return 'Intentos de quiz aprobados · la línea punteada marca la meta de $goal%';
  }

  @override
  String get notEnoughAttempts =>
      'Aún no hay suficientes intentos en este periodo.';

  @override
  String get topVerifiers => 'Verificadores con mejor desempeño';

  @override
  String get noVerifiersWithCases =>
      'Todavía no hay Verificadores con casos resueltos.';

  @override
  String get superviseVerifiers => 'Supervisar Verificadores';

  @override
  String lastDays(int days) {
    return 'Últimos $days días';
  }

  @override
  String get periodSemantics => 'Periodo';

  @override
  String reliabilityScore(int score) {
    return 'Confiabilidad $score/100';
  }

  @override
  String casesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count casos',
      one: '1 caso',
    );
    return '$_temp0';
  }

  @override
  String onTimePercent(int percent) {
    return '$percent% dentro del plazo';
  }

  @override
  String verifierFallbackName(int id) {
    return 'Verificador #$id';
  }

  @override
  String rankPosition(int position) {
    return 'Puesto $position';
  }

  @override
  String get reliabilityLoadError => 'No se pudo cargar tu confiabilidad';

  @override
  String get demandLoadError => 'No se pudo cargar la demanda de habilidades';

  @override
  String get approvalRateLoadError => 'No se pudo cargar la tasa de aprobación';

  @override
  String get verifiersPerformanceLoadError =>
      'No se pudo cargar el desempeño de los Verificadores';

  @override
  String get rankGold => 'Oro';

  @override
  String get rankSilver => 'Plata';

  @override
  String get rankBronze => 'Bronce';

  @override
  String rankLabel(String rank) {
    return 'Rango $rank';
  }

  @override
  String suspendVerifier(String name) {
    return 'Suspender a $name';
  }

  @override
  String get suspendDescription =>
      'Dejará de recibir casos nuevos hasta que lo reactives.';

  @override
  String get suspendAction => 'Suspender';

  @override
  String reinstateVerifier(String name) {
    return 'Reactivar a $name';
  }

  @override
  String get reinstateDescription => 'Volverá a recibir casos nuevos.';

  @override
  String get reinstateAction => 'Reactivar';

  @override
  String get supervisionForbiddenMessage =>
      'La supervisión de Verificadores la hace un Verificador senior.';

  @override
  String get verifiersLoadError => 'No se pudo cargar a los Verificadores';

  @override
  String supervisionIntro(int threshold) {
    return 'Ordenados de menor a mayor confiabilidad. Solo se puede suspender a quien tiene menos de $threshold/100.';
  }

  @override
  String get noOtherVerifiers => 'Todavía no hay otros Verificadores.';

  @override
  String cannotSuspend(int threshold) {
    return 'No se puede suspender: su confiabilidad es de $threshold o más.';
  }

  @override
  String get suspensionJustificationRequired =>
      'Escribe la justificación de la suspensión';

  @override
  String get verifierSuspended => 'Verificador suspendido';

  @override
  String get verifierSuspendError => 'No se pudo suspender al Verificador';

  @override
  String get verifierReinstated => 'Verificador reactivado';

  @override
  String get verifierReinstateError => 'No se pudo reactivar al Verificador';

  @override
  String get openNotification => 'Abrir';

  @override
  String get finalDemonstrations => 'Demostraciones finales';

  @override
  String toReviewCount(int count) {
    return '$count por revisar';
  }

  @override
  String get videoToReview => 'Video por revisar';

  @override
  String get waitingVideo => 'Esperando el video';

  @override
  String get openDemonstrationHint => 'abrir la demostración final';

  @override
  String get finalDemonstrationTitle => 'Demostración final';

  @override
  String get modalityAdvancedProject => 'Proyecto avanzado';

  @override
  String get modalitySupervisedExam => 'Examen supervisado';

  @override
  String scheduledFor(String date) {
    return 'Programada para el $date';
  }

  @override
  String get demonstrationVideoTitle => 'Video del Estudiante';

  @override
  String videoSubmittedOn(String date) {
    return 'Enviado el $date';
  }

  @override
  String get demonstrationNoVideoYet =>
      'El Estudiante todavía no envía el video.';

  @override
  String get watchVideo => 'Ver video';

  @override
  String get demonstrationWaitingVideo =>
      'Podrás calificarla cuando el Estudiante envíe el video.';

  @override
  String get demonstrationScoreTitle => 'Calificación';

  @override
  String get demonstrationScoreLabel => 'Nota (0 a 100)';

  @override
  String demonstrationPassingHint(int score) {
    return 'Con $score o más se aprueba la demostración';
  }

  @override
  String get demonstrationWillApprove =>
      'Con esta nota la demostración se aprueba';

  @override
  String get demonstrationWillReject =>
      'Con esta nota la demostración se rechaza: explica el motivo en el comentario';

  @override
  String get demonstrationFeedbackHint => 'Qué hizo bien y qué debe mejorar';

  @override
  String get demonstrationSubmitReview => 'Enviar calificación';

  @override
  String demonstrationReviewQuestion(int score) {
    return '¿Enviar la nota $score?';
  }

  @override
  String get demonstrationApproveWarning =>
      'La demostración quedará aprobada. Después no podrás cambiar la nota.';

  @override
  String get demonstrationRejectWarning =>
      'La demostración quedará rechazada. Después no podrás cambiar la nota.';

  @override
  String get demonstrationApproved => 'Demostración aprobada';

  @override
  String get demonstrationRejected => 'Demostración rechazada';

  @override
  String get demonstrationReviewRecorded =>
      'Tu calificación quedó registrada y el Estudiante podrá verla.';

  @override
  String demonstrationScoreValue(int score) {
    return 'Nota: $score/100';
  }

  @override
  String get demonstrationScoreInvalid => 'Ingresa una nota de 0 a 100.';

  @override
  String get demonstrationFeedbackRequired =>
      'Agrega un comentario que explique por qué rechazas la demostración.';

  @override
  String get demonstrationFeedbackTooLong =>
      'El comentario puede tener hasta 1000 caracteres.';

  @override
  String get demonstrationsLoadError =>
      'No se pudieron cargar tus demostraciones finales';

  @override
  String get demonstrationVideoError => 'No se pudo abrir el video';

  @override
  String get demonstrationReviewError => 'No se pudo enviar la calificación';

  @override
  String get demonstrationAlreadyReviewed =>
      'Esta demostración ya fue calificada';

  @override
  String get linkOpenError => 'No se pudo abrir el enlace';

  @override
  String get certificateFileTitle => 'Archivo del certificado';

  @override
  String get fileOpenError => 'No se pudo abrir el archivo';

  @override
  String get fileLinkExpired =>
      'Es posible que el enlace haya vencido. Vuelve atrás y ábrelo de nuevo.';

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get playVideo => 'Reproducir';

  @override
  String get pauseVideo => 'Pausar';

  @override
  String skillsSummary(String first, int count) {
    return '$first · +$count más';
  }

  @override
  String get accountMenu => 'Cuenta';

  @override
  String get creditsNote =>
      'Los SkillCredits no se compran ni se transfieren: los ganas resolviendo casos.';

  @override
  String get seeAll => 'Ver todo';

  @override
  String rankTitle(String rank) {
    return 'Rango $rank';
  }

  @override
  String moreSkills(int count) {
    return ' · +$count más';
  }

  @override
  String get sourceUserReport => 'Reporte de un Estudiante';

  @override
  String reportOnCase(String code) {
    return 'Reporte del caso $code';
  }

  @override
  String get reportIntro =>
      'Un Estudiante reportó la decisión de un Verificador. Revisa el caso y decide si merece una sanción.';

  @override
  String get reportedCase => 'Caso reportado';

  @override
  String get reportedDecisionLabel => 'Decisión reportada';

  @override
  String get reportedNotesLabel => 'Notas del Verificador';

  @override
  String get noReportedNotes => 'El Verificador no dejó notas.';

  @override
  String get studentReason => 'Motivo del Estudiante';

  @override
  String get dismissReport => 'Desestimar';

  @override
  String get sanctionVerifier => 'Sancionar';

  @override
  String get dismissReportQuestion => '¿Desestimar el reporte?';

  @override
  String get dismissReportWarning =>
      'El reporte se cierra y el Verificador conserva su confiabilidad. Escribe tus observaciones.';

  @override
  String get sanctionVerifierQuestion => '¿Sancionar al Verificador?';

  @override
  String get sanctionVerifierWarning =>
      'Al Verificador que decidió el caso se le restan 25 puntos de confiabilidad. No se puede deshacer. Escribe tus observaciones.';

  @override
  String get sanctionHint =>
      'Sancionar le resta 25 puntos de confiabilidad al Verificador.';

  @override
  String get outcomeDismissed => 'Reporte desestimado';

  @override
  String get outcomeSanctioned => 'Verificador sancionado';

  @override
  String get caseTypeCertificate => 'Certificado por revisar';

  @override
  String get certificateCaseHint =>
      'El Estudiante vinculó este certificado a un nodo. Apruébalo si es auténtico y cubre la habilidad.';

  @override
  String get criterionAuthenticity => 'Autenticidad';

  @override
  String get criterionAuthenticityHint =>
      'El archivo es legible, no tiene alteraciones y coincide con la verificación oficial, si la hay.';

  @override
  String get criterionSkillMatch => 'Cubre la habilidad';

  @override
  String get criterionSkillMatchHint =>
      'El curso del certificado cubre la habilidad de este nodo.';

  @override
  String get approveCertificateCaseWarning =>
      'El certificado quedará verificado y el nodo del Estudiante quedará completado.';

  @override
  String get rejectCertificateCaseWarning =>
      'El certificado quedará rechazado. El Estudiante verá tus notas de la rúbrica.';

  @override
  String get becomeVerifierTitle => 'Cómo ser Verificador';

  @override
  String get becomeVerifierIntro =>
      'Aún no eres Verificador. Así te habilitas:';

  @override
  String get becomeVerifierStepPath =>
      'Completa tu ruta de aprendizaje en la app del Estudiante.';

  @override
  String get becomeVerifierStepDemonstration =>
      'Aprueba la demostración final con 70 o más.';

  @override
  String get becomeVerifierStepEnabled =>
      'Quedas habilitado como Verificador en todas las habilidades de esa ruta.';

  @override
  String get becomeVerifierNoExam => 'No hay examen de ingreso.';
}

/// The translations for Spanish Castilian, as used in Latin America and the Caribbean (`es_419`).
class AppLocalizationsEs419 extends AppLocalizationsEs {
  AppLocalizationsEs419() : super('es_419');

  @override
  String get appTitle => 'SkillSwap Verificador';

  @override
  String get verifierRole => 'Verificador';

  @override
  String verifierWithRank(String rank) {
    return 'Verificador · Rango $rank';
  }

  @override
  String get logoSemantics => 'Logo de SkillSwap';

  @override
  String get loading => 'Cargando';

  @override
  String get cancel => 'Cancelar';

  @override
  String get retry => 'Reintentar';

  @override
  String get gotIt => 'Entendido';

  @override
  String get back => 'Volver';

  @override
  String get close => 'Cerrar';

  @override
  String get approve => 'Aprobar';

  @override
  String get reject => 'Rechazar';

  @override
  String get approved => 'Aprobado';

  @override
  String get rejected => 'Rechazado';

  @override
  String get justificationLabel => 'Justificación';

  @override
  String get justificationRequired => 'Escribe la justificación';

  @override
  String justificationTooLong(int max) {
    return 'La justificación no puede pasar de $max caracteres';
  }

  @override
  String get seniorOnlyTitle => 'Solo para Verificadores senior';

  @override
  String get serverTimeout => 'El servidor tardó demasiado en responder';

  @override
  String get serverUnreachable => 'No se pudo conectar con el servidor';

  @override
  String get navCases => 'Casos';

  @override
  String get navMetrics => 'Métricas';

  @override
  String pendingCasesTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count casos pendientes',
      one: '1 caso pendiente',
    );
    return '$_temp0';
  }

  @override
  String get loginTagline => 'Revisa casos y cuida la calidad de la plataforma';

  @override
  String get loginTitle => 'Inicia sesión';

  @override
  String get usernameLabel => 'Usuario';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get showPassword => 'Ver';

  @override
  String get hidePassword => 'Ocultar';

  @override
  String get showPasswordSemantics => 'Mostrar contraseña';

  @override
  String get hidePasswordSemantics => 'Ocultar contraseña';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signingIn => 'Ingresando…';

  @override
  String get serverWakingUp => 'Puede tardar si el servidor estaba dormido';

  @override
  String get enterCredentials => 'Ingrese usuario y contraseña';

  @override
  String get signInError => 'No se pudo iniciar sesión';

  @override
  String get sessionExpired => 'Tu sesión venció. Inicia sesión de nuevo';

  @override
  String get wrongCredentials => 'Usuario o contraseña incorrectos';

  @override
  String get verifyEmailFirst =>
      'Verifica tu correo institucional antes de ingresar';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String greeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get checkAgain => 'Volver a revisar';

  @override
  String get casesLoadError => 'No se pudieron cargar tus casos';

  @override
  String get assignedCases => 'Casos asignados';

  @override
  String pendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pendientes',
      one: '1 pendiente',
    );
    return '$_temp0';
  }

  @override
  String get noAssignedCases =>
      'No tienes casos asignados por ahora. Te avisaremos cuando llegue uno.';

  @override
  String get availabilitySuspended => 'Suspendido';

  @override
  String get availabilityAvailable => 'Disponible para casos';

  @override
  String get availabilityPaused => 'En pausa';

  @override
  String get openAvailabilityHint => 'abrir tu disponibilidad';

  @override
  String get reliability => 'Confiabilidad';

  @override
  String get resolvedCases => 'Resueltos';

  @override
  String anonymousStudentCase(String code) {
    return '$code · Estudiante anónimo';
  }

  @override
  String get openCaseHint => 'abrir el caso';

  @override
  String get caseTypeMiniProject => 'Miniproyecto';

  @override
  String get caseTypeAppeal => 'Apelación';

  @override
  String get caseTypeFailedQuiz => 'Quiz no aprobado';

  @override
  String get dueOverdue => 'Vencido';

  @override
  String dueInMinutes(int minutes) {
    return 'Vence en $minutes min';
  }

  @override
  String dueInHours(int hours) {
    return 'Vence en $hours h';
  }

  @override
  String dueInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vence en $days días',
      one: 'Vence en 1 día',
    );
    return '$_temp0';
  }

  @override
  String get verifierProfileLoadError =>
      'No se pudo cargar tu perfil de Verificador';

  @override
  String get availabilityUpdateError =>
      'No se pudo actualizar tu disponibilidad';

  @override
  String get availabilityTitle => 'Disponibilidad';

  @override
  String get profileLoadError => 'No se pudo cargar tu perfil';

  @override
  String get availabilitySuspendedSubtitle =>
      'Suspendido: no se te asignan casos nuevos';

  @override
  String get availabilityActiveSubtitle =>
      'Estás en el proceso de asignación de casos';

  @override
  String get availabilityPausedSubtitle =>
      'En pausa: no se te asignan casos nuevos';

  @override
  String get availabilitySuspendedNotice =>
      'Tu cuenta de Verificador está suspendida, por eso no puedes cambiar tu disponibilidad.';

  @override
  String get receiveNewCases => 'Recibir casos nuevos';

  @override
  String get availabilityOnHelp =>
      'Al activarla, entras al proceso de asignación y recibes casos de las habilidades que tienes habilitadas.';

  @override
  String get availabilityOffHelp =>
      'Al pausarla, dejas de recibir casos nuevos. Los que ya tienes asignados se mantienen.';

  @override
  String get reviewedSkills => 'Habilidades que revisas';

  @override
  String get noEnabledSkills => 'Todavía no tienes habilidades habilitadas.';

  @override
  String get approveCaseQuestion => '¿Aprobar este caso?';

  @override
  String get rejectCaseQuestion => '¿Rechazar este caso?';

  @override
  String get approveCaseWarning => 'El nodo del Estudiante quedará completado.';

  @override
  String get rejectCaseWarning =>
      'El Estudiante verá tus notas de la rúbrica y podrá apelar una vez.';

  @override
  String get caseApproved => 'Caso aprobado';

  @override
  String get caseRejected => 'Caso rechazado';

  @override
  String get caseDecisionRecorded =>
      'Registramos tu decisión. Los SkillCredits del caso se acreditan en tu billetera.';

  @override
  String get caseOpenError => 'No se pudo abrir el caso';

  @override
  String caseTitle(String code) {
    return 'Caso $code';
  }

  @override
  String get appealedByStudent => 'Apelado por el Estudiante';

  @override
  String get failedQuestions => 'Preguntas que falló';

  @override
  String get evaluationRubric => 'Rúbrica de evaluación';

  @override
  String ratedCount(int rated, int total) {
    return '$rated de $total calificados';
  }

  @override
  String get commentForStudent => 'Comentario para el Estudiante';

  @override
  String get commentHint => 'Qué hizo bien y qué debe reforzar';

  @override
  String get rubricSuggestsApproval =>
      'Según la rúbrica, el caso cumple para aprobarse.';

  @override
  String get rubricSuggestsRejection =>
      'Según la rúbrica, hay criterios por debajo de lo esperado.';

  @override
  String get sending => 'Enviando…';

  @override
  String get approveCase => 'Aprobar caso';

  @override
  String get studentEvidence => 'EVIDENCIA DEL ESTUDIANTE';

  @override
  String get noEvidenceLink => 'El Estudiante no adjuntó un enlace.';

  @override
  String openEvidenceSemantics(String url) {
    return 'Abrir la evidencia del Estudiante: $url';
  }

  @override
  String attemptSummary(int score, int total) {
    return 'Obtuvo $score/$total en el quiz. Por eso el caso requiere tu revisión.';
  }

  @override
  String attemptSummaryWeak(int score, int total, String subTopic) {
    return 'Obtuvo $score/$total en el quiz; su sub-tema más débil es \"$subTopic\". Por eso el caso requiere tu revisión.';
  }

  @override
  String answeredWith(String answer) {
    return 'Respondió: $answer';
  }

  @override
  String get rubricInsufficient => 'Insuficiente';

  @override
  String get rubricBasic => 'Básico';

  @override
  String get rubricGood => 'Bueno';

  @override
  String get rubricExcellent => 'Excelente';

  @override
  String get criterionFunctionality => 'Funcionamiento';

  @override
  String get criterionFunctionalityHint =>
      'El repositorio se ejecuta y resuelve el enunciado';

  @override
  String get criterionSkillUse => 'Uso de la habilidad';

  @override
  String get criterionSkillUseHint =>
      'Aplica correctamente las técnicas del nodo';

  @override
  String get criterionCodeQuality => 'Calidad del código';

  @override
  String get criterionCodeQualityHint =>
      'Código ordenado, legible y sin duplicación';

  @override
  String get criterionCommunication => 'Comunicación';

  @override
  String get criterionCommunicationHint =>
      'README claro con los pasos y los hallazgos';

  @override
  String get criterionWeakSubTopic => 'Dominio del sub-tema débil';

  @override
  String get criterionWeakSubTopicHint => 'Entiende el tema donde más falló';

  @override
  String get criterionConceptual => 'Comprensión conceptual';

  @override
  String get criterionConceptualHint =>
      'Explica por qué su respuesta es o no correcta';

  @override
  String get criterionPractical => 'Aplicación práctica';

  @override
  String get criterionPracticalHint =>
      'Puede aplicar la habilidad en un caso real';

  @override
  String rubricNotesComment(String comment) {
    return 'Comentario: $comment';
  }

  @override
  String get rateRubricFirst => 'Califica la rúbrica antes de decidir';

  @override
  String get decisionSubmitError => 'No se pudo registrar tu decisión';

  @override
  String get caseAlreadyResolved => 'Este caso ya fue resuelto';

  @override
  String reevaluateSkill(String skill) {
    return 'Reevaluar $skill';
  }

  @override
  String get reevaluateDescription =>
      'El Estudiante tendrá que demostrar la habilidad de nuevo. Cuéntanos por qué dudas del resultado.';

  @override
  String get orderAction => 'Ordenar';

  @override
  String get reevaluateResults => 'Reevaluar resultados';

  @override
  String get reevaluationForbiddenMessage =>
      'La reevaluación de resultados la ordena un Verificador senior.';

  @override
  String get resultsLoadError => 'No se pudieron cargar los resultados';

  @override
  String get reevaluationIntro =>
      'Resultados aprobados de otros Estudiantes, del más reciente al más antiguo. Si dudas de uno, el Estudiante tendrá que demostrar la habilidad de nuevo.';

  @override
  String get noResultsToReevaluate =>
      'No hay resultados para reevaluar por ahora.';

  @override
  String approvedBy(String name) {
    return 'Aprobó $name';
  }

  @override
  String get orderReevaluation => 'Ordenar reevaluación';

  @override
  String get kindMiniProjectApproved => 'Mini proyecto aprobado';

  @override
  String get kindQuizApprovedWithReview => 'Quiz aprobado con revisión';

  @override
  String get kindQuizApproved => 'Quiz aprobado';

  @override
  String get reevaluationJustificationRequired =>
      'Escribe la justificación de la reevaluación';

  @override
  String get reevaluationOrdered => 'Reevaluación ordenada';

  @override
  String get reevaluationOrderError => 'No se pudo ordenar la reevaluación';

  @override
  String get reviewDeadlineTitle => 'Plazo de actividad';

  @override
  String get deadlineShortLoadError => 'No se pudo cargar el plazo';

  @override
  String get deadlineIntro =>
      'Define en cuánto tiempo se resuelven los casos de cada plan. Aplica a los casos que se abran desde ahora; si un caso vence, pasa a otro Verificador.';

  @override
  String get premiumHoursLabel => 'Plan mensual · horas';

  @override
  String premiumHoursHelper(int max) {
    return 'De 1 a $max horas';
  }

  @override
  String get freeDaysLabel => 'Plan gratuito · días hábiles';

  @override
  String freeDaysHelper(int max) {
    return 'De 1 a $max días hábiles (lunes a viernes)';
  }

  @override
  String get saveDeadline => 'Guardar plazo';

  @override
  String currentDeadlineBySenior(String amount, String date) {
    return 'Plazo vigente: $amount · definido por un Verificador senior el $date';
  }

  @override
  String currentDeadlineDefault(String amount) {
    return 'Plazo vigente: $amount · el que trae el plan por defecto';
  }

  @override
  String get deadlineLoadError => 'No se pudo cargar el plazo de actividad';

  @override
  String get deadlineSaveError => 'No se pudo guardar el plazo de actividad';

  @override
  String get deadlineSaved => 'Plazo de actividad guardado';

  @override
  String premiumHoursRange(int max) {
    return 'Las horas del plan mensual van de 1 a $max';
  }

  @override
  String freeDaysRange(int max) {
    return 'Los días hábiles del plan gratuito van de 1 a $max';
  }

  @override
  String get planMonthly => 'Plan mensual';

  @override
  String get planFree => 'Plan gratuito';

  @override
  String hoursAmount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String businessDaysAmount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días hábiles',
      one: '1 día hábil',
    );
    return '$_temp0';
  }

  @override
  String get pendingDisputes => 'Disputas pendientes';

  @override
  String get enabledVerifiersOnlyTitle => 'Solo para Verificadores habilitados';

  @override
  String get disputesForbiddenMessage =>
      'Las disputas las revisa un Verificador habilitado.';

  @override
  String get disputesLoadError => 'No se pudieron cargar las disputas';

  @override
  String get disputesIntro =>
      'Certificados sospechosos y decisiones reportadas que te tocan decidir. La revisión es ciega: no ves quién es el Estudiante.';

  @override
  String get filterPending => 'Pendientes';

  @override
  String get filterResolved => 'Resueltas';

  @override
  String get noResolvedDisputes => 'Todavía no resolviste ninguna disputa.';

  @override
  String get noPendingDisputes => 'No tienes disputas pendientes.';

  @override
  String get disputePending => 'Pendiente';

  @override
  String openedOn(String date) {
    return 'Abierta el $date';
  }

  @override
  String resolvedOn(String date) {
    return 'Resuelta el $date';
  }

  @override
  String get whySuspicious => 'Por qué es sospechoso';

  @override
  String get yourObservations => 'Tus observaciones';

  @override
  String get openDisputeHint => 'abrir la disputa';

  @override
  String get sourceSuspiciousCertificate => 'Certificado sospechoso';

  @override
  String get sourceDispute => 'Disputa';

  @override
  String get outcomeVerified => 'Certificado verificado';

  @override
  String get outcomeRejected => 'Certificado rechazado';

  @override
  String get reasonDuplicateFile =>
      'Este archivo es idéntico a uno ya registrado por otro Estudiante';

  @override
  String get reasonDuplicateCertificateNumber =>
      'El número de certificado ya fue registrado por otro Estudiante';

  @override
  String get reasonDuplicateVerificationCode =>
      'El código de verificación ya fue registrado por otro Estudiante';

  @override
  String get reasonHolderNameMismatch =>
      'El titular del certificado no coincide con el nombre real de la cuenta';

  @override
  String get reasonOcrInconsistencies =>
      'El OCR no pudo leer todos los datos del certificado';

  @override
  String get verifyCertificateQuestion => '¿Verificar este certificado?';

  @override
  String get rejectCertificateQuestion => '¿Rechazar este certificado?';

  @override
  String get verifyCertificateWarning =>
      'El certificado quedará verificado y contará como habilidad demostrada. No se puede deshacer. Escribe tus observaciones.';

  @override
  String get rejectCertificateWarning =>
      'El certificado quedará rechazado. No se puede deshacer. Escribe tus observaciones.';

  @override
  String get verifyAction => 'Verificar';

  @override
  String get disputeDecisionRecorded =>
      'Registramos tu decisión y guardamos tus observaciones.';

  @override
  String get disputeOpenError => 'No se pudo abrir la disputa';

  @override
  String get blindReview =>
      'La revisión es ciega: no ves de quién es el certificado.';

  @override
  String get certificateSection => 'Certificado';

  @override
  String get certificateGone =>
      'El certificado ya no existe, así que no hay evidencia que revisar.';

  @override
  String get verifyCertificate => 'Verificar certificado';

  @override
  String get rejectCertificate => 'Rechazar certificado';

  @override
  String get certificateUnderReview => 'Certificado en revisión';

  @override
  String get fieldInstitution => 'Institución';

  @override
  String get fieldHolderOcr => 'Titular leído por el OCR';

  @override
  String get fieldIssueDate => 'Fecha de emisión';

  @override
  String get fieldCertificateNumber => 'N.º de certificado';

  @override
  String get fieldVerificationCode => 'Código de verificación';

  @override
  String get fieldRegisteredOn => 'Registrado el';

  @override
  String get openOfficialVerification => 'Abrir la verificación oficial';

  @override
  String get viewCertificateFile => 'Ver archivo del certificado';

  @override
  String get couldNotRead => 'No se pudo leer';

  @override
  String get yourDecision => 'Tu decisión';

  @override
  String get disputeResolved => 'Resuelta';

  @override
  String ocrUnread(String fields) {
    return 'El OCR no pudo leer: $fields.';
  }

  @override
  String get holderUnreadHint =>
      'Revisa en el archivo que el nombre del titular sea coherente.';

  @override
  String get holderMatch => 'El titular coincide con el nombre registrado';

  @override
  String get holderMismatch =>
      'El titular no coincide con el nombre registrado';

  @override
  String get holderNotComparable =>
      'No se pudo comparar el titular con la cuenta';

  @override
  String get alreadyRegisteredCertificates => 'Certificados ya registrados';

  @override
  String get matchesIntro =>
      'Otras cuentas ya registraron estos certificados. Ábrelos y compáralos con el que estás revisando.';

  @override
  String certificateWithId(int id) {
    return 'Certificado #$id';
  }

  @override
  String get fileNotAvailable => 'Archivo no disponible';

  @override
  String get riskLow => 'Riesgo bajo';

  @override
  String get riskHigh => 'Riesgo alto';

  @override
  String get riskNeedsReview => 'Requiere revisión';

  @override
  String get unreadHolder => 'titular';

  @override
  String get unreadInstitution => 'institución';

  @override
  String get unreadCourse => 'curso';

  @override
  String get unreadIssueDate => 'fecha de emisión';

  @override
  String get unreadCertificateNumber => 'número de certificado';

  @override
  String get unreadVerificationCode => 'código de verificación';

  @override
  String get matchSameFile => 'Mismo archivo';

  @override
  String get matchSameCertificateNumber => 'Mismo número de certificado';

  @override
  String get matchSameVerificationCode => 'Mismo código de verificación';

  @override
  String get certStatusVerified => 'Verificado';

  @override
  String get certStatusRejected => 'Rechazado';

  @override
  String get certStatusSuspicious => 'Sospechoso';

  @override
  String get certStatusUnverified => 'Sin verificar';

  @override
  String get observationsRequired =>
      'Escribe tus observaciones antes de decidir';

  @override
  String observationsTooLong(int max) {
    return 'Las observaciones no pueden pasar de $max caracteres';
  }

  @override
  String get shareAchievement => 'Compartir logro';

  @override
  String get noCredentialTitle => 'Aún no tienes una credencial';

  @override
  String get noCredentialMessage =>
      'Completa la ruta de una habilidad y habilítate como Verificador para poder compartir tu logro.';

  @override
  String get credentialPrepareError => 'No se pudo preparar tu credencial';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String shareSubject(String skill) {
    return 'Mi credencial verificada: $skill';
  }

  @override
  String get shareHeadline => 'Comparte tu credencial verificable';

  @override
  String get shareSubheadline =>
      'Incluye un enlace público para que cualquiera compruebe tu experiencia.';

  @override
  String get postPreview => 'VISTA PREVIA DE LA PUBLICACIÓN';

  @override
  String get verifiedCredential => 'CREDENCIAL VERIFICADA';

  @override
  String credentialStats(String cases, String rating, int balance) {
    return '$cases · $rating / 5 · $balance SkillCredits';
  }

  @override
  String get skillsToHighlight => 'Habilidades a destacar';

  @override
  String get copyPublicLink => 'Copiar enlace público';

  @override
  String get shareOnLinkedIn => 'Compartir en LinkedIn';

  @override
  String get linkGenerateError => 'No se pudo generar el enlace';

  @override
  String get publicLinkError => 'No se pudo generar el enlace público';

  @override
  String get skillNotVerified => 'Esa habilidad todavía no está verificada';

  @override
  String get credentialsLoadError => 'No se pudieron cargar tus credenciales';

  @override
  String get walletLoadError => 'No se pudo cargar tu billetera';

  @override
  String get transactionsLoadError => 'No se pudieron cargar tus movimientos';

  @override
  String get transactionsTitle => 'Movimientos';

  @override
  String get noTransactions =>
      'Todavía no tienes movimientos. Ganas SkillCredits al resolver casos.';

  @override
  String get availableBalance => 'SALDO DISPONIBLE';

  @override
  String get benefitsStore => 'Tienda de beneficios';

  @override
  String get txRedeemGeneric => 'Canje de SkillCredits';

  @override
  String txRedeem(String benefit) {
    return 'Canje: $benefit';
  }

  @override
  String txCaseResolved(String code) {
    return 'Caso $code resuelto';
  }

  @override
  String get txDemonstrationReviewed => 'Demostración final revisada';

  @override
  String get txEarned => 'SkillCredits ganados';

  @override
  String get txCreditSemantics => 'Ingreso';

  @override
  String get txDebitSemantics => 'Egreso';

  @override
  String redeemBenefit(String benefit) {
    return 'Canjear $benefit';
  }

  @override
  String redeemCostNotice(int cost, int remaining) {
    return 'Se descontarán $cost SkillCredits de tu saldo; te quedarán $remaining.';
  }

  @override
  String get deviceConfirmNotice =>
      'Para continuar vamos a confirmar tu identidad con el dispositivo.';

  @override
  String get redeemAction => 'Canjear';

  @override
  String get balanceLoadError => 'No se pudo cargar tu saldo';

  @override
  String get yourBalance => 'Tu saldo';

  @override
  String get alreadyRedeemed => 'Ya canjeada';

  @override
  String missingCredits(int count) {
    return 'Te faltan $count SkillCredits';
  }

  @override
  String get benefitBadgeTitle => 'Insignia';

  @override
  String get benefitBadgeDescription =>
      'Insignia en tu perfil de Verificador. Se canjea una sola vez.';

  @override
  String get benefitBadgeSuccess => 'Insignia canjeada. Ya es tuya.';

  @override
  String get benefitCertificateTitle => 'Certificado de contribución';

  @override
  String get benefitCertificateDescription =>
      'Certificado exportable que acredita tu labor como Verificador.';

  @override
  String get benefitCertificateSuccess =>
      'Canje registrado. La entrega del certificado aún no está disponible en esta versión.';

  @override
  String get benefitCertificateConfirmNote =>
      'La entrega del certificado aún no está disponible en esta versión.';

  @override
  String get benefitAdvancedPathTitle => 'Ruta avanzada';

  @override
  String get benefitAdvancedPathDescription =>
      'Desbloquea una ruta avanzada que no cuenta para los límites de tu plan.';

  @override
  String get benefitAdvancedPathSuccess =>
      'Ruta avanzada desbloqueada. Ya la tienes disponible en tu cuenta.';

  @override
  String get benefitSponsoredTitle => 'Certificación patrocinada';

  @override
  String get benefitSponsoredDescription =>
      'Cubre el costo o el derecho a rendir el examen de una certificación externa. No garantiza aprobarla; Innovify te la entrega manualmente.';

  @override
  String get benefitSponsoredSuccess =>
      'Canje registrado. Innovify te entregará la certificación manualmente.';

  @override
  String confirmIdentityReason(String benefit) {
    return 'Confirma tu identidad para canjear $benefit';
  }

  @override
  String get identityCheckFailed =>
      'No se pudo confirmar tu identidad. Inténtalo de nuevo.';

  @override
  String get screenLockRequired =>
      'Configura un bloqueo de pantalla (huella, PIN o patrón) en tu dispositivo para canjear.';

  @override
  String get identityNotConfirmed =>
      'No se confirmó tu identidad, así que no se hizo el canje.';

  @override
  String get redeemError => 'No se pudo canjear el beneficio';

  @override
  String get metricsForbiddenMessage =>
      'Las métricas de la plataforma las consulta un Verificador senior.';

  @override
  String get metricsLoadError => 'No se pudieron cargar las métricas';

  @override
  String get mostDemandedSkills => 'Habilidades más demandadas';

  @override
  String get pathsPerSkill => 'Rutas por habilidad';

  @override
  String get noPathsInPeriod => 'Aún no hay rutas en este periodo.';

  @override
  String get approvalRateBySkill => 'Tasa de aprobación por habilidad';

  @override
  String approvalRateSubtitle(int goal) {
    return 'Intentos de quiz aprobados · la línea punteada marca la meta de $goal%';
  }

  @override
  String get notEnoughAttempts =>
      'Aún no hay suficientes intentos en este periodo.';

  @override
  String get topVerifiers => 'Verificadores con mejor desempeño';

  @override
  String get noVerifiersWithCases =>
      'Todavía no hay Verificadores con casos resueltos.';

  @override
  String get superviseVerifiers => 'Supervisar Verificadores';

  @override
  String lastDays(int days) {
    return 'Últimos $days días';
  }

  @override
  String get periodSemantics => 'Periodo';

  @override
  String reliabilityScore(int score) {
    return 'Confiabilidad $score/100';
  }

  @override
  String casesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count casos',
      one: '1 caso',
    );
    return '$_temp0';
  }

  @override
  String onTimePercent(int percent) {
    return '$percent% dentro del plazo';
  }

  @override
  String verifierFallbackName(int id) {
    return 'Verificador #$id';
  }

  @override
  String rankPosition(int position) {
    return 'Puesto $position';
  }

  @override
  String get reliabilityLoadError => 'No se pudo cargar tu confiabilidad';

  @override
  String get demandLoadError => 'No se pudo cargar la demanda de habilidades';

  @override
  String get approvalRateLoadError => 'No se pudo cargar la tasa de aprobación';

  @override
  String get verifiersPerformanceLoadError =>
      'No se pudo cargar el desempeño de los Verificadores';

  @override
  String get rankGold => 'Oro';

  @override
  String get rankSilver => 'Plata';

  @override
  String get rankBronze => 'Bronce';

  @override
  String rankLabel(String rank) {
    return 'Rango $rank';
  }

  @override
  String suspendVerifier(String name) {
    return 'Suspender a $name';
  }

  @override
  String get suspendDescription =>
      'Dejará de recibir casos nuevos hasta que lo reactives.';

  @override
  String get suspendAction => 'Suspender';

  @override
  String reinstateVerifier(String name) {
    return 'Reactivar a $name';
  }

  @override
  String get reinstateDescription => 'Volverá a recibir casos nuevos.';

  @override
  String get reinstateAction => 'Reactivar';

  @override
  String get supervisionForbiddenMessage =>
      'La supervisión de Verificadores la hace un Verificador senior.';

  @override
  String get verifiersLoadError => 'No se pudo cargar a los Verificadores';

  @override
  String supervisionIntro(int threshold) {
    return 'Ordenados de menor a mayor confiabilidad. Solo se puede suspender a quien tiene menos de $threshold/100.';
  }

  @override
  String get noOtherVerifiers => 'Todavía no hay otros Verificadores.';

  @override
  String cannotSuspend(int threshold) {
    return 'No se puede suspender: su confiabilidad es de $threshold o más.';
  }

  @override
  String get suspensionJustificationRequired =>
      'Escribe la justificación de la suspensión';

  @override
  String get verifierSuspended => 'Verificador suspendido';

  @override
  String get verifierSuspendError => 'No se pudo suspender al Verificador';

  @override
  String get verifierReinstated => 'Verificador reactivado';

  @override
  String get verifierReinstateError => 'No se pudo reactivar al Verificador';

  @override
  String get openNotification => 'Abrir';

  @override
  String get finalDemonstrations => 'Demostraciones finales';

  @override
  String toReviewCount(int count) {
    return '$count por revisar';
  }

  @override
  String get videoToReview => 'Video por revisar';

  @override
  String get waitingVideo => 'Esperando el video';

  @override
  String get openDemonstrationHint => 'abrir la demostración final';

  @override
  String get finalDemonstrationTitle => 'Demostración final';

  @override
  String get modalityAdvancedProject => 'Proyecto avanzado';

  @override
  String get modalitySupervisedExam => 'Examen supervisado';

  @override
  String scheduledFor(String date) {
    return 'Programada para el $date';
  }

  @override
  String get demonstrationVideoTitle => 'Video del Estudiante';

  @override
  String videoSubmittedOn(String date) {
    return 'Enviado el $date';
  }

  @override
  String get demonstrationNoVideoYet =>
      'El Estudiante todavía no envía el video.';

  @override
  String get watchVideo => 'Ver video';

  @override
  String get demonstrationWaitingVideo =>
      'Podrás calificarla cuando el Estudiante envíe el video.';

  @override
  String get demonstrationScoreTitle => 'Calificación';

  @override
  String get demonstrationScoreLabel => 'Nota (0 a 100)';

  @override
  String demonstrationPassingHint(int score) {
    return 'Con $score o más se aprueba la demostración';
  }

  @override
  String get demonstrationWillApprove =>
      'Con esta nota la demostración se aprueba';

  @override
  String get demonstrationWillReject =>
      'Con esta nota la demostración se rechaza: explica el motivo en el comentario';

  @override
  String get demonstrationFeedbackHint => 'Qué hizo bien y qué debe mejorar';

  @override
  String get demonstrationSubmitReview => 'Enviar calificación';

  @override
  String demonstrationReviewQuestion(int score) {
    return '¿Enviar la nota $score?';
  }

  @override
  String get demonstrationApproveWarning =>
      'La demostración quedará aprobada. Después no podrás cambiar la nota.';

  @override
  String get demonstrationRejectWarning =>
      'La demostración quedará rechazada. Después no podrás cambiar la nota.';

  @override
  String get demonstrationApproved => 'Demostración aprobada';

  @override
  String get demonstrationRejected => 'Demostración rechazada';

  @override
  String get demonstrationReviewRecorded =>
      'Tu calificación quedó registrada y el Estudiante podrá verla.';

  @override
  String demonstrationScoreValue(int score) {
    return 'Nota: $score/100';
  }

  @override
  String get demonstrationScoreInvalid => 'Ingresa una nota de 0 a 100.';

  @override
  String get demonstrationFeedbackRequired =>
      'Agrega un comentario que explique por qué rechazas la demostración.';

  @override
  String get demonstrationFeedbackTooLong =>
      'El comentario puede tener hasta 1000 caracteres.';

  @override
  String get demonstrationsLoadError =>
      'No se pudieron cargar tus demostraciones finales';

  @override
  String get demonstrationVideoError => 'No se pudo abrir el video';

  @override
  String get demonstrationReviewError => 'No se pudo enviar la calificación';

  @override
  String get demonstrationAlreadyReviewed =>
      'Esta demostración ya fue calificada';

  @override
  String get linkOpenError => 'No se pudo abrir el enlace';

  @override
  String get certificateFileTitle => 'Archivo del certificado';

  @override
  String get fileOpenError => 'No se pudo abrir el archivo';

  @override
  String get fileLinkExpired =>
      'Es posible que el enlace haya vencido. Vuelve atrás y ábrelo de nuevo.';

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get playVideo => 'Reproducir';

  @override
  String get pauseVideo => 'Pausar';

  @override
  String skillsSummary(String first, int count) {
    return '$first · +$count más';
  }

  @override
  String get accountMenu => 'Cuenta';

  @override
  String get creditsNote =>
      'Los SkillCredits no se compran ni se transfieren: los ganas resolviendo casos.';

  @override
  String get seeAll => 'Ver todo';

  @override
  String rankTitle(String rank) {
    return 'Rango $rank';
  }

  @override
  String moreSkills(int count) {
    return ' · +$count más';
  }

  @override
  String get sourceUserReport => 'Reporte de un Estudiante';

  @override
  String reportOnCase(String code) {
    return 'Reporte del caso $code';
  }

  @override
  String get reportIntro =>
      'Un Estudiante reportó la decisión de un Verificador. Revisa el caso y decide si merece una sanción.';

  @override
  String get reportedCase => 'Caso reportado';

  @override
  String get reportedDecisionLabel => 'Decisión reportada';

  @override
  String get reportedNotesLabel => 'Notas del Verificador';

  @override
  String get noReportedNotes => 'El Verificador no dejó notas.';

  @override
  String get studentReason => 'Motivo del Estudiante';

  @override
  String get dismissReport => 'Desestimar';

  @override
  String get sanctionVerifier => 'Sancionar';

  @override
  String get dismissReportQuestion => '¿Desestimar el reporte?';

  @override
  String get dismissReportWarning =>
      'El reporte se cierra y el Verificador conserva su confiabilidad. Escribe tus observaciones.';

  @override
  String get sanctionVerifierQuestion => '¿Sancionar al Verificador?';

  @override
  String get sanctionVerifierWarning =>
      'Al Verificador que decidió el caso se le restan 25 puntos de confiabilidad. No se puede deshacer. Escribe tus observaciones.';

  @override
  String get sanctionHint =>
      'Sancionar le resta 25 puntos de confiabilidad al Verificador.';

  @override
  String get outcomeDismissed => 'Reporte desestimado';

  @override
  String get outcomeSanctioned => 'Verificador sancionado';

  @override
  String get caseTypeCertificate => 'Certificado por revisar';

  @override
  String get certificateCaseHint =>
      'El Estudiante vinculó este certificado a un nodo. Apruébalo si es auténtico y cubre la habilidad.';

  @override
  String get criterionAuthenticity => 'Autenticidad';

  @override
  String get criterionAuthenticityHint =>
      'El archivo es legible, no tiene alteraciones y coincide con la verificación oficial, si la hay.';

  @override
  String get criterionSkillMatch => 'Cubre la habilidad';

  @override
  String get criterionSkillMatchHint =>
      'El curso del certificado cubre la habilidad de este nodo.';

  @override
  String get approveCertificateCaseWarning =>
      'El certificado quedará verificado y el nodo del Estudiante quedará completado.';

  @override
  String get rejectCertificateCaseWarning =>
      'El certificado quedará rechazado. El Estudiante verá tus notas de la rúbrica.';

  @override
  String get becomeVerifierTitle => 'Cómo ser Verificador';

  @override
  String get becomeVerifierIntro =>
      'Aún no eres Verificador. Así te habilitas:';

  @override
  String get becomeVerifierStepPath =>
      'Completa tu ruta de aprendizaje en la app del Estudiante.';

  @override
  String get becomeVerifierStepDemonstration =>
      'Aprueba la demostración final con 70 o más.';

  @override
  String get becomeVerifierStepEnabled =>
      'Quedas habilitado como Verificador en todas las habilidades de esa ruta.';

  @override
  String get becomeVerifierNoExam => 'No hay examen de ingreso.';
}
