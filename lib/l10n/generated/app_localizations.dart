import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey'**
  String get appName;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @selectPreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language'**
  String get selectPreferredLanguage;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @allowAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow Access'**
  String get allowAccess;

  /// No description provided for @statuses.
  ///
  /// In en, this message translates to:
  /// **'Statuses'**
  String get statuses;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedStatusesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Statuses'**
  String get savedStatusesTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSettings;

  /// No description provided for @manageWhatsAppStatusSources.
  ///
  /// In en, this message translates to:
  /// **'Manage your app preferences and settings.'**
  String get manageWhatsAppStatusSources;

  /// No description provided for @openWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Open WhatsApp'**
  String get openWhatsApp;

  /// No description provided for @returnDirectlyToWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Return directly to WhatsApp'**
  String get returnDirectlyToWhatsApp;

  /// No description provided for @howToUseStatusly.
  ///
  /// In en, this message translates to:
  /// **'How to Use StatusMonkey'**
  String get howToUseStatusly;

  /// No description provided for @learnHowToViewAndSaveStatuses.
  ///
  /// In en, this message translates to:
  /// **'Learn how to view and save statuses'**
  String get learnHowToViewAndSaveStatuses;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @learnHowStatuslyHandlesInformation.
  ///
  /// In en, this message translates to:
  /// **'Learn how StatusMonkey handles your information'**
  String get learnHowStatuslyHandlesInformation;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @readTermsForUsingStatusly.
  ///
  /// In en, this message translates to:
  /// **'Read the terms for using StatusMonkey'**
  String get readTermsForUsingStatusly;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// No description provided for @getHelpWithStatusly.
  ///
  /// In en, this message translates to:
  /// **'Get help with StatusMonkey'**
  String get getHelpWithStatusly;

  /// No description provided for @statusAccessIsConfigured.
  ///
  /// In en, this message translates to:
  /// **'Status access is configured'**
  String get statusAccessIsConfigured;

  /// No description provided for @statusFolderNeedsConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Status folder needs to be configured'**
  String get statusFolderNeedsConfiguration;

  /// No description provided for @noEmailAppFound.
  ///
  /// In en, this message translates to:
  /// **'No email app was found on this device.'**
  String get noEmailAppFound;

  /// No description provided for @unableToOpenEmail.
  ///
  /// In en, this message translates to:
  /// **'Unable to open your email app.'**
  String get unableToOpenEmail;

  /// No description provided for @onboardingDescription.
  ///
  /// In en, this message translates to:
  /// **'Save photos and videos from WhatsApp statuses.'**
  String get onboardingDescription;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @byContinuingYouAcknowledgeOur.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you acknowledge our'**
  String get byContinuingYouAcknowledgeOur;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @saveStatus.
  ///
  /// In en, this message translates to:
  /// **'Save Status'**
  String get saveStatus;

  /// No description provided for @savePhotosAndVideosFromWhatsAppStatuses.
  ///
  /// In en, this message translates to:
  /// **'Save photos and videos from your WhatsApp statuses.'**
  String get savePhotosAndVideosFromWhatsAppStatuses;

  /// No description provided for @statusAccessIsReady.
  ///
  /// In en, this message translates to:
  /// **'Status access is ready'**
  String get statusAccessIsReady;

  /// No description provided for @setUpStatusAccess.
  ///
  /// In en, this message translates to:
  /// **'Set Up Status Access'**
  String get setUpStatusAccess;

  /// No description provided for @whatsappNotFound.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp not found'**
  String get whatsappNotFound;

  /// No description provided for @installWhatsAppOrBusinessToUseStatusly.
  ///
  /// In en, this message translates to:
  /// **'Install WhatsApp or WhatsApp Business to use StatusMonkey.'**
  String get installWhatsAppOrBusinessToUseStatusly;

  /// No description provided for @noVideosFound.
  ///
  /// In en, this message translates to:
  /// **'No videos found'**
  String get noVideosFound;

  /// No description provided for @noImagesFound.
  ///
  /// In en, this message translates to:
  /// **'No images found'**
  String get noImagesFound;

  /// No description provided for @videoStatusesWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Video statuses will appear here. If a video is missing, try watching it from start to finish in WhatsApp or WhatsApp Business. Then come back here and refresh.'**
  String get videoStatusesWillAppearHere;

  /// No description provided for @imageStatusesWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Image statuses will appear here.'**
  String get imageStatusesWillAppearHere;

  /// No description provided for @noSavedVideos.
  ///
  /// In en, this message translates to:
  /// **'No saved videos'**
  String get noSavedVideos;

  /// No description provided for @noSavedImages.
  ///
  /// In en, this message translates to:
  /// **'No saved images'**
  String get noSavedImages;

  /// No description provided for @videosYouSaveWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Videos you save will appear here.'**
  String get videosYouSaveWillAppearHere;

  /// No description provided for @imagesYouSaveWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Images you save will appear here.'**
  String get imagesYouSaveWillAppearHere;

  /// No description provided for @howToSaveAStatus.
  ///
  /// In en, this message translates to:
  /// **'How to save a status'**
  String get howToSaveAStatus;

  /// No description provided for @viewAStatusOn.
  ///
  /// In en, this message translates to:
  /// **'View a status on {sourceName}'**
  String viewAStatusOn(Object sourceName);

  /// No description provided for @openSaveStatusly.
  ///
  /// In en, this message translates to:
  /// **'Open StatusMonkey'**
  String get openSaveStatusly;

  /// No description provided for @returnToSaveStatuslyAfterViewing.
  ///
  /// In en, this message translates to:
  /// **'Return to this app StatusMonkey after viewing the status on your WhatsApp.'**
  String get returnToSaveStatuslyAfterViewing;

  /// No description provided for @saveOrDownloadTheStatus.
  ///
  /// In en, this message translates to:
  /// **'Save or download the status'**
  String get saveOrDownloadTheStatus;

  /// No description provided for @viewedStatusWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'The viewed status will appear here. Open it and tap the Save or Download button.'**
  String get viewedStatusWillAppearHere;

  /// No description provided for @openSource.
  ///
  /// In en, this message translates to:
  /// **'Open {sourceName}'**
  String openSource(Object sourceName);

  /// No description provided for @exitStatusly.
  ///
  /// In en, this message translates to:
  /// **'Exit StatusMonkey?'**
  String get exitStatusly;

  /// No description provided for @areYouSureYouWantToCloseTheApp.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to close the app?'**
  String get areYouSureYouWantToCloseTheApp;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @unableToOpenWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Unable to open WhatsApp.'**
  String get unableToOpenWhatsApp;

  /// No description provided for @sourceNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'{sourceName} is not installed.'**
  String sourceNotInstalled(Object sourceName);

  /// No description provided for @sourceStatusAccessReady.
  ///
  /// In en, this message translates to:
  /// **'{sourceName} status access is ready.'**
  String sourceStatusAccessReady(Object sourceName);

  /// No description provided for @pleaseSelectStatusesFolder.
  ///
  /// In en, this message translates to:
  /// **'Please select the .Statuses folder.'**
  String get pleaseSelectStatusesFolder;

  /// No description provided for @unableToSetUpStatusAccess.
  ///
  /// In en, this message translates to:
  /// **'Unable to set up status access: {error}'**
  String unableToSetUpStatusAccess(Object error);

  /// No description provided for @unableToOpenStatus.
  ///
  /// In en, this message translates to:
  /// **'Unable to open status: {error}'**
  String unableToOpenStatus(Object error);

  /// No description provided for @openWhatsAppTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open WhatsApp'**
  String get openWhatsAppTooltip;

  /// No description provided for @openSourceAndViewStatus.
  ///
  /// In en, this message translates to:
  /// **'Open {sourceName} and view the photo or video status you want to save.'**
  String openSourceAndViewStatus(Object sourceName);

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get images;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videos;

  /// No description provided for @statusPhotosAndVideoDownloader.
  ///
  /// In en, this message translates to:
  /// **'Status photos and video downloader'**
  String get statusPhotosAndVideoDownloader;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @howToUseDescription.
  ///
  /// In en, this message translates to:
  /// **'Save photos and videos from WhatsApp statuses directly to your device.'**
  String get howToUseDescription;

  /// No description provided for @howToUseStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Choose WhatsApp'**
  String get howToUseStep1Title;

  /// No description provided for @howToUseStep1Description.
  ///
  /// In en, this message translates to:
  /// **'Select WhatsApp or WhatsApp Business depending on the status source you want to use.'**
  String get howToUseStep1Description;

  /// No description provided for @howToUseStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Allow StatusMonkey to access statuses'**
  String get howToUseStep2Title;

  /// No description provided for @howToUseStep2Description.
  ///
  /// In en, this message translates to:
  /// **'Android will ask you to allow StatusMonkey to access the selected WhatsApp status folder. Follow the Android prompt and confirm the folder selection.'**
  String get howToUseStep2Description;

  /// No description provided for @howToUseStep3Title.
  ///
  /// In en, this message translates to:
  /// **'View available statuses'**
  String get howToUseStep3Title;

  /// No description provided for @howToUseStep3Description.
  ///
  /// In en, this message translates to:
  /// **'Once access is configured, StatusMonkey will display available status photos and videos in the Statuses tab.'**
  String get howToUseStep3Description;

  /// No description provided for @howToUseStep4Title.
  ///
  /// In en, this message translates to:
  /// **'Open a status'**
  String get howToUseStep4Title;

  /// No description provided for @howToUseStep4Description.
  ///
  /// In en, this message translates to:
  /// **'Tap a photo or video to view it. Videos can be played directly inside StatusMonkey.'**
  String get howToUseStep4Description;

  /// No description provided for @howToUseStep5Title.
  ///
  /// In en, this message translates to:
  /// **'Save a status'**
  String get howToUseStep5Title;

  /// No description provided for @howToUseStep5Description.
  ///
  /// In en, this message translates to:
  /// **'Use the save option when viewing a status to save the selected photo or video to your device.'**
  String get howToUseStep5Description;

  /// No description provided for @howToUseStep6Title.
  ///
  /// In en, this message translates to:
  /// **'Find your saved media'**
  String get howToUseStep6Title;

  /// No description provided for @howToUseStep6Description.
  ///
  /// In en, this message translates to:
  /// **'Saved photos and videos are available in the Saved tab inside StatusMonkey. They are also stored on your device.'**
  String get howToUseStep6Description;

  /// No description provided for @howToUseStep7Title.
  ///
  /// In en, this message translates to:
  /// **'Share a status'**
  String get howToUseStep7Title;

  /// No description provided for @howToUseStep7Description.
  ///
  /// In en, this message translates to:
  /// **'Use the share option to send supported media through other apps installed on your device.'**
  String get howToUseStep7Description;

  /// No description provided for @howToUseUsefulTips.
  ///
  /// In en, this message translates to:
  /// **'Useful Tips'**
  String get howToUseUsefulTips;

  /// No description provided for @howToUseTip1.
  ///
  /// In en, this message translates to:
  /// **'If you use both WhatsApp and WhatsApp Business, configure each source separately from Settings.'**
  String get howToUseTip1;

  /// No description provided for @howToUseTip2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not upload your status photos or videos to a StatusMonkey server. Supported status media is processed locally on your device.'**
  String get howToUseTip2;

  /// No description provided for @howToUseTip3.
  ///
  /// In en, this message translates to:
  /// **'If a new status does not appear immediately, return to the Statuses tab and refresh the list.'**
  String get howToUseTip3;

  /// No description provided for @howToUseTip4.
  ///
  /// In en, this message translates to:
  /// **'Only save or share status media that you have permission or authorization to use.'**
  String get howToUseTip4;

  /// No description provided for @howToUseNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Need Help?'**
  String get howToUseNeedHelp;

  /// No description provided for @howToUseHelpDescription.
  ///
  /// In en, this message translates to:
  /// **'If you experience a problem while using StatusMonkey, contact support from the Settings screen.'**
  String get howToUseHelpDescription;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @privacyPolicyHeading.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey Privacy Policy'**
  String get privacyPolicyHeading;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: November 17, 2026'**
  String get lastUpdated;

  /// No description provided for @privacyPolicyIntro.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey helps you view, save, organize and share WhatsApp and WhatsApp Business status photos and videos. Rewards are not available in every app version. The rewards sections below apply only when these features are enabled. Versions with rewards disabled do not perform rewards registration, eligibility checks or qualifying-activity reporting. When rewards are enabled, availability is limited to eligible users in Nigeria, and approximate country is checked using your IP address. Advertising is separate from rewards eligibility: advertising-enabled versions may display ads inside and outside Nigeria. Your selected language does not determine your country or reward eligibility. Features and data processing depend on the installed app version.'**
  String get privacyPolicyIntro;

  /// No description provided for @privacySection1.
  ///
  /// In en, this message translates to:
  /// **'1. Introduction'**
  String get privacySection1;

  /// No description provided for @privacySection1Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'This Privacy Policy explains how StatusMonkey handles information when you use the StatusMonkey mobile application (\"StatusMonkey\" or \"the App\").'**
  String get privacySection1Paragraph1;

  /// No description provided for @privacySection1Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey processes status photos and videos locally on your device and does not require a username or password for its core saving features. Its rewards features use a server-side device profile to record participation, referrals, qualifying activity and reward claims. Not requiring a conventional login does not mean that no information is collected.'**
  String get privacySection1Paragraph2;

  /// No description provided for @privacySection1Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'This policy explains local media processing and information processed by our rewards API, hosting providers and advertising services. Some rewards processing can begin automatically when the App starts in an eligible region, before joining an offer. Advertising-enabled versions use Google AdMob and Google\'s User Messaging Platform to support advertising and manage applicable privacy choices.'**
  String get privacySection1Paragraph3;

  /// No description provided for @privacySection2.
  ///
  /// In en, this message translates to:
  /// **'2. Information StatusMonkey Accesses'**
  String get privacySection2;

  /// No description provided for @privacySection2Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey may access photos and videos stored in supported WhatsApp status media locations on your Android device when you give the App the necessary access or select the relevant folder through Android\'s file or folder selection system.'**
  String get privacySection2Paragraph1;

  /// No description provided for @privacySection2Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'This access is necessary for StatusMonkey\'s main functionality: displaying available WhatsApp status media so that you can view and save content to your device.'**
  String get privacySection2Paragraph2;

  /// No description provided for @privacySection2Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Depending on your device, Android version, and installed WhatsApp applications, StatusMonkey may support WhatsApp and WhatsApp Business status folders.'**
  String get privacySection2Paragraph3;

  /// No description provided for @privacySection3.
  ///
  /// In en, this message translates to:
  /// **'3. How StatusMonkey Uses Accessed Media'**
  String get privacySection3;

  /// No description provided for @privacySection3Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey uses the status photos and videos it accesses to provide the App\'s features, including:'**
  String get privacySection3Paragraph1;

  /// No description provided for @privacyBulletDisplayStatuses.
  ///
  /// In en, this message translates to:
  /// **'Displaying available status photos and videos.'**
  String get privacyBulletDisplayStatuses;

  /// No description provided for @privacyBulletViewStatuses.
  ///
  /// In en, this message translates to:
  /// **'Allowing you to view status media.'**
  String get privacyBulletViewStatuses;

  /// No description provided for @privacyBulletSaveStatuses.
  ///
  /// In en, this message translates to:
  /// **'Allowing you to save selected status media.'**
  String get privacyBulletSaveStatuses;

  /// No description provided for @privacyBulletViewSaved.
  ///
  /// In en, this message translates to:
  /// **'Allowing you to view media saved through the App.'**
  String get privacyBulletViewSaved;

  /// No description provided for @privacyBulletShareMedia.
  ///
  /// In en, this message translates to:
  /// **'Allowing you to use supported sharing or opening functions on your device.'**
  String get privacyBulletShareMedia;

  /// No description provided for @privacySection3Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not upload your status photos or videos to its rewards server. For rewards qualification, the App may send a content hash and metadata about a successfully saved status. This metadata is separate from the photo or video itself.'**
  String get privacySection3Paragraph2;

  /// No description provided for @privacySection4.
  ///
  /// In en, this message translates to:
  /// **'4. Information Processed for Rewards and Support'**
  String get privacySection4;

  /// No description provided for @privacySection4Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Depending on the features you use and your eligibility, StatusMonkey processes the following rewards and support information. Advertising-related information is described separately in section 9:'**
  String get privacySection4Paragraph1;

  /// No description provided for @privacyBulletName.
  ///
  /// In en, this message translates to:
  /// **'Device information: the App sends your Android ID to our API, which derives a hashed device identifier for registration, authentication and fraud prevention. This identifier is pseudonymous, not anonymous.'**
  String get privacyBulletName;

  /// No description provided for @privacyBulletPhone.
  ///
  /// In en, this message translates to:
  /// **'Redemption information: the phone number and mobile network you select, the reward requested, transaction references, processing messages and delivery status. We also retain a phone-number hash, limited number details and its association with your rewards device to prevent the same number being reserved by different devices. Full destination numbers are also processed in redemption records.'**
  String get privacyBulletPhone;

  /// No description provided for @privacyBulletEmail.
  ///
  /// In en, this message translates to:
  /// **'Support information: if you contact us by email, we receive your email address and the information you include in your message.'**
  String get privacyBulletEmail;

  /// No description provided for @privacyBulletWhatsAppCredentials.
  ///
  /// In en, this message translates to:
  /// **'Referral information: your referral code, a referral code associated with your installation when available, the relationship between inviter and invitee, and referral qualification records.'**
  String get privacyBulletWhatsAppCredentials;

  /// No description provided for @privacyBulletWhatsAppMessages.
  ///
  /// In en, this message translates to:
  /// **'Qualifying-save information: a content hash, media type, source application category, file size and activity timestamps. We use these records to evaluate task progress and detect duplicate saves.'**
  String get privacyBulletWhatsAppMessages;

  /// No description provided for @privacyBulletWhatsAppContacts.
  ///
  /// In en, this message translates to:
  /// **'Campaign information: offers joined, task progress, earned rewards, recurring eligibility and claim history.'**
  String get privacyBulletWhatsAppContacts;

  /// No description provided for @privacyBulletPasswords.
  ///
  /// In en, this message translates to:
  /// **'Authentication information: rewards device tokens are stored using the App\'s secure-storage mechanism, while token hashes and expiry information are maintained by our API.'**
  String get privacyBulletPasswords;

  /// No description provided for @privacyBulletPayment.
  ///
  /// In en, this message translates to:
  /// **'Connection information: our servers and hosting infrastructure receive your IP address and technical request information when you contact the API. Operational logs may contain request timestamps and error information.'**
  String get privacyBulletPayment;

  /// No description provided for @privacyBulletLocation.
  ///
  /// In en, this message translates to:
  /// **'Approximate country: our API uses your public IP address and a server-side IP-country database to check regional rewards availability. This does not require GPS access and does not establish your nationality or exact location.'**
  String get privacyBulletLocation;

  /// No description provided for @privacySection4Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not request your WhatsApp password, private chat messages, contacts, bank-card details or GPS location for these features. Providing a phone number is necessary when requesting delivery of a mobile-data reward. A name or email login is not required. Rewards device identification and advertising identifiers serve different purposes.'**
  String get privacySection4Paragraph2;

  /// No description provided for @privacySection5.
  ///
  /// In en, this message translates to:
  /// **'5. Local Storage and App Preferences'**
  String get privacySection5;

  /// No description provided for @privacySection5Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey stores preferences on your device, including your selected language, onboarding status, selected WhatsApp source, folder organization and other feature settings.'**
  String get privacySection5Paragraph1;

  /// No description provided for @privacySection5Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Rewards authentication tokens are stored using the App\'s secure-storage mechanism. The App may temporarily cache rewards availability and other information in memory to reduce repeated requests.'**
  String get privacySection5Paragraph2;

  /// No description provided for @privacySection5Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Google advertising and consent components may store or access information on your device, including identifiers, consent status and privacy preferences, according to their configuration and applicable choices. Rewards authentication and server-side device records are separate from local preferences and can remain after uninstalling the App.'**
  String get privacySection5Paragraph3;

  /// No description provided for @privacySection6.
  ///
  /// In en, this message translates to:
  /// **'6. Saved Photos and Videos'**
  String get privacySection6;

  /// No description provided for @privacySection6Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'When you choose to save a photo or video using StatusMonkey, the resulting file is stored on your device according to the App\'s saving functionality and Android\'s storage system.'**
  String get privacySection6Paragraph1;

  /// No description provided for @privacySection6Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not maintain a server-side copy of your saved status media as part of the App\'s normal operation.'**
  String get privacySection6Paragraph2;

  /// No description provided for @privacySection6Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Files saved by you remain on your device until you choose to delete them using the available device, gallery, file-management, or App functionality.'**
  String get privacySection6Paragraph3;

  /// No description provided for @privacySection7.
  ///
  /// In en, this message translates to:
  /// **'7. Sharing Information With Third Parties'**
  String get privacySection7;

  /// No description provided for @privacySection7Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey shares information where needed to operate features, deliver rewards, support advertising, manage privacy choices and protect against abuse. Google and applicable advertising partners process advertising and consent information as explained in section 9. Where a consent message is shown, it provides information about relevant purposes and participating partners.'**
  String get privacySection7Paragraph1;

  /// No description provided for @privacySection7Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Our hosting providers process information needed to operate the API and its storage. When you claim mobile data, relevant details, including the destination phone number, network, selected bundle and transaction reference, are sent to VTpass and relevant fulfilment providers or mobile networks to process delivery and check its status.'**
  String get privacySection7Paragraph2;

  /// No description provided for @privacySection7Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'If you use Android\'s sharing features, the media, app link or referral link you choose to share is passed to the application or service you select. Referral links contain a referral code. External applications and services handle information under their own policies. Information may also be disclosed where necessary to comply with applicable legal obligations or valid legal requests.'**
  String get privacySection7Paragraph3;

  /// No description provided for @privacySection8.
  ///
  /// In en, this message translates to:
  /// **'8. Third-Party Services and Country Detection'**
  String get privacySection8;

  /// No description provided for @privacySection8Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey uses third-party software and services for Google Play installation attribution, app updates, API hosting, VTpass reward fulfilment, Google AdMob advertising and Google UMP privacy-choice management.'**
  String get privacySection8Paragraph1;

  /// No description provided for @privacySection8Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Country detection for rewards uses a DB-IP database stored on our server. This lookup does not send each visitor\'s IP address to a DB-IP lookup API. It is separate from Google\'s advertising-related processing of IP addresses. IP Geolocation by DB-IP: https://db-ip.com. DB-IP Lite data is licensed under Creative Commons Attribution 4.0 International: https://creativecommons.org/licenses/by/4.0/. IP-country detection is approximate and does not establish nationality or exact physical location. VPNs, travel and network routing can affect results.'**
  String get privacySection8Paragraph2;

  /// No description provided for @privacySection8Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Service providers may process information on infrastructure outside your country. Their involvement depends on the feature used, configuration and applicable choices. If additional services change our data practices, we will update this policy and any required disclosures.'**
  String get privacySection8Paragraph3;

  /// No description provided for @privacySection9.
  ///
  /// In en, this message translates to:
  /// **'9. Advertising and Privacy Choices'**
  String get privacySection9;

  /// No description provided for @privacySection9Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Advertising-enabled versions of StatusMonkey display banner ads through Google AdMob to help support the App\'s operation and development. The Google Mobile Ads SDK collects and shares information for advertising, measurement, analytics and fraud prevention. Depending on configuration and available privacy choices, this can include IP addresses used to estimate approximate location; advertising identifiers, app set identifiers and other identifiers described in Google\'s SDK disclosures; app and advertising interactions such as launches, taps, impressions and video views; and diagnostic or performance information concerning the App and advertising SDK. StatusMonkey does not request GPS permission for its current banner-ad implementation. Advertising may be available inside and outside Nigeria, independently of rewards eligibility.'**
  String get privacySection9Paragraph1;

  /// No description provided for @privacySection9Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey uses Google\'s User Messaging Platform to request and manage privacy choices where applicable, including relevant choices in the EEA, UK and Switzerland. Ads may be personalized, non-personalized or limited, or unavailable, depending on your choices, applicable requirements and Google\'s serving rules. Declining personalized advertising does not necessarily remove all ads or stop all processing needed for permitted advertising, measurement, security or fraud prevention. Where required, a privacy-options entry in Settings lets you reopen the form and change or withdraw applicable choices. Android also provides advertising-ID controls, depending on device and version. See Google\'s Privacy Policy: https://policies.google.com/privacy and information about partner apps: https://policies.google.com/technologies/partner-sites. Advertising controls are also available at https://myadcenter.google.com/. StatusMonkey campaign popups are separate from third-party ads. Current task-based rewards do not require viewing, clicking or interacting with advertisements.'**
  String get privacySection9Paragraph2;

  /// No description provided for @privacySection10.
  ///
  /// In en, this message translates to:
  /// **'10. Data Security'**
  String get privacySection10;

  /// No description provided for @privacySection10Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'We use access controls, device authentication and hashed identifiers to help protect rewards information. Hashed identifiers and phone-number hashes remain subject to privacy protections; hashing does not make them anonymous.'**
  String get privacySection10Paragraph1;

  /// No description provided for @privacySection10Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Status photos and videos are processed locally rather than uploaded to the rewards API. The hosted rewards API uses HTTPS. Google\'s Mobile Ads SDK uses encrypted transport for the data it transmits. Local development and sandbox testing are separate from public production operation.'**
  String get privacySection10Paragraph2;

  /// No description provided for @privacySection10Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'However, no electronic storage system or method of transmission can be guaranteed to be completely secure. You should also use the security features provided by your Android device to protect your files and information.'**
  String get privacySection10Paragraph3;

  /// No description provided for @privacySection11.
  ///
  /// In en, this message translates to:
  /// **'11. Data Retention, Deletion and Your Choices'**
  String get privacySection11;

  /// No description provided for @privacySection11Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Although StatusMonkey does not require a username or password, it maintains server-side rewards device profiles and related participation records. These records support task progress, referral qualification, reward delivery, support and fraud prevention.'**
  String get privacySection11Paragraph1;

  /// No description provided for @privacySection11Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Uninstalling StatusMonkey or clearing its data may remove local preferences and authentication information, depending on Android and backup settings. It does not automatically delete server-side rewards records or make a previously recognized device eligible as a new referral.'**
  String get privacySection11Paragraph2;

  /// No description provided for @privacySection11Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Saved photos and videos remain on your device until deleted using StatusMonkey, your gallery or file-management tools. You can request access to, correction of or deletion of information we hold about your rewards device or transactions by contacting iszifyaws@gmail.com. We consider requests and other applicable privacy rights under the laws that apply to you. We may need limited information to verify that a request concerns your device or transactions. Do not send passwords or authentication tokens.'**
  String get privacySection11Paragraph3;

  /// No description provided for @privacySection11Paragraph4.
  ///
  /// In en, this message translates to:
  /// **'We retain rewards information while needed to administer participation, resolve claims, prevent abuse and meet applicable legal obligations. Limited transaction records, identifiers or phone-number reservations may need to be retained for these purposes; we will explain relevant reasons when responding to a request. Information should not be retained longer than necessary. Google and other providers handle their own records under their policies. A request to StatusMonkey does not automatically delete information held independently by those providers. Use their privacy controls or request procedures where applicable. Changing advertising consent does not automatically delete earlier records.'**
  String get privacySection11Paragraph4;

  /// No description provided for @privacySection12.
  ///
  /// In en, this message translates to:
  /// **'12. Children\'s Privacy'**
  String get privacySection12;

  /// No description provided for @privacySection12Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey is not specifically designed for children.'**
  String get privacySection12Paragraph1;

  /// No description provided for @privacySection12Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Depending on the app version and available features, processing may include rewards identifiers, activity information and advertising-related data. If you believe information about a child has been collected inappropriately, contact iszifyaws@gmail.com so we can investigate and take appropriate action.'**
  String get privacySection12Paragraph2;

  /// No description provided for @privacySection13.
  ///
  /// In en, this message translates to:
  /// **'13. WhatsApp and Meta Disclaimer'**
  String get privacySection13;

  /// No description provided for @privacySection13Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey is an independent application and is not affiliated with, endorsed by, sponsored by, or officially connected with WhatsApp or Meta Platforms, Inc.'**
  String get privacySection13Paragraph1;

  /// No description provided for @privacySection13Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'\"WhatsApp\" and related names, trademarks, and logos belong to their respective owners.'**
  String get privacySection13Paragraph2;

  /// No description provided for @privacySection13Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey is a third-party utility intended to help users manage and save status media that they are authorized to access and save.'**
  String get privacySection13Paragraph3;

  /// No description provided for @privacySection14.
  ///
  /// In en, this message translates to:
  /// **'14. Your Responsibility Regarding Saved Content'**
  String get privacySection14;

  /// No description provided for @privacySection14Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey provides tools for saving media that is accessible to you on your device.'**
  String get privacySection14Paragraph1;

  /// No description provided for @privacySection14Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for ensuring that you have the appropriate rights, permissions, or authorization to save, copy, share, or otherwise use any photo, video, or other content you access through the App.'**
  String get privacySection14Paragraph2;

  /// No description provided for @privacySection14Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'You should respect the privacy, copyright, intellectual property, and other legal rights of content creators and other individuals.'**
  String get privacySection14Paragraph3;

  /// No description provided for @privacySection15.
  ///
  /// In en, this message translates to:
  /// **'15. Changes to This Privacy Policy'**
  String get privacySection15;

  /// No description provided for @privacySection15Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'This Privacy Policy may be updated from time to time to reflect changes to StatusMonkey, applicable requirements, services or data practices.'**
  String get privacySection15Paragraph1;

  /// No description provided for @privacySection15Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'When changes are made, the \"Last updated\" date at the top of this page will be updated. Additional notice or consent will be provided where required.'**
  String get privacySection15Paragraph2;

  /// No description provided for @privacySection15Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'You are encouraged to review this Privacy Policy periodically to stay informed about how StatusMonkey handles information.'**
  String get privacySection15Paragraph3;

  /// No description provided for @privacySection16.
  ///
  /// In en, this message translates to:
  /// **'16. Contact'**
  String get privacySection16;

  /// No description provided for @privacySection16Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'For questions, concerns or requests about this Privacy Policy or StatusMonkey\'s privacy practices, contact Iszy_Man — StatusMonkey at iszifyaws@gmail.com:'**
  String get privacySection16Paragraph1;

  /// No description provided for @privacyCopyright.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Iszy_Man. All rights reserved.'**
  String get privacyCopyright;

  /// No description provided for @privacyDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey is an independent application and is not affiliated with WhatsApp or Meta Platforms, Inc.'**
  String get privacyDisclaimer;

  /// No description provided for @termsConditionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditionsTitle;

  /// No description provided for @termsConditionsDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey Terms & Conditions'**
  String get termsConditionsDocumentTitle;

  /// No description provided for @termsConditionsLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: November 21, 2026'**
  String get termsConditionsLastUpdated;

  /// No description provided for @termsConditionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Please read these Terms & Conditions before using StatusMonkey. They cover status saving, folder organization, sharing, reposting and advertising. The StatusMonkey Rewards Program is not available in every app version. The rewards-related sections apply only when rewards features are enabled and an applicable offer is available. Versions with rewards disabled do not perform rewards registration, eligibility checks or qualifying-activity reporting. Saving or sharing statuses while rewards are disabled does not earn rewards or accumulate progress for future offers. Where rewards are available, each offer has its own requirements, deadlines and reward details displayed in the App. Reward participation is optional.'**
  String get termsConditionsIntro;

  /// No description provided for @termsConditionsSection1Title.
  ///
  /// In en, this message translates to:
  /// **'Acceptance of These Terms'**
  String get termsConditionsSection1Title;

  /// No description provided for @termsConditionsSection1Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'These Terms & Conditions (\"Terms\") govern your use of the StatusMonkey mobile application, provided by Iszy_Man (\"StatusMonkey\", \"the App\", \"we\" or \"us\").'**
  String get termsConditionsSection1Paragraph1;

  /// No description provided for @termsConditionsSection1Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'By using StatusMonkey, you agree to these Terms to the extent permitted by applicable law and subject to any required agreement process. Before joining a reward offer, review its requirements, eligibility rules, deadlines and available reward packages.'**
  String get termsConditionsSection1Paragraph2;

  /// No description provided for @termsConditionsSection1Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'If you do not agree to these Terms, you should not use the App. Participation in reward offers is optional and is not required to use the core status-saving features.'**
  String get termsConditionsSection1Paragraph3;

  /// No description provided for @termsConditionsSection2Title.
  ///
  /// In en, this message translates to:
  /// **'Description of the App'**
  String get termsConditionsSection2Title;

  /// No description provided for @termsConditionsSection2Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey helps you view, save, organize and share supported WhatsApp and WhatsApp Business status photos and videos accessible on your Android device. Eligible users may also earn mobile-data rewards through the StatusMonkey Rewards Program by completing the requirements of available offers.'**
  String get termsConditionsSection2Paragraph1;

  /// No description provided for @termsConditionsSection2Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not provide WhatsApp accounts, messaging services or account-management services. Installing the App, sharing a referral link or viewing an offer does not automatically earn a reward. Rewards require the applicable conditions to be verified by the rewards service.'**
  String get termsConditionsSection2Paragraph2;

  /// No description provided for @termsConditionsSection3Title.
  ///
  /// In en, this message translates to:
  /// **'Eligibility and Regional Availability'**
  String get termsConditionsSection3Title;

  /// No description provided for @termsConditionsSection3Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for ensuring that your use of StatusMonkey is permitted by applicable laws. When rewards features are enabled, mobile-data reward offers are limited to eligible users in Nigeria. Rewards-enabled versions use an approximate IP-country check to determine regional availability. Your selected language does not determine your country or eligibility. Advertising is separate from reward eligibility and may be available outside Nigeria.'**
  String get termsConditionsSection3Paragraph1;

  /// No description provided for @termsConditionsSection3Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Each offer may have additional audience restrictions, enrollment deadlines, task deadlines, participant limits and funding limits. Availability may change, and seeing an announcement does not guarantee that you can join. IP-country results may be inaccurate or affected by network routing. Contact support if you believe you have been incorrectly excluded. Do not participate where prohibited by applicable law.'**
  String get termsConditionsSection3Paragraph2;

  /// No description provided for @termsConditionsSection4Title.
  ///
  /// In en, this message translates to:
  /// **'Proper Use and Fraud Prevention'**
  String get termsConditionsSection4Title;

  /// No description provided for @termsConditionsSection4Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Use StatusMonkey only for lawful purposes and in accordance with these Terms and the requirements of each offer. Use genuine activity and provide accurate redemption information.'**
  String get termsConditionsSection4Paragraph1;

  /// No description provided for @termsConditionsSection4Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'You must not:'**
  String get termsConditionsSection4Paragraph2;

  /// No description provided for @termsConditionsSection4Bullet1.
  ///
  /// In en, this message translates to:
  /// **'Violate applicable laws or regulations, or use the App to encourage unlawful activity.'**
  String get termsConditionsSection4Bullet1;

  /// No description provided for @termsConditionsSection4Bullet2.
  ///
  /// In en, this message translates to:
  /// **'Infringe another person\'s copyright, trademark, privacy, publicity, intellectual property or other rights.'**
  String get termsConditionsSection4Bullet2;

  /// No description provided for @termsConditionsSection4Bullet3.
  ///
  /// In en, this message translates to:
  /// **'Save, copy, distribute or use content without the necessary permission or authorization.'**
  String get termsConditionsSection4Bullet3;

  /// No description provided for @termsConditionsSection4Bullet4.
  ///
  /// In en, this message translates to:
  /// **'Harass, threaten, impersonate or harm another person, or submit a phone number you are not authorized to use.'**
  String get termsConditionsSection4Bullet4;

  /// No description provided for @termsConditionsSection4Bullet5.
  ///
  /// In en, this message translates to:
  /// **'Interfere with, damage or disrupt the App or its supporting systems, misuse authentication tokens, or attempt to bypass device, campaign or phone-number ownership restrictions. Reverse engineering restrictions apply only to the extent permitted by applicable law.'**
  String get termsConditionsSection4Bullet5;

  /// No description provided for @termsConditionsSection4Bullet6.
  ///
  /// In en, this message translates to:
  /// **'Fabricate devices, referrals or save activity; submit manipulated records; claim multiple rewards for the same qualifying action; use self-referrals or other fraudulent methods; or generate artificial advertising impressions or clicks. Rewards do not require ratings or reviews, and you must not offer rewards on our behalf for ratings or reviews. Do not automate ad interactions or encourage others to manipulate advertising revenue.'**
  String get termsConditionsSection4Bullet6;

  /// No description provided for @termsConditionsSection5Title.
  ///
  /// In en, this message translates to:
  /// **'Responsibility for Saved Content'**
  String get termsConditionsSection5Title;

  /// No description provided for @termsConditionsSection5Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not determine whether you have permission to save, copy, share, publish or otherwise use a particular photo or video.'**
  String get termsConditionsSection5Paragraph1;

  /// No description provided for @termsConditionsSection5Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for obtaining the rights or permissions needed to use content accessed through StatusMonkey. The existence of a reward task does not grant permission to use someone else\'s content.'**
  String get termsConditionsSection5Paragraph2;

  /// No description provided for @termsConditionsSection5Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'You remain responsible for how you use saved content. Save or share only content that you are authorized to use.'**
  String get termsConditionsSection5Paragraph3;

  /// No description provided for @termsConditionsSection5Paragraph4.
  ///
  /// In en, this message translates to:
  /// **'Respect the privacy, rights and wishes of content creators, owners and people represented in the content.'**
  String get termsConditionsSection5Paragraph4;

  /// No description provided for @termsConditionsSection6Title.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp and Meta Disclaimer'**
  String get termsConditionsSection6Title;

  /// No description provided for @termsConditionsSection6Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey is an independent third-party application.'**
  String get termsConditionsSection6Paragraph1;

  /// No description provided for @termsConditionsSection6Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey and its reward offers are not affiliated with, endorsed by, sponsored by or officially connected with WhatsApp or Meta Platforms, Inc.'**
  String get termsConditionsSection6Paragraph2;

  /// No description provided for @termsConditionsSection6Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp, Meta and their respective names, trademarks, logos and related intellectual property belong to their respective owners.'**
  String get termsConditionsSection6Paragraph3;

  /// No description provided for @termsConditionsSection6Paragraph4.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not claim ownership of WhatsApp or Meta\'s trademarks or intellectual property.'**
  String get termsConditionsSection6Paragraph4;

  /// No description provided for @termsConditionsSection7Title.
  ///
  /// In en, this message translates to:
  /// **'Privacy and Device-Based Records'**
  String get termsConditionsSection7Title;

  /// No description provided for @termsConditionsSection7Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Our Privacy Policy explains local media processing, rewards device identifiers, referral attribution, qualifying-save metadata, IP-country checks, redemption information, advertising information, privacy choices and support correspondence.'**
  String get termsConditionsSection7Paragraph1;

  /// No description provided for @termsConditionsSection7Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey does not require a conventional username or password. In versions with rewards enabled, rewards use server-side device records, and registration may begin automatically for eligible users before joining an offer. Versions with rewards disabled do not perform rewards registration, eligibility checks or qualifying-activity reporting. If records were created through earlier use of rewards-enabled versions, disabling rewards or uninstalling the App does not automatically delete those records or make a previously recognized device eligible as a new referral. See the Privacy Policy for retention and deletion requests.'**
  String get termsConditionsSection7Paragraph2;

  /// No description provided for @termsConditionsSection8Title.
  ///
  /// In en, this message translates to:
  /// **'Permissions and Connectivity'**
  String get termsConditionsSection8Title;

  /// No description provided for @termsConditionsSection8Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey requests the file or folder access needed to display and save supported status media. You control those permissions through Android.'**
  String get termsConditionsSection8Paragraph1;

  /// No description provided for @termsConditionsSection8Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Rewards and advertising require network connectivity. Reward availability, enrollment, qualification and claims require a working connection to the rewards service. Saving a file locally does not prove that a qualifying-save request was received or accepted by the server.'**
  String get termsConditionsSection8Paragraph2;

  /// No description provided for @termsConditionsSection8Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'If required access is denied or a network request fails, the affected feature may not work. Check your task progress after connectivity is restored. Activity that the service did not accept is not guaranteed to be credited retroactively.'**
  String get termsConditionsSection8Paragraph3;

  /// No description provided for @termsConditionsSection9Title.
  ///
  /// In en, this message translates to:
  /// **'Saved Files'**
  String get termsConditionsSection9Title;

  /// No description provided for @termsConditionsSection9Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Photos and videos saved through StatusMonkey are stored on your device. The rewards service uses qualifying-save metadata rather than storing a copy of your status media.'**
  String get termsConditionsSection9Paragraph1;

  /// No description provided for @termsConditionsSection9Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'You are responsible for managing, protecting, backing up and deleting saved files. Keep your device and access to your rewards information secure.'**
  String get termsConditionsSection9Paragraph2;

  /// No description provided for @termsConditionsSection9Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'To the extent permitted by applicable law, we are not responsible for files you delete, move, overwrite, lose or otherwise make inaccessible. Deleting a local file does not automatically delete related server-side activity records.'**
  String get termsConditionsSection9Paragraph3;

  /// No description provided for @termsConditionsSection10Title.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey Rewards Program'**
  String get termsConditionsSection10Title;

  /// No description provided for @termsConditionsSection10Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'The StatusMonkey Rewards Program allows eligible users in Nigeria to earn mobile-data rewards by completing available tasks. Tasks may include saving a specified number of unique statuses or referring new users who complete the displayed qualification requirements. Join the offer where enrollment is required and complete its conditions within the stated period. Required save counts, accepted media types, sources and reward packages depend on the offer. Duplicate content hashes do not count as additional unique saves. A reward is earned only after server verification. Current task-based rewards do not require viewing, clicking or interacting with advertisements. Ordinary banner ads are separate from campaign tasks.'**
  String get termsConditionsSection10Paragraph1;

  /// No description provided for @termsConditionsSection10Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'For referral tasks, the new invitee must be attributed to the inviter and complete the offer\'s required qualifying activity. Sharing a link or installing the App alone does not complete the task. Accepted attribution cannot be replaced by another inviter, and reinstalling on a previously recognized device does not create another qualifying referral. Recurring tasks become available according to the eligibility information displayed in the App; time passing alone does not award a reward. Only the current eligible cycle\'s target number of qualified referrals can be credited. Excess referrals are not queued or carried into later cycles.'**
  String get termsConditionsSection10Paragraph2;

  /// No description provided for @termsConditionsSection11Title.
  ///
  /// In en, this message translates to:
  /// **'Claiming Data Rewards'**
  String get termsConditionsSection11Title;

  /// No description provided for @termsConditionsSection11Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Claim an earned reward using a supported mobile network and a phone number you are authorized to use. Review the destination, actual network-specific package and validity before submitting. One device may redeem different rewards to multiple numbers on supported networks, including MTN, Airtel and Glo where the offer supports them. Each reserved number is exclusive to that rewards device and cannot be used by another device, even under a different network. Reusing a reserved number is subject to the system\'s network and destination rules. Once a claim is submitted, that transaction\'s destination is locked. A different earned reward may use another eligible number reserved to the same device.'**
  String get termsConditionsSection11Paragraph1;

  /// No description provided for @termsConditionsSection11Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Earning a reward, submitting a claim and receiving mobile data are separate stages. Delivery may be pending, processing, under review, delivered or unsuccessful. A timeout does not prove failure. Check the existing transaction or contact support before attempting another claim. Delivery depends on verification, VTpass and the relevant mobile network. No fixed delivery time is promised unless the offer states one. The program provides mobile-data packages, not cash payouts.'**
  String get termsConditionsSection11Paragraph2;

  /// No description provided for @termsConditionsSection12Title.
  ///
  /// In en, this message translates to:
  /// **'Advertising and Third-Party Services'**
  String get termsConditionsSection12Title;

  /// No description provided for @termsConditionsSection12Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey uses or interacts with Android, Google Play, Google AdMob, Google\'s User Messaging Platform, hosting providers, VTpass and relevant mobile networks. Advertising-enabled versions may display third-party ads inside and outside Nigeria. Advertising data practices and privacy choices are explained in the Privacy Policy. Reward packages may differ by network and may have provider-specific restrictions.'**
  String get termsConditionsSection12Paragraph1;

  /// No description provided for @termsConditionsSection12Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Third-party services and advertiser destinations have their own terms and privacy policies. An ad does not mean StatusMonkey endorses the advertiser or its claims. Review the destination\'s terms before providing information or making a purchase. Third-party outages or restrictions can affect functionality or delivery. Contact StatusMonkey support for unresolved reward claims. Third-party involvement does not remove obligations or consumer rights that cannot lawfully be excluded.'**
  String get termsConditionsSection12Paragraph2;

  /// No description provided for @termsConditionsSection13Title.
  ///
  /// In en, this message translates to:
  /// **'Intellectual Property'**
  String get termsConditionsSection13Title;

  /// No description provided for @termsConditionsSection13Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'Unless otherwise stated, StatusMonkey\'s original software, design, branding, interface, graphics, text and other original materials are protected by applicable intellectual property laws.'**
  String get termsConditionsSection13Paragraph1;

  /// No description provided for @termsConditionsSection13Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'You may not reproduce, modify, distribute, sell, sublicense or commercially exploit the App or its original components except as permitted by applicable law or the relevant rights holder. This does not restrict rights you already hold in your own content.'**
  String get termsConditionsSection13Paragraph2;

  /// No description provided for @termsConditionsSection14Title.
  ///
  /// In en, this message translates to:
  /// **'Service Availability and Changes'**
  String get termsConditionsSection14Title;

  /// No description provided for @termsConditionsSection14Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'To the extent permitted by applicable law, StatusMonkey is provided on an \"as is\" and \"as available\" basis. Interruptions, errors, delays and compatibility problems may occur.'**
  String get termsConditionsSection14Paragraph1;

  /// No description provided for @termsConditionsSection14Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Android or WhatsApp updates, device settings, storage limitations, connectivity, hosting outages and provider changes can affect functionality. We may modify, pause or discontinue features and future offers for technical, operational, security or legal reasons.'**
  String get termsConditionsSection14Paragraph2;

  /// No description provided for @termsConditionsSection14Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Material changes affecting existing participants\' obligations or earned rewards should be communicated and handled fairly, subject to applicable law. General availability limitations do not automatically cancel legitimate earned rewards. Contact support about unresolved qualification or delivery issues.'**
  String get termsConditionsSection14Paragraph3;

  /// No description provided for @termsConditionsSection15Title.
  ///
  /// In en, this message translates to:
  /// **'Limitation of Liability'**
  String get termsConditionsSection15Title;

  /// No description provided for @termsConditionsSection15Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'To the extent permitted by applicable law, we are not liable for indirect, incidental, special or consequential losses arising from use of StatusMonkey.'**
  String get termsConditionsSection15Paragraph1;

  /// No description provided for @termsConditionsSection15Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Where legally permitted, this may include loss of files, loss of data, lost profits or interruptions caused by device problems, connectivity or third-party services. These limitations do not override specific obligations that apply to a legitimate reward claim.'**
  String get termsConditionsSection15Paragraph2;

  /// No description provided for @termsConditionsSection15Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Nothing in these Terms excludes or limits liability, remedies or consumer rights that cannot lawfully be excluded or limited.'**
  String get termsConditionsSection15Paragraph3;

  /// No description provided for @termsConditionsSection16Title.
  ///
  /// In en, this message translates to:
  /// **'Restrictions, Review and Ending Use'**
  String get termsConditionsSection16Title;

  /// No description provided for @termsConditionsSection16Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'You may stop using StatusMonkey at any time. Uninstalling does not automatically delete server-side records, cancel a submitted transaction or reset referral eligibility. Contact support about existing claims or data-deletion requests.'**
  String get termsConditionsSection16Paragraph1;

  /// No description provided for @termsConditionsSection16Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'We may restrict participation or hold affected rewards for review where there is evidence of fraud, abuse, security risk or failure to meet an offer\'s conditions. Contact support if you believe a restriction or qualification decision is incorrect. Restrictions must be handled consistently with applicable law.'**
  String get termsConditionsSection16Paragraph2;

  /// No description provided for @termsConditionsSection17Title.
  ///
  /// In en, this message translates to:
  /// **'Changes to These Terms'**
  String get termsConditionsSection17Title;

  /// No description provided for @termsConditionsSection17Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'We may update these Terms when features, reward rules, service arrangements or applicable requirements change.'**
  String get termsConditionsSection17Paragraph1;

  /// No description provided for @termsConditionsSection17Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'We will update the date shown above when these Terms change and provide additional notice or obtain agreement where required.'**
  String get termsConditionsSection17Paragraph2;

  /// No description provided for @termsConditionsSection17Paragraph3.
  ///
  /// In en, this message translates to:
  /// **'Changes will apply subject to applicable law and any required notice. They do not automatically remove existing rights or permit unfair retrospective changes to completed reward requirements.'**
  String get termsConditionsSection17Paragraph3;

  /// No description provided for @termsConditionsSection18Title.
  ///
  /// In en, this message translates to:
  /// **'Applicable Law and Consumer Rights'**
  String get termsConditionsSection18Title;

  /// No description provided for @termsConditionsSection18Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'These Terms are subject to applicable law, including mandatory laws governing the services and your use of them.'**
  String get termsConditionsSection18Paragraph1;

  /// No description provided for @termsConditionsSection18Paragraph2.
  ///
  /// In en, this message translates to:
  /// **'Nothing in these Terms removes rights or remedies provided by mandatory consumer protection laws or other applicable legal requirements.'**
  String get termsConditionsSection18Paragraph2;

  /// No description provided for @termsConditionsSection19Title.
  ///
  /// In en, this message translates to:
  /// **'Contact and Reward Support'**
  String get termsConditionsSection19Title;

  /// No description provided for @termsConditionsSection19Paragraph1.
  ///
  /// In en, this message translates to:
  /// **'For questions about these Terms, eligibility, task progress, reward delivery or a review decision, contact us below. Include the relevant offer and reward or transaction reference where available. Do not send passwords or authentication tokens.'**
  String get termsConditionsSection19Paragraph1;

  /// No description provided for @termsConditionsContactName.
  ///
  /// In en, this message translates to:
  /// **'Iszy_Man'**
  String get termsConditionsContactName;

  /// No description provided for @termsConditionsContactEmail.
  ///
  /// In en, this message translates to:
  /// **'iszifyaws@gmail.com'**
  String get termsConditionsContactEmail;

  /// No description provided for @termsConditionsCopyright.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Iszy_Man. All rights reserved.'**
  String get termsConditionsCopyright;

  /// No description provided for @termsConditionsFooterDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'StatusMonkey is an independent application. Its services and reward offers are not affiliated with WhatsApp or Meta Platforms, Inc.'**
  String get termsConditionsFooterDisclaimer;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @alreadySavedToGallery.
  ///
  /// In en, this message translates to:
  /// **'Already saved to your gallery.'**
  String get alreadySavedToGallery;

  /// No description provided for @savedToGallery.
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery.'**
  String get savedToGallery;

  /// No description provided for @unableToSaveStatus.
  ///
  /// In en, this message translates to:
  /// **'Unable to save status.'**
  String get unableToSaveStatus;

  /// No description provided for @unableToSaveStatusWithError.
  ///
  /// In en, this message translates to:
  /// **'Unable to save status: {error}'**
  String unableToSaveStatusWithError(Object error);

  /// No description provided for @unableToShareStatus.
  ///
  /// In en, this message translates to:
  /// **'Unable to share status.'**
  String get unableToShareStatus;

  /// No description provided for @unableToShareStatusWithError.
  ///
  /// In en, this message translates to:
  /// **'Unable to share status: {error}'**
  String unableToShareStatusWithError(Object error);

  /// No description provided for @videoFileDoesNotExist.
  ///
  /// In en, this message translates to:
  /// **'Video file does not exist.'**
  String get videoFileDoesNotExist;

  /// No description provided for @videoFileIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Video file is empty.'**
  String get videoFileIsEmpty;

  /// No description provided for @unableToPlayVideo.
  ///
  /// In en, this message translates to:
  /// **'Unable to play video.'**
  String get unableToPlayVideo;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @sharing.
  ///
  /// In en, this message translates to:
  /// **'Sharing...'**
  String get sharing;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @saveSourceStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'To Save {sourceName}\nStatus Videos & Photos'**
  String saveSourceStatusTitle(Object sourceName);

  /// No description provided for @allowAccessToStatusesFolder.
  ///
  /// In en, this message translates to:
  /// **'You need to Allow access to the\n\".Statuses\" folder'**
  String get allowAccessToStatusesFolder;

  /// No description provided for @allowAccessButton.
  ///
  /// In en, this message translates to:
  /// **'Allow Access 👈'**
  String get allowAccessButton;

  /// No description provided for @repost.
  ///
  /// In en, this message translates to:
  /// **'Repost'**
  String get repost;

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

  /// No description provided for @setupFolderInstructions.
  ///
  /// In en, this message translates to:
  /// **'**Steps to Set Up Status Access**\n\n• Choose your app below\n• Next click **Use this folder**\n• Then tap **Allow** to view statuses.'**
  String get setupFolderInstructions;

  /// No description provided for @folderTab.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get folderTab;

  /// No description provided for @folderNew.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get folderNew;

  /// No description provided for @folderRename.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get folderRename;

  /// No description provided for @folderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get folderName;

  /// No description provided for @folderCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get folderCreate;

  /// No description provided for @folderDuplicateName.
  ///
  /// In en, this message translates to:
  /// **'A folder with this name already exists.'**
  String get folderDuplicateName;

  /// No description provided for @folderNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a name between 1 and 40 characters.'**
  String get folderNameInvalid;

  /// No description provided for @folderOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update folders. Please try again.'**
  String get folderOperationFailed;

  /// No description provided for @folderMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to folder'**
  String get folderMoveTo;

  /// No description provided for @folderNoFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get folderNoFolder;

  /// No description provided for @folderKeepInAll.
  ///
  /// In en, this message translates to:
  /// **'Keep in Photos and Videos without a folder'**
  String get folderKeepInAll;

  /// No description provided for @folderItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String folderItemCount(int count);

  /// No description provided for @folderOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get folderOptions;

  /// No description provided for @folderSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get folderSelect;

  /// No description provided for @folderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get folderDelete;

  /// No description provided for @folderDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String folderDeleteTitle(String name);

  /// No description provided for @folderDeleteExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your photos and videos will stay in Photos and Videos. Only this folder will be removed.'**
  String get folderDeleteExplanation;

  /// No description provided for @folderItemsMoved.
  ///
  /// In en, this message translates to:
  /// **'Folder updated.'**
  String get folderItemsMoved;

  /// No description provided for @folderEmptyList.
  ///
  /// In en, this message translates to:
  /// **'Create your first folder to organize saved photos and videos.'**
  String get folderEmptyList;

  /// No description provided for @folderSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String folderSelectedCount(int count);

  /// No description provided for @folderSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get folderSelectAll;

  /// No description provided for @folderMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get folderMove;

  /// No description provided for @folderNoItems.
  ///
  /// In en, this message translates to:
  /// **'No saved items here yet'**
  String get folderNoItems;

  /// No description provided for @folderAddHint.
  ///
  /// In en, this message translates to:
  /// **'In Saved, select photos or videos and choose Move to folder.'**
  String get folderAddHint;

  /// No description provided for @folderSaveHint.
  ///
  /// In en, this message translates to:
  /// **'Statuses you save will appear here.'**
  String get folderSaveHint;

  /// No description provided for @folderRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get folderRetry;

  /// No description provided for @folderLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load saved media or folders. Please try again.'**
  String get folderLoadFailed;

  /// No description provided for @folderOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open this saved item. Refresh and try again.'**
  String get folderOpenFailed;

  /// No description provided for @folderStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Status saved'**
  String get folderStatusSaved;

  /// No description provided for @folderAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to folder'**
  String get folderAddTo;

  /// No description provided for @folderMovedSuccess.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Status moved to “{name}” successfully.} other{{count} statuses moved to “{name}” successfully.}}'**
  String folderMovedSuccess(int count, String name);

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share app'**
  String get shareApp;

  /// No description provided for @shareAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let your friends discover StatusMonkey'**
  String get shareAppSubtitle;

  /// No description provided for @shareAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Share StatusMonkey'**
  String get shareAppTitle;

  /// No description provided for @shareAppSubject.
  ///
  /// In en, this message translates to:
  /// **'Try StatusMonkey'**
  String get shareAppSubject;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Save, organize and share WhatsApp status photos and videos with StatusMonkey. Supports WhatsApp and WhatsApp Business.\n\nGet it on Google Play:'**
  String get shareAppMessage;

  /// No description provided for @shareAppError.
  ///
  /// In en, this message translates to:
  /// **'Could not open sharing options. Please try again.'**
  String get shareAppError;

  /// No description provided for @videoEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get videoEditor;

  /// No description provided for @videoEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Editor'**
  String get videoEditorTitle;

  /// No description provided for @videoEditorTrim.
  ///
  /// In en, this message translates to:
  /// **'Trim'**
  String get videoEditorTrim;

  /// No description provided for @videoEditorPause.
  ///
  /// In en, this message translates to:
  /// **'Pause preview'**
  String get videoEditorPause;

  /// No description provided for @videoEditorPreview.
  ///
  /// In en, this message translates to:
  /// **'Play selection'**
  String get videoEditorPreview;

  /// No description provided for @videoEditorSave.
  ///
  /// In en, this message translates to:
  /// **'Save Video'**
  String get videoEditorSave;

  /// No description provided for @videoEditorError.
  ///
  /// In en, this message translates to:
  /// **'Could not process this video. Please try again.'**
  String get videoEditorError;

  /// No description provided for @videoEditorFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get videoEditorFilters;

  /// No description provided for @videoEditorText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get videoEditorText;

  /// No description provided for @videoEditorAddText.
  ///
  /// In en, this message translates to:
  /// **'Add text'**
  String get videoEditorAddText;

  /// No description provided for @videoEditorOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get videoEditorOriginal;

  /// No description provided for @videoEditorWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get videoEditorWarm;

  /// No description provided for @videoEditorMonochrome.
  ///
  /// In en, this message translates to:
  /// **'B&W'**
  String get videoEditorMonochrome;

  /// No description provided for @videoEditorFont.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get videoEditorFont;

  /// No description provided for @videoEditorColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get videoEditorColor;

  /// No description provided for @videoEditorClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get videoEditorClassic;

  /// No description provided for @videoEditorSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get videoEditorSerif;

  /// No description provided for @videoEditorMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get videoEditorMono;

  /// No description provided for @videoEditorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get videoEditorWhite;

  /// No description provided for @videoEditorMint.
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get videoEditorMint;

  /// No description provided for @videoEditorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get videoEditorYellow;

  /// No description provided for @videoEditorCoral.
  ///
  /// In en, this message translates to:
  /// **'Coral'**
  String get videoEditorCoral;

  /// No description provided for @videoEditorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get videoEditorBlue;

  /// No description provided for @videoEditorShareOptions.
  ///
  /// In en, this message translates to:
  /// **'Share options'**
  String get videoEditorShareOptions;

  /// No description provided for @videoEditorPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing video…'**
  String get videoEditorPreparing;

  /// No description provided for @videoEditorBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get videoEditorBold;

  /// No description provided for @videoEditorDragText.
  ///
  /// In en, this message translates to:
  /// **'Drag the text to move it'**
  String get videoEditorDragText;

  /// No description provided for @videoEditorCaptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add text or emoji'**
  String get videoEditorCaptionHint;

  /// No description provided for @videoEditorSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get videoEditorSize;

  /// No description provided for @videoEditorMoreFonts.
  ///
  /// In en, this message translates to:
  /// **'More fonts'**
  String get videoEditorMoreFonts;

  /// No description provided for @videoEditorMoreColors.
  ///
  /// In en, this message translates to:
  /// **'More colors'**
  String get videoEditorMoreColors;

  /// No description provided for @videoEditorCondensed.
  ///
  /// In en, this message translates to:
  /// **'Condensed'**
  String get videoEditorCondensed;

  /// No description provided for @videoEditorLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get videoEditorLight;

  /// No description provided for @videoEditorScript.
  ///
  /// In en, this message translates to:
  /// **'Script'**
  String get videoEditorScript;

  /// No description provided for @videoEditorMute.
  ///
  /// In en, this message translates to:
  /// **'Mute video'**
  String get videoEditorMute;

  /// No description provided for @videoEditorUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute video'**
  String get videoEditorUnmute;

  /// No description provided for @videoEditorMuted.
  ///
  /// In en, this message translates to:
  /// **'Video muted'**
  String get videoEditorMuted;

  /// No description provided for @videoEditorSoundRestored.
  ///
  /// In en, this message translates to:
  /// **'Sound restored'**
  String get videoEditorSoundRestored;

  /// No description provided for @videoEditorFilterCool.
  ///
  /// In en, this message translates to:
  /// **'Cool'**
  String get videoEditorFilterCool;

  /// No description provided for @videoEditorFilterRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get videoEditorFilterRose;

  /// No description provided for @videoEditorFilterDusk.
  ///
  /// In en, this message translates to:
  /// **'Dusk'**
  String get videoEditorFilterDusk;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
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
