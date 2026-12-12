// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Pregunta a la Gnosis';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageAuto => 'Automático';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get close => 'Cerrar';

  @override
  String get back => 'Volver';

  @override
  String get gotIt => 'Entendido';

  @override
  String get tryAgain => 'Intentar de nuevo';

  @override
  String get go => 'Ir';

  @override
  String get options => 'Opciones';

  @override
  String get clear => 'Limpiar';

  @override
  String get enterAction => 'Entrar';

  @override
  String get userDefaultName => 'Usuario';

  @override
  String get profileTooltip => 'Perfil';

  @override
  String get firstChamber => '1.ª Cámara';

  @override
  String get secondChamber => '2.ª Cámara';

  @override
  String get firstChamberBadge => '⚜️ 1.ª Cámara';

  @override
  String get secondChamberBadge => '⚜️ 2.ª Cámara';

  @override
  String get loginSubtitle => 'Conocimiento sagrado revelado.';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithFacebook => 'Continuar con Facebook';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get legalAgreementPrefix => 'Al continuar, aceptas los ';

  @override
  String get termsOfUseTitle => 'Términos de Uso';

  @override
  String get legalAgreementAnd => ' y la ';

  @override
  String get privacyPolicyTitle => 'Política de Privacidad';

  @override
  String authLoginFailed(String provider) {
    return 'No se pudo iniciar sesión con $provider';
  }

  @override
  String get authNotAuthenticated => 'Usuario no autenticado.';

  @override
  String get authConnectionError => 'Error de conexión. Inténtalo más tarde.';

  @override
  String get askGnosisPlaceholder => 'Pregunta a la Gnosis...';

  @override
  String get emptyStateSubtitle => 'Conocimiento sagrado a tu alcance';

  @override
  String get questionLimitTitle => 'Límite de Preguntas';

  @override
  String get limitReachedTitle => 'Límite alcanzado';

  @override
  String get freeLimitMessage =>
      'Has alcanzado el límite de 3 preguntas del plan Gratuito. Mejora tu plan para seguir explorando el conocimiento gnóstico libremente.';

  @override
  String get viewPlans => 'Ver Planes';

  @override
  String get upgradeCta => '✨ Mejorar Plan';

  @override
  String get serverConnectionFailed =>
      'Error de conexión con el servidor. Verifica si la API está en línea.';

  @override
  String get serverTimeoutError =>
      'El servidor tardó demasiado en responder. Por favor, inténtalo de nuevo.';

  @override
  String serverConnectStatusError(int statusCode) {
    return 'Error al conectar con el servidor (Estado: $statusCode).';
  }

  @override
  String get agentProcessingError =>
      'Ocurrió un error al procesar tu pregunta.';

  @override
  String get agentStreamIncompleteError =>
      'No se recibió la respuesta final del agente en la transmisión.';

  @override
  String get aiOverloadedError =>
      'Los servidores de inteligencia artificial presentan alta demanda temporal. Por favor, intenta enviar tu pregunta nuevamente en unos instantes.';

  @override
  String get suggestionsLabel => 'Sugerencias:';

  @override
  String get agentStatusOrchestrator =>
      'Comprendiendo el propósito y el alcance...';

  @override
  String get agentStatusResearcher =>
      'Investigando las enseñanzas en el acervo de la Gnosis...';

  @override
  String get agentStatusCritique =>
      'Evaluando la relevancia de los fragmentos encontrados...';

  @override
  String get agentStatusWriter =>
      'Redactando una respuesta clara y fundamentada...';

  @override
  String get agentStatusWriterSlow =>
      'Consultando las obras y redactando con rigor...';

  @override
  String get agentStatusJudge =>
      'Verificando la exactitud y fidelidad de las citas...';

  @override
  String get agentStatusRecap => 'Sintetizando el camino de aprendizaje...';

  @override
  String get agentStatusDirectResponse => 'Elaborando una respuesta directa...';

  @override
  String get agentStatusAskUser => 'Esperando tu aclaración...';

  @override
  String get agentStatusProcessing => 'Procesando...';

  @override
  String get conversationsTitle => 'Conversaciones';

  @override
  String get searchConversationsHint => 'Buscar conversaciones...';

  @override
  String get newConversation => 'Nueva conversación';

  @override
  String get conversationDefault => 'Conversación';

  @override
  String get deleteConversationTitle => '¿Eliminar conversación?';

  @override
  String deleteConversationBody(String title) {
    return '¿Seguro que deseas eliminar \"$title\"? Esta acción no se puede deshacer.';
  }

  @override
  String get renameConversationTitle => 'Renombrar conversación';

  @override
  String get renameAction => 'Renombrar';

  @override
  String get newTitleHint => 'Nuevo título';

  @override
  String get pinToTop => 'Fijar arriba';

  @override
  String get unpinFromTop => 'Desfijar de arriba';

  @override
  String get unpinAction => 'Desfijar';

  @override
  String get deleteConversationAction => 'Eliminar conversación';

  @override
  String get pinnedPrefix => 'Fijada • ';

  @override
  String get timeJustNow => 'Ahora';

  @override
  String timeMinutesAgo(int count) {
    return 'hace $count min';
  }

  @override
  String timeHoursAgo(int count) {
    return 'hace $count h';
  }

  @override
  String timeDaysAgo(int count) {
    return 'hace $count d';
  }

  @override
  String get loadingConversations => 'Cargando conversaciones...';

  @override
  String get noSearchResults => 'Sin resultados';

  @override
  String get noConversationsYet => 'Aún no hay conversaciones';

  @override
  String get planBadgeFree => 'Plan Gratuito';

  @override
  String get planBadgeBasic => '✨ Plan Básico';

  @override
  String get planBadgePremium => '👑 Plan Premium';

  @override
  String get manageSubscription => 'Gestionar Suscripción';

  @override
  String get managePlan => 'Gestionar Plan';

  @override
  String get accessSecondChamber => 'Acceder a contenidos de la 2.ª Cámara';

  @override
  String get restrictToFirstChamber => 'Restringir acceso a la 1.ª Cámara';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get deleteAccountLink => 'Eliminar cuenta';

  @override
  String get logoutHeader => 'CERRAR SESIÓN';

  @override
  String get logoutTitle => '¿Cerrar sesión?';

  @override
  String get logoutDescription =>
      'Podrás volver a iniciar sesión en cualquier momento para acceder a tu historial y conversaciones guardadas.';

  @override
  String get secondChamberHeader => 'ACCESO A LA 2.ª CÁMARA';

  @override
  String get restrictAccessTitle => '¿Restringir acceso?';

  @override
  String get restrictAccessDescription =>
      'Dejarás de ver los contenidos exclusivos de la 2.ª Cámara. Podrás solicitar acceso nuevamente en cualquier momento.';

  @override
  String get restrictAction => 'Restringir';

  @override
  String get restrictedToFirstChamberNotice =>
      'Acceso restringido a la 1.ª Cámara.';

  @override
  String get secondChamberGatesTitle => 'Puertas de la 2.ª Cámara';

  @override
  String get secondChamberPrompt => '¿Cuál es el pase de entrada?';

  @override
  String get secondChamberHint => 'Pase de entrada...';

  @override
  String get secondChamberEmptyError => 'Ingresa el pase de entrada';

  @override
  String get secondChamberInvalidError =>
      'Pase incorrecto. Inténtalo de nuevo.';

  @override
  String get secondChamberWelcomeTitle => 'Bienvenido a la 2.ª Cámara';

  @override
  String get accessGrantedSubtitle => 'ACCESO CONCEDIDO';

  @override
  String get startStudying => 'Comenzar a Estudiar';

  @override
  String get deleteAccountTitle => '¿Eliminar cuenta permanentemente?';

  @override
  String get deleteAccountDescription =>
      'Esta acción es irreversible. Todas tus conversaciones cifradas y tu historial de preguntas se borrarán definitivamente de nuestros servidores.';

  @override
  String get deleteAccountStripeWarning =>
      'Tu suscripción activa se cancelará automáticamente.';

  @override
  String get deleteAccountStoreWarning =>
      'Tienes una suscripción a través de la tienda de aplicaciones. Recuerda cancelarla en los Ajustes de tu dispositivo para evitar nuevos cobros.';

  @override
  String get manageInAppStore => 'Gestionar en App Store';

  @override
  String get manageInPlayStore => 'Gestionar en Play Store';

  @override
  String get cancelAndKeepAccount => 'Cancelar y Mantener Mi Cuenta';

  @override
  String get deleteAccountPermanentlyAction =>
      'Eliminar cuenta definitivamente';

  @override
  String get deleteAccountSuccess => 'Tu cuenta se ha eliminado con éxito.';

  @override
  String deleteAccountError(String error) {
    return 'Error al eliminar la cuenta: $error';
  }

  @override
  String get searchFiltersTitle => 'Filtros de Búsqueda';

  @override
  String get filterSearchHint => 'Filtrar por obra o autor...';

  @override
  String get filterTabBooks => 'Obras';

  @override
  String get filterTabAuthors => 'Autores';

  @override
  String get noBooksFound => 'No se encontraron obras.';

  @override
  String get noAuthorsFound => 'No se encontraron autores.';

  @override
  String catalogLoadError(String error) {
    return 'Error al cargar el catálogo: $error';
  }

  @override
  String get chamberFilterLabel => 'Cámara';

  @override
  String get applyFilters => 'Aplicar Filtros';

  @override
  String citationPageLabel(int page) {
    return 'Página $page';
  }

  @override
  String get snippetUnavailable => 'Fragmento no disponible.';

  @override
  String get openAtPage => 'Abrir en la Página';

  @override
  String get copyExcerpt => 'Copiar Fragmento';

  @override
  String get excerptCopied => '¡Fragmento copiado!';

  @override
  String get answerCopied => '¡Respuesta copiada!';

  @override
  String get pdfLoadError => 'Error al cargar el PDF. Inténtalo de nuevo.';

  @override
  String get pdfNotAvailable => 'PDF aún no disponible para este libro.';

  @override
  String unexpectedError(String error) {
    return 'Error inesperado: $error';
  }

  @override
  String get ttsListenTooltip => 'Escuchar respuesta';

  @override
  String get ttsPauseTooltip => 'Pausar lectura';

  @override
  String get ttsResumeTooltip => 'Continuar lectura';

  @override
  String get ttsSummaryPrefix => 'Resumen';

  @override
  String pdfGenerateError(String error) {
    return 'Error al generar el PDF: $error';
  }

  @override
  String get pdfExportSubtitle => 'Cita y Respuesta';

  @override
  String get pdfExportQuestionHeader => 'PREGUNTA:';

  @override
  String get pdfExportSourcesHeader => 'FUENTES CITADAS:';

  @override
  String pdfExportPageAbbr(int page) {
    return 'pág. $page';
  }

  @override
  String get pdfExportFileName => 'respuesta_gnosis.pdf';

  @override
  String get pdfLinkOpenError => 'No se pudo abrir el enlace del PDF.';

  @override
  String pdfDownloadError(String error) {
    return 'Error al descargar el archivo: $error';
  }

  @override
  String pdfOpenFailed(String description) {
    return 'Error al abrir el PDF: $description';
  }

  @override
  String get pdfLoadingPages => 'Cargando páginas...';

  @override
  String get pdfDownloadingFull => 'Descargando PDF completo...';

  @override
  String pdfPageIndicator(int current, int total) {
    return 'Pág. $current / $total';
  }

  @override
  String get pdfGoToPageTitle => 'Ir a la Página';

  @override
  String pdfGoToPageHint(int total) {
    return 'Ingresa el número (1 a $total)';
  }

  @override
  String get linkOpenError => 'No se pudo abrir el enlace.';

  @override
  String linkOpenException(String error) {
    return 'Error al abrir el enlace: $error';
  }

  @override
  String storeComingSoon(String storeName) {
    return '¡La aplicación para $storeName estará disponible pronto en las tiendas oficiales!';
  }

  @override
  String get aboutMapTitle => 'Un Mapa hacia lo Invisible';

  @override
  String get aboutMapBody =>
      'La Gnosis no es una creencia ciega ni una teoría abstracta: es la llave viva del autoconocimiento. Custodiada por las grandes civilizaciones —desde Egipto y Grecia hasta Oriente y los mayas—, revela los misterios del cosmos y responde a la pregunta más fascinante de todas: quién eres realmente.';

  @override
  String get aboutFourKeysTitle => 'Las Cuatro Llaves del Saber';

  @override
  String get aboutPillarScienceTitle => 'Ciencia';

  @override
  String get aboutPillarScienceDesc =>
      'El laboratorio de la mente y las leyes ocultas de la naturaleza.';

  @override
  String get aboutPillarArtTitle => 'Arte';

  @override
  String get aboutPillarArtDesc =>
      'La belleza sagrada de los misterios antiguos y del alma.';

  @override
  String get aboutPillarPhilosophyTitle => 'Filosofía';

  @override
  String get aboutPillarPhilosophyDesc =>
      'Respuestas reales a: \"¿Quién soy?\" y \"¿Hacia dónde voy?\".';

  @override
  String get aboutPillarReligionTitle => 'Religión';

  @override
  String get aboutPillarReligionDesc =>
      'El Religare del corazón con la Chispa Divina.';

  @override
  String get aboutActionHook =>
      'Haz una pregunta sobre sueños, símbolos o espiritualidad y descubre lo que la Gnosis tiene por revelar.';

  @override
  String get aboutPortalTitle => 'Explora el Portal Gnosis Brasil';

  @override
  String get aboutPortalSubtitle =>
      'Cursos, acervo y prácticas gratuitas • gnosisbrasil.com';

  @override
  String get planNameFree => 'Gratuito';

  @override
  String get planNameBasic => 'Básico';

  @override
  String get planNamePremium => 'Premium';

  @override
  String get planFullBasic => 'Plan Básico';

  @override
  String get planFullPremium => 'Plan Premium';

  @override
  String get chooseYourPlan => 'Elige Tu Plan';

  @override
  String get subscriptionReactivated => '¡Suscripción reactivada con éxito! 🚀';

  @override
  String subscriptionReactivateError(String error) {
    return 'Error al reactivar: $error';
  }

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String portalOpenError(String error) {
    return 'Error al abrir el portal: $error';
  }

  @override
  String get manageBillingLink => 'Gestionar tarjetas, facturación o cancelar';

  @override
  String get subscriptionAppleMismatch =>
      'Tu suscripción es gestionada por Apple. Accede a los Ajustes de tu iPhone para modificarla.';

  @override
  String get subscriptionGoogleMismatch =>
      'Tu suscripción es gestionada por Google. Accede a la Play Store para modificarla.';

  @override
  String get subscriptionStripeMismatch =>
      'Tu suscripción es gestionada en la Web. Visita gnosischat.com en tu navegador para modificarla.';

  @override
  String get subscriptionManagementTitle => 'Gestión de Suscripción';

  @override
  String get statusCanceled => 'Cancelada';

  @override
  String get statusCurrent => 'Actual';

  @override
  String get priceFree => 'Gratis';

  @override
  String pricePerMonth(String price) {
    return 'R\$ $price/mes';
  }

  @override
  String questionsPerWeek(int count) {
    return '$count preguntas/semana';
  }

  @override
  String questionsPerMonth(int count) {
    return '$count preguntas/mes';
  }

  @override
  String get reactivateSubscription => 'Reactivar Suscripción';

  @override
  String get currentPlanButton => 'Plan Actual';

  @override
  String selectPlanButton(String planName) {
    return 'Seleccionar $planName';
  }

  @override
  String get endOfPeriodFallback => 'el final del período';

  @override
  String get endOfPaidPeriodFallback => 'el final del período pagado';

  @override
  String get subscriptionCanceledTitle => 'Suscripción Cancelada';

  @override
  String subscriptionExpiresOn(String date) {
    return 'Expira el $date';
  }

  @override
  String subscriptionCanceledBannerBody(String planName) {
    return 'Tu acceso al $planName continúa 100% activo. Puedes reactivar la renovación automática en cualquier momento.';
  }

  @override
  String get cancelSubscriptionDialogTitle => '¿Cancelar Suscripción?';

  @override
  String get cancelSubscriptionKeepAccessPrefix => 'Seguirás teniendo ';

  @override
  String cancelSubscriptionFullAccessTo(String planName) {
    return 'acceso total al $planName';
  }

  @override
  String get cancelSubscriptionUntil => ' hasta:';

  @override
  String get cancelSubscriptionAfterDate =>
      'Después de esta fecha, tu cuenta volverá automáticamente al plan Gratuito.';

  @override
  String get keepPlanButton => 'Mantener Plan';

  @override
  String get upgradeToPremiumTitle => '¿Mejorar al Plan Premium?';

  @override
  String get switchToBasicTitle => '¿Cambiar al Plan Básico?';

  @override
  String get upgradeSubtitle => 'EXPANSIÓN DE ACCESO';

  @override
  String get downgradeSubtitle => 'AJUSTE DE PLAN';

  @override
  String get upgradeExplanation =>
      'Tu suscripción se actualizará al Plan Premium. El nuevo importe se cobrará de forma proporcional y tu límite aumentará de inmediato.';

  @override
  String get downgradeExplanation =>
      'Estás cambiando del plan Premium al Plan Básico. Tu nuevo precio será de R\$ 9,90/mes y el límite de preguntas se ajustará a 100 preguntas/mes.';

  @override
  String get confirmUpgradeButton => 'Confirmar Mejora';

  @override
  String get confirmChangeButton => 'Confirmar Cambio';

  @override
  String get newPriceLabel => 'Nuevo Precio:';

  @override
  String get questionLimitLabel => 'Límite de Preguntas:';

  @override
  String get welcomeToPremiumTitle => 'Bienvenido a Premium';

  @override
  String get premiumSuccessSubtitle => 'EL CAMINO DEL MAESTRO';

  @override
  String get premiumSuccessDesc =>
      'Ahora tienes acceso a hasta 1.000 preguntas/mes y prioridad en el modelo avanzado.';

  @override
  String get basicActivatedTitle => 'Plan Básico Activado';

  @override
  String get basicSuccessSubtitle => 'ACCESO EXPANDIDO';

  @override
  String get basicSuccessDesc =>
      'Acabas de desbloquear hasta 100 preguntas/mes para acelerar tus estudios e investigaciones.';

  @override
  String get enjoyPlanButton => 'Disfrutar Plan';

  @override
  String get checkoutEmptyUrlError =>
      'El servidor devolvió una URL de pago vacía.';

  @override
  String get checkoutLaunchError => 'No se pudo abrir el enlace de pago.';

  @override
  String get portalEmptyUrlError =>
      'El servidor devolvió una URL del portal vacía.';

  @override
  String get portalLaunchError => 'No se pudo abrir el portal de gestión.';

  @override
  String get termsBadge => 'TÉRMINOS Y CONDICIONES';

  @override
  String get termsLastUpdated => 'Última actualización: 15 de agosto de 2026';

  @override
  String get termsSec1Title => 'Aceptación de los Términos';

  @override
  String get termsSec1Content =>
      'Al acceder, registrarte o utilizar Gnosis Chat (\"aplicación\" o \"servicio\"), declaras que has leído, comprendido y aceptado expresamente estos Términos de Uso y nuestra Política de Privacidad. Si no estás de acuerdo con alguna disposición, te solicitamos interrumpir el uso del servicio de inmediato.';

  @override
  String get termsSec2Title =>
      'Descripción de los Servicios y Naturaleza de la IA';

  @override
  String get termsSec2Content =>
      'Gnosis Chat es una plataforma digital diseñada para la investigación teológica, el estudio filosófico y la recuperación de conocimiento con ayuda de Inteligencia Artificial generativa y búsqueda semántica en acervos literarios gnósticos.\n\n• Naturaleza Educativa: Las respuestas proporcionadas tienen fines exclusivamente de estudio, reflexión e investigación cultural/filosófica.\n• Limitaciones de la Tecnología: Aunque nuestro motor utiliza sistemas rigurosos de fundamentación en citas de libros, los modelos de IA pueden generar ocasionalmente interpretaciones imprecisas. Las respuestas no constituyen orientación médica, psicológica, jurídica ni financiera.';

  @override
  String get termsSec3Title => 'Planes, Pagos y Renovación Automática';

  @override
  String get termsSec3Content =>
      'Gnosis Chat ofrece los siguientes planes de acceso:\n\n• Plan Gratuito: Cuota de cortesía de 3 preguntas.\n• Plan Básico (R\$ 9,90/mes): Cuota mensual de 100 preguntas con citas de páginas exactas.\n• Plan Premium (R\$ 29,90/mes): Cuota mensual de 1.000 preguntas y funciones avanzadas.\n\nRenovación Recurrente: Las suscripciones de pago se renuevan automáticamente al finalizar cada ciclo mensual, salvo cancelación por parte del usuario antes de la fecha de renovación.\n\nCancelación Sin Complicaciones: Puedes cancelar la renovación automática en cualquier momento dentro de la aplicación. Al cancelar, el plan y los beneficios contratados permanecen 100% activos hasta el final del ciclo vigente ya pagado.\n\nReactivación Sencilla: Puedes reactivar la renovación de tu suscripción en 1 clic antes de que finalice el período contratado.';

  @override
  String get termsSec4Title => 'Conducta Adecuada del Usuario';

  @override
  String get termsSec4Content =>
      'Al utilizar Gnosis Chat, aceptas:\n\n• No utilizar el servicio con fines ilícitos, abusivos, difamatorios o que vulneren derechos de terceros.\n• No intentar eludir los límites de cuota, inyectar código malicioso, sobrecargar la infraestructura mediante ataques de denegación de servicio (DDoS) ni realizar ingeniería inversa de la aplicación.\n• Mantener la seguridad y confidencialidad de tus credenciales de acceso.';

  @override
  String get termsSec5Title => 'Propiedad Intelectual';

  @override
  String get termsSec5Content =>
      'Todos los derechos sobre la marca Gnosis Chat, interfaces visuales, logotipos, código fuente, algoritmos de orquestación y arquitectura de software son propiedad exclusiva de sus desarrolladores y están protegidos por las leyes de propiedad intelectual y derechos de autor.';

  @override
  String get termsSec6Title => 'Terminación y Eliminación de Cuenta';

  @override
  String get termsSec6Content =>
      '• Eliminación Voluntaria: Puedes eliminar permanentemente tu cuenta en cualquier momento directamente en la aplicación, desde el menú de Perfil (\"Eliminar cuenta\"). Al confirmar la eliminación, todo tu historial de conversaciones cifradas y datos de registro se borrarán de forma irreversible de nuestros servidores.\n\n• Suscripciones y Cobros: Al eliminar la cuenta, cualquier suscripción activa gestionada vía Web (Stripe) se cancelará automáticamente. Para suscripciones realizadas mediante tiendas de aplicaciones (Apple App Store / Google Play Store), debes cancelar la renovación en los Ajustes de tu dispositivo conforme a las directrices de las plataformas.\n\n• Suspensión por Infracción: Nos reservamos el derecho de suspender o cancelar el acceso a usuarios que incumplan estos Términos o intenten defraudar los sistemas de pago, cuota o seguridad del servicio.';

  @override
  String get termsSec7Title => 'Legislación Aplicable y Contacto';

  @override
  String get termsSec7Content =>
      'Estos Términos se rigen por las leyes de la República Federativa de Brasil. Para dudas, notificaciones o soporte relacionado con estos Términos, contáctanos en:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com';

  @override
  String get termsFooter => 'Gnosis Chat — Conocimiento Sagrado Revelado.';

  @override
  String get privacyBadge => 'DOCUMENTO LEGAL';

  @override
  String get privacyLastUpdated => 'Última actualización: 15 de agosto de 2026';

  @override
  String get privacySec1Title => 'Compromiso con la Privacidad';

  @override
  String get privacySec1Content =>
      'Gnosis Chat (\"nosotros\", \"nuestro\" o \"aplicación\") respeta la privacidad de sus usuarios y tiene el compromiso inquebrantable de proteger los datos personales recopilados. Esta Política de Privacidad describe cómo recopilamos, usamos, almacenamos y protegemos tu información en cumplimiento de la Ley General de Protección de Datos de Brasil (LGPD - Ley n.º 13.709/2018), el Reglamento General de Protección de Datos (GDPR) y las directrices de privacidad de Apple y Google.';

  @override
  String get privacySec2Title => 'Información que Recopilamos';

  @override
  String get privacySec2Content =>
      'Para ofrecer la experiencia de estudio teológico y orquestación de IA, recopilamos las siguientes categorías de datos:\n\n• Datos de Registro y Autenticación: Correo electrónico, nombre visible y foto de perfil proporcionados mediante inicio de sesión social (Google, Apple o Facebook).\n• Mensajes y Consultas: Las preguntas enviadas al chat y las respuestas generadas por el asistente.\n• Datos de Facturación: Estado de suscripción e identificador de cliente en el procesador de pagos (Stripe o Apple/Google In-App Purchase). Nota: NO almacenamos datos de tarjetas de crédito en nuestros servidores.\n• Datos Técnicos Básicos: Registros de acceso (IP, tipo de dispositivo y versión de la aplicación) estrictamente para seguridad, diagnóstico de fallos y prevención de fraudes.';

  @override
  String get privacySec3Title => 'Cifrado y Protección de Datos';

  @override
  String get privacySec3Content =>
      'Adoptamos prácticas avanzadas de seguridad para garantizar que tus conversaciones permanezcan confidenciales:\n\n• Cifrado en Reposo: Todos los mensajes guardados en la base de datos cuentan con cifrado AES-256 derivado de la identidad única del usuario.\n• Cifrado en Tránsito: Todas las comunicaciones entre la aplicación y nuestros servidores utilizan protocolo HTTPS con TLS 1.3 obligatorio.\n• Aislamiento de Acceso (RLS): Políticas de seguridad a nivel de fila (Row Level Security) garantizan que ningún usuario pueda acceder al historial de otro.';

  @override
  String get privacySec4Title => 'Finalidad del Uso de los Datos';

  @override
  String get privacySec4Content =>
      'Tus datos se utilizan exclusivamente para:\n\n1. Autenticar tu cuenta y permitir el acceso multidispositivo.\n2. Procesar tus consultas con inteligencia artificial sobre el acervo bibliográfico gnóstico.\n3. Gestionar tu suscripción, cuotas de preguntas y renovaciones.\n4. Brindar soporte técnico y responder a solicitudes legítimas del titular.';

  @override
  String get privacySec5Title => 'No Comercialización de Datos';

  @override
  String get privacySec5Content =>
      'NUNCA vendemos, alquilamos ni comercializamos tus datos personales con terceros con fines publicitarios o de marketing. Los mensajes del chat no se utilizan para entrenar modelos públicos de terceros.';

  @override
  String get privacySec6Title => 'Eliminación de Datos y Derechos del Titular';

  @override
  String get privacySec6Content =>
      'De acuerdo con la LGPD (Ley n.º 13.709/2018), el GDPR y las Directrices de Apple (Guideline 5.1.1(v)), puedes eliminar tu cuenta y todos los datos asociados directamente en la aplicación:\n\n• Eliminación Directa in-App: Disponible en el menú de Perfil (\"Eliminar cuenta\") con efecto inmediato y confirmación segura.\n• Eliminación Irreversible en Cascada: Al confirmar, todos tus mensajes cifrados, conversaciones, registros de perfil y credenciales de acceso en Supabase Auth se purgan definitivamente de nuestras bases de datos.\n• Cancelación Financiera: Las suscripciones Web activas (Stripe) se cancelan automáticamente al eliminar la cuenta. Las suscripciones realizadas vía App Store o Google Play deben gestionarse en los Ajustes del dispositivo según los requisitos de cada plataforma.';

  @override
  String get privacySec7Title =>
      'Canal de Contacto y Delegado de Protección de Datos (DPO)';

  @override
  String get privacySec7Content =>
      'Si tienes dudas sobre esta política, deseas ejercer tus derechos como titular o necesitas soporte sobre la privacidad de tus datos, contacta a nuestro Delegado de Protección de Datos por correo electrónico:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com';

  @override
  String get privacyFooter =>
      'Gnosis Chat — Conocimiento Sagrado con Privacidad y Respeto.';
}
