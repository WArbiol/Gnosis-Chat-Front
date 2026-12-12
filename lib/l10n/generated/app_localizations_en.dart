// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Ask Gnosis';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageAuto => 'Automatic';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get gotIt => 'Got it';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get go => 'Go';

  @override
  String get options => 'Options';

  @override
  String get clear => 'Clear';

  @override
  String get enterAction => 'Enter';

  @override
  String get userDefaultName => 'User';

  @override
  String get profileTooltip => 'Profile';

  @override
  String get firstChamber => '1st Chamber';

  @override
  String get secondChamber => '2nd Chamber';

  @override
  String get firstChamberBadge => '⚜️ 1st Chamber';

  @override
  String get secondChamberBadge => '⚜️ 2nd Chamber';

  @override
  String get loginSubtitle => 'Sacred knowledge revealed.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithFacebook => 'Continue with Facebook';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get legalAgreementPrefix => 'By continuing, you agree to the ';

  @override
  String get termsOfUseTitle => 'Terms of Use';

  @override
  String get legalAgreementAnd => ' and the ';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String authLoginFailed(String provider) {
    return 'Failed to start login with $provider';
  }

  @override
  String get authNotAuthenticated => 'User not authenticated.';

  @override
  String get authConnectionError => 'Connection error. Please try again later.';

  @override
  String get askGnosisPlaceholder => 'Ask Gnosis...';

  @override
  String get emptyStateSubtitle => 'Sacred knowledge at your fingertips';

  @override
  String get questionLimitTitle => 'Question Limit';

  @override
  String get limitReachedTitle => 'Limit reached';

  @override
  String get freeLimitMessage =>
      'You have reached the 3-question limit on the Free plan. Upgrade to keep exploring gnostic wisdom freely.';

  @override
  String get viewPlans => 'View Plans';

  @override
  String get upgradeCta => '✨ Upgrade';

  @override
  String get serverConnectionFailed =>
      'Failed to connect to the server. Please check if the API is online.';

  @override
  String get serverTimeoutError =>
      'The server took too long to respond. Please try again.';

  @override
  String serverConnectStatusError(int statusCode) {
    return 'Failed to connect to the server (Status: $statusCode).';
  }

  @override
  String get agentProcessingError =>
      'An error occurred while processing your question.';

  @override
  String get agentStreamIncompleteError =>
      'Final response was not received from the stream. Please try again.';

  @override
  String get aiOverloadedError =>
      'Our AI servers are experiencing temporary high demand. Please try sending your question again in a few moments.';

  @override
  String get suggestionsLabel => 'Suggestions:';

  @override
  String get agentStatusOrchestrator => 'Understanding purpose and scope...';

  @override
  String get agentStatusResearcher =>
      'Searching the teachings in the Gnosis library...';

  @override
  String get agentStatusCritique =>
      'Evaluating the relevance of found passages...';

  @override
  String get agentStatusWriter => 'Writing a clear and grounded answer...';

  @override
  String get agentStatusWriterSlow =>
      'Consulting the works and writing with rigor...';

  @override
  String get agentStatusJudge => 'Verifying citation accuracy and fidelity...';

  @override
  String get agentStatusRecap => 'Synthesizing the learning journey...';

  @override
  String get agentStatusDirectResponse => 'Preparing a direct answer...';

  @override
  String get agentStatusAskUser => 'Waiting for your clarification...';

  @override
  String get agentStatusProcessing => 'Processing...';

  @override
  String get conversationsTitle => 'Conversations';

  @override
  String get searchConversationsHint => 'Search conversations...';

  @override
  String get newConversation => 'New conversation';

  @override
  String get conversationDefault => 'Conversation';

  @override
  String get deleteConversationTitle => 'Delete conversation?';

  @override
  String deleteConversationBody(String title) {
    return 'Are you sure you want to delete \"$title\"? This action cannot be undone.';
  }

  @override
  String get renameConversationTitle => 'Rename conversation';

  @override
  String get renameAction => 'Rename';

  @override
  String get newTitleHint => 'New title';

  @override
  String get pinToTop => 'Pin to top';

  @override
  String get unpinFromTop => 'Unpin from top';

  @override
  String get unpinAction => 'Unpin';

  @override
  String get deleteConversationAction => 'Delete conversation';

  @override
  String get pinnedPrefix => 'Pinned • ';

  @override
  String get timeJustNow => 'Just now';

  @override
  String timeMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String timeHoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String timeDaysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get loadingConversations => 'Loading conversations...';

  @override
  String get noSearchResults => 'No results';

  @override
  String get noConversationsYet => 'No conversations yet';

  @override
  String get planBadgeFree => 'Free Plan';

  @override
  String get planBadgeBasic => '✨ Basic Plan';

  @override
  String get planBadgePremium => '👑 Premium Plan';

  @override
  String get manageSubscription => 'Manage Subscription';

  @override
  String get managePlan => 'Manage Plan';

  @override
  String get accessSecondChamber => 'Access 2nd Chamber content';

  @override
  String get restrictToFirstChamber => 'Restrict access to 1st Chamber';

  @override
  String get signOut => 'Sign Out';

  @override
  String get deleteAccountLink => 'Delete account';

  @override
  String get logoutHeader => 'END SESSION';

  @override
  String get logoutTitle => 'Sign out of your account?';

  @override
  String get logoutDescription =>
      'You can sign back in at any time to access your history and saved conversations.';

  @override
  String get secondChamberHeader => '2ND CHAMBER ACCESS';

  @override
  String get restrictAccessTitle => 'Restrict access?';

  @override
  String get restrictAccessDescription =>
      'You will no longer see exclusive 2nd Chamber content. You can request access again at any time.';

  @override
  String get restrictAction => 'Restrict';

  @override
  String get restrictedToFirstChamberNotice =>
      'Access restricted to 1st Chamber.';

  @override
  String get secondChamberGatesTitle => 'Gates of the 2nd Chamber';

  @override
  String get secondChamberPrompt => 'What is the entrance passcode?';

  @override
  String get secondChamberHint => 'Entrance passcode...';

  @override
  String get secondChamberEmptyError => 'Please enter the entrance passcode';

  @override
  String get secondChamberInvalidError =>
      'Incorrect passcode. Please try again.';

  @override
  String get secondChamberWelcomeTitle => 'Welcome to the 2nd Chamber';

  @override
  String get accessGrantedSubtitle => 'ACCESS GRANTED';

  @override
  String get startStudying => 'Start Studying';

  @override
  String get deleteAccountTitle => 'Permanently delete account?';

  @override
  String get deleteAccountDescription =>
      'This action is irreversible. All your encrypted conversations and question history will be permanently deleted from our servers.';

  @override
  String get deleteAccountStripeWarning =>
      'Your active paid subscription will be canceled automatically.';

  @override
  String get deleteAccountStoreWarning =>
      'You have an app store subscription. Remember to cancel it in your device Settings to avoid future charges.';

  @override
  String get manageInAppStore => 'Manage in App Store';

  @override
  String get manageInPlayStore => 'Manage in Play Store';

  @override
  String get cancelAndKeepAccount => 'Cancel and Keep My Account';

  @override
  String get deleteAccountPermanentlyAction => 'Delete account permanently';

  @override
  String get deleteAccountSuccess =>
      'Your account has been successfully deleted.';

  @override
  String deleteAccountError(String error) {
    return 'Error deleting account: $error';
  }

  @override
  String get searchFiltersTitle => 'Search Filters';

  @override
  String get filterSearchHint => 'Filter by book or author...';

  @override
  String get filterTabBooks => 'Books';

  @override
  String get filterTabAuthors => 'Authors';

  @override
  String get noBooksFound => 'No books found.';

  @override
  String get noAuthorsFound => 'No authors found.';

  @override
  String catalogLoadError(String error) {
    return 'Error loading catalog: $error';
  }

  @override
  String get chamberFilterLabel => 'Chamber';

  @override
  String get applyFilters => 'Apply Filters';

  @override
  String citationPageLabel(int page) {
    return 'Page $page';
  }

  @override
  String get snippetUnavailable => 'Excerpt unavailable.';

  @override
  String get openAtPage => 'Open at Page';

  @override
  String get copyExcerpt => 'Copy Excerpt';

  @override
  String get excerptCopied => 'Excerpt copied!';

  @override
  String get answerCopied => 'Answer copied!';

  @override
  String get pdfLoadError => 'Error loading PDF. Please try again.';

  @override
  String get pdfNotAvailable => 'PDF not yet available for this book.';

  @override
  String unexpectedError(String error) {
    return 'Unexpected error: $error';
  }

  @override
  String get ttsListenTooltip => 'Listen to response';

  @override
  String get ttsPauseTooltip => 'Pause reading';

  @override
  String get ttsResumeTooltip => 'Resume reading';

  @override
  String get ttsSummaryPrefix => 'Summary';

  @override
  String pdfGenerateError(String error) {
    return 'Error generating PDF: $error';
  }

  @override
  String get pdfExportSubtitle => 'Citation & Answer';

  @override
  String get pdfExportQuestionHeader => 'QUESTION:';

  @override
  String get pdfExportSourcesHeader => 'CITED SOURCES:';

  @override
  String pdfExportPageAbbr(int page) {
    return 'p. $page';
  }

  @override
  String get pdfExportFileName => 'gnosis_answer.pdf';

  @override
  String get pdfLinkOpenError => 'Could not open the PDF link.';

  @override
  String pdfDownloadError(String error) {
    return 'Error downloading file: $error';
  }

  @override
  String pdfOpenFailed(String description) {
    return 'Failed to open PDF: $description';
  }

  @override
  String get pdfLoadingPages => 'Loading pages...';

  @override
  String get pdfDownloadingFull => 'Downloading full PDF...';

  @override
  String pdfPageIndicator(int current, int total) {
    return 'P. $current / $total';
  }

  @override
  String get pdfGoToPageTitle => 'Go to Page';

  @override
  String pdfGoToPageHint(int total) {
    return 'Enter page number (1 to $total)';
  }

  @override
  String get linkOpenError => 'Could not open the link.';

  @override
  String linkOpenException(String error) {
    return 'Error opening link: $error';
  }

  @override
  String storeComingSoon(String storeName) {
    return 'The $storeName app will be available soon on official stores!';
  }

  @override
  String get aboutMapTitle => 'A Map to the Invisible';

  @override
  String get aboutMapBody =>
      'Gnosis is neither blind belief nor abstract theory: it is the living key to self-knowledge. Guarded by the great civilizations — from Egypt and Greece to the East and the Mayans — it reveals the mysteries of the cosmos and answers the most fascinating question of all: who you truly are.';

  @override
  String get aboutFourKeysTitle => 'The Four Keys of Wisdom';

  @override
  String get aboutPillarScienceTitle => 'Science';

  @override
  String get aboutPillarScienceDesc =>
      'The laboratory of the mind and the hidden laws of nature.';

  @override
  String get aboutPillarArtTitle => 'Art';

  @override
  String get aboutPillarArtDesc =>
      'The sacred beauty of ancient mysteries and the soul.';

  @override
  String get aboutPillarPhilosophyTitle => 'Philosophy';

  @override
  String get aboutPillarPhilosophyDesc =>
      'Real answers to: \"Who am I?\" and \"Where am I going?\".';

  @override
  String get aboutPillarReligionTitle => 'Religion';

  @override
  String get aboutPillarReligionDesc =>
      'The Religare of the heart with the Divine Spark.';

  @override
  String get aboutActionHook =>
      'Ask a question about dreams, symbols, or spirituality and discover what Gnosis has to reveal.';

  @override
  String get aboutPortalTitle => 'Explore the Gnosis Brasil Portal';

  @override
  String get aboutPortalSubtitle =>
      'Courses, library, and free practices • gnosisbrasil.com';

  @override
  String get planNameFree => 'Free';

  @override
  String get planNameBasic => 'Basic';

  @override
  String get planNamePremium => 'Premium';

  @override
  String get planFullBasic => 'Basic Plan';

  @override
  String get planFullPremium => 'Premium Plan';

  @override
  String get chooseYourPlan => 'Choose Your Plan';

  @override
  String get subscriptionReactivated =>
      'Subscription reactivated successfully! 🚀';

  @override
  String subscriptionReactivateError(String error) {
    return 'Error reactivating: $error';
  }

  @override
  String genericError(String error) {
    return 'Error: $error';
  }

  @override
  String portalOpenError(String error) {
    return 'Error opening portal: $error';
  }

  @override
  String get manageBillingLink => 'Manage cards, billing, or cancel';

  @override
  String get subscriptionAppleMismatch =>
      'Your subscription is managed by Apple. Go to your iPhone Settings to modify it.';

  @override
  String get subscriptionGoogleMismatch =>
      'Your subscription is managed by Google. Go to the Play Store to modify it.';

  @override
  String get subscriptionStripeMismatch =>
      'Your subscription is managed on the Web. Visit gnosischat.com in your browser to modify it.';

  @override
  String get subscriptionManagementTitle => 'Subscription Management';

  @override
  String get statusCanceled => 'Canceled';

  @override
  String get statusCurrent => 'Current';

  @override
  String get priceFree => 'Free';

  @override
  String pricePerMonth(String price) {
    return 'R\$ $price/mo';
  }

  @override
  String questionsPerWeek(int count) {
    return '$count questions/week';
  }

  @override
  String questionsPerMonth(int count) {
    return '$count questions/month';
  }

  @override
  String get reactivateSubscription => 'Reactivate Subscription';

  @override
  String get currentPlanButton => 'Current Plan';

  @override
  String selectPlanButton(String planName) {
    return 'Select $planName';
  }

  @override
  String get endOfPeriodFallback => 'the end of the period';

  @override
  String get endOfPaidPeriodFallback => 'the end of the paid period';

  @override
  String get subscriptionCanceledTitle => 'Subscription Canceled';

  @override
  String subscriptionExpiresOn(String date) {
    return 'Expires on $date';
  }

  @override
  String subscriptionCanceledBannerBody(String planName) {
    return 'Your access to the $planName remains 100% active. You can reactivate automatic renewal at any time.';
  }

  @override
  String get cancelSubscriptionDialogTitle => 'Cancel Subscription?';

  @override
  String get cancelSubscriptionKeepAccessPrefix => 'You will keep ';

  @override
  String cancelSubscriptionFullAccessTo(String planName) {
    return 'full access to the $planName';
  }

  @override
  String get cancelSubscriptionUntil => ' until:';

  @override
  String get cancelSubscriptionAfterDate =>
      'After this date, your account will automatically return to the Free plan.';

  @override
  String get keepPlanButton => 'Keep Plan';

  @override
  String get upgradeToPremiumTitle => 'Upgrade to Premium?';

  @override
  String get switchToBasicTitle => 'Switch to Basic Plan?';

  @override
  String get upgradeSubtitle => 'ACCESS EXPANSION';

  @override
  String get downgradeSubtitle => 'PLAN ADJUSTMENT';

  @override
  String get upgradeExplanation =>
      'Your subscription will be updated to the Premium Plan. The new amount will be billed proportionally and your limit will increase immediately.';

  @override
  String get downgradeExplanation =>
      'You are switching from Premium to the Basic Plan. Your new price will be R\$ 9.90/mo and your question limit will be adjusted to 100 questions/month.';

  @override
  String get confirmUpgradeButton => 'Confirm Upgrade';

  @override
  String get confirmChangeButton => 'Confirm Change';

  @override
  String get newPriceLabel => 'New Price:';

  @override
  String get questionLimitLabel => 'Question Limit:';

  @override
  String get welcomeToPremiumTitle => 'Welcome to Premium';

  @override
  String get premiumSuccessSubtitle => 'THE MASTER\'S PATH';

  @override
  String get premiumSuccessDesc =>
      'You now have access to up to 1,000 questions/month and priority on the advanced model.';

  @override
  String get basicActivatedTitle => 'Basic Plan Activated';

  @override
  String get basicSuccessSubtitle => 'EXPANDED ACCESS';

  @override
  String get basicSuccessDesc =>
      'You have just unlocked up to 100 questions/month to accelerate your studies and research.';

  @override
  String get enjoyPlanButton => 'Enjoy Plan';

  @override
  String get checkoutEmptyUrlError =>
      'Empty checkout URL returned by the server.';

  @override
  String get checkoutLaunchError => 'Could not open the payment link.';

  @override
  String get portalEmptyUrlError => 'Empty portal URL returned by the server.';

  @override
  String get portalLaunchError => 'Could not open the management portal.';

  @override
  String get termsBadge => 'TERMS & CONDITIONS';

  @override
  String get termsLastUpdated => 'Last updated: August 15, 2026';

  @override
  String get termsSec1Title => 'Acceptance of Terms';

  @override
  String get termsSec1Content =>
      'By accessing, registering, or using Gnosis Chat (\"app\" or \"service\"), you declare that you have read, understood, and expressly agree to these Terms of Use and our Privacy Policy. If you do not agree with any provision, please discontinue use of the service immediately.';

  @override
  String get termsSec2Title => 'Description of Services and Nature of AI';

  @override
  String get termsSec2Content =>
      'Gnosis Chat is a digital platform designed for theological research, philosophical study, and knowledge retrieval assisted by generative Artificial Intelligence and semantic search across gnostic literary collections.\n\n• Educational Nature: The answers provided are intended exclusively for study, reflection, and cultural/philosophical research.\n• Technology Limitations: Although our engine relies on rigorous grounding in book citations, AI models may occasionally produce imprecise interpretations. Answers do not constitute medical, psychological, legal, or financial advice.';

  @override
  String get termsSec3Title => 'Plans, Payments, and Automatic Renewal';

  @override
  String get termsSec3Content =>
      'Gnosis Chat offers the following access plans:\n\n• Free Plan: Complimentary quota of 3 questions.\n• Basic Plan (R\$ 9.90/month): Monthly quota of 100 questions with exact page citations.\n• Premium Plan (R\$ 29.90/month): Monthly quota of 1,000 questions and advanced features.\n\nRecurring Renewal: Paid subscriptions renew automatically at the end of each monthly cycle unless canceled by the user before the renewal date.\n\nHassle-Free Cancellation: You can cancel automatic renewal at any time inside the app. Upon cancellation, your plan and contracted benefits remain 100% active and available until the end of the current paid cycle.\n\nEasy Reactivation: You can reactivate subscription renewal in one click before the end of the contracted period.';

  @override
  String get termsSec4Title => 'Acceptable User Conduct';

  @override
  String get termsSec4Content =>
      'When using Gnosis Chat, you agree to:\n\n• Not use the service for unlawful, abusive, or defamatory purposes, or in ways that infringe third-party rights.\n• Not attempt to bypass quota limits, inject malicious code, overload infrastructure with denial-of-service (DDoS) attacks, or reverse-engineer the application.\n• Maintain the security and confidentiality of your access credentials.';

  @override
  String get termsSec5Title => 'Intellectual Property';

  @override
  String get termsSec5Content =>
      'All rights over the Gnosis Chat brand, visual interfaces, logos, source code, orchestration algorithms, and software architecture are the exclusive property of its developers and are protected by intellectual property and copyright laws.';

  @override
  String get termsSec6Title => 'Termination and Account Deletion';

  @override
  String get termsSec6Content =>
      '• Voluntary Deletion: You may permanently delete your account at any time directly inside the app via the Profile menu (\"Delete account\"). Upon confirmation, your entire encrypted conversation history and account data will be irreversibly erased from our servers.\n\n• Subscriptions and Billing: When deleting your account, any active Web subscription (Stripe) is canceled automatically. For subscriptions made through app stores (Apple App Store / Google Play Store), you must cancel renewal in your device Settings in accordance with platform guidelines.\n\n• Suspension for Violation: We reserve the right to suspend or terminate access for users who violate these Terms or attempt to defraud payment, quota, or security systems.';

  @override
  String get termsSec7Title => 'Governing Law and Contact';

  @override
  String get termsSec7Content =>
      'These Terms are governed by the laws of the Federative Republic of Brazil. For questions, notices, or support regarding these Terms, please contact:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com';

  @override
  String get termsFooter => 'Gnosis Chat — Sacred Knowledge Revealed.';

  @override
  String get privacyBadge => 'LEGAL DOCUMENT';

  @override
  String get privacyLastUpdated => 'Last updated: August 15, 2026';

  @override
  String get privacySec1Title => 'Commitment to Privacy';

  @override
  String get privacySec1Content =>
      'Gnosis Chat (\"we\", \"our\", or \"app\") respects user privacy and is firmly committed to protecting collected personal data. This Privacy Policy describes how we collect, use, store, and safeguard your information in compliance with Brazil\'s General Data Protection Law (LGPD - Law No. 13.709/2018), the General Data Protection Regulation (GDPR), and Apple and Google privacy guidelines.';

  @override
  String get privacySec2Title => 'Information We Collect';

  @override
  String get privacySec2Content =>
      'To deliver our theological study experience and AI orchestration, we collect the following categories of data:\n\n• Registration and Authentication Data: Email address, display name, and profile photo provided via social login (Google, Apple, or Facebook).\n• Messages and Queries: Questions submitted to the chat and answers generated by the assistant.\n• Billing Data: Subscription status and customer identifier at the payment processor (Stripe or Apple/Google In-App Purchase). Note: We DO NOT store credit card details on our servers.\n• Basic Technical Data: Access logs (IP, device type, and app version) strictly for security, troubleshooting, and fraud prevention.';

  @override
  String get privacySec3Title => 'Encryption and Data Protection';

  @override
  String get privacySec3Content =>
      'We adopt advanced security practices to keep your conversations confidential:\n\n• Encryption at Rest: All messages stored in the database are encrypted with AES-256 derived from the user\'s unique identity.\n• Encryption in Transit: All communications between the app and our servers use HTTPS with mandatory TLS 1.3.\n• Access Isolation (RLS): Row Level Security policies ensure no user can access another user\'s history.';

  @override
  String get privacySec4Title => 'Purpose of Data Processing';

  @override
  String get privacySec4Content =>
      'Your data is used exclusively to:\n\n1. Authenticate your account and enable cross-device access.\n2. Process your AI queries across the gnostic bibliographic library.\n3. Manage your subscription, question quotas, and renewals.\n4. Provide technical support and respond to legitimate data-subject requests.';

  @override
  String get privacySec5Title => 'No Sale of Personal Data';

  @override
  String get privacySec5Content =>
      'We NEVER sell, rent, or trade your personal data to third parties for advertising or marketing purposes. Chat messages are not used to train public third-party AI models.';

  @override
  String get privacySec6Title => 'Data Deletion and User Rights';

  @override
  String get privacySec6Content =>
      'In compliance with LGPD (Law No. 13.709/2018), GDPR, and Apple Guidelines (Guideline 5.1.1(v)), you may delete your account and all associated data directly inside the app:\n\n• Direct In-App Deletion: Available in the Profile menu (\"Delete account\") with immediate effect and secure confirmation.\n• Irreversible Cascade Erasure: Upon confirmation, all your encrypted messages, conversations, profile records, and Supabase Auth credentials are permanently purged from our databases.\n• Financial Cancellation: Active Web subscriptions (Stripe) are automatically canceled upon deletion. Subscriptions made via the App Store or Google Play must be managed in device Settings as required by those platforms.';

  @override
  String get privacySec7Title =>
      'Contact Channel and Data Protection Officer (DPO)';

  @override
  String get privacySec7Content =>
      'If you have questions about this policy, wish to exercise your data-subject rights, or need support regarding your privacy, contact our Data Protection Officer by email:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com';

  @override
  String get privacyFooter =>
      'Gnosis Chat — Sacred Knowledge with Privacy and Respect.';
}
