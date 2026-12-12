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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask Gnosis'**
  String get appTitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @languageAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get languageAuto;

  /// No description provided for @languagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @go.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get go;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @enterAction.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get enterAction;

  /// No description provided for @userDefaultName.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userDefaultName;

  /// No description provided for @profileTooltip.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTooltip;

  /// No description provided for @firstChamber.
  ///
  /// In en, this message translates to:
  /// **'1st Chamber'**
  String get firstChamber;

  /// No description provided for @secondChamber.
  ///
  /// In en, this message translates to:
  /// **'2nd Chamber'**
  String get secondChamber;

  /// No description provided for @firstChamberBadge.
  ///
  /// In en, this message translates to:
  /// **'⚜️ 1st Chamber'**
  String get firstChamberBadge;

  /// No description provided for @secondChamberBadge.
  ///
  /// In en, this message translates to:
  /// **'⚜️ 2nd Chamber'**
  String get secondChamberBadge;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sacred knowledge revealed.'**
  String get loginSubtitle;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithFacebook.
  ///
  /// In en, this message translates to:
  /// **'Continue with Facebook'**
  String get continueWithFacebook;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @legalAgreementPrefix.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to the '**
  String get legalAgreementPrefix;

  /// No description provided for @termsOfUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUseTitle;

  /// No description provided for @legalAgreementAnd.
  ///
  /// In en, this message translates to:
  /// **' and the '**
  String get legalAgreementAnd;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @authLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start login with {provider}'**
  String authLoginFailed(String provider);

  /// No description provided for @authNotAuthenticated.
  ///
  /// In en, this message translates to:
  /// **'User not authenticated.'**
  String get authNotAuthenticated;

  /// No description provided for @authConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please try again later.'**
  String get authConnectionError;

  /// No description provided for @askGnosisPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Ask Gnosis...'**
  String get askGnosisPlaceholder;

  /// No description provided for @emptyStateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sacred knowledge at your fingertips'**
  String get emptyStateSubtitle;

  /// No description provided for @questionLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'Question Limit'**
  String get questionLimitTitle;

  /// No description provided for @limitReachedTitle.
  ///
  /// In en, this message translates to:
  /// **'Limit reached'**
  String get limitReachedTitle;

  /// No description provided for @freeLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'You have reached the 3-question limit on the Free plan. Upgrade to keep exploring gnostic wisdom freely.'**
  String get freeLimitMessage;

  /// No description provided for @viewPlans.
  ///
  /// In en, this message translates to:
  /// **'View Plans'**
  String get viewPlans;

  /// No description provided for @upgradeCta.
  ///
  /// In en, this message translates to:
  /// **'✨ Upgrade'**
  String get upgradeCta;

  /// No description provided for @serverConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect to the server. Please check if the API is online.'**
  String get serverConnectionFailed;

  /// No description provided for @serverTimeoutError.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond. Please try again.'**
  String get serverTimeoutError;

  /// No description provided for @serverConnectStatusError.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect to the server (Status: {statusCode}).'**
  String serverConnectStatusError(int statusCode);

  /// No description provided for @agentProcessingError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while processing your question.'**
  String get agentProcessingError;

  /// No description provided for @agentStreamIncompleteError.
  ///
  /// In en, this message translates to:
  /// **'Final response was not received from the stream. Please try again.'**
  String get agentStreamIncompleteError;

  /// No description provided for @aiOverloadedError.
  ///
  /// In en, this message translates to:
  /// **'Our AI servers are experiencing temporary high demand. Please try sending your question again in a few moments.'**
  String get aiOverloadedError;

  /// No description provided for @suggestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggestions:'**
  String get suggestionsLabel;

  /// No description provided for @agentStatusOrchestrator.
  ///
  /// In en, this message translates to:
  /// **'Understanding purpose and scope...'**
  String get agentStatusOrchestrator;

  /// No description provided for @agentStatusResearcher.
  ///
  /// In en, this message translates to:
  /// **'Searching the teachings in the Gnosis library...'**
  String get agentStatusResearcher;

  /// No description provided for @agentStatusCritique.
  ///
  /// In en, this message translates to:
  /// **'Evaluating the relevance of found passages...'**
  String get agentStatusCritique;

  /// No description provided for @agentStatusWriter.
  ///
  /// In en, this message translates to:
  /// **'Writing a clear and grounded answer...'**
  String get agentStatusWriter;

  /// No description provided for @agentStatusWriterSlow.
  ///
  /// In en, this message translates to:
  /// **'Consulting the works and writing with rigor...'**
  String get agentStatusWriterSlow;

  /// No description provided for @agentStatusJudge.
  ///
  /// In en, this message translates to:
  /// **'Verifying citation accuracy and fidelity...'**
  String get agentStatusJudge;

  /// No description provided for @agentStatusRecap.
  ///
  /// In en, this message translates to:
  /// **'Synthesizing the learning journey...'**
  String get agentStatusRecap;

  /// No description provided for @agentStatusDirectResponse.
  ///
  /// In en, this message translates to:
  /// **'Preparing a direct answer...'**
  String get agentStatusDirectResponse;

  /// No description provided for @agentStatusAskUser.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your clarification...'**
  String get agentStatusAskUser;

  /// No description provided for @agentStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get agentStatusProcessing;

  /// No description provided for @conversationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get conversationsTitle;

  /// No description provided for @searchConversationsHint.
  ///
  /// In en, this message translates to:
  /// **'Search conversations...'**
  String get searchConversationsHint;

  /// No description provided for @newConversation.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get newConversation;

  /// No description provided for @conversationDefault.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get conversationDefault;

  /// No description provided for @deleteConversationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation?'**
  String get deleteConversationTitle;

  /// No description provided for @deleteConversationBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"? This action cannot be undone.'**
  String deleteConversationBody(String title);

  /// No description provided for @renameConversationTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename conversation'**
  String get renameConversationTitle;

  /// No description provided for @renameAction.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameAction;

  /// No description provided for @newTitleHint.
  ///
  /// In en, this message translates to:
  /// **'New title'**
  String get newTitleHint;

  /// No description provided for @pinToTop.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get pinToTop;

  /// No description provided for @unpinFromTop.
  ///
  /// In en, this message translates to:
  /// **'Unpin from top'**
  String get unpinFromTop;

  /// No description provided for @unpinAction.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpinAction;

  /// No description provided for @deleteConversationAction.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get deleteConversationAction;

  /// No description provided for @pinnedPrefix.
  ///
  /// In en, this message translates to:
  /// **'Pinned • '**
  String get pinnedPrefix;

  /// No description provided for @timeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get timeJustNow;

  /// No description provided for @timeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String timeMinutesAgo(int count);

  /// No description provided for @timeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String timeHoursAgo(int count);

  /// No description provided for @timeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String timeDaysAgo(int count);

  /// No description provided for @loadingConversations.
  ///
  /// In en, this message translates to:
  /// **'Loading conversations...'**
  String get loadingConversations;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noSearchResults;

  /// No description provided for @noConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get noConversationsYet;

  /// No description provided for @planBadgeFree.
  ///
  /// In en, this message translates to:
  /// **'Free Plan'**
  String get planBadgeFree;

  /// No description provided for @planBadgeBasic.
  ///
  /// In en, this message translates to:
  /// **'✨ Basic Plan'**
  String get planBadgeBasic;

  /// No description provided for @planBadgePremium.
  ///
  /// In en, this message translates to:
  /// **'👑 Premium Plan'**
  String get planBadgePremium;

  /// No description provided for @manageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription'**
  String get manageSubscription;

  /// No description provided for @managePlan.
  ///
  /// In en, this message translates to:
  /// **'Manage Plan'**
  String get managePlan;

  /// No description provided for @accessSecondChamber.
  ///
  /// In en, this message translates to:
  /// **'Access 2nd Chamber content'**
  String get accessSecondChamber;

  /// No description provided for @restrictToFirstChamber.
  ///
  /// In en, this message translates to:
  /// **'Restrict access to 1st Chamber'**
  String get restrictToFirstChamber;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @deleteAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountLink;

  /// No description provided for @logoutHeader.
  ///
  /// In en, this message translates to:
  /// **'END SESSION'**
  String get logoutHeader;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of your account?'**
  String get logoutTitle;

  /// No description provided for @logoutDescription.
  ///
  /// In en, this message translates to:
  /// **'You can sign back in at any time to access your history and saved conversations.'**
  String get logoutDescription;

  /// No description provided for @secondChamberHeader.
  ///
  /// In en, this message translates to:
  /// **'2ND CHAMBER ACCESS'**
  String get secondChamberHeader;

  /// No description provided for @restrictAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Restrict access?'**
  String get restrictAccessTitle;

  /// No description provided for @restrictAccessDescription.
  ///
  /// In en, this message translates to:
  /// **'You will no longer see exclusive 2nd Chamber content. You can request access again at any time.'**
  String get restrictAccessDescription;

  /// No description provided for @restrictAction.
  ///
  /// In en, this message translates to:
  /// **'Restrict'**
  String get restrictAction;

  /// No description provided for @restrictedToFirstChamberNotice.
  ///
  /// In en, this message translates to:
  /// **'Access restricted to 1st Chamber.'**
  String get restrictedToFirstChamberNotice;

  /// No description provided for @secondChamberGatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Gates of the 2nd Chamber'**
  String get secondChamberGatesTitle;

  /// No description provided for @secondChamberPrompt.
  ///
  /// In en, this message translates to:
  /// **'What is the entrance passcode?'**
  String get secondChamberPrompt;

  /// No description provided for @secondChamberHint.
  ///
  /// In en, this message translates to:
  /// **'Entrance passcode...'**
  String get secondChamberHint;

  /// No description provided for @secondChamberEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Please enter the entrance passcode'**
  String get secondChamberEmptyError;

  /// No description provided for @secondChamberInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Incorrect passcode. Please try again.'**
  String get secondChamberInvalidError;

  /// No description provided for @secondChamberWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the 2nd Chamber'**
  String get secondChamberWelcomeTitle;

  /// No description provided for @accessGrantedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'ACCESS GRANTED'**
  String get accessGrantedSubtitle;

  /// No description provided for @startStudying.
  ///
  /// In en, this message translates to:
  /// **'Start Studying'**
  String get startStudying;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'This action is irreversible. All your encrypted conversations and question history will be permanently deleted from our servers.'**
  String get deleteAccountDescription;

  /// No description provided for @deleteAccountStripeWarning.
  ///
  /// In en, this message translates to:
  /// **'Your active paid subscription will be canceled automatically.'**
  String get deleteAccountStripeWarning;

  /// No description provided for @deleteAccountStoreWarning.
  ///
  /// In en, this message translates to:
  /// **'You have an app store subscription. Remember to cancel it in your device Settings to avoid future charges.'**
  String get deleteAccountStoreWarning;

  /// No description provided for @manageInAppStore.
  ///
  /// In en, this message translates to:
  /// **'Manage in App Store'**
  String get manageInAppStore;

  /// No description provided for @manageInPlayStore.
  ///
  /// In en, this message translates to:
  /// **'Manage in Play Store'**
  String get manageInPlayStore;

  /// No description provided for @cancelAndKeepAccount.
  ///
  /// In en, this message translates to:
  /// **'Cancel and Keep My Account'**
  String get cancelAndKeepAccount;

  /// No description provided for @deleteAccountPermanentlyAction.
  ///
  /// In en, this message translates to:
  /// **'Delete account permanently'**
  String get deleteAccountPermanentlyAction;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been successfully deleted.'**
  String get deleteAccountSuccess;

  /// No description provided for @deleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'Error deleting account: {error}'**
  String deleteAccountError(String error);

  /// No description provided for @searchFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Filters'**
  String get searchFiltersTitle;

  /// No description provided for @filterSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Filter by book or author...'**
  String get filterSearchHint;

  /// No description provided for @filterTabBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get filterTabBooks;

  /// No description provided for @filterTabAuthors.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get filterTabAuthors;

  /// No description provided for @noBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No books found.'**
  String get noBooksFound;

  /// No description provided for @noAuthorsFound.
  ///
  /// In en, this message translates to:
  /// **'No authors found.'**
  String get noAuthorsFound;

  /// No description provided for @catalogLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading catalog: {error}'**
  String catalogLoadError(String error);

  /// No description provided for @chamberFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Chamber'**
  String get chamberFilterLabel;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @citationPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String citationPageLabel(int page);

  /// No description provided for @snippetUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Excerpt unavailable.'**
  String get snippetUnavailable;

  /// No description provided for @openAtPage.
  ///
  /// In en, this message translates to:
  /// **'Open at Page'**
  String get openAtPage;

  /// No description provided for @copyExcerpt.
  ///
  /// In en, this message translates to:
  /// **'Copy Excerpt'**
  String get copyExcerpt;

  /// No description provided for @excerptCopied.
  ///
  /// In en, this message translates to:
  /// **'Excerpt copied!'**
  String get excerptCopied;

  /// No description provided for @answerCopied.
  ///
  /// In en, this message translates to:
  /// **'Answer copied!'**
  String get answerCopied;

  /// No description provided for @pdfLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading PDF. Please try again.'**
  String get pdfLoadError;

  /// No description provided for @pdfNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'PDF not yet available for this book.'**
  String get pdfNotAvailable;

  /// No description provided for @unexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error: {error}'**
  String unexpectedError(String error);

  /// No description provided for @ttsListenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Listen to response'**
  String get ttsListenTooltip;

  /// No description provided for @ttsPauseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pause reading'**
  String get ttsPauseTooltip;

  /// No description provided for @ttsResumeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Resume reading'**
  String get ttsResumeTooltip;

  /// No description provided for @ttsSummaryPrefix.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get ttsSummaryPrefix;

  /// No description provided for @pdfGenerateError.
  ///
  /// In en, this message translates to:
  /// **'Error generating PDF: {error}'**
  String pdfGenerateError(String error);

  /// No description provided for @pdfExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Citation & Answer'**
  String get pdfExportSubtitle;

  /// No description provided for @pdfExportQuestionHeader.
  ///
  /// In en, this message translates to:
  /// **'QUESTION:'**
  String get pdfExportQuestionHeader;

  /// No description provided for @pdfExportSourcesHeader.
  ///
  /// In en, this message translates to:
  /// **'CITED SOURCES:'**
  String get pdfExportSourcesHeader;

  /// No description provided for @pdfExportPageAbbr.
  ///
  /// In en, this message translates to:
  /// **'p. {page}'**
  String pdfExportPageAbbr(int page);

  /// No description provided for @pdfExportFileName.
  ///
  /// In en, this message translates to:
  /// **'gnosis_answer.pdf'**
  String get pdfExportFileName;

  /// No description provided for @pdfLinkOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the PDF link.'**
  String get pdfLinkOpenError;

  /// No description provided for @pdfDownloadError.
  ///
  /// In en, this message translates to:
  /// **'Error downloading file: {error}'**
  String pdfDownloadError(String error);

  /// No description provided for @pdfOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to open PDF: {description}'**
  String pdfOpenFailed(String description);

  /// No description provided for @pdfLoadingPages.
  ///
  /// In en, this message translates to:
  /// **'Loading pages...'**
  String get pdfLoadingPages;

  /// No description provided for @pdfDownloadingFull.
  ///
  /// In en, this message translates to:
  /// **'Downloading full PDF...'**
  String get pdfDownloadingFull;

  /// No description provided for @pdfPageIndicator.
  ///
  /// In en, this message translates to:
  /// **'P. {current} / {total}'**
  String pdfPageIndicator(int current, int total);

  /// No description provided for @pdfGoToPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Go to Page'**
  String get pdfGoToPageTitle;

  /// No description provided for @pdfGoToPageHint.
  ///
  /// In en, this message translates to:
  /// **'Enter page number (1 to {total})'**
  String pdfGoToPageHint(int total);

  /// No description provided for @linkOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link.'**
  String get linkOpenError;

  /// No description provided for @linkOpenException.
  ///
  /// In en, this message translates to:
  /// **'Error opening link: {error}'**
  String linkOpenException(String error);

  /// No description provided for @storeComingSoon.
  ///
  /// In en, this message translates to:
  /// **'The {storeName} app will be available soon on official stores!'**
  String storeComingSoon(String storeName);

  /// No description provided for @aboutMapTitle.
  ///
  /// In en, this message translates to:
  /// **'A Map to the Invisible'**
  String get aboutMapTitle;

  /// No description provided for @aboutMapBody.
  ///
  /// In en, this message translates to:
  /// **'Gnosis is neither blind belief nor abstract theory: it is the living key to self-knowledge. Guarded by the great civilizations — from Egypt and Greece to the East and the Mayans — it reveals the mysteries of the cosmos and answers the most fascinating question of all: who you truly are.'**
  String get aboutMapBody;

  /// No description provided for @aboutFourKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'The Four Keys of Wisdom'**
  String get aboutFourKeysTitle;

  /// No description provided for @aboutPillarScienceTitle.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get aboutPillarScienceTitle;

  /// No description provided for @aboutPillarScienceDesc.
  ///
  /// In en, this message translates to:
  /// **'The laboratory of the mind and the hidden laws of nature.'**
  String get aboutPillarScienceDesc;

  /// No description provided for @aboutPillarArtTitle.
  ///
  /// In en, this message translates to:
  /// **'Art'**
  String get aboutPillarArtTitle;

  /// No description provided for @aboutPillarArtDesc.
  ///
  /// In en, this message translates to:
  /// **'The sacred beauty of ancient mysteries and the soul.'**
  String get aboutPillarArtDesc;

  /// No description provided for @aboutPillarPhilosophyTitle.
  ///
  /// In en, this message translates to:
  /// **'Philosophy'**
  String get aboutPillarPhilosophyTitle;

  /// No description provided for @aboutPillarPhilosophyDesc.
  ///
  /// In en, this message translates to:
  /// **'Real answers to: \"Who am I?\" and \"Where am I going?\".'**
  String get aboutPillarPhilosophyDesc;

  /// No description provided for @aboutPillarReligionTitle.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get aboutPillarReligionTitle;

  /// No description provided for @aboutPillarReligionDesc.
  ///
  /// In en, this message translates to:
  /// **'The Religare of the heart with the Divine Spark.'**
  String get aboutPillarReligionDesc;

  /// No description provided for @aboutActionHook.
  ///
  /// In en, this message translates to:
  /// **'Ask a question about dreams, symbols, or spirituality and discover what Gnosis has to reveal.'**
  String get aboutActionHook;

  /// No description provided for @aboutPortalTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore the Gnosis Brasil Portal'**
  String get aboutPortalTitle;

  /// No description provided for @aboutPortalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Courses, library, and free practices • gnosisbrasil.com'**
  String get aboutPortalSubtitle;

  /// No description provided for @planNameFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get planNameFree;

  /// No description provided for @planNameBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get planNameBasic;

  /// No description provided for @planNamePremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get planNamePremium;

  /// No description provided for @planFullBasic.
  ///
  /// In en, this message translates to:
  /// **'Basic Plan'**
  String get planFullBasic;

  /// No description provided for @planFullPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium Plan'**
  String get planFullPremium;

  /// No description provided for @chooseYourPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Plan'**
  String get chooseYourPlan;

  /// No description provided for @subscriptionReactivated.
  ///
  /// In en, this message translates to:
  /// **'Subscription reactivated successfully! 🚀'**
  String get subscriptionReactivated;

  /// No description provided for @subscriptionReactivateError.
  ///
  /// In en, this message translates to:
  /// **'Error reactivating: {error}'**
  String subscriptionReactivateError(String error);

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String genericError(String error);

  /// No description provided for @portalOpenError.
  ///
  /// In en, this message translates to:
  /// **'Error opening portal: {error}'**
  String portalOpenError(String error);

  /// No description provided for @manageBillingLink.
  ///
  /// In en, this message translates to:
  /// **'Manage cards, billing, or cancel'**
  String get manageBillingLink;

  /// No description provided for @subscriptionAppleMismatch.
  ///
  /// In en, this message translates to:
  /// **'Your subscription is managed by Apple. Go to your iPhone Settings to modify it.'**
  String get subscriptionAppleMismatch;

  /// No description provided for @subscriptionGoogleMismatch.
  ///
  /// In en, this message translates to:
  /// **'Your subscription is managed by Google. Go to the Play Store to modify it.'**
  String get subscriptionGoogleMismatch;

  /// No description provided for @subscriptionStripeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Your subscription is managed on the Web. Visit gnosischat.com in your browser to modify it.'**
  String get subscriptionStripeMismatch;

  /// No description provided for @subscriptionManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription Management'**
  String get subscriptionManagementTitle;

  /// No description provided for @statusCanceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get statusCanceled;

  /// No description provided for @statusCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get statusCurrent;

  /// No description provided for @priceFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get priceFree;

  /// No description provided for @pricePerMonth.
  ///
  /// In en, this message translates to:
  /// **'R\$ {price}/mo'**
  String pricePerMonth(String price);

  /// No description provided for @questionsPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{count} questions/week'**
  String questionsPerWeek(int count);

  /// No description provided for @questionsPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{count} questions/month'**
  String questionsPerMonth(int count);

  /// No description provided for @reactivateSubscription.
  ///
  /// In en, this message translates to:
  /// **'Reactivate Subscription'**
  String get reactivateSubscription;

  /// No description provided for @currentPlanButton.
  ///
  /// In en, this message translates to:
  /// **'Current Plan'**
  String get currentPlanButton;

  /// No description provided for @selectPlanButton.
  ///
  /// In en, this message translates to:
  /// **'Select {planName}'**
  String selectPlanButton(String planName);

  /// No description provided for @endOfPeriodFallback.
  ///
  /// In en, this message translates to:
  /// **'the end of the period'**
  String get endOfPeriodFallback;

  /// No description provided for @endOfPaidPeriodFallback.
  ///
  /// In en, this message translates to:
  /// **'the end of the paid period'**
  String get endOfPaidPeriodFallback;

  /// No description provided for @subscriptionCanceledTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription Canceled'**
  String get subscriptionCanceledTitle;

  /// No description provided for @subscriptionExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires on {date}'**
  String subscriptionExpiresOn(String date);

  /// No description provided for @subscriptionCanceledBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Your access to the {planName} remains 100% active. You can reactivate automatic renewal at any time.'**
  String subscriptionCanceledBannerBody(String planName);

  /// No description provided for @cancelSubscriptionDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription?'**
  String get cancelSubscriptionDialogTitle;

  /// No description provided for @cancelSubscriptionKeepAccessPrefix.
  ///
  /// In en, this message translates to:
  /// **'You will keep '**
  String get cancelSubscriptionKeepAccessPrefix;

  /// No description provided for @cancelSubscriptionFullAccessTo.
  ///
  /// In en, this message translates to:
  /// **'full access to the {planName}'**
  String cancelSubscriptionFullAccessTo(String planName);

  /// No description provided for @cancelSubscriptionUntil.
  ///
  /// In en, this message translates to:
  /// **' until:'**
  String get cancelSubscriptionUntil;

  /// No description provided for @cancelSubscriptionAfterDate.
  ///
  /// In en, this message translates to:
  /// **'After this date, your account will automatically return to the Free plan.'**
  String get cancelSubscriptionAfterDate;

  /// No description provided for @keepPlanButton.
  ///
  /// In en, this message translates to:
  /// **'Keep Plan'**
  String get keepPlanButton;

  /// No description provided for @upgradeToPremiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium?'**
  String get upgradeToPremiumTitle;

  /// No description provided for @switchToBasicTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to Basic Plan?'**
  String get switchToBasicTitle;

  /// No description provided for @upgradeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'ACCESS EXPANSION'**
  String get upgradeSubtitle;

  /// No description provided for @downgradeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PLAN ADJUSTMENT'**
  String get downgradeSubtitle;

  /// No description provided for @upgradeExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your subscription will be updated to the Premium Plan. The new amount will be billed proportionally and your limit will increase immediately.'**
  String get upgradeExplanation;

  /// No description provided for @downgradeExplanation.
  ///
  /// In en, this message translates to:
  /// **'You are switching from Premium to the Basic Plan. Your new price will be R\$ 9.90/mo and your question limit will be adjusted to 100 questions/month.'**
  String get downgradeExplanation;

  /// No description provided for @confirmUpgradeButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Upgrade'**
  String get confirmUpgradeButton;

  /// No description provided for @confirmChangeButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Change'**
  String get confirmChangeButton;

  /// No description provided for @newPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'New Price:'**
  String get newPriceLabel;

  /// No description provided for @questionLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Question Limit:'**
  String get questionLimitLabel;

  /// No description provided for @welcomeToPremiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Premium'**
  String get welcomeToPremiumTitle;

  /// No description provided for @premiumSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'THE MASTER\'S PATH'**
  String get premiumSuccessSubtitle;

  /// No description provided for @premiumSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'You now have access to up to 1,000 questions/month and priority on the advanced model.'**
  String get premiumSuccessDesc;

  /// No description provided for @basicActivatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Basic Plan Activated'**
  String get basicActivatedTitle;

  /// No description provided for @basicSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'EXPANDED ACCESS'**
  String get basicSuccessSubtitle;

  /// No description provided for @basicSuccessDesc.
  ///
  /// In en, this message translates to:
  /// **'You have just unlocked up to 100 questions/month to accelerate your studies and research.'**
  String get basicSuccessDesc;

  /// No description provided for @enjoyPlanButton.
  ///
  /// In en, this message translates to:
  /// **'Enjoy Plan'**
  String get enjoyPlanButton;

  /// No description provided for @checkoutEmptyUrlError.
  ///
  /// In en, this message translates to:
  /// **'Empty checkout URL returned by the server.'**
  String get checkoutEmptyUrlError;

  /// No description provided for @checkoutLaunchError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the payment link.'**
  String get checkoutLaunchError;

  /// No description provided for @portalEmptyUrlError.
  ///
  /// In en, this message translates to:
  /// **'Empty portal URL returned by the server.'**
  String get portalEmptyUrlError;

  /// No description provided for @portalLaunchError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the management portal.'**
  String get portalLaunchError;

  /// No description provided for @termsBadge.
  ///
  /// In en, this message translates to:
  /// **'TERMS & CONDITIONS'**
  String get termsBadge;

  /// No description provided for @termsLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: August 15, 2026'**
  String get termsLastUpdated;

  /// No description provided for @termsSec1Title.
  ///
  /// In en, this message translates to:
  /// **'Acceptance of Terms'**
  String get termsSec1Title;

  /// No description provided for @termsSec1Content.
  ///
  /// In en, this message translates to:
  /// **'By accessing, registering, or using Gnosis Chat (\"app\" or \"service\"), you declare that you have read, understood, and expressly agree to these Terms of Use and our Privacy Policy. If you do not agree with any provision, please discontinue use of the service immediately.'**
  String get termsSec1Content;

  /// No description provided for @termsSec2Title.
  ///
  /// In en, this message translates to:
  /// **'Description of Services and Nature of AI'**
  String get termsSec2Title;

  /// No description provided for @termsSec2Content.
  ///
  /// In en, this message translates to:
  /// **'Gnosis Chat is a digital platform designed for theological research, philosophical study, and knowledge retrieval assisted by generative Artificial Intelligence and semantic search across gnostic literary collections.\n\n• Educational Nature: The answers provided are intended exclusively for study, reflection, and cultural/philosophical research.\n• Technology Limitations: Although our engine relies on rigorous grounding in book citations, AI models may occasionally produce imprecise interpretations. Answers do not constitute medical, psychological, legal, or financial advice.'**
  String get termsSec2Content;

  /// No description provided for @termsSec3Title.
  ///
  /// In en, this message translates to:
  /// **'Plans, Payments, and Automatic Renewal'**
  String get termsSec3Title;

  /// No description provided for @termsSec3Content.
  ///
  /// In en, this message translates to:
  /// **'Gnosis Chat offers the following access plans:\n\n• Free Plan: Complimentary quota of 3 questions.\n• Basic Plan (R\$ 9.90/month): Monthly quota of 100 questions with exact page citations.\n• Premium Plan (R\$ 29.90/month): Monthly quota of 1,000 questions and advanced features.\n\nRecurring Renewal: Paid subscriptions renew automatically at the end of each monthly cycle unless canceled by the user before the renewal date.\n\nHassle-Free Cancellation: You can cancel automatic renewal at any time inside the app. Upon cancellation, your plan and contracted benefits remain 100% active and available until the end of the current paid cycle.\n\nEasy Reactivation: You can reactivate subscription renewal in one click before the end of the contracted period.'**
  String get termsSec3Content;

  /// No description provided for @termsSec4Title.
  ///
  /// In en, this message translates to:
  /// **'Acceptable User Conduct'**
  String get termsSec4Title;

  /// No description provided for @termsSec4Content.
  ///
  /// In en, this message translates to:
  /// **'When using Gnosis Chat, you agree to:\n\n• Not use the service for unlawful, abusive, or defamatory purposes, or in ways that infringe third-party rights.\n• Not attempt to bypass quota limits, inject malicious code, overload infrastructure with denial-of-service (DDoS) attacks, or reverse-engineer the application.\n• Maintain the security and confidentiality of your access credentials.'**
  String get termsSec4Content;

  /// No description provided for @termsSec5Title.
  ///
  /// In en, this message translates to:
  /// **'Intellectual Property'**
  String get termsSec5Title;

  /// No description provided for @termsSec5Content.
  ///
  /// In en, this message translates to:
  /// **'All rights over the Gnosis Chat brand, visual interfaces, logos, source code, orchestration algorithms, and software architecture are the exclusive property of its developers and are protected by intellectual property and copyright laws.'**
  String get termsSec5Content;

  /// No description provided for @termsSec6Title.
  ///
  /// In en, this message translates to:
  /// **'Termination and Account Deletion'**
  String get termsSec6Title;

  /// No description provided for @termsSec6Content.
  ///
  /// In en, this message translates to:
  /// **'• Voluntary Deletion: You may permanently delete your account at any time directly inside the app via the Profile menu (\"Delete account\"). Upon confirmation, your entire encrypted conversation history and account data will be irreversibly erased from our servers.\n\n• Subscriptions and Billing: When deleting your account, any active Web subscription (Stripe) is canceled automatically. For subscriptions made through app stores (Apple App Store / Google Play Store), you must cancel renewal in your device Settings in accordance with platform guidelines.\n\n• Suspension for Violation: We reserve the right to suspend or terminate access for users who violate these Terms or attempt to defraud payment, quota, or security systems.'**
  String get termsSec6Content;

  /// No description provided for @termsSec7Title.
  ///
  /// In en, this message translates to:
  /// **'Governing Law and Contact'**
  String get termsSec7Title;

  /// No description provided for @termsSec7Content.
  ///
  /// In en, this message translates to:
  /// **'These Terms are governed by the laws of the Federative Republic of Brazil. For questions, notices, or support regarding these Terms, please contact:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com'**
  String get termsSec7Content;

  /// No description provided for @termsFooter.
  ///
  /// In en, this message translates to:
  /// **'Gnosis Chat — Sacred Knowledge Revealed.'**
  String get termsFooter;

  /// No description provided for @privacyBadge.
  ///
  /// In en, this message translates to:
  /// **'LEGAL DOCUMENT'**
  String get privacyBadge;

  /// No description provided for @privacyLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: August 15, 2026'**
  String get privacyLastUpdated;

  /// No description provided for @privacySec1Title.
  ///
  /// In en, this message translates to:
  /// **'Commitment to Privacy'**
  String get privacySec1Title;

  /// No description provided for @privacySec1Content.
  ///
  /// In en, this message translates to:
  /// **'Gnosis Chat (\"we\", \"our\", or \"app\") respects user privacy and is firmly committed to protecting collected personal data. This Privacy Policy describes how we collect, use, store, and safeguard your information in compliance with Brazil\'s General Data Protection Law (LGPD - Law No. 13.709/2018), the General Data Protection Regulation (GDPR), and Apple and Google privacy guidelines.'**
  String get privacySec1Content;

  /// No description provided for @privacySec2Title.
  ///
  /// In en, this message translates to:
  /// **'Information We Collect'**
  String get privacySec2Title;

  /// No description provided for @privacySec2Content.
  ///
  /// In en, this message translates to:
  /// **'To deliver our theological study experience and AI orchestration, we collect the following categories of data:\n\n• Registration and Authentication Data: Email address, display name, and profile photo provided via social login (Google, Apple, or Facebook).\n• Messages and Queries: Questions submitted to the chat and answers generated by the assistant.\n• Billing Data: Subscription status and customer identifier at the payment processor (Stripe or Apple/Google In-App Purchase). Note: We DO NOT store credit card details on our servers.\n• Basic Technical Data: Access logs (IP, device type, and app version) strictly for security, troubleshooting, and fraud prevention.'**
  String get privacySec2Content;

  /// No description provided for @privacySec3Title.
  ///
  /// In en, this message translates to:
  /// **'Encryption and Data Protection'**
  String get privacySec3Title;

  /// No description provided for @privacySec3Content.
  ///
  /// In en, this message translates to:
  /// **'We adopt advanced security practices to keep your conversations confidential:\n\n• Encryption at Rest: All messages stored in the database are encrypted with AES-256 derived from the user\'s unique identity.\n• Encryption in Transit: All communications between the app and our servers use HTTPS with mandatory TLS 1.3.\n• Access Isolation (RLS): Row Level Security policies ensure no user can access another user\'s history.'**
  String get privacySec3Content;

  /// No description provided for @privacySec4Title.
  ///
  /// In en, this message translates to:
  /// **'Purpose of Data Processing'**
  String get privacySec4Title;

  /// No description provided for @privacySec4Content.
  ///
  /// In en, this message translates to:
  /// **'Your data is used exclusively to:\n\n1. Authenticate your account and enable cross-device access.\n2. Process your AI queries across the gnostic bibliographic library.\n3. Manage your subscription, question quotas, and renewals.\n4. Provide technical support and respond to legitimate data-subject requests.'**
  String get privacySec4Content;

  /// No description provided for @privacySec5Title.
  ///
  /// In en, this message translates to:
  /// **'No Sale of Personal Data'**
  String get privacySec5Title;

  /// No description provided for @privacySec5Content.
  ///
  /// In en, this message translates to:
  /// **'We NEVER sell, rent, or trade your personal data to third parties for advertising or marketing purposes. Chat messages are not used to train public third-party AI models.'**
  String get privacySec5Content;

  /// No description provided for @privacySec6Title.
  ///
  /// In en, this message translates to:
  /// **'Data Deletion and User Rights'**
  String get privacySec6Title;

  /// No description provided for @privacySec6Content.
  ///
  /// In en, this message translates to:
  /// **'In compliance with LGPD (Law No. 13.709/2018), GDPR, and Apple Guidelines (Guideline 5.1.1(v)), you may delete your account and all associated data directly inside the app:\n\n• Direct In-App Deletion: Available in the Profile menu (\"Delete account\") with immediate effect and secure confirmation.\n• Irreversible Cascade Erasure: Upon confirmation, all your encrypted messages, conversations, profile records, and Supabase Auth credentials are permanently purged from our databases.\n• Financial Cancellation: Active Web subscriptions (Stripe) are automatically canceled upon deletion. Subscriptions made via the App Store or Google Play must be managed in device Settings as required by those platforms.'**
  String get privacySec6Content;

  /// No description provided for @privacySec7Title.
  ///
  /// In en, this message translates to:
  /// **'Contact Channel and Data Protection Officer (DPO)'**
  String get privacySec7Title;

  /// No description provided for @privacySec7Content.
  ///
  /// In en, this message translates to:
  /// **'If you have questions about this policy, wish to exercise your data-subject rights, or need support regarding your privacy, contact our Data Protection Officer by email:\n\n📧 suporte.gnosischat@gmail.com\n🌐 https://gnosischat.com'**
  String get privacySec7Content;

  /// No description provided for @privacyFooter.
  ///
  /// In en, this message translates to:
  /// **'Gnosis Chat — Sacred Knowledge with Privacy and Respect.'**
  String get privacyFooter;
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
