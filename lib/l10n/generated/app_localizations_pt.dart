// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Pergunte à Gnosis';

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
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get close => 'Fechar';

  @override
  String get back => 'Voltar';

  @override
  String get gotIt => 'Entendi';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get go => 'Ir';

  @override
  String get options => 'Opções';

  @override
  String get clear => 'Limpar';

  @override
  String get enterAction => 'Entrar';

  @override
  String get userDefaultName => 'Usuário';

  @override
  String get profileTooltip => 'Perfil';

  @override
  String get firstChamber => '1ª Câmara';

  @override
  String get secondChamber => '2ª Câmara';

  @override
  String get firstChamberBadge => '⚜️ 1ª Câmara';

  @override
  String get secondChamberBadge => '⚜️ 2ª Câmara';

  @override
  String get loginSubtitle => 'Conhecimento sagrado revelado.';

  @override
  String get continueWithGoogle => 'Continuar com Google';

  @override
  String get continueWithFacebook => 'Continuar com Facebook';

  @override
  String get continueWithApple => 'Continuar com Apple';

  @override
  String get legalAgreementPrefix => 'Ao continuar, você concorda com os ';

  @override
  String get termsOfUseTitle => 'Termos de Uso';

  @override
  String get legalAgreementAnd => ' e a ';

  @override
  String get privacyPolicyTitle => 'Política de Privacidade';

  @override
  String authLoginFailed(String provider) {
    return 'Falha ao iniciar login com $provider';
  }

  @override
  String get authNotAuthenticated => 'Usuário não autenticado.';

  @override
  String get authConnectionError =>
      'Erro de conexão. Tente novamente mais tarde.';

  @override
  String get askGnosisPlaceholder => 'Pergunte à Gnosis...';

  @override
  String get emptyStateSubtitle => 'Conhecimento sagrado ao seu alcance';

  @override
  String get questionLimitTitle => 'Limite de Perguntas';

  @override
  String get limitReachedTitle => 'Limite atingido';

  @override
  String get freeLimitMessage =>
      'Você atingiu o limite de 3 perguntas do plano Gratuito. Faça o upgrade para continuar explorando o conhecimento gnóstico livremente.';

  @override
  String get viewPlans => 'Ver Planos';

  @override
  String get upgradeCta => '✨ Fazer Upgrade';

  @override
  String get serverConnectionFailed =>
      'Falha de conexão com o servidor. Verifique se a API está online.';

  @override
  String get serverTimeoutError =>
      'O servidor demorou para responder. Por favor, tente novamente.';

  @override
  String serverConnectStatusError(int statusCode) {
    return 'Falha ao se conectar com o servidor (Status: $statusCode).';
  }

  @override
  String get agentProcessingError =>
      'Ocorreu um erro ao processar sua pergunta.';

  @override
  String get agentStreamIncompleteError =>
      'Resposta final do agente não encontrada no stream.';

  @override
  String get aiOverloadedError =>
      'Os servidores de inteligência artificial estão com alta demanda temporária. Por favor, tente enviar sua pergunta novamente em alguns instantes.';

  @override
  String get suggestionsLabel => 'Sugestões:';

  @override
  String get agentStatusOrchestrator =>
      'Compreendendo o propósito e o escopo...';

  @override
  String get agentStatusResearcher =>
      'Pesquisando os ensinamentos no acervo da Gnosis...';

  @override
  String get agentStatusCritique =>
      'Avaliando a relevância dos trechos encontrados...';

  @override
  String get agentStatusWriter => 'Redigindo resposta clara e fundamentada...';

  @override
  String get agentStatusWriterSlow =>
      'Consultando obras e redigindo com rigor...';

  @override
  String get agentStatusJudge =>
      'Verificando a exatidão e fidelidade das citações...';

  @override
  String get agentStatusRecap => 'Sintetizando a jornada de aprendizado...';

  @override
  String get agentStatusDirectResponse => 'Elaborando resposta direta...';

  @override
  String get agentStatusAskUser => 'Aguardando seus esclarecimentos...';

  @override
  String get agentStatusProcessing => 'Processando...';

  @override
  String get conversationsTitle => 'Conversas';

  @override
  String get searchConversationsHint => 'Buscar conversas...';

  @override
  String get newConversation => 'Nova conversa';

  @override
  String get conversationDefault => 'Conversa';

  @override
  String get deleteConversationTitle => 'Excluir conversa?';

  @override
  String deleteConversationBody(String title) {
    return 'Tem certeza de que deseja excluir \"$title\"? Esta ação não pode ser desfeita.';
  }

  @override
  String get renameConversationTitle => 'Renomear conversa';

  @override
  String get renameAction => 'Renomear';

  @override
  String get newTitleHint => 'Novo título';

  @override
  String get pinToTop => 'Fixar no topo';

  @override
  String get unpinFromTop => 'Desafixar do topo';

  @override
  String get unpinAction => 'Desafixar';

  @override
  String get deleteConversationAction => 'Excluir conversa';

  @override
  String get pinnedPrefix => 'Fixada • ';

  @override
  String get timeJustNow => 'Agora';

  @override
  String timeMinutesAgo(int count) {
    return '$count min atrás';
  }

  @override
  String timeHoursAgo(int count) {
    return '${count}h atrás';
  }

  @override
  String timeDaysAgo(int count) {
    return '${count}d atrás';
  }

  @override
  String get loadingConversations => 'Carregando conversas...';

  @override
  String get noSearchResults => 'Nenhum resultado';

  @override
  String get noConversationsYet => 'Nenhuma conversa ainda';

  @override
  String get planBadgeFree => 'Plano Gratuito';

  @override
  String get planBadgeBasic => '✨ Plano Básico';

  @override
  String get planBadgePremium => '👑 Plano Premium';

  @override
  String get manageSubscription => 'Gerenciar Assinatura';

  @override
  String get managePlan => 'Gerenciar Plano';

  @override
  String get accessSecondChamber => 'Acessar conteúdos da 2ª Câmara';

  @override
  String get restrictToFirstChamber => 'Restringir acesso à 1ª Câmara';

  @override
  String get signOut => 'Sair';

  @override
  String get deleteAccountLink => 'Excluir conta';

  @override
  String get logoutHeader => 'ENCERRAR SESSÃO';

  @override
  String get logoutTitle => 'Sair da conta?';

  @override
  String get logoutDescription =>
      'Você poderá entrar novamente a qualquer momento para acessar seu histórico e conversas salvas.';

  @override
  String get secondChamberHeader => 'ACESSO À 2ª CÂMARA';

  @override
  String get restrictAccessTitle => 'Restringir acesso?';

  @override
  String get restrictAccessDescription =>
      'Você deixará de visualizar os conteúdos exclusivos da 2ª Câmara. Poderá solicitar acesso novamente a qualquer momento.';

  @override
  String get restrictAction => 'Restringir';

  @override
  String get restrictedToFirstChamberNotice => 'Acesso restrito à 1ª Câmara.';

  @override
  String get secondChamberGatesTitle => 'Portões da 2ª Câmara';

  @override
  String get secondChamberPrompt => 'Qual o passe de entrada?';

  @override
  String get secondChamberHint => 'Passe de entrada...';

  @override
  String get secondChamberEmptyError => 'Insira o passe de entrada';

  @override
  String get secondChamberInvalidError => 'Passe incorreto. Tente novamente.';

  @override
  String get secondChamberWelcomeTitle => 'Bem-vindo à 2ª Câmara';

  @override
  String get accessGrantedSubtitle => 'Acesso Concedido';

  @override
  String get startStudying => 'Iniciar Estudos';

  @override
  String get deleteAccountTitle => 'Excluir conta permanentemente?';

  @override
  String get deleteAccountDescription =>
      'Esta ação é irreversível. Todas as suas conversas criptografadas e histórico de perguntas serão apagados definitivamente dos nossos servidores.';

  @override
  String get deleteAccountStripeWarning =>
      'Sua assinatura ativa será cancelada automaticamente.';

  @override
  String get deleteAccountStoreWarning =>
      'Você possui uma assinatura via loja de aplicativos. Lembre-se de cancelá-la nos Ajustes do seu aparelho para evitar novas cobranças.';

  @override
  String get manageInAppStore => 'Gerenciar na App Store';

  @override
  String get manageInPlayStore => 'Gerenciar na Play Store';

  @override
  String get cancelAndKeepAccount => 'Cancelar e Manter Minha Conta';

  @override
  String get deleteAccountPermanentlyAction => 'Excluir conta definitivamente';

  @override
  String get deleteAccountSuccess => 'Sua conta foi excluída com sucesso.';

  @override
  String deleteAccountError(String error) {
    return 'Erro ao excluir conta: $error';
  }

  @override
  String get searchFiltersTitle => 'Filtros de Pesquisa';

  @override
  String get filterSearchHint => 'Filtrar por obra ou autor...';

  @override
  String get filterTabBooks => 'Obras';

  @override
  String get filterTabAuthors => 'Autores';

  @override
  String get noBooksFound => 'Nenhuma obra encontrada.';

  @override
  String get noAuthorsFound => 'Nenhum autor encontrado.';

  @override
  String catalogLoadError(String error) {
    return 'Erro ao carregar catálogo: $error';
  }

  @override
  String get chamberFilterLabel => 'Câmara';

  @override
  String get applyFilters => 'Aplicar Filtros';

  @override
  String citationPageLabel(int page) {
    return 'Página $page';
  }

  @override
  String get snippetUnavailable => 'Trecho não disponível.';

  @override
  String get openAtPage => 'Abrir na Página';

  @override
  String get copyExcerpt => 'Copiar Trecho';

  @override
  String get excerptCopied => 'Trecho copiado!';

  @override
  String get answerCopied => 'Resposta copiada!';

  @override
  String get pdfLoadError => 'Erro ao carregar o PDF. Tente novamente.';

  @override
  String get pdfNotAvailable => 'PDF ainda não disponível para este livro.';

  @override
  String unexpectedError(String error) {
    return 'Erro inesperado: $error';
  }

  @override
  String get ttsListenTooltip => 'Ouvir resposta';

  @override
  String get ttsPauseTooltip => 'Pausar leitura';

  @override
  String get ttsResumeTooltip => 'Continuar leitura';

  @override
  String get ttsSummaryPrefix => 'Resumo';

  @override
  String pdfGenerateError(String error) {
    return 'Erro ao gerar PDF: $error';
  }

  @override
  String get pdfExportSubtitle => 'Citação & Resposta';

  @override
  String get pdfExportQuestionHeader => 'PERGUNTA:';

  @override
  String get pdfExportSourcesHeader => 'FONTES CITADAS:';

  @override
  String pdfExportPageAbbr(int page) {
    return 'pág. $page';
  }

  @override
  String get pdfExportFileName => 'resposta_gnosis.pdf';

  @override
  String get pdfLinkOpenError => 'Não foi possível abrir o link do PDF.';

  @override
  String pdfDownloadError(String error) {
    return 'Erro ao baixar o arquivo: $error';
  }

  @override
  String pdfOpenFailed(String description) {
    return 'Falha ao abrir PDF: $description';
  }

  @override
  String get pdfLoadingPages => 'Carregando páginas...';

  @override
  String get pdfDownloadingFull => 'Baixando PDF completo...';

  @override
  String pdfPageIndicator(int current, int total) {
    return 'Pág. $current / $total';
  }

  @override
  String get pdfGoToPageTitle => 'Ir para a Página';

  @override
  String pdfGoToPageHint(int total) {
    return 'Digite o número (1 a $total)';
  }

  @override
  String get linkOpenError => 'Não foi possível abrir o link.';

  @override
  String linkOpenException(String error) {
    return 'Erro ao abrir link: $error';
  }

  @override
  String storeComingSoon(String storeName) {
    return 'O aplicativo para $storeName estará disponível em breve nas lojas oficiais!';
  }

  @override
  String get aboutMapTitle => 'Um Mapa para o Invisível';

  @override
  String get aboutMapBody =>
      'A Gnosis não é uma crença cega nem teoria abstrata: é a chave viva do autoconhecimento. Guardada pelas grandes civilizações — do Egito e Grécia ao Oriente e Maias —, ela revela os mistérios do cosmos e responde à pergunta mais fascinante de todas: quem você realmente é.';

  @override
  String get aboutFourKeysTitle => 'As Quatro Chaves do Saber';

  @override
  String get aboutPillarScienceTitle => 'Ciência';

  @override
  String get aboutPillarScienceDesc =>
      'O laboratório da mente e as leis ocultas da natureza.';

  @override
  String get aboutPillarArtTitle => 'Arte';

  @override
  String get aboutPillarArtDesc =>
      'A beleza sagrada dos mistérios antigos e da alma.';

  @override
  String get aboutPillarPhilosophyTitle => 'Filosofia';

  @override
  String get aboutPillarPhilosophyDesc =>
      'Respostas reais para: \"Quem sou eu?\" e \"Para onde vou?\".';

  @override
  String get aboutPillarReligionTitle => 'Religião';

  @override
  String get aboutPillarReligionDesc =>
      'O Religare do coração com a Centelha Divina.';

  @override
  String get aboutActionHook =>
      'Faça uma pergunta sobre sonhos, símbolos ou espiritualidade e descubra o que a Gnosis tem a revelar.';

  @override
  String get aboutPortalTitle => 'Explore o Portal Gnosis Brasil';

  @override
  String get aboutPortalSubtitle =>
      'Cursos, acervo e práticas gratuitas • gnosisbrasil.com';

  @override
  String get planNameFree => 'Gratuito';

  @override
  String get planNameBasic => 'Básico';

  @override
  String get planNamePremium => 'Premium';

  @override
  String get planFullBasic => 'Plano Básico';

  @override
  String get planFullPremium => 'Plano Premium';

  @override
  String get chooseYourPlan => 'Escolha Seu Plano';

  @override
  String get subscriptionReactivated => 'Assinatura reativada com sucesso! 🚀';

  @override
  String subscriptionReactivateError(String error) {
    return 'Erro ao reativar: $error';
  }

  @override
  String genericError(String error) {
    return 'Erro: $error';
  }

  @override
  String portalOpenError(String error) {
    return 'Erro ao abrir portal: $error';
  }

  @override
  String get manageBillingLink => 'Gerenciar cartões, faturamento ou cancelar';

  @override
  String get subscriptionAppleMismatch =>
      'Sua assinatura é gerenciada pela Apple. Acesse os Ajustes do seu iPhone para alterá-la.';

  @override
  String get subscriptionGoogleMismatch =>
      'Sua assinatura é gerenciada pelo Google. Acesse a Play Store para alterá-la.';

  @override
  String get subscriptionStripeMismatch =>
      'Sua assinatura é gerenciada via Web. Acesse gnosischat.com no navegador para alterá-la.';

  @override
  String get subscriptionManagementTitle => 'Gerenciamento de Assinatura';

  @override
  String get statusCanceled => 'Cancelada';

  @override
  String get statusCurrent => 'Atual';

  @override
  String get priceFree => 'Grátis';

  @override
  String pricePerMonth(String price) {
    return 'R\$ $price/mês';
  }

  @override
  String questionsPerWeek(int count) {
    return '$count perguntas/semana';
  }

  @override
  String questionsPerMonth(int count) {
    return '$count perguntas/mês';
  }

  @override
  String get reactivateSubscription => 'Reativar Assinatura';

  @override
  String get currentPlanButton => 'Plano Atual';

  @override
  String selectPlanButton(String planName) {
    return 'Selecionar $planName';
  }

  @override
  String get endOfPeriodFallback => 'o final do período';

  @override
  String get endOfPaidPeriodFallback => 'o final do período pago';

  @override
  String get subscriptionCanceledTitle => 'Assinatura Cancelada';

  @override
  String subscriptionExpiresOn(String date) {
    return 'Expira em $date';
  }

  @override
  String subscriptionCanceledBannerBody(String planName) {
    return 'Seu acesso ao $planName continua 100% ativo. Você pode reativar a renovação automática a qualquer momento.';
  }

  @override
  String get cancelSubscriptionDialogTitle => 'Cancelar Assinatura?';

  @override
  String get cancelSubscriptionKeepAccessPrefix => 'Você continuará com ';

  @override
  String cancelSubscriptionFullAccessTo(String planName) {
    return 'acesso total ao $planName';
  }

  @override
  String get cancelSubscriptionUntil => ' até:';

  @override
  String get cancelSubscriptionAfterDate =>
      'Após esta data, sua conta retornará automaticamente ao plano Gratuito.';

  @override
  String get keepPlanButton => 'Manter Plano';

  @override
  String get upgradeToPremiumTitle => 'Fazer Upgrade para Premium?';

  @override
  String get switchToBasicTitle => 'Alterar para Plano Básico?';

  @override
  String get upgradeSubtitle => 'EXPANSÃO DE ACESSO';

  @override
  String get downgradeSubtitle => 'AJUSTE DE PLANO';

  @override
  String get upgradeExplanation =>
      'Sua assinatura será atualizada para o Plano Premium. O novo valor será cobrado proporcionalmente e seu limite aumentará imediatamente.';

  @override
  String get downgradeExplanation =>
      'Você está mudando do plano Premium para o Plano Básico. Seu novo valor será de R\$ 9,90/mês e o limite de perguntas será ajustado para 100 perguntas/mês.';

  @override
  String get confirmUpgradeButton => 'Confirmar Upgrade';

  @override
  String get confirmChangeButton => 'Confirmar Alteração';

  @override
  String get newPriceLabel => 'Novo Valor:';

  @override
  String get questionLimitLabel => 'Limite de Perguntas:';

  @override
  String get welcomeToPremiumTitle => 'Bem-vindo ao Premium';

  @override
  String get premiumSuccessSubtitle => 'O CAMINHO DO MESTRE';

  @override
  String get premiumSuccessDesc =>
      'Agora você tem acesso a até 1.000 perguntas/mês e prioridade no modelo avançado.';

  @override
  String get basicActivatedTitle => 'Plano Básico Ativado';

  @override
  String get basicSuccessSubtitle => 'ACESSO EXPANDIDO';

  @override
  String get basicSuccessDesc =>
      'Você acaba de liberar até 100 perguntas/mês para acelerar seus estudos e pesquisas.';

  @override
  String get enjoyPlanButton => 'Aproveitar Plano';

  @override
  String get checkoutEmptyUrlError =>
      'Checkout URL vazia retornada pelo servidor.';

  @override
  String get checkoutLaunchError =>
      'Não foi possível abrir o link de pagamento.';

  @override
  String get portalEmptyUrlError => 'Portal URL vazia retornada pelo servidor.';

  @override
  String get portalLaunchError =>
      'Não foi possível abrir o portal de gerenciamento.';

  @override
  String get termsBadge => 'TERMOS E CONDIÇÕES';

  @override
  String get termsLastUpdated => 'Última atualização: 15 de Agosto de 2026';

  @override
  String get termsSec1Title => 'Aceitação dos Termos';

  @override
  String get termsSec1Content =>
      'Ao acessar, cadastrar-se ou utilizar o Gnosis Chat (\"aplicativo\" ou \"serviço\"), você declara que leu, compreendeu e concorda expressamente com estes Termos de Uso e com nossa Política de Privacidade. Caso não concorde com qualquer disposição, solicitamos que interrompa o uso do serviço imediatamente.';

  @override
  String get termsSec2Title => 'Descrição dos Serviços e Natureza da IA';

  @override
  String get termsSec2Content =>
      'O Gnosis Chat é uma plataforma digital projetada para pesquisa teológica, estudo filosófico e recuperação de conhecimento com auxílio de Inteligência Artificial generativa e busca semântica em acervos literários gnósticos.\n\n• Natureza Educacional: As respostas fornecidas destinam-se exclusivamente a fins de estudo, reflexão e pesquisa cultural/filosófica.\n• Limitações da Tecnologia: Embora nosso motor utilize sistemas rigorosos de fundamentação em citações de livros, modelos de IA podem ocasionalmente gerar interpretações imprecisas. As respostas não constituem orientação médica, psicológica, jurídica ou financeira.';

  @override
  String get termsSec3Title => 'Planos, Pagamentos e Renovação Automática';

  @override
  String get termsSec3Content =>
      'O Gnosis Chat oferece planos de acesso:\n\n• Plano Gratuito: Cota de cortesia de 3 perguntas mensais.\n• Plano Básico (R\$ 9,90/mês): Cota mensal de 100 perguntas com citações de páginas exatas.\n• Plano Premium (R\$ 29,90/mês): Cota mensal de 1.000 perguntas e recursos avançados.\n\nRenovação Recorrente: As assinaturas pagas renovam-se automaticamente ao término de cada ciclo mensal, a menos que sejam canceladas pelo usuário antes da data de renovação.\n\nCancelamento Sem Burocracia: O usuário pode cancelar a renovação automática a qualquer momento no aplicativo. Ao cancelar, o plano e os benefícios contratados permanecem 100% ativos e disponíveis até a data final do ciclo vigente já pago.\n\nReativação Fácil: O usuário pode reativar a renovação de sua assinatura com 1 clique antes do término do período contratado.';

  @override
  String get termsSec4Title => 'Conduta Adequada do Usuário';

  @override
  String get termsSec4Content =>
      'Ao utilizar o Gnosis Chat, você concorda em:\n\n• Não utilizar o serviço para finalidades ilícitas, abusivas, difamatórias ou que violem direitos de terceiros.\n• Não tentar burlar os limites de cota, injetar códigos maliciosos, sobrecarregar a infraestrutura com ataques de negação de serviço (DDoS) ou realizar engenharia reversa do aplicativo.\n• Manter a segurança e confidencialidade de suas credenciais de acesso.';

  @override
  String get termsSec5Title => 'Propriedade Intelectual';

  @override
  String get termsSec5Content =>
      'Todos os direitos sobre a marca Gnosis Chat, interfaces visuais, logotipos, códigos-fonte, algoritmos de orquestração e arquitetura de software são de propriedade exclusiva de seus desenvolvedores e protegidos pelas leis de propriedade intelectual e direitos autorais.';

  @override
  String get termsSec6Title => 'Encerramento e Exclusão de Conta';

  @override
  String get termsSec6Content =>
      '• Exclusão Voluntária: Você pode excluir permanentemente sua conta a qualquer momento diretamente no aplicativo, através do menu de Perfil (\"Excluir conta\"). Ao confirmar a exclusão, todo o seu histórico de conversas criptografadas e dados cadastrais serão apagados de forma irreversível de nossos servidores.\n\n• Assinaturas e Cobranças: Ao excluir a conta, qualquer assinatura ativa gerenciada via Web (Stripe) será cancelada automaticamente. Para assinaturas realizadas via lojas de aplicativos (Apple App Store / Google Play Store), o usuário deve cancelar a renovação nos Ajustes do respectivo dispositivo, em conformidade com as diretrizes das plataformas.\n\n• Suspensão por Violação: Reservamo-nos o direito de suspender ou encerrar o acesso de usuários que violem estes Termos ou que tentem fraudar os sistemas de pagamento, cota e segurança do serviço.';

  @override
  String get termsSec7Title => 'Legislação Aplicável e Contato';

  @override
  String get termsSec7Content =>
      'Estes Termos são regidos pelas leis da República Federativa do Brasil. Para dúvidas, notificações ou suporte relacionado a estes Termos, entre em contato:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com';

  @override
  String get termsFooter => 'Gnosis Chat — Conhecimento Sagrado Revelado.';

  @override
  String get privacyBadge => 'DOCUMENTO LEGAL';

  @override
  String get privacyLastUpdated => 'Última atualização: 15 de Agosto de 2026';

  @override
  String get privacySec1Title => 'Compromisso com a Privacidade';

  @override
  String get privacySec1Content =>
      'O Gnosis Chat (\"nós\", \"nosso\" ou \"aplicativo\") respeita a privacidade de seus usuários e tem o compromisso inegociável de proteger os dados pessoais coletados. Esta Política de Privacidade descreve como coletamos, usamos, armazenamos e protegemos suas informações em conformidade com a Lei Geral de Proteção de Dados (LGPD - Lei nº 13.709/2018), o Regulamento Geral sobre a Proteção de Dados (GDPR) e as diretrizes de privacidade da Apple e Google.';

  @override
  String get privacySec2Title => 'Informações que Coletamos';

  @override
  String get privacySec2Content =>
      'Para proporcionar a experiência de estudo teológico e orquestração de IA, coletamos as seguintes categorias de dados:\n\n• Dados de Cadastro e Autenticação: Endereço de e-mail, nome de exibição e foto de perfil fornecidos via login social (Google, Apple ou Facebook).\n• Mensagens e Consultas: As perguntas enviadas ao chat e as respostas geradas pelo assistente.\n• Dados de Faturamento: Status de assinatura, identificador de cliente no processador de pagamento (Stripe ou Apple/Google In-App Purchase). Nota: Nós NÃO armazenamos dados de cartão de crédito em nossos servidores.\n• Dados Técnicos Básicos: Registros de acesso (IP, tipo de dispositivo e versão do aplicativo) estritamente para segurança, diagnóstico de falhas e prevenção de fraudes.';

  @override
  String get privacySec3Title => 'Criptografia e Proteção de Dados';

  @override
  String get privacySec3Content =>
      'Adotamos práticas avançadas de segurança para assegurar que suas conversas permaneçam confidenciais:\n\n• Criptografia no Repouso: Todas as mensagens salvas no banco de dados passam por criptografia AES-256 derivada da identidade única do usuário.\n• Criptografia em Trânsito: Todas as comunicações entre o aplicativo e os servidores utilizam protocolo HTTPS com TLS 1.3 obrigatório.\n• Isolamento de Acesso (RLS): Políticas de segurança a nível de linha (Row Level Security) garantem que nenhum usuário tenha acesso ao histórico de outro.';

  @override
  String get privacySec4Title => 'Finalidade do Uso dos Dados';

  @override
  String get privacySec4Content =>
      'Seus dados são utilizados exclusivamente para:\n\n1. Autenticar sua conta e permitir o acesso multi-dispositivo.\n2. Processar suas consultas com inteligência artificial sobre o acervo bibliográfico gnóstico.\n3. Gerenciar sua assinatura, cotas mensais de perguntas e renovações.\n4. Prestar suporte técnico e responder a solicitações legítimas do titular.';

  @override
  String get privacySec5Title => 'Não Comercialização de Dados';

  @override
  String get privacySec5Content =>
      'Nós NUNCA vendemos, alugamos ou comercializamos seus dados pessoais com terceiros para fins publicitários ou de marketing. As mensagens de chat não são utilizadas para treinamento de modelos públicos de terceiros.';

  @override
  String get privacySec6Title => 'Exclusão de Dados e Direito do Titular';

  @override
  String get privacySec6Content =>
      'Em conformidade com a LGPD (Lei nº 13.709/2018), o GDPR e as Diretrizes da Apple (Guideline 5.1.1(v)), você pode excluir sua conta e todos os dados vinculados diretamente no aplicativo:\n\n• Exclusão Direta in-App: Disponível no menu de Perfil (\"Excluir conta\") com efeito imediato e confirmação segura.\n• Eliminação Irreversível em Cascata: Ao confirmar, todas as suas mensagens criptografadas, conversas, registros de perfil e credenciais de acesso no Supabase Auth são definitivamente expurgados de nossos bancos de dados.\n• Cancelamento Financeiro: Assinaturas Web ativas (Stripe) são canceladas automaticamente no ato da exclusão. Assinaturas realizadas via App Store ou Google Play devem ser gerenciadas nos Ajustes do dispositivo conforme exigência das plataformas.';

  @override
  String get privacySec7Title => 'Canal de Contato e Encarregado (DPO)';

  @override
  String get privacySec7Content =>
      'Caso tenha dúvidas sobre esta política, deseje exercer seus direitos de titular ou precise de suporte sobre a privacidade de seus dados, entre em contato com nosso Encarregado de Proteção de Dados pelo e-mail:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com';

  @override
  String get privacyFooter =>
      'Gnosis Chat — Conhecimento Sagrado com Privacidade e Respeito.';
}
