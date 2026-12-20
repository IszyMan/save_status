// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'StatusMonkey';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get selectPreferredLanguage => 'Select your preferred language';

  @override
  String get continueButton => 'Continue';

  @override
  String get allowAccess => 'Allow Access';

  @override
  String get statuses => 'Statuses';

  @override
  String get saved => 'Saved';

  @override
  String get savedStatusesTitle => 'Saved Statuses';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get generalSettings => 'General Settings';

  @override
  String get manageWhatsAppStatusSources =>
      'Manage your app preferences and settings.';

  @override
  String get openWhatsApp => 'Open WhatsApp';

  @override
  String get returnDirectlyToWhatsApp => 'Return directly to WhatsApp';

  @override
  String get howToUseStatusly => 'How to Use StatusMonkey';

  @override
  String get learnHowToViewAndSaveStatuses =>
      'Learn how to view and save statuses';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get learnHowStatuslyHandlesInformation =>
      'Learn how StatusMonkey handles your information';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get readTermsForUsingStatusly =>
      'Read the terms for using StatusMonkey';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String get getHelpWithStatusly => 'Get help with StatusMonkey';

  @override
  String get statusAccessIsConfigured => 'Status access is configured';

  @override
  String get statusFolderNeedsConfiguration =>
      'Status folder needs to be configured';

  @override
  String get noEmailAppFound => 'No email app was found on this device.';

  @override
  String get unableToOpenEmail => 'Unable to open your email app.';

  @override
  String get onboardingDescription =>
      'Save photos and videos from WhatsApp statuses.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get byContinuingYouAcknowledgeOur =>
      'By continuing, you acknowledge our';

  @override
  String get and => 'and';

  @override
  String get saveStatus => 'Save Status';

  @override
  String get savePhotosAndVideosFromWhatsAppStatuses =>
      'Save photos and videos from your WhatsApp statuses.';

  @override
  String get statusAccessIsReady => 'Status access is ready';

  @override
  String get setUpStatusAccess => 'Set Up Status Access';

  @override
  String get whatsappNotFound => 'WhatsApp not found';

  @override
  String get installWhatsAppOrBusinessToUseStatusly =>
      'Install WhatsApp or WhatsApp Business to use StatusMonkey.';

  @override
  String get noVideosFound => 'No videos found';

  @override
  String get noImagesFound => 'No images found';

  @override
  String get videoStatusesWillAppearHere =>
      'Video statuses will appear here. If a video is missing, try watching it from start to finish in WhatsApp or WhatsApp Business. Then come back here and refresh.';

  @override
  String get imageStatusesWillAppearHere => 'Image statuses will appear here.';

  @override
  String get noSavedVideos => 'No saved videos';

  @override
  String get noSavedImages => 'No saved images';

  @override
  String get videosYouSaveWillAppearHere => 'Videos you save will appear here.';

  @override
  String get imagesYouSaveWillAppearHere => 'Images you save will appear here.';

  @override
  String get howToSaveAStatus => 'How to save a status';

  @override
  String viewAStatusOn(Object sourceName) {
    return 'View a status on $sourceName';
  }

  @override
  String get openSaveStatusly => 'Open StatusMonkey';

  @override
  String get returnToSaveStatuslyAfterViewing =>
      'Return to this app StatusMonkey after viewing the status on your WhatsApp.';

  @override
  String get saveOrDownloadTheStatus => 'Save or download the status';

  @override
  String get viewedStatusWillAppearHere =>
      'The viewed status will appear here. Open it and tap the Save or Download button.';

  @override
  String openSource(Object sourceName) {
    return 'Open $sourceName';
  }

  @override
  String get exitStatusly => 'Exit StatusMonkey?';

  @override
  String get areYouSureYouWantToCloseTheApp =>
      'Are you sure you want to close the app?';

  @override
  String get cancel => 'Cancel';

  @override
  String get exit => 'Exit';

  @override
  String get unableToOpenWhatsApp => 'Unable to open WhatsApp.';

  @override
  String sourceNotInstalled(Object sourceName) {
    return '$sourceName is not installed.';
  }

  @override
  String sourceStatusAccessReady(Object sourceName) {
    return '$sourceName status access is ready.';
  }

  @override
  String get pleaseSelectStatusesFolder =>
      'Please select the .Statuses folder.';

  @override
  String unableToSetUpStatusAccess(Object error) {
    return 'Unable to set up status access: $error';
  }

  @override
  String unableToOpenStatus(Object error) {
    return 'Unable to open status: $error';
  }

  @override
  String get openWhatsAppTooltip => 'Open WhatsApp';

  @override
  String openSourceAndViewStatus(Object sourceName) {
    return 'Open $sourceName and view the photo or video status you want to save.';
  }

  @override
  String get images => 'Photos';

  @override
  String get videos => 'Videos';

  @override
  String get statusPhotosAndVideoDownloader =>
      'Status photos and video downloader';

  @override
  String get loading => 'Loading...';

  @override
  String get howToUseDescription =>
      'Save photos and videos from WhatsApp statuses directly to your device.';

  @override
  String get howToUseStep1Title => 'Choose WhatsApp';

  @override
  String get howToUseStep1Description =>
      'Select WhatsApp or WhatsApp Business depending on the status source you want to use.';

  @override
  String get howToUseStep2Title => 'Allow StatusMonkey to access statuses';

  @override
  String get howToUseStep2Description =>
      'Android will ask you to allow StatusMonkey to access the selected WhatsApp status folder. Follow the Android prompt and confirm the folder selection.';

  @override
  String get howToUseStep3Title => 'View available statuses';

  @override
  String get howToUseStep3Description =>
      'Once access is configured, StatusMonkey will display available status photos and videos in the Statuses tab.';

  @override
  String get howToUseStep4Title => 'Open a status';

  @override
  String get howToUseStep4Description =>
      'Tap a photo or video to view it. Videos can be played directly inside StatusMonkey.';

  @override
  String get howToUseStep5Title => 'Save a status';

  @override
  String get howToUseStep5Description =>
      'Use the save option when viewing a status to save the selected photo or video to your device.';

  @override
  String get howToUseStep6Title => 'Find your saved media';

  @override
  String get howToUseStep6Description =>
      'Saved photos and videos are available in the Saved tab inside StatusMonkey. They are also stored on your device.';

  @override
  String get howToUseStep7Title => 'Share a status';

  @override
  String get howToUseStep7Description =>
      'Use the share option to send supported media through other apps installed on your device.';

  @override
  String get howToUseUsefulTips => 'Useful Tips';

  @override
  String get howToUseTip1 =>
      'If you use both WhatsApp and WhatsApp Business, configure each source separately from Settings.';

  @override
  String get howToUseTip2 =>
      'StatusMonkey does not upload your status photos or videos to a StatusMonkey server. Supported status media is processed locally on your device.';

  @override
  String get howToUseTip3 =>
      'If a new status does not appear immediately, return to the Statuses tab and refresh the list.';

  @override
  String get howToUseTip4 =>
      'Only save or share status media that you have permission or authorization to use.';

  @override
  String get howToUseNeedHelp => 'Need Help?';

  @override
  String get howToUseHelpDescription =>
      'If you experience a problem while using StatusMonkey, contact support from the Settings screen.';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get privacyPolicyHeading => 'StatusMonkey Privacy Policy';

  @override
  String get lastUpdated => 'Last updated: November 17, 2026';

  @override
  String get privacyPolicyIntro =>
      'StatusMonkey helps you view, save, organize and share WhatsApp and WhatsApp Business status photos and videos. Rewards are not available in every app version. The rewards sections below apply only when these features are enabled. Versions with rewards disabled do not perform rewards registration, eligibility checks or qualifying-activity reporting. When rewards are enabled, availability is limited to eligible users in Nigeria, and approximate country is checked using your IP address. Advertising is separate from rewards eligibility: advertising-enabled versions may display ads inside and outside Nigeria. Your selected language does not determine your country or reward eligibility. Features and data processing depend on the installed app version.';

  @override
  String get privacySection1 => '1. Introduction';

  @override
  String get privacySection1Paragraph1 =>
      'This Privacy Policy explains how StatusMonkey handles information when you use the StatusMonkey mobile application (\"StatusMonkey\" or \"the App\").';

  @override
  String get privacySection1Paragraph2 =>
      'StatusMonkey processes status photos and videos locally on your device and does not require a username or password for its core saving features. Its rewards features use a server-side device profile to record participation, referrals, qualifying activity and reward claims. Not requiring a conventional login does not mean that no information is collected.';

  @override
  String get privacySection1Paragraph3 =>
      'This policy explains local media processing and information processed by our rewards API, hosting providers and advertising services. Some rewards processing can begin automatically when the App starts in an eligible region, before joining an offer. Advertising-enabled versions use Google AdMob and Google\'s User Messaging Platform to support advertising and manage applicable privacy choices.';

  @override
  String get privacySection2 => '2. Information StatusMonkey Accesses';

  @override
  String get privacySection2Paragraph1 =>
      'StatusMonkey may access photos and videos stored in supported WhatsApp status media locations on your Android device when you give the App the necessary access or select the relevant folder through Android\'s file or folder selection system.';

  @override
  String get privacySection2Paragraph2 =>
      'This access is necessary for StatusMonkey\'s main functionality: displaying available WhatsApp status media so that you can view and save content to your device.';

  @override
  String get privacySection2Paragraph3 =>
      'Depending on your device, Android version, and installed WhatsApp applications, StatusMonkey may support WhatsApp and WhatsApp Business status folders.';

  @override
  String get privacySection3 => '3. How StatusMonkey Uses Accessed Media';

  @override
  String get privacySection3Paragraph1 =>
      'StatusMonkey uses the status photos and videos it accesses to provide the App\'s features, including:';

  @override
  String get privacyBulletDisplayStatuses =>
      'Displaying available status photos and videos.';

  @override
  String get privacyBulletViewStatuses => 'Allowing you to view status media.';

  @override
  String get privacyBulletSaveStatuses =>
      'Allowing you to save selected status media.';

  @override
  String get privacyBulletViewSaved =>
      'Allowing you to view media saved through the App.';

  @override
  String get privacyBulletShareMedia =>
      'Allowing you to use supported sharing or opening functions on your device.';

  @override
  String get privacySection3Paragraph2 =>
      'StatusMonkey does not upload your status photos or videos to its rewards server. For rewards qualification, the App may send a content hash and metadata about a successfully saved status. This metadata is separate from the photo or video itself.';

  @override
  String get privacySection4 =>
      '4. Information Processed for Rewards and Support';

  @override
  String get privacySection4Paragraph1 =>
      'Depending on the features you use and your eligibility, StatusMonkey processes the following rewards and support information. Advertising-related information is described separately in section 9:';

  @override
  String get privacyBulletName =>
      'Device information: the App sends your Android ID to our API, which derives a hashed device identifier for registration, authentication and fraud prevention. This identifier is pseudonymous, not anonymous.';

  @override
  String get privacyBulletPhone =>
      'Redemption information: the phone number and mobile network you select, the reward requested, transaction references, processing messages and delivery status. We also retain a phone-number hash, limited number details and its association with your rewards device to prevent the same number being reserved by different devices. Full destination numbers are also processed in redemption records.';

  @override
  String get privacyBulletEmail =>
      'Support information: if you contact us by email, we receive your email address and the information you include in your message.';

  @override
  String get privacyBulletWhatsAppCredentials =>
      'Referral information: your referral code, a referral code associated with your installation when available, the relationship between inviter and invitee, and referral qualification records.';

  @override
  String get privacyBulletWhatsAppMessages =>
      'Qualifying-save information: a content hash, media type, source application category, file size and activity timestamps. We use these records to evaluate task progress and detect duplicate saves.';

  @override
  String get privacyBulletWhatsAppContacts =>
      'Campaign information: offers joined, task progress, earned rewards, recurring eligibility and claim history.';

  @override
  String get privacyBulletPasswords =>
      'Authentication information: rewards device tokens are stored using the App\'s secure-storage mechanism, while token hashes and expiry information are maintained by our API.';

  @override
  String get privacyBulletPayment =>
      'Connection information: our servers and hosting infrastructure receive your IP address and technical request information when you contact the API. Operational logs may contain request timestamps and error information.';

  @override
  String get privacyBulletLocation =>
      'Approximate country: our API uses your public IP address and a server-side IP-country database to check regional rewards availability. This does not require GPS access and does not establish your nationality or exact location.';

  @override
  String get privacySection4Paragraph2 =>
      'StatusMonkey does not request your WhatsApp password, private chat messages, contacts, bank-card details or GPS location for these features. Providing a phone number is necessary when requesting delivery of a mobile-data reward. A name or email login is not required. Rewards device identification and advertising identifiers serve different purposes.';

  @override
  String get privacySection5 => '5. Local Storage and App Preferences';

  @override
  String get privacySection5Paragraph1 =>
      'StatusMonkey stores preferences on your device, including your selected language, onboarding status, selected WhatsApp source, folder organization and other feature settings.';

  @override
  String get privacySection5Paragraph2 =>
      'Rewards authentication tokens are stored using the App\'s secure-storage mechanism. The App may temporarily cache rewards availability and other information in memory to reduce repeated requests.';

  @override
  String get privacySection5Paragraph3 =>
      'Google advertising and consent components may store or access information on your device, including identifiers, consent status and privacy preferences, according to their configuration and applicable choices. Rewards authentication and server-side device records are separate from local preferences and can remain after uninstalling the App.';

  @override
  String get privacySection6 => '6. Saved Photos and Videos';

  @override
  String get privacySection6Paragraph1 =>
      'When you choose to save a photo or video using StatusMonkey, the resulting file is stored on your device according to the App\'s saving functionality and Android\'s storage system.';

  @override
  String get privacySection6Paragraph2 =>
      'StatusMonkey does not maintain a server-side copy of your saved status media as part of the App\'s normal operation.';

  @override
  String get privacySection6Paragraph3 =>
      'Files saved by you remain on your device until you choose to delete them using the available device, gallery, file-management, or App functionality.';

  @override
  String get privacySection7 => '7. Sharing Information With Third Parties';

  @override
  String get privacySection7Paragraph1 =>
      'StatusMonkey shares information where needed to operate features, deliver rewards, support advertising, manage privacy choices and protect against abuse. Google and applicable advertising partners process advertising and consent information as explained in section 9. Where a consent message is shown, it provides information about relevant purposes and participating partners.';

  @override
  String get privacySection7Paragraph2 =>
      'Our hosting providers process information needed to operate the API and its storage. When you claim mobile data, relevant details, including the destination phone number, network, selected bundle and transaction reference, are sent to VTpass and relevant fulfilment providers or mobile networks to process delivery and check its status.';

  @override
  String get privacySection7Paragraph3 =>
      'If you use Android\'s sharing features, the media, app link or referral link you choose to share is passed to the application or service you select. Referral links contain a referral code. External applications and services handle information under their own policies. Information may also be disclosed where necessary to comply with applicable legal obligations or valid legal requests.';

  @override
  String get privacySection8 => '8. Third-Party Services and Country Detection';

  @override
  String get privacySection8Paragraph1 =>
      'StatusMonkey uses third-party software and services for Google Play installation attribution, app updates, API hosting, VTpass reward fulfilment, Google AdMob advertising and Google UMP privacy-choice management.';

  @override
  String get privacySection8Paragraph2 =>
      'Country detection for rewards uses a DB-IP database stored on our server. This lookup does not send each visitor\'s IP address to a DB-IP lookup API. It is separate from Google\'s advertising-related processing of IP addresses. IP Geolocation by DB-IP: https://db-ip.com. DB-IP Lite data is licensed under Creative Commons Attribution 4.0 International: https://creativecommons.org/licenses/by/4.0/. IP-country detection is approximate and does not establish nationality or exact physical location. VPNs, travel and network routing can affect results.';

  @override
  String get privacySection8Paragraph3 =>
      'Service providers may process information on infrastructure outside your country. Their involvement depends on the feature used, configuration and applicable choices. If additional services change our data practices, we will update this policy and any required disclosures.';

  @override
  String get privacySection9 => '9. Advertising and Privacy Choices';

  @override
  String get privacySection9Paragraph1 =>
      'Advertising-enabled versions of StatusMonkey display banner ads through Google AdMob to help support the App\'s operation and development. The Google Mobile Ads SDK collects and shares information for advertising, measurement, analytics and fraud prevention. Depending on configuration and available privacy choices, this can include IP addresses used to estimate approximate location; advertising identifiers, app set identifiers and other identifiers described in Google\'s SDK disclosures; app and advertising interactions such as launches, taps, impressions and video views; and diagnostic or performance information concerning the App and advertising SDK. StatusMonkey does not request GPS permission for its current banner-ad implementation. Advertising may be available inside and outside Nigeria, independently of rewards eligibility.';

  @override
  String get privacySection9Paragraph2 =>
      'StatusMonkey uses Google\'s User Messaging Platform to request and manage privacy choices where applicable, including relevant choices in the EEA, UK and Switzerland. Ads may be personalized, non-personalized or limited, or unavailable, depending on your choices, applicable requirements and Google\'s serving rules. Declining personalized advertising does not necessarily remove all ads or stop all processing needed for permitted advertising, measurement, security or fraud prevention. Where required, a privacy-options entry in Settings lets you reopen the form and change or withdraw applicable choices. Android also provides advertising-ID controls, depending on device and version. See Google\'s Privacy Policy: https://policies.google.com/privacy and information about partner apps: https://policies.google.com/technologies/partner-sites. Advertising controls are also available at https://myadcenter.google.com/. StatusMonkey campaign popups are separate from third-party ads. Current task-based rewards do not require viewing, clicking or interacting with advertisements.';

  @override
  String get privacySection10 => '10. Data Security';

  @override
  String get privacySection10Paragraph1 =>
      'We use access controls, device authentication and hashed identifiers to help protect rewards information. Hashed identifiers and phone-number hashes remain subject to privacy protections; hashing does not make them anonymous.';

  @override
  String get privacySection10Paragraph2 =>
      'Status photos and videos are processed locally rather than uploaded to the rewards API. The hosted rewards API uses HTTPS. Google\'s Mobile Ads SDK uses encrypted transport for the data it transmits. Local development and sandbox testing are separate from public production operation.';

  @override
  String get privacySection10Paragraph3 =>
      'However, no electronic storage system or method of transmission can be guaranteed to be completely secure. You should also use the security features provided by your Android device to protect your files and information.';

  @override
  String get privacySection11 =>
      '11. Data Retention, Deletion and Your Choices';

  @override
  String get privacySection11Paragraph1 =>
      'Although StatusMonkey does not require a username or password, it maintains server-side rewards device profiles and related participation records. These records support task progress, referral qualification, reward delivery, support and fraud prevention.';

  @override
  String get privacySection11Paragraph2 =>
      'Uninstalling StatusMonkey or clearing its data may remove local preferences and authentication information, depending on Android and backup settings. It does not automatically delete server-side rewards records or make a previously recognized device eligible as a new referral.';

  @override
  String get privacySection11Paragraph3 =>
      'Saved photos and videos remain on your device until deleted using StatusMonkey, your gallery or file-management tools. You can request access to, correction of or deletion of information we hold about your rewards device or transactions by contacting iszifyaws@gmail.com. We consider requests and other applicable privacy rights under the laws that apply to you. We may need limited information to verify that a request concerns your device or transactions. Do not send passwords or authentication tokens.';

  @override
  String get privacySection11Paragraph4 =>
      'We retain rewards information while needed to administer participation, resolve claims, prevent abuse and meet applicable legal obligations. Limited transaction records, identifiers or phone-number reservations may need to be retained for these purposes; we will explain relevant reasons when responding to a request. Information should not be retained longer than necessary. Google and other providers handle their own records under their policies. A request to StatusMonkey does not automatically delete information held independently by those providers. Use their privacy controls or request procedures where applicable. Changing advertising consent does not automatically delete earlier records.';

  @override
  String get privacySection12 => '12. Children\'s Privacy';

  @override
  String get privacySection12Paragraph1 =>
      'StatusMonkey is not specifically designed for children.';

  @override
  String get privacySection12Paragraph2 =>
      'Depending on the app version and available features, processing may include rewards identifiers, activity information and advertising-related data. If you believe information about a child has been collected inappropriately, contact iszifyaws@gmail.com so we can investigate and take appropriate action.';

  @override
  String get privacySection13 => '13. WhatsApp and Meta Disclaimer';

  @override
  String get privacySection13Paragraph1 =>
      'StatusMonkey is an independent application and is not affiliated with, endorsed by, sponsored by, or officially connected with WhatsApp or Meta Platforms, Inc.';

  @override
  String get privacySection13Paragraph2 =>
      '\"WhatsApp\" and related names, trademarks, and logos belong to their respective owners.';

  @override
  String get privacySection13Paragraph3 =>
      'StatusMonkey is a third-party utility intended to help users manage and save status media that they are authorized to access and save.';

  @override
  String get privacySection14 =>
      '14. Your Responsibility Regarding Saved Content';

  @override
  String get privacySection14Paragraph1 =>
      'StatusMonkey provides tools for saving media that is accessible to you on your device.';

  @override
  String get privacySection14Paragraph2 =>
      'You are responsible for ensuring that you have the appropriate rights, permissions, or authorization to save, copy, share, or otherwise use any photo, video, or other content you access through the App.';

  @override
  String get privacySection14Paragraph3 =>
      'You should respect the privacy, copyright, intellectual property, and other legal rights of content creators and other individuals.';

  @override
  String get privacySection15 => '15. Changes to This Privacy Policy';

  @override
  String get privacySection15Paragraph1 =>
      'This Privacy Policy may be updated from time to time to reflect changes to StatusMonkey, applicable requirements, services or data practices.';

  @override
  String get privacySection15Paragraph2 =>
      'When changes are made, the \"Last updated\" date at the top of this page will be updated. Additional notice or consent will be provided where required.';

  @override
  String get privacySection15Paragraph3 =>
      'You are encouraged to review this Privacy Policy periodically to stay informed about how StatusMonkey handles information.';

  @override
  String get privacySection16 => '16. Contact';

  @override
  String get privacySection16Paragraph1 =>
      'For questions, concerns or requests about this Privacy Policy or StatusMonkey\'s privacy practices, contact Iszy_Man — StatusMonkey at iszifyaws@gmail.com:';

  @override
  String get privacyCopyright => '© 2026 Iszy_Man. All rights reserved.';

  @override
  String get privacyDisclaimer =>
      'StatusMonkey is an independent application and is not affiliated with WhatsApp or Meta Platforms, Inc.';

  @override
  String get termsConditionsTitle => 'Terms & Conditions';

  @override
  String get termsConditionsDocumentTitle => 'StatusMonkey Terms & Conditions';

  @override
  String get termsConditionsLastUpdated => 'Last updated: November 21, 2026';

  @override
  String get termsConditionsIntro =>
      'Please read these Terms & Conditions before using StatusMonkey. They cover status saving, folder organization, sharing, reposting and advertising. The StatusMonkey Rewards Program is not available in every app version. The rewards-related sections apply only when rewards features are enabled and an applicable offer is available. Versions with rewards disabled do not perform rewards registration, eligibility checks or qualifying-activity reporting. Saving or sharing statuses while rewards are disabled does not earn rewards or accumulate progress for future offers. Where rewards are available, each offer has its own requirements, deadlines and reward details displayed in the App. Reward participation is optional.';

  @override
  String get termsConditionsSection1Title => 'Acceptance of These Terms';

  @override
  String get termsConditionsSection1Paragraph1 =>
      'These Terms & Conditions (\"Terms\") govern your use of the StatusMonkey mobile application, provided by Iszy_Man (\"StatusMonkey\", \"the App\", \"we\" or \"us\").';

  @override
  String get termsConditionsSection1Paragraph2 =>
      'By using StatusMonkey, you agree to these Terms to the extent permitted by applicable law and subject to any required agreement process. Before joining a reward offer, review its requirements, eligibility rules, deadlines and available reward packages.';

  @override
  String get termsConditionsSection1Paragraph3 =>
      'If you do not agree to these Terms, you should not use the App. Participation in reward offers is optional and is not required to use the core status-saving features.';

  @override
  String get termsConditionsSection2Title => 'Description of the App';

  @override
  String get termsConditionsSection2Paragraph1 =>
      'StatusMonkey helps you view, save, organize and share supported WhatsApp and WhatsApp Business status photos and videos accessible on your Android device. Eligible users may also earn mobile-data rewards through the StatusMonkey Rewards Program by completing the requirements of available offers.';

  @override
  String get termsConditionsSection2Paragraph2 =>
      'StatusMonkey does not provide WhatsApp accounts, messaging services or account-management services. Installing the App, sharing a referral link or viewing an offer does not automatically earn a reward. Rewards require the applicable conditions to be verified by the rewards service.';

  @override
  String get termsConditionsSection3Title =>
      'Eligibility and Regional Availability';

  @override
  String get termsConditionsSection3Paragraph1 =>
      'You are responsible for ensuring that your use of StatusMonkey is permitted by applicable laws. When rewards features are enabled, mobile-data reward offers are limited to eligible users in Nigeria. Rewards-enabled versions use an approximate IP-country check to determine regional availability. Your selected language does not determine your country or eligibility. Advertising is separate from reward eligibility and may be available outside Nigeria.';

  @override
  String get termsConditionsSection3Paragraph2 =>
      'Each offer may have additional audience restrictions, enrollment deadlines, task deadlines, participant limits and funding limits. Availability may change, and seeing an announcement does not guarantee that you can join. IP-country results may be inaccurate or affected by network routing. Contact support if you believe you have been incorrectly excluded. Do not participate where prohibited by applicable law.';

  @override
  String get termsConditionsSection4Title => 'Proper Use and Fraud Prevention';

  @override
  String get termsConditionsSection4Paragraph1 =>
      'Use StatusMonkey only for lawful purposes and in accordance with these Terms and the requirements of each offer. Use genuine activity and provide accurate redemption information.';

  @override
  String get termsConditionsSection4Paragraph2 => 'You must not:';

  @override
  String get termsConditionsSection4Bullet1 =>
      'Violate applicable laws or regulations, or use the App to encourage unlawful activity.';

  @override
  String get termsConditionsSection4Bullet2 =>
      'Infringe another person\'s copyright, trademark, privacy, publicity, intellectual property or other rights.';

  @override
  String get termsConditionsSection4Bullet3 =>
      'Save, copy, distribute or use content without the necessary permission or authorization.';

  @override
  String get termsConditionsSection4Bullet4 =>
      'Harass, threaten, impersonate or harm another person, or submit a phone number you are not authorized to use.';

  @override
  String get termsConditionsSection4Bullet5 =>
      'Interfere with, damage or disrupt the App or its supporting systems, misuse authentication tokens, or attempt to bypass device, campaign or phone-number ownership restrictions. Reverse engineering restrictions apply only to the extent permitted by applicable law.';

  @override
  String get termsConditionsSection4Bullet6 =>
      'Fabricate devices, referrals or save activity; submit manipulated records; claim multiple rewards for the same qualifying action; use self-referrals or other fraudulent methods; or generate artificial advertising impressions or clicks. Rewards do not require ratings or reviews, and you must not offer rewards on our behalf for ratings or reviews. Do not automate ad interactions or encourage others to manipulate advertising revenue.';

  @override
  String get termsConditionsSection5Title => 'Responsibility for Saved Content';

  @override
  String get termsConditionsSection5Paragraph1 =>
      'StatusMonkey does not determine whether you have permission to save, copy, share, publish or otherwise use a particular photo or video.';

  @override
  String get termsConditionsSection5Paragraph2 =>
      'You are responsible for obtaining the rights or permissions needed to use content accessed through StatusMonkey. The existence of a reward task does not grant permission to use someone else\'s content.';

  @override
  String get termsConditionsSection5Paragraph3 =>
      'You remain responsible for how you use saved content. Save or share only content that you are authorized to use.';

  @override
  String get termsConditionsSection5Paragraph4 =>
      'Respect the privacy, rights and wishes of content creators, owners and people represented in the content.';

  @override
  String get termsConditionsSection6Title => 'WhatsApp and Meta Disclaimer';

  @override
  String get termsConditionsSection6Paragraph1 =>
      'StatusMonkey is an independent third-party application.';

  @override
  String get termsConditionsSection6Paragraph2 =>
      'StatusMonkey and its reward offers are not affiliated with, endorsed by, sponsored by or officially connected with WhatsApp or Meta Platforms, Inc.';

  @override
  String get termsConditionsSection6Paragraph3 =>
      'WhatsApp, Meta and their respective names, trademarks, logos and related intellectual property belong to their respective owners.';

  @override
  String get termsConditionsSection6Paragraph4 =>
      'StatusMonkey does not claim ownership of WhatsApp or Meta\'s trademarks or intellectual property.';

  @override
  String get termsConditionsSection7Title => 'Privacy and Device-Based Records';

  @override
  String get termsConditionsSection7Paragraph1 =>
      'Our Privacy Policy explains local media processing, rewards device identifiers, referral attribution, qualifying-save metadata, IP-country checks, redemption information, advertising information, privacy choices and support correspondence.';

  @override
  String get termsConditionsSection7Paragraph2 =>
      'StatusMonkey does not require a conventional username or password. In versions with rewards enabled, rewards use server-side device records, and registration may begin automatically for eligible users before joining an offer. Versions with rewards disabled do not perform rewards registration, eligibility checks or qualifying-activity reporting. If records were created through earlier use of rewards-enabled versions, disabling rewards or uninstalling the App does not automatically delete those records or make a previously recognized device eligible as a new referral. See the Privacy Policy for retention and deletion requests.';

  @override
  String get termsConditionsSection8Title => 'Permissions and Connectivity';

  @override
  String get termsConditionsSection8Paragraph1 =>
      'StatusMonkey requests the file or folder access needed to display and save supported status media. You control those permissions through Android.';

  @override
  String get termsConditionsSection8Paragraph2 =>
      'Rewards and advertising require network connectivity. Reward availability, enrollment, qualification and claims require a working connection to the rewards service. Saving a file locally does not prove that a qualifying-save request was received or accepted by the server.';

  @override
  String get termsConditionsSection8Paragraph3 =>
      'If required access is denied or a network request fails, the affected feature may not work. Check your task progress after connectivity is restored. Activity that the service did not accept is not guaranteed to be credited retroactively.';

  @override
  String get termsConditionsSection9Title => 'Saved Files';

  @override
  String get termsConditionsSection9Paragraph1 =>
      'Photos and videos saved through StatusMonkey are stored on your device. The rewards service uses qualifying-save metadata rather than storing a copy of your status media.';

  @override
  String get termsConditionsSection9Paragraph2 =>
      'You are responsible for managing, protecting, backing up and deleting saved files. Keep your device and access to your rewards information secure.';

  @override
  String get termsConditionsSection9Paragraph3 =>
      'To the extent permitted by applicable law, we are not responsible for files you delete, move, overwrite, lose or otherwise make inaccessible. Deleting a local file does not automatically delete related server-side activity records.';

  @override
  String get termsConditionsSection10Title => 'StatusMonkey Rewards Program';

  @override
  String get termsConditionsSection10Paragraph1 =>
      'The StatusMonkey Rewards Program allows eligible users in Nigeria to earn mobile-data rewards by completing available tasks. Tasks may include saving a specified number of unique statuses or referring new users who complete the displayed qualification requirements. Join the offer where enrollment is required and complete its conditions within the stated period. Required save counts, accepted media types, sources and reward packages depend on the offer. Duplicate content hashes do not count as additional unique saves. A reward is earned only after server verification. Current task-based rewards do not require viewing, clicking or interacting with advertisements. Ordinary banner ads are separate from campaign tasks.';

  @override
  String get termsConditionsSection10Paragraph2 =>
      'For referral tasks, the new invitee must be attributed to the inviter and complete the offer\'s required qualifying activity. Sharing a link or installing the App alone does not complete the task. Accepted attribution cannot be replaced by another inviter, and reinstalling on a previously recognized device does not create another qualifying referral. Recurring tasks become available according to the eligibility information displayed in the App; time passing alone does not award a reward. Only the current eligible cycle\'s target number of qualified referrals can be credited. Excess referrals are not queued or carried into later cycles.';

  @override
  String get termsConditionsSection11Title => 'Claiming Data Rewards';

  @override
  String get termsConditionsSection11Paragraph1 =>
      'Claim an earned reward using a supported mobile network and a phone number you are authorized to use. Review the destination, actual network-specific package and validity before submitting. One device may redeem different rewards to multiple numbers on supported networks, including MTN, Airtel and Glo where the offer supports them. Each reserved number is exclusive to that rewards device and cannot be used by another device, even under a different network. Reusing a reserved number is subject to the system\'s network and destination rules. Once a claim is submitted, that transaction\'s destination is locked. A different earned reward may use another eligible number reserved to the same device.';

  @override
  String get termsConditionsSection11Paragraph2 =>
      'Earning a reward, submitting a claim and receiving mobile data are separate stages. Delivery may be pending, processing, under review, delivered or unsuccessful. A timeout does not prove failure. Check the existing transaction or contact support before attempting another claim. Delivery depends on verification, VTpass and the relevant mobile network. No fixed delivery time is promised unless the offer states one. The program provides mobile-data packages, not cash payouts.';

  @override
  String get termsConditionsSection12Title =>
      'Advertising and Third-Party Services';

  @override
  String get termsConditionsSection12Paragraph1 =>
      'StatusMonkey uses or interacts with Android, Google Play, Google AdMob, Google\'s User Messaging Platform, hosting providers, VTpass and relevant mobile networks. Advertising-enabled versions may display third-party ads inside and outside Nigeria. Advertising data practices and privacy choices are explained in the Privacy Policy. Reward packages may differ by network and may have provider-specific restrictions.';

  @override
  String get termsConditionsSection12Paragraph2 =>
      'Third-party services and advertiser destinations have their own terms and privacy policies. An ad does not mean StatusMonkey endorses the advertiser or its claims. Review the destination\'s terms before providing information or making a purchase. Third-party outages or restrictions can affect functionality or delivery. Contact StatusMonkey support for unresolved reward claims. Third-party involvement does not remove obligations or consumer rights that cannot lawfully be excluded.';

  @override
  String get termsConditionsSection13Title => 'Intellectual Property';

  @override
  String get termsConditionsSection13Paragraph1 =>
      'Unless otherwise stated, StatusMonkey\'s original software, design, branding, interface, graphics, text and other original materials are protected by applicable intellectual property laws.';

  @override
  String get termsConditionsSection13Paragraph2 =>
      'You may not reproduce, modify, distribute, sell, sublicense or commercially exploit the App or its original components except as permitted by applicable law or the relevant rights holder. This does not restrict rights you already hold in your own content.';

  @override
  String get termsConditionsSection14Title =>
      'Service Availability and Changes';

  @override
  String get termsConditionsSection14Paragraph1 =>
      'To the extent permitted by applicable law, StatusMonkey is provided on an \"as is\" and \"as available\" basis. Interruptions, errors, delays and compatibility problems may occur.';

  @override
  String get termsConditionsSection14Paragraph2 =>
      'Android or WhatsApp updates, device settings, storage limitations, connectivity, hosting outages and provider changes can affect functionality. We may modify, pause or discontinue features and future offers for technical, operational, security or legal reasons.';

  @override
  String get termsConditionsSection14Paragraph3 =>
      'Material changes affecting existing participants\' obligations or earned rewards should be communicated and handled fairly, subject to applicable law. General availability limitations do not automatically cancel legitimate earned rewards. Contact support about unresolved qualification or delivery issues.';

  @override
  String get termsConditionsSection15Title => 'Limitation of Liability';

  @override
  String get termsConditionsSection15Paragraph1 =>
      'To the extent permitted by applicable law, we are not liable for indirect, incidental, special or consequential losses arising from use of StatusMonkey.';

  @override
  String get termsConditionsSection15Paragraph2 =>
      'Where legally permitted, this may include loss of files, loss of data, lost profits or interruptions caused by device problems, connectivity or third-party services. These limitations do not override specific obligations that apply to a legitimate reward claim.';

  @override
  String get termsConditionsSection15Paragraph3 =>
      'Nothing in these Terms excludes or limits liability, remedies or consumer rights that cannot lawfully be excluded or limited.';

  @override
  String get termsConditionsSection16Title =>
      'Restrictions, Review and Ending Use';

  @override
  String get termsConditionsSection16Paragraph1 =>
      'You may stop using StatusMonkey at any time. Uninstalling does not automatically delete server-side records, cancel a submitted transaction or reset referral eligibility. Contact support about existing claims or data-deletion requests.';

  @override
  String get termsConditionsSection16Paragraph2 =>
      'We may restrict participation or hold affected rewards for review where there is evidence of fraud, abuse, security risk or failure to meet an offer\'s conditions. Contact support if you believe a restriction or qualification decision is incorrect. Restrictions must be handled consistently with applicable law.';

  @override
  String get termsConditionsSection17Title => 'Changes to These Terms';

  @override
  String get termsConditionsSection17Paragraph1 =>
      'We may update these Terms when features, reward rules, service arrangements or applicable requirements change.';

  @override
  String get termsConditionsSection17Paragraph2 =>
      'We will update the date shown above when these Terms change and provide additional notice or obtain agreement where required.';

  @override
  String get termsConditionsSection17Paragraph3 =>
      'Changes will apply subject to applicable law and any required notice. They do not automatically remove existing rights or permit unfair retrospective changes to completed reward requirements.';

  @override
  String get termsConditionsSection18Title =>
      'Applicable Law and Consumer Rights';

  @override
  String get termsConditionsSection18Paragraph1 =>
      'These Terms are subject to applicable law, including mandatory laws governing the services and your use of them.';

  @override
  String get termsConditionsSection18Paragraph2 =>
      'Nothing in these Terms removes rights or remedies provided by mandatory consumer protection laws or other applicable legal requirements.';

  @override
  String get termsConditionsSection19Title => 'Contact and Reward Support';

  @override
  String get termsConditionsSection19Paragraph1 =>
      'For questions about these Terms, eligibility, task progress, reward delivery or a review decision, contact us below. Include the relevant offer and reward or transaction reference where available. Do not send passwords or authentication tokens.';

  @override
  String get termsConditionsContactName => 'Iszy_Man';

  @override
  String get termsConditionsContactEmail => 'iszifyaws@gmail.com';

  @override
  String get termsConditionsCopyright =>
      '© 2026 Iszy_Man. All rights reserved.';

  @override
  String get termsConditionsFooterDisclaimer =>
      'StatusMonkey is an independent application. Its services and reward offers are not affiliated with WhatsApp or Meta Platforms, Inc.';

  @override
  String get status => 'Status';

  @override
  String get alreadySavedToGallery => 'Already saved to your gallery.';

  @override
  String get savedToGallery => 'Saved to your gallery.';

  @override
  String get unableToSaveStatus => 'Unable to save status.';

  @override
  String unableToSaveStatusWithError(Object error) {
    return 'Unable to save status: $error';
  }

  @override
  String get unableToShareStatus => 'Unable to share status.';

  @override
  String unableToShareStatusWithError(Object error) {
    return 'Unable to share status: $error';
  }

  @override
  String get videoFileDoesNotExist => 'Video file does not exist.';

  @override
  String get videoFileIsEmpty => 'Video file is empty.';

  @override
  String get unableToPlayVideo => 'Unable to play video.';

  @override
  String get saving => 'Saving...';

  @override
  String get download => 'Download';

  @override
  String get sharing => 'Sharing...';

  @override
  String get share => 'Share';

  @override
  String saveSourceStatusTitle(Object sourceName) {
    return 'To Save $sourceName\nStatus Videos & Photos';
  }

  @override
  String get allowAccessToStatusesFolder =>
      'You need to Allow access to the\n\".Statuses\" folder';

  @override
  String get allowAccessButton => 'Allow Access 👈';

  @override
  String get repost => 'Repost';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get setupFolderInstructions =>
      '**Steps to Set Up Status Access**\n\n• Choose your app below\n• Next click **Use this folder**\n• Then tap **Allow** to view statuses.';

  @override
  String get folderTab => 'Folders';

  @override
  String get folderNew => 'New folder';

  @override
  String get folderRename => 'Rename folder';

  @override
  String get folderName => 'Folder name';

  @override
  String get folderCreate => 'Create';

  @override
  String get folderDuplicateName => 'A folder with this name already exists.';

  @override
  String get folderNameInvalid => 'Enter a name between 1 and 40 characters.';

  @override
  String get folderOperationFailed =>
      'Could not update folders. Please try again.';

  @override
  String get folderMoveTo => 'Move to folder';

  @override
  String get folderNoFolder => 'No folder';

  @override
  String get folderKeepInAll => 'Keep in Photos and Videos without a folder';

  @override
  String folderItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get folderOptions => 'Options';

  @override
  String get folderSelect => 'Select';

  @override
  String get folderDelete => 'Delete folder';

  @override
  String folderDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get folderDeleteExplanation =>
      'Your photos and videos will stay in Photos and Videos. Only this folder will be removed.';

  @override
  String get folderItemsMoved => 'Folder updated.';

  @override
  String get folderEmptyList =>
      'Create your first folder to organize saved photos and videos.';

  @override
  String folderSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get folderSelectAll => 'Select all';

  @override
  String get folderMove => 'Move';

  @override
  String get folderNoItems => 'No saved items here yet';

  @override
  String get folderAddHint =>
      'In Saved, select photos or videos and choose Move to folder.';

  @override
  String get folderSaveHint => 'Statuses you save will appear here.';

  @override
  String get folderRetry => 'Try again';

  @override
  String get folderLoadFailed =>
      'Could not load saved media or folders. Please try again.';

  @override
  String get folderOpenFailed =>
      'Could not open this saved item. Refresh and try again.';

  @override
  String get folderStatusSaved => 'Status saved';

  @override
  String get folderAddTo => 'Add to folder';

  @override
  String folderMovedSuccess(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count statuses moved to “$name” successfully.',
      one: 'Status moved to “$name” successfully.',
    );
    return '$_temp0';
  }

  @override
  String get shareApp => 'Share app';

  @override
  String get shareAppSubtitle => 'Let your friends discover StatusMonkey';

  @override
  String get shareAppTitle => 'Share StatusMonkey';

  @override
  String get shareAppSubject => 'Try StatusMonkey';

  @override
  String get shareAppMessage =>
      'Save, organize and share WhatsApp status photos and videos with StatusMonkey. Supports WhatsApp and WhatsApp Business.\n\nGet it on Google Play:';

  @override
  String get shareAppError =>
      'Could not open sharing options. Please try again.';

  @override
  String get videoEditor => 'Editor';

  @override
  String get videoEditorTitle => 'Video Editor';

  @override
  String get videoEditorTrim => 'Trim';

  @override
  String get videoEditorPause => 'Pause preview';

  @override
  String get videoEditorPreview => 'Play selection';

  @override
  String get videoEditorSave => 'Save Video';

  @override
  String get videoEditorError =>
      'Could not process this video. Please try again.';

  @override
  String get videoEditorFilters => 'Filters';

  @override
  String get videoEditorText => 'Text';

  @override
  String get videoEditorAddText => 'Add text';

  @override
  String get videoEditorOriginal => 'Original';

  @override
  String get videoEditorWarm => 'Warm';

  @override
  String get videoEditorMonochrome => 'B&W';

  @override
  String get videoEditorFont => 'Font';

  @override
  String get videoEditorColor => 'Color';

  @override
  String get videoEditorClassic => 'Classic';

  @override
  String get videoEditorSerif => 'Serif';

  @override
  String get videoEditorMono => 'Mono';

  @override
  String get videoEditorWhite => 'White';

  @override
  String get videoEditorMint => 'Mint';

  @override
  String get videoEditorYellow => 'Yellow';

  @override
  String get videoEditorCoral => 'Coral';

  @override
  String get videoEditorBlue => 'Blue';

  @override
  String get videoEditorShareOptions => 'Share options';

  @override
  String get videoEditorPreparing => 'Preparing video…';

  @override
  String get videoEditorBold => 'Bold';

  @override
  String get videoEditorDragText => 'Drag the text to move it';

  @override
  String get videoEditorCaptionHint => 'Add text or emoji';

  @override
  String get videoEditorSize => 'Size';

  @override
  String get videoEditorMoreFonts => 'More fonts';

  @override
  String get videoEditorMoreColors => 'More colors';

  @override
  String get videoEditorCondensed => 'Condensed';

  @override
  String get videoEditorLight => 'Light';

  @override
  String get videoEditorScript => 'Script';

  @override
  String get videoEditorMute => 'Mute video';

  @override
  String get videoEditorUnmute => 'Unmute video';

  @override
  String get videoEditorMuted => 'Video muted';

  @override
  String get videoEditorSoundRestored => 'Sound restored';

  @override
  String get videoEditorFilterCool => 'Cool';

  @override
  String get videoEditorFilterRose => 'Rose';

  @override
  String get videoEditorFilterDusk => 'Dusk';
}
