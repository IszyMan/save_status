// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'StatusMonkey';

  @override
  String get chooseLanguage => 'अपनी भाषा चुनें';

  @override
  String get selectPreferredLanguage => 'अपनी पसंद की भाषा चुनें';

  @override
  String get continueButton => 'आगे बढ़ें';

  @override
  String get allowAccess => 'ऐक्सेस दें';

  @override
  String get statuses => 'स्टेटस';

  @override
  String get saved => 'सेव किए गए';

  @override
  String get savedStatusesTitle => 'सेव किए गए स्टेटस';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get language => 'भाषा';

  @override
  String get generalSettings => 'सामान्य सेटिंग्स';

  @override
  String get manageWhatsAppStatusSources =>
      'अपनी ऐप प्राथमिकताएँ और सेटिंग्स प्रबंधित करें।';

  @override
  String get openWhatsApp => 'WhatsApp खोलें';

  @override
  String get returnDirectlyToWhatsApp => 'सीधे WhatsApp पर वापस जाएँ';

  @override
  String get howToUseStatusly => 'StatusMonkey का उपयोग कैसे करें';

  @override
  String get learnHowToViewAndSaveStatuses => 'स्टेटस देखना और सेव करना सीखें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get learnHowStatuslyHandlesInformation =>
      'जानें कि StatusMonkey आपकी जानकारी का उपयोग कैसे करता है';

  @override
  String get termsAndConditions => 'नियम और शर्तें';

  @override
  String get readTermsForUsingStatusly =>
      'StatusMonkey का उपयोग करने के नियम पढ़ें';

  @override
  String get contactSupport => 'सहायता के लिए संपर्क करें';

  @override
  String get getHelpWithStatusly => 'StatusMonkey से जुड़ी सहायता पाएँ';

  @override
  String get statusAccessIsConfigured => 'स्टेटस का ऐक्सेस सेट हो गया है';

  @override
  String get statusFolderNeedsConfiguration =>
      'स्टेटस फ़ोल्डर का ऐक्सेस सेट करना ज़रूरी है';

  @override
  String get noEmailAppFound => 'इस डिवाइस पर कोई ईमेल ऐप नहीं मिला।';

  @override
  String get unableToOpenEmail => 'आपका ईमेल ऐप नहीं खुल सका।';

  @override
  String get onboardingDescription =>
      'WhatsApp स्टेटस की फ़ोटो और वीडियो सेव करें।';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get byContinuingYouAcknowledgeOur =>
      'आगे बढ़कर आप हमारी इन नीतियों को स्वीकार करते हैं:';

  @override
  String get and => 'और';

  @override
  String get saveStatus => 'स्टेटस सेव करें';

  @override
  String get savePhotosAndVideosFromWhatsAppStatuses =>
      'अपने WhatsApp स्टेटस की फ़ोटो और वीडियो सेव करें।';

  @override
  String get statusAccessIsReady => 'स्टेटस का ऐक्सेस तैयार है';

  @override
  String get setUpStatusAccess => 'स्टेटस का ऐक्सेस सेट करें';

  @override
  String get whatsappNotFound => 'WhatsApp नहीं मिला';

  @override
  String get installWhatsAppOrBusinessToUseStatusly =>
      'StatusMonkey का उपयोग करने के लिए WhatsApp या WhatsApp Business इंस्टॉल करें।';

  @override
  String get noVideosFound => 'कोई वीडियो नहीं मिला';

  @override
  String get noImagesFound => 'कोई फ़ोटो नहीं मिली';

  @override
  String get videoStatusesWillAppearHere =>
      'वीडियो स्टेटस यहाँ दिखाई देंगे। अगर कोई वीडियो दिखाई नहीं दे रहा है, तो उसे WhatsApp या WhatsApp Business में शुरू से अंत तक देखने की कोशिश करें। फिर यहाँ वापस आकर रीफ़्रेश करें।';

  @override
  String get imageStatusesWillAppearHere => 'फ़ोटो स्टेटस यहाँ दिखाई देंगे।';

  @override
  String get noSavedVideos => 'कोई वीडियो सेव नहीं है';

  @override
  String get noSavedImages => 'कोई फ़ोटो सेव नहीं है';

  @override
  String get videosYouSaveWillAppearHere =>
      'आपके सेव किए गए वीडियो यहाँ दिखाई देंगे।';

  @override
  String get imagesYouSaveWillAppearHere =>
      'आपकी सेव की गई फ़ोटो यहाँ दिखाई देंगी।';

  @override
  String get howToSaveAStatus => 'स्टेटस कैसे सेव करें';

  @override
  String viewAStatusOn(Object sourceName) {
    return '$sourceName पर स्टेटस देखें';
  }

  @override
  String get openSaveStatusly => 'StatusMonkey खोलें';

  @override
  String get returnToSaveStatuslyAfterViewing =>
      'स्टेटस देखने के बाद StatusMonkey पर वापस आएँ।';

  @override
  String get saveOrDownloadTheStatus => 'स्टेटस सेव या डाउनलोड करें';

  @override
  String get viewedStatusWillAppearHere =>
      'आपने जो स्टेटस देखा है, वह यहाँ दिखाई देगा। उसे खोलें और सेव या डाउनलोड पर टैप करें।';

  @override
  String openSource(Object sourceName) {
    return '$sourceName खोलें';
  }

  @override
  String get exitStatusly => 'StatusMonkey बंद करें?';

  @override
  String get areYouSureYouWantToCloseTheApp =>
      'क्या आप वाकई ऐप बंद करना चाहते हैं?';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get exit => 'बंद करें';

  @override
  String get unableToOpenWhatsApp => 'WhatsApp नहीं खुल सका।';

  @override
  String sourceNotInstalled(Object sourceName) {
    return '$sourceName इंस्टॉल नहीं है।';
  }

  @override
  String sourceStatusAccessReady(Object sourceName) {
    return '$sourceName के स्टेटस का ऐक्सेस तैयार है।';
  }

  @override
  String get pleaseSelectStatusesFolder => 'कृपया .Statuses फ़ोल्डर चुनें।';

  @override
  String unableToSetUpStatusAccess(Object error) {
    return 'स्टेटस का ऐक्सेस सेट नहीं हो सका: $error';
  }

  @override
  String unableToOpenStatus(Object error) {
    return 'स्टेटस नहीं खुल सका: $error';
  }

  @override
  String get openWhatsAppTooltip => 'WhatsApp खोलें';

  @override
  String openSourceAndViewStatus(Object sourceName) {
    return '$sourceName खोलें और वह फ़ोटो या वीडियो स्टेटस देखें जिसे आप सेव करना चाहते हैं।';
  }

  @override
  String get images => 'फ़ोटो';

  @override
  String get videos => 'वीडियो';

  @override
  String get statusPhotosAndVideoDownloader =>
      'स्टेटस फ़ोटो और वीडियो डाउनलोडर';

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get howToUseDescription =>
      'WhatsApp स्टेटस की फ़ोटो और वीडियो सीधे अपने डिवाइस पर सेव करें।';

  @override
  String get howToUseStep1Title => 'WhatsApp चुनें';

  @override
  String get howToUseStep1Description =>
      'जिस ऐप के स्टेटस आप देखना चाहते हैं, उसके अनुसार WhatsApp या WhatsApp Business चुनें।';

  @override
  String get howToUseStep2Title => 'StatusMonkey को स्टेटस का ऐक्सेस दें';

  @override
  String get howToUseStep2Description =>
      'Android आपसे चुने गए WhatsApp स्टेटस फ़ोल्डर का ऐक्सेस StatusMonkey को देने के लिए कहेगा। Android के निर्देशों का पालन करें और फ़ोल्डर के चयन की पुष्टि करें।';

  @override
  String get howToUseStep3Title => 'उपलब्ध स्टेटस देखें';

  @override
  String get howToUseStep3Description =>
      'ऐक्सेस सेट होने के बाद, StatusMonkey स्टेटस टैब में उपलब्ध स्टेटस फ़ोटो और वीडियो दिखाता है।';

  @override
  String get howToUseStep4Title => 'स्टेटस खोलें';

  @override
  String get howToUseStep4Description =>
      'किसी फ़ोटो या वीडियो को देखने के लिए उस पर टैप करें। वीडियो सीधे StatusMonkey में चलाए जा सकते हैं।';

  @override
  String get howToUseStep5Title => 'स्टेटस सेव करें';

  @override
  String get howToUseStep5Description =>
      'स्टेटस देखते समय सेव विकल्प का उपयोग करके चुनी गई फ़ोटो या वीडियो को अपने डिवाइस पर सेव करें।';

  @override
  String get howToUseStep6Title => 'सेव की गई फ़ोटो और वीडियो खोजें';

  @override
  String get howToUseStep6Description =>
      'सेव की गई फ़ोटो और वीडियो StatusMonkey के सेव किए गए टैब में उपलब्ध होती हैं। वे आपके डिवाइस पर भी सेव रहती हैं।';

  @override
  String get howToUseStep7Title => 'स्टेटस शेयर करें';

  @override
  String get howToUseStep7Description =>
      'अपने डिवाइस पर इंस्टॉल किए गए दूसरे ऐप्स के माध्यम से समर्थित फ़ोटो और वीडियो भेजने के लिए शेयर विकल्प का उपयोग करें।';

  @override
  String get howToUseUsefulTips => 'काम के सुझाव';

  @override
  String get howToUseTip1 =>
      'यदि आप WhatsApp और WhatsApp Business दोनों का उपयोग करते हैं, तो सेटिंग्स में जाकर दोनों स्रोतों का ऐक्सेस अलग-अलग सेट करें।';

  @override
  String get howToUseTip2 =>
      'StatusMonkey आपकी स्टेटस फ़ोटो या वीडियो को किसी StatusMonkey सर्वर पर अपलोड नहीं करता। समर्थित स्टेटस मीडिया आपके डिवाइस पर ही प्रोसेस किया जाता है।';

  @override
  String get howToUseTip3 =>
      'यदि कोई नया स्टेटस तुरंत दिखाई नहीं देता, तो स्टेटस टैब पर वापस जाएँ और सूची रीफ़्रेश करें।';

  @override
  String get howToUseTip4 =>
      'केवल वही स्टेटस मीडिया सेव या शेयर करें जिसके उपयोग की आपके पास उचित अनुमति हो।';

  @override
  String get howToUseNeedHelp => 'मदद चाहिए?';

  @override
  String get howToUseHelpDescription =>
      'यदि StatusMonkey का उपयोग करते समय आपको कोई समस्या आती है, तो सेटिंग्स स्क्रीन से सहायता के लिए संपर्क करें।';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get privacyPolicyHeading => 'StatusMonkey की गोपनीयता नीति';

  @override
  String get lastUpdated => 'अंतिम अपडेट: 17 नवंबर 2026';

  @override
  String get privacyPolicyIntro =>
      'StatusMonkey आपको WhatsApp और WhatsApp Business के स्टेटस फ़ोटो और वीडियो देखने, सहेजने, व्यवस्थित करने और साझा करने में मदद करता है। रिवॉर्ड हर ऐप संस्करण में उपलब्ध नहीं हैं। नीचे दिए गए रिवॉर्ड संबंधी अनुभाग केवल तभी लागू होते हैं जब ये सुविधाएँ सक्षम हों। जिन संस्करणों में रिवॉर्ड अक्षम हैं, वे रिवॉर्ड पंजीकरण, पात्रता जाँच या पात्र गतिविधियों की रिपोर्टिंग नहीं करते हैं। रिवॉर्ड सक्षम होने पर, उनकी उपलब्धता नाइजीरिया के पात्र उपयोगकर्ताओं तक सीमित है और आपके IP पते से अनुमानित देश की जाँच की जाती है। विज्ञापन, रिवॉर्ड पात्रता से अलग हैं: विज्ञापन-सक्षम संस्करण नाइजीरिया के अंदर और बाहर विज्ञापन दिखा सकते हैं। आपकी चुनी हुई भाषा आपका देश या रिवॉर्ड पात्रता निर्धारित नहीं करती है। सुविधाएँ और डेटा प्रोसेसिंग इंस्टॉल किए गए ऐप संस्करण पर निर्भर करती हैं।';

  @override
  String get privacySection1 => '1. परिचय';

  @override
  String get privacySection1Paragraph1 =>
      'यह गोपनीयता नीति बताती है कि Iszy_Man द्वारा प्रदान किए गए StatusMonkey मोबाइल ऐप का उपयोग करते समय आपकी जानकारी कैसे संभाली जाती है।';

  @override
  String get privacySection1Paragraph2 =>
      'StatusMonkey स्टेटस की फ़ोटो और वीडियो आपके डिवाइस पर ही प्रोसेस करता है और मुख्य सुविधाओं के लिए उपयोगकर्ता नाम या पासवर्ड आवश्यक नहीं है। रिवॉर्ड सुविधाएँ भागीदारी, रेफ़रल, पात्र गतिविधियों और रिवॉर्ड के दावों का रिकॉर्ड रखने के लिए सर्वर पर डिवाइस प्रोफ़ाइल का उपयोग करती हैं। सामान्य लॉगिन की आवश्यकता न होने का अर्थ यह नहीं है कि कोई जानकारी एकत्र नहीं की जाती।';

  @override
  String get privacySection1Paragraph3 =>
      'यह नीति डिवाइस पर मीडिया प्रोसेसिंग और हमारी रिवॉर्ड API, होस्टिंग व्यवस्था, विज्ञापन तथा सहमति प्रबंधन सेवाओं द्वारा प्रोसेस की जाने वाली जानकारी बताती है। पात्र क्षेत्र में ऐप शुरू होने पर कुछ रिवॉर्ड संबंधी प्रोसेसिंग किसी ऑफ़र में शामिल होने से पहले अपने-आप शुरू हो सकती है। StatusMonkey विज्ञापनों के लिए Google AdMob और लागू गोपनीयता संदेशों तथा सहमति विकल्पों के लिए Google User Messaging Platform (UMP) का उपयोग करता है।';

  @override
  String get privacySection2 =>
      '2. StatusMonkey किन जानकारियों का ऐक्सेस लेता है';

  @override
  String get privacySection2Paragraph1 =>
      'जब आप ऐप को आवश्यक ऐक्सेस देते हैं या Android के फ़ाइल या फ़ोल्डर चयन सिस्टम से संबंधित फ़ोल्डर चुनते हैं, तो StatusMonkey आपके Android डिवाइस पर WhatsApp स्टेटस मीडिया के समर्थित स्थानों में रखी फ़ोटो और वीडियो का ऐक्सेस ले सकता है।';

  @override
  String get privacySection2Paragraph2 =>
      'यह ऐक्सेस StatusMonkey की मुख्य सुविधा के लिए आवश्यक है: उपलब्ध WhatsApp स्टेटस मीडिया दिखाना, ताकि आप उसे देख सकें और अपने डिवाइस पर सेव कर सकें।';

  @override
  String get privacySection2Paragraph3 =>
      'आपके डिवाइस, Android संस्करण और इंस्टॉल किए गए WhatsApp ऐप्स के आधार पर, StatusMonkey WhatsApp और WhatsApp Business के स्टेटस फ़ोल्डर का समर्थन कर सकता है।';

  @override
  String get privacySection3 =>
      '3. ऐक्सेस किए गए मीडिया का StatusMonkey कैसे उपयोग करता है';

  @override
  String get privacySection3Paragraph1 =>
      'StatusMonkey ऐक्सेस की गई स्टेटस फ़ोटो और वीडियो का उपयोग ऐप की सुविधाएँ उपलब्ध कराने के लिए करता है, जिनमें शामिल हैं:';

  @override
  String get privacyBulletDisplayStatuses =>
      'उपलब्ध स्टेटस फ़ोटो और वीडियो दिखाना।';

  @override
  String get privacyBulletViewStatuses =>
      'आपको स्टेटस मीडिया देखने की सुविधा देना।';

  @override
  String get privacyBulletSaveStatuses =>
      'आपको चुना गया स्टेटस मीडिया सेव करने की सुविधा देना।';

  @override
  String get privacyBulletViewSaved =>
      'आपको ऐप से सेव किया गया मीडिया देखने की सुविधा देना।';

  @override
  String get privacyBulletShareMedia =>
      'आपको अपने डिवाइस पर समर्थित शेयर या खोलने की सुविधाओं का उपयोग करने देना।';

  @override
  String get privacySection3Paragraph2 =>
      'StatusMonkey आपकी स्टेटस फ़ोटो या वीडियो को अपने रिवॉर्ड सर्वर पर अपलोड नहीं करता। रिवॉर्ड की शर्तें पूरी होने की जाँच के लिए ऐप सफलतापूर्वक सेव किए गए स्टेटस का कंटेंट हैश और मेटाडेटा भेज सकता है। यह मेटाडेटा वास्तविक फ़ोटो या वीडियो से अलग होता है।';

  @override
  String get privacySection4 =>
      '4. रिवॉर्ड और सहायता के लिए प्रोसेस की जाने वाली जानकारी';

  @override
  String get privacySection4Paragraph1 =>
      'आपकी पात्रता, इंस्टॉल किए गए संस्करण और उपयोग की गई सुविधाओं के आधार पर, StatusMonkey रिवॉर्ड और सहायता के लिए निम्न जानकारी प्रोसेस करता है। विज्ञापन संबंधी जानकारी अलग से अनुभाग 9 में बताई गई है।';

  @override
  String get privacyBulletName =>
      'डिवाइस की पहचान: ऐप आपका Android ID हमारी API को भेजता है। API इससे हैश किया गया डिवाइस पहचानकर्ता बनाती है, जिसका उपयोग पंजीकरण, प्रमाणीकरण और धोखाधड़ी की रोकथाम के लिए होता है। यह एक छद्मनामित पहचानकर्ता है; हैश करने से जानकारी पूरी तरह अनाम नहीं हो जाती।';

  @override
  String get privacyBulletPhone =>
      'रिवॉर्ड प्राप्त करने की जानकारी: आपके द्वारा चुना गया फ़ोन नंबर और मोबाइल नेटवर्क, माँगा गया रिवॉर्ड या डेटा पैक, ट्रांज़ैक्शन संदर्भ, प्रोसेसिंग संदेश और डिलीवरी की स्थिति। अलग-अलग डिवाइस से एक ही नंबर आरक्षित करने से रोकने के लिए हम नंबर का हैश, नंबर के कुछ हिस्से और उससे जुड़े डिवाइस का रिकॉर्ड भी रखते हैं। रिवॉर्ड के दावों के रिकॉर्ड में पूरा गंतव्य फ़ोन नंबर भी प्रोसेस किया जाता है।';

  @override
  String get privacyBulletEmail =>
      'सहायता संबंधी संदेश: यदि आप हमें ईमेल करते हैं, तो हमें आपका ईमेल पता और संदेश में शामिल जानकारी प्राप्त होती है।';

  @override
  String get privacyBulletWhatsAppCredentials =>
      'रेफ़रल जानकारी: रेफ़रल कोड, उपलब्ध होने पर Google Play से मिली इंस्टॉलेशन संबंधी जानकारी, आमंत्रित करने वाले और आमंत्रण प्राप्त करने वाले डिवाइस का संबंध, तथा पात्रता की शर्तें पूरी होने के रिकॉर्ड।';

  @override
  String get privacyBulletWhatsAppMessages =>
      'पात्र सेव गतिविधि की जानकारी: कंटेंट हैश, मीडिया का प्रकार, स्रोत ऐप की श्रेणी, फ़ाइल का आकार और गतिविधि का समय। इन रिकॉर्ड का उपयोग टास्क की प्रगति गिनने और डुप्लिकेट सेव पहचानने के लिए किया जाता है।';

  @override
  String get privacyBulletWhatsAppContacts =>
      'कैंपेन और रिवॉर्ड जानकारी: शामिल हुए ऑफ़र, टास्क की प्रगति, अर्जित रिवॉर्ड, दोहराए जाने वाले चक्रों की पात्रता और रिवॉर्ड के दावों का इतिहास।';

  @override
  String get privacyBulletPasswords =>
      'प्रमाणीकरण जानकारी: रिवॉर्ड के लिए डिवाइस प्रमाणीकरण टोकन ऐप के सुरक्षित स्टोरेज में रखे जाते हैं। API टोकन के हैश और उनकी समाप्ति संबंधी जानकारी रखती है।';

  @override
  String get privacyBulletPayment =>
      'कनेक्शन जानकारी: हमारे सर्वर और होस्टिंग व्यवस्था को आपका IP पता तथा अनुरोधों की तकनीकी जानकारी प्राप्त होती है। परिचालन लॉग में अनुरोध का समय और त्रुटियों की जानकारी हो सकती है।';

  @override
  String get privacyBulletLocation =>
      'अनुमानित देश: हमारी API आपके सार्वजनिक IP पते और सर्वर पर रखे IP-देश डेटाबेस का उपयोग करके रिवॉर्ड की क्षेत्रीय उपलब्धता जाँचती है। इसके लिए GPS ऐक्सेस की आवश्यकता नहीं है और इससे आपकी राष्ट्रीयता या सटीक स्थान निर्धारित नहीं होता। VPN, यात्रा और नेटवर्क रूटिंग से परिणाम प्रभावित हो सकता है।';

  @override
  String get privacySection4Paragraph2 =>
      'मुख्य सुविधाओं और रिवॉर्ड के लिए StatusMonkey आपका WhatsApp पासवर्ड, निजी चैट संदेश, संपर्क, बैंक कार्ड की जानकारी या GPS लोकेशन नहीं माँगता। मोबाइल डेटा रिवॉर्ड प्राप्त करने का अनुरोध करते समय फ़ोन नंबर देना आवश्यक है। नाम या ईमेल पते से लॉगिन करना आवश्यक नहीं है। रिवॉर्ड के लिए उपयोग किया जाने वाला डिवाइस पहचानकर्ता विज्ञापन सेवाओं के पहचानकर्ताओं से अलग है।';

  @override
  String get privacySection5 =>
      '5. डिवाइस पर संग्रहित जानकारी और ऐप की सेटिंग्स';

  @override
  String get privacySection5Paragraph1 =>
      'StatusMonkey चुनी गई भाषा, शुरुआती सेटअप की स्थिति, चुने गए WhatsApp स्रोत, फ़ोल्डर व्यवस्था और अन्य सेटिंग्स आपके डिवाइस पर रखता है।';

  @override
  String get privacySection5Paragraph2 =>
      'रिवॉर्ड प्रमाणीकरण टोकन ऐप के सुरक्षित स्टोरेज में रखे जाते हैं। बार-बार अनुरोध भेजने से बचने के लिए उपलब्धता के परिणाम और अन्य जानकारी कुछ समय के लिए मेमोरी में कैश की जा सकती है।';

  @override
  String get privacySection5Paragraph3 =>
      'Google की विज्ञापन और सहमति सेवाएँ डिवाइस पर जानकारी रख सकती हैं या उसका ऐक्सेस ले सकती हैं। इसमें पहचानकर्ता, सहमति की स्थिति, गोपनीयता प्राथमिकताएँ और संदेश की सेटिंग्स शामिल हो सकती हैं। सर्वर पर रखे रिवॉर्ड रिकॉर्ड स्थानीय प्राथमिकताओं से अलग हैं और ऐप अनइंस्टॉल करने के बाद भी बने रह सकते हैं।';

  @override
  String get privacySection6 => '6. सेव की गई फ़ोटो और वीडियो';

  @override
  String get privacySection6Paragraph1 =>
      'जब आप StatusMonkey से कोई फ़ोटो या वीडियो सेव करते हैं, तो फ़ाइल ऐप की सेव सुविधा और Android के स्टोरेज सिस्टम के अनुसार आपके डिवाइस पर रखी जाती है।';

  @override
  String get privacySection6Paragraph2 =>
      'ऐप के सामान्य संचालन के दौरान StatusMonkey आपके सेव किए गए स्टेटस मीडिया की कॉपी सर्वर पर नहीं रखता।';

  @override
  String get privacySection6Paragraph3 =>
      'आपकी सेव की गई फ़ाइलें तब तक डिवाइस पर रहती हैं जब तक आप उन्हें ऐप, गैलरी, फ़ाइल मैनेजर या डिवाइस की उपलब्ध सुविधाओं से हटाते नहीं हैं।';

  @override
  String get privacySection7 => '7. तीसरे पक्षों के साथ जानकारी साझा करना';

  @override
  String get privacySection7Paragraph1 =>
      'सुविधाएँ चलाने, रिवॉर्ड पहुँचाने, विज्ञापन दिखाने, गोपनीयता विकल्प संभालने और दुरुपयोग रोकने के लिए आवश्यक सेवा प्रदाताओं के साथ जानकारी साझा की जा सकती है। Google और संबंधित विज्ञापन साझेदार इस नीति तथा लागू होने पर सहमति संदेश में बताए उद्देश्यों के लिए जानकारी प्रोसेस कर सकते हैं। संबंधित साझेदारों और उद्देश्यों की जानकारी सहमति संदेश में देखी जा सकती है।';

  @override
  String get privacySection7Paragraph2 =>
      'होस्टिंग और तकनीकी बुनियादी ढाँचे के प्रदाता API चलाने और उसके रिकॉर्ड रखने के लिए आवश्यक जानकारी प्रोसेस करते हैं। जब आप मोबाइल डेटा का दावा करते हैं, तो गंतव्य फ़ोन नंबर, नेटवर्क, चुना गया डेटा पैक और ट्रांज़ैक्शन संदर्भ जैसी जानकारी VTpass तथा संबंधित डिलीवरी प्रदाताओं या मोबाइल नेटवर्क को भेजी जाती है, ताकि डेटा पहुँचाया जा सके और ट्रांज़ैक्शन की स्थिति जाँची जा सके। लागू कानूनी दायित्वों या वैध कानूनी अनुरोधों के पालन के लिए आवश्यक होने पर भी जानकारी साझा की जा सकती है।';

  @override
  String get privacySection7Paragraph3 =>
      'जब आप Android की शेयर सुविधा का उपयोग करते हैं, तो चुना गया मीडिया, ऐप लिंक या रेफ़रल लिंक आपके चुने हुए ऐप या सेवा को भेजा जाता है। रेफ़रल लिंक में रेफ़रल कोड होता है। बाहरी ऐप और सेवाएँ अपनी नीतियों के अनुसार जानकारी संभालती हैं।';

  @override
  String get privacySection8 => '8. तीसरे पक्ष की सेवाएँ और देश की पहचान';

  @override
  String get privacySection8Paragraph1 =>
      'StatusMonkey Google Play से इंस्टॉलेशन की जानकारी और ऐप अपडेट, API होस्टिंग, VTpass से रिवॉर्ड डिलीवरी, Google AdMob से विज्ञापन और Google UMP से सहमति प्रबंधन के लिए तीसरे पक्ष की लाइब्रेरी और सेवाओं का उपयोग करता है।';

  @override
  String get privacySection8Paragraph2 =>
      'रिवॉर्ड के लिए देश की पहचान हमारे सर्वर पर रखे DB-IP डेटाबेस से की जाती है। इस जाँच में हर उपयोगकर्ता का IP पता किसी बाहरी DB-IP लुकअप API को नहीं भेजा जाता। IP Geolocation by DB-IP: https://db-ip.com. DB-IP Lite डेटा Creative Commons Attribution 4.0 International लाइसेंस के अंतर्गत उपलब्ध है: https://creativecommons.org/licenses/by/4.0/. यह अनुमान आपकी राष्ट्रीयता या सटीक स्थान नहीं बताता और VPN, यात्रा तथा नेटवर्क रूटिंग से प्रभावित हो सकता है। Google की विज्ञापन सेवाएँ अपनी सुविधाओं के लिए आपके IP पते को अलग से प्रोसेस कर सकती हैं।';

  @override
  String get privacySection8Paragraph3 =>
      'सेवा प्रदाता आपके देश से बाहर की तकनीकी व्यवस्था पर जानकारी प्रोसेस कर सकते हैं। उनकी भूमिका उपयोग की गई सुविधाओं, सेवा की सेटिंग्स और लागू गोपनीयता विकल्पों पर निर्भर करती है। यदि हम ऐसी सेवाएँ जोड़ते हैं जिनसे डेटा संबंधी व्यवहार बदलता है, तो हम इस नीति और संबंधित सूचनाओं को अपडेट करेंगे।';

  @override
  String get privacySection9 => '9. विज्ञापन और गोपनीयता विकल्प';

  @override
  String get privacySection9Paragraph1 =>
      'StatusMonkey ऐप का संचालन जारी रखने में सहायता के लिए Google AdMob से बैनर सहित विज्ञापन दिखाता है। Google Mobile Ads SDK विज्ञापन दिखाने और मापने, विश्लेषण तथा धोखाधड़ी रोकने के लिए जानकारी एकत्र और साझा कर सकता है। इसमें IP पता और उससे अनुमानित स्थान, Android विज्ञापन ID, ऐप सेट ID या Google द्वारा बताए गए अन्य पहचानकर्ता, ऐप और विज्ञापन से जुड़ी गतिविधियाँ जैसे ऐप खोलना, टैप करना, विज्ञापन दिखाई देना या वीडियो देखना, तथा निदान और प्रदर्शन की जानकारी शामिल हो सकती है। मौजूदा बैनर एकीकरण के लिए GPS अनुमति आवश्यक नहीं है। विज्ञापन रिवॉर्ड की पात्रता से अलग हैं और नाइजीरिया तथा दूसरे देशों में उपलब्ध हो सकते हैं।';

  @override
  String get privacySection9Paragraph2 =>
      'StatusMonkey लागू गोपनीयता विकल्प माँगने के लिए Google UMP का उपयोग करता है, विशेष रूप से यूरोपीय आर्थिक क्षेत्र, यूनाइटेड किंगडम और स्विट्ज़रलैंड में। आपके विकल्पों, लागू आवश्यकताओं और सेवा की सेटिंग्स के अनुसार व्यक्तिगत, गैर-व्यक्तिगत या सीमित विज्ञापन दिखाए जा सकते हैं, या विज्ञापन नहीं दिखाए जा सकते। विज्ञापन वैयक्तिकरण अस्वीकार करने का अर्थ हमेशा यह नहीं है कि कोई विज्ञापन नहीं दिखेगा या कोई जानकारी प्रोसेस नहीं होगी। जहाँ आवश्यक हो, सेटिंग्स में गोपनीयता विकल्प से फ़ॉर्म दोबारा खोलकर सहमति बदली या वापस ली जा सकती है। Android विज्ञापन ID के नियंत्रण भी उपलब्ध कराता है। अधिक जानकारी: https://policies.google.com/privacy ; https://policies.google.com/technologies/partner-sites ; https://myadcenter.google.com/. StatusMonkey के रिवॉर्ड कैंपेन पॉपअप तीसरे पक्ष के विज्ञापनों से अलग हैं। मौजूदा रिवॉर्ड टास्क के लिए विज्ञापन देखना, उस पर क्लिक करना या उससे इंटरैक्ट करना आवश्यक नहीं है।';

  @override
  String get privacySection10 => '10. डेटा की सुरक्षा';

  @override
  String get privacySection10Paragraph1 =>
      'रिवॉर्ड जानकारी की सुरक्षा में सहायता के लिए हम ऐक्सेस नियंत्रण, डिवाइस प्रमाणीकरण और हैश किए गए पहचानकर्ताओं का उपयोग करते हैं। डिवाइस पहचानकर्ता और फ़ोन नंबर के हैश भी गोपनीयता सुरक्षा के अधीन हैं; हैश करने से वे अनाम नहीं हो जाते।';

  @override
  String get privacySection10Paragraph2 =>
      'स्टेटस फ़ोटो और वीडियो डिवाइस पर प्रोसेस किए जाते हैं और रिवॉर्ड API पर अपलोड नहीं किए जाते। StatusMonkey की होस्ट की गई API ऐप के साथ संचार के लिए HTTPS का उपयोग करती है। Google की विज्ञापन सेवाएँ भी SDK डेटा भेजने के लिए एन्क्रिप्टेड कनेक्शन का उपयोग करती हैं। डेवलपमेंट और सैंडबॉक्स परीक्षण की सेटिंग्स सार्वजनिक सेवा से अलग हैं।';

  @override
  String get privacySection10Paragraph3 =>
      'हालाँकि, कोई भी इलेक्ट्रॉनिक स्टोरेज सिस्टम या डेटा भेजने का तरीका पूरी सुरक्षा की गारंटी नहीं दे सकता। अपनी फ़ाइलों और जानकारी की सुरक्षा के लिए अपने Android डिवाइस की सुरक्षा सुविधाओं का भी उपयोग करें।';

  @override
  String get privacySection11 => '11. डेटा रखना, हटाना और गोपनीयता विकल्प';

  @override
  String get privacySection11Paragraph1 =>
      'StatusMonkey में उपयोगकर्ता नाम या पासवर्ड आवश्यक नहीं है, फिर भी रिवॉर्ड डिवाइस प्रोफ़ाइल और भागीदारी के रिकॉर्ड सर्वर पर रखे जाते हैं। ये रिकॉर्ड टास्क की प्रगति, रेफ़रल की पात्रता, रिवॉर्ड डिलीवरी, सहायता और धोखाधड़ी की रोकथाम के लिए उपयोग किए जाते हैं और इन उद्देश्यों के लिए आवश्यक होने तक रखे जाते हैं।';

  @override
  String get privacySection11Paragraph2 =>
      'StatusMonkey अनइंस्टॉल करने या ऐप का डेटा हटाने से Android और बैकअप सेटिंग्स के अनुसार स्थानीय प्राथमिकताएँ और प्रमाणीकरण जानकारी हट सकती है। इससे सर्वर के रिवॉर्ड रिकॉर्ड अपने-आप नहीं हटते और पहले से पहचाना गया डिवाइस दोबारा नया रेफ़रल नहीं बन जाता।';

  @override
  String get privacySection11Paragraph3 =>
      'सेव की गई फ़ोटो और वीडियो आपके डिवाइस पर रहती हैं और आप उन्हें StatusMonkey, गैलरी या फ़ाइल मैनेजर से हटा सकते हैं। लागू कानून के अनुसार, आप अपने रिवॉर्ड और ट्रांज़ैक्शन संबंधी व्यक्तिगत रिकॉर्ड का ऐक्सेस, सुधार या उन्हें हटाने का अनुरोध iszifyaws@gmail.com पर भेज सकते हैं। यह सत्यापित करने के लिए कि अनुरोध आपके डिवाइस या ट्रांज़ैक्शन से संबंधित है, हमें सीमित जानकारी की आवश्यकता हो सकती है। पासवर्ड या प्रमाणीकरण टोकन न भेजें।';

  @override
  String get privacySection11Paragraph4 =>
      'दावों को संभालने, धोखाधड़ी रोकने, विवाद सुलझाने या लागू कानूनी दायित्वों को पूरा करने के लिए कुछ ट्रांज़ैक्शन रिकॉर्ड, डिवाइस पहचानकर्ता या फ़ोन नंबर आरक्षण रिकॉर्ड रखना आवश्यक हो सकता है। ऐसी स्थिति में आपके अनुरोध का जवाब देते समय हम संबंधित कारण बताएँगे। जानकारी को उसके उद्देश्य के लिए आवश्यक समय से अधिक नहीं रखा जाना चाहिए। Google और अन्य प्रदाता अपनी नीतियों के अनुसार अलग रिकॉर्ड रख सकते हैं; StatusMonkey को भेजा गया अनुरोध उन प्रदाताओं के स्वतंत्र रिकॉर्ड अपने-आप नहीं हटाता। उनकी गोपनीयता नीतियाँ और नियंत्रण देखें। सहमति बदलने या वापस लेने से पहले से प्रोसेस की गई जानकारी अपने-आप नहीं हटती।';

  @override
  String get privacySection12 => '12. बच्चों की गोपनीयता';

  @override
  String get privacySection12Paragraph1 =>
      'StatusMonkey विशेष रूप से बच्चों के लिए नहीं बनाया गया है।';

  @override
  String get privacySection12Paragraph2 =>
      'रिवॉर्ड और विज्ञापन संबंधी प्रोसेसिंग में डिवाइस पहचानकर्ता और गतिविधि की जानकारी शामिल हो सकती है। यदि आपको लगता है कि किसी बच्चे ने ऐसी जानकारी दी है जिसे एकत्र नहीं किया जाना चाहिए था, तो iszifyaws@gmail.com पर संपर्क करें, ताकि हम जाँच करके उचित कदम उठा सकें।';

  @override
  String get privacySection13 =>
      '13. WhatsApp और Meta से संबंध के बारे में अस्वीकरण';

  @override
  String get privacySection13Paragraph1 =>
      'StatusMonkey एक स्वतंत्र ऐप है और इसका WhatsApp या Meta Platforms, Inc. से कोई संबंध, समर्थन, प्रायोजन या आधिकारिक जुड़ाव नहीं है।';

  @override
  String get privacySection13Paragraph2 =>
      'WhatsApp और उससे जुड़े नाम, ट्रेडमार्क तथा लोगो उनके संबंधित स्वामियों की संपत्ति हैं।';

  @override
  String get privacySection13Paragraph3 =>
      'StatusMonkey तीसरे पक्ष का एक टूल है, जो उपयोगकर्ताओं को ऐसा स्टेटस मीडिया व्यवस्थित करने और सेव करने में मदद करता है जिसका ऐक्सेस लेने और जिसे सेव करने की उन्हें अनुमति है।';

  @override
  String get privacySection14 =>
      '14. सेव की गई सामग्री के लिए आपकी ज़िम्मेदारी';

  @override
  String get privacySection14Paragraph1 =>
      'StatusMonkey आपके डिवाइस पर उपलब्ध मीडिया सेव करने के लिए टूल प्रदान करता है।';

  @override
  String get privacySection14Paragraph2 =>
      'ऐप से उपलब्ध किसी फ़ोटो, वीडियो या अन्य सामग्री को सेव, कॉपी, शेयर या किसी अन्य तरीके से उपयोग करने के लिए आवश्यक अधिकार और अनुमति होने की पुष्टि करना आपकी ज़िम्मेदारी है।';

  @override
  String get privacySection14Paragraph3 =>
      'आपको सामग्री बनाने वालों और अन्य लोगों की गोपनीयता, कॉपीराइट, बौद्धिक संपदा अधिकारों और अन्य कानूनी अधिकारों का सम्मान करना चाहिए।';

  @override
  String get privacySection15 => '15. इस गोपनीयता नीति में बदलाव';

  @override
  String get privacySection15Paragraph1 =>
      'StatusMonkey, उसकी सेवाओं, डेटा प्रोसेसिंग या लागू आवश्यकताओं में बदलाव दर्शाने के लिए इस नीति को अपडेट किया जा सकता है।';

  @override
  String get privacySection15Paragraph2 =>
      'बदलाव होने पर इस पेज के ऊपर दिया गया अंतिम अपडेट का दिनांक बदला जाएगा।';

  @override
  String get privacySection15Paragraph3 =>
      'हम आपको समय-समय पर यह नीति पढ़ने की सलाह देते हैं। जहाँ आवश्यक होगा, ऐप में अतिरिक्त सूचना दी जाएगी और सहमति माँगी जाएगी।';

  @override
  String get privacySection16 => '16. संपर्क';

  @override
  String get privacySection16Paragraph1 =>
      'इस नीति, डेटा संबंधी अधिकारों या StatusMonkey की गोपनीयता प्रथाओं के बारे में प्रश्न, चिंताएँ और अनुरोध StatusMonkey के डेवलपर Iszy_Man को iszifyaws@gmail.com पर भेजें।';

  @override
  String get privacyCopyright => '© 2026 Iszy_Man. सर्वाधिकार सुरक्षित।';

  @override
  String get privacyDisclaimer =>
      'StatusMonkey एक स्वतंत्र ऐप है और इसका WhatsApp या Meta Platforms, Inc. से कोई संबंध नहीं है।';

  @override
  String get termsConditionsTitle => 'नियम और शर्तें';

  @override
  String get termsConditionsDocumentTitle => 'StatusMonkey के नियम और शर्तें';

  @override
  String get termsConditionsLastUpdated => 'अंतिम अपडेट: 21 नवंबर, 2026';

  @override
  String get termsConditionsIntro =>
      'StatusMonkey का उपयोग करने से पहले कृपया इन नियमों और शर्तों को पढ़ें। ये स्टेटस सहेजने, फ़ोल्डरों में व्यवस्थित करने, साझा करने, दोबारा पोस्ट करने और विज्ञापनों पर लागू होते हैं। StatusMonkey रिवॉर्ड प्रोग्राम हर ऐप संस्करण में उपलब्ध नहीं है। रिवॉर्ड संबंधी अनुभाग केवल तभी लागू होते हैं जब रिवॉर्ड सुविधाएँ सक्षम हों और संबंधित ऑफ़र उपलब्ध हो। जिन संस्करणों में रिवॉर्ड अक्षम हैं, वे रिवॉर्ड पंजीकरण, पात्रता जाँच या पात्र गतिविधियों की रिपोर्टिंग नहीं करते हैं। रिवॉर्ड अक्षम होने के दौरान स्टेटस सहेजने या साझा करने से रिवॉर्ड नहीं मिलते और भविष्य के ऑफ़र के लिए प्रगति जमा नहीं होती। जहाँ रिवॉर्ड उपलब्ध हैं, वहाँ प्रत्येक ऑफ़र की अपनी आवश्यकताएँ, समय-सीमाएँ और रिवॉर्ड विवरण ऐप में दिखाए जाते हैं। रिवॉर्ड में भाग लेना वैकल्पिक है।';

  @override
  String get termsConditionsSection1Title => 'इन शर्तों की स्वीकृति';

  @override
  String get termsConditionsSection1Paragraph1 =>
      'ये नियम और शर्तें (“शर्तें”) Iszy_Man द्वारा प्रदान किए गए StatusMonkey मोबाइल ऐप (“StatusMonkey”, “ऐप” या “हम”) के आपके उपयोग पर लागू होती हैं।';

  @override
  String get termsConditionsSection1Paragraph2 =>
      'इन शर्तों के लिए आपकी स्वीकृति लागू कानून और आवश्यक सहमति प्रक्रियाओं के अनुसार ली जाती है। किसी रिवॉर्ड ऑफ़र में शामिल होने से पहले उसकी आवश्यकताओं, पात्रता के नियमों, समय-सीमाओं और उपलब्ध डेटा पैक की समीक्षा करें।';

  @override
  String get termsConditionsSection1Paragraph3 =>
      'यदि आप इन शर्तों से सहमत नहीं हैं, तो आपको ऐप का उपयोग नहीं करना चाहिए। रिवॉर्ड ऑफ़र में भाग लेना वैकल्पिक है और स्टेटस सेव करने की मुख्य सुविधाओं के उपयोग के लिए आवश्यक नहीं है।';

  @override
  String get termsConditionsSection2Title => 'ऐप का विवरण';

  @override
  String get termsConditionsSection2Paragraph1 =>
      'StatusMonkey आपके Android डिवाइस पर उपलब्ध समर्थित WhatsApp और WhatsApp Business स्टेटस की फ़ोटो और वीडियो देखने, सेव करने, व्यवस्थित करने और शेयर करने में मदद करता है। StatusMonkey रिवॉर्ड कार्यक्रम में पात्र उपयोगकर्ता उपलब्ध ऑफ़र की शर्तें पूरी करके मोबाइल डेटा रिवॉर्ड भी अर्जित कर सकते हैं।';

  @override
  String get termsConditionsSection2Paragraph2 =>
      'StatusMonkey WhatsApp खाते, संदेश सेवाएँ या खाता प्रबंधन सेवाएँ प्रदान नहीं करता। केवल ऐप इंस्टॉल करने, रेफ़रल लिंक शेयर करने या ऑफ़र देखने से रिवॉर्ड अपने-आप नहीं मिलता। रिवॉर्ड सेवा को संबंधित शर्तों के पूरा होने की पुष्टि करनी होती है।';

  @override
  String get termsConditionsSection3Title => 'पात्रता और क्षेत्रीय उपलब्धता';

  @override
  String get termsConditionsSection3Paragraph1 =>
      'यह सुनिश्चित करना आपकी ज़िम्मेदारी है कि StatusMonkey का आपका उपयोग लागू कानूनों के अंतर्गत अनुमत है। जब रिवॉर्ड सुविधाएँ सक्षम होती हैं, तब मोबाइल डेटा रिवॉर्ड ऑफ़र नाइजीरिया के पात्र उपयोगकर्ताओं तक सीमित होते हैं। रिवॉर्ड-सक्षम संस्करण क्षेत्रीय उपलब्धता निर्धारित करने के लिए IP पते के आधार पर अनुमानित देश की जाँच करते हैं। आपकी चुनी हुई भाषा आपका देश या पात्रता निर्धारित नहीं करती है। विज्ञापन, रिवॉर्ड पात्रता से अलग हैं और नाइजीरिया के बाहर भी उपलब्ध हो सकते हैं।';

  @override
  String get termsConditionsSection3Paragraph2 =>
      'हर ऑफ़र में अतिरिक्त उपयोगकर्ता प्रतिबंध, पंजीकरण और टास्क पूरा करने की समय-सीमाएँ, प्रतिभागियों की सीमा और बजट की सीमा हो सकती है। उपलब्धता बदल सकती है और घोषणा दिखने से ऑफ़र में शामिल होने की गारंटी नहीं मिलती। IP से देश की पहचान गलत हो सकती है या नेटवर्क रूटिंग से प्रभावित हो सकती है। यदि आपको लगता है कि आपको गलती से बाहर रखा गया है, तो सहायता के लिए संपर्क करें। जहाँ लागू कानून भागीदारी पर रोक लगाता है, वहाँ भाग न लें।';

  @override
  String get termsConditionsSection4Title => 'उचित उपयोग और धोखाधड़ी की रोकथाम';

  @override
  String get termsConditionsSection4Paragraph1 =>
      'StatusMonkey का उपयोग केवल कानूनी उद्देश्यों, इन शर्तों और हर ऑफ़र की आवश्यकताओं के अनुसार करें। वास्तविक गतिविधि करें और रिवॉर्ड प्राप्त करने के लिए सही जानकारी दें।';

  @override
  String get termsConditionsSection4Paragraph2 =>
      'आप निम्न कार्य नहीं कर सकते:';

  @override
  String get termsConditionsSection4Bullet1 =>
      'लागू कानूनों या नियमों का उल्लंघन करना या ऐप से गैरकानूनी गतिविधियों को बढ़ावा देना।';

  @override
  String get termsConditionsSection4Bullet2 =>
      'किसी अन्य व्यक्ति के कॉपीराइट, ट्रेडमार्क, गोपनीयता, व्यक्तित्व, बौद्धिक संपदा या अन्य अधिकारों का उल्लंघन करना।';

  @override
  String get termsConditionsSection4Bullet3 =>
      'आवश्यक अधिकार या अनुमति के बिना सामग्री सेव, कॉपी, वितरित या उपयोग करना।';

  @override
  String get termsConditionsSection4Bullet4 =>
      'किसी को परेशान करना, धमकाना, उसकी पहचान का दुरुपयोग करना या उसे नुकसान पहुँचाना, या ऐसा फ़ोन नंबर देना जिसके उपयोग की आपको अनुमति नहीं है।';

  @override
  String get termsConditionsSection4Bullet5 =>
      'ऐप या उसके सिस्टम में हस्तक्षेप करना, उन्हें नुकसान पहुँचाना या बाधित करना, प्रमाणीकरण टोकन का दुरुपयोग करना, या डिवाइस, कैंपेन और फ़ोन नंबर से जुड़े प्रतिबंधों को दरकिनार करने का प्रयास करना। रिवर्स इंजीनियरिंग संबंधी प्रतिबंध केवल लागू कानून द्वारा अनुमत सीमा तक लागू होते हैं।';

  @override
  String get termsConditionsSection4Bullet6 =>
      'नकली डिवाइस, रेफ़रल या सेव गतिविधि बनाना; बदले हुए रिकॉर्ड भेजना; एक ही पात्र गतिविधि के लिए कई रिवॉर्ड माँगना; स्वयं को रेफ़र करना या अन्य धोखाधड़ी के तरीके अपनाना; कृत्रिम रूप से विज्ञापन के इंप्रेशन या क्लिक बनाना, इन गतिविधियों को स्वचालित करना या दूसरों को ऐसा करने के लिए प्रोत्साहित करना। रिवॉर्ड के लिए रेटिंग या समीक्षा देना आवश्यक नहीं है और आप हमारे नाम पर रेटिंग या समीक्षा के बदले रिवॉर्ड नहीं दे सकते।';

  @override
  String get termsConditionsSection5Title => 'सेव की गई सामग्री की ज़िम्मेदारी';

  @override
  String get termsConditionsSection5Paragraph1 =>
      'StatusMonkey यह तय नहीं करता कि आपको किसी विशेष फ़ोटो या वीडियो को सेव, कॉपी, शेयर, प्रकाशित या किसी अन्य तरीके से उपयोग करने की अनुमति है या नहीं।';

  @override
  String get termsConditionsSection5Paragraph2 =>
      'StatusMonkey से उपलब्ध सामग्री के उपयोग के लिए आवश्यक अधिकार या अनुमति प्राप्त करना आपकी ज़िम्मेदारी है। किसी रिवॉर्ड टास्क का होना किसी अन्य व्यक्ति की सामग्री के उपयोग की अनुमति नहीं देता।';

  @override
  String get termsConditionsSection5Paragraph3 =>
      'सेव की गई सामग्री के उपयोग की ज़िम्मेदारी आपकी रहती है। केवल वही सामग्री सेव या शेयर करें जिसके उपयोग की आपको अनुमति है।';

  @override
  String get termsConditionsSection5Paragraph4 =>
      'सामग्री बनाने वालों, स्वामियों और उसमें दिखाई देने वाले लोगों की गोपनीयता, अधिकारों और इच्छाओं का सम्मान करें।';

  @override
  String get termsConditionsSection6Title =>
      'WhatsApp और Meta के बारे में सूचना';

  @override
  String get termsConditionsSection6Paragraph1 =>
      'StatusMonkey तीसरे पक्ष का एक स्वतंत्र ऐप है।';

  @override
  String get termsConditionsSection6Paragraph2 =>
      'StatusMonkey और उसके रिवॉर्ड ऑफ़र का WhatsApp या Meta Platforms, Inc. से कोई संबंध, समर्थन, प्रायोजन या आधिकारिक जुड़ाव नहीं है।';

  @override
  String get termsConditionsSection6Paragraph3 =>
      'WhatsApp, Meta और उनके नाम, ट्रेडमार्क, लोगो तथा संबंधित बौद्धिक संपदा उनके संबंधित स्वामियों की हैं।';

  @override
  String get termsConditionsSection6Paragraph4 =>
      'StatusMonkey WhatsApp या Meta के ट्रेडमार्क या बौद्धिक संपदा पर स्वामित्व का दावा नहीं करता।';

  @override
  String get termsConditionsSection7Title =>
      'गोपनीयता और डिवाइस से जुड़े रिकॉर्ड';

  @override
  String get termsConditionsSection7Paragraph1 =>
      'हमारी गोपनीयता नीति बताती है कि StatusMonkey स्थानीय मीडिया, डिवाइस पहचानकर्ता, रेफ़रल का श्रेय, पात्र सेव गतिविधि का मेटाडेटा, IP से देश की जाँच, रिवॉर्ड प्राप्त करने की जानकारी, सहायता संबंधी संदेश, विज्ञापन डेटा और गोपनीयता विकल्प कैसे संभालता है।';

  @override
  String get termsConditionsSection7Paragraph2 =>
      'StatusMonkey के लिए सामान्य उपयोगकर्ता नाम या पासवर्ड की आवश्यकता नहीं है। रिवॉर्ड-सक्षम संस्करणों में, रिवॉर्ड के लिए सर्वर पर डिवाइस रिकॉर्ड रखे जाते हैं और पात्र उपयोगकर्ताओं का पंजीकरण किसी ऑफ़र में शामिल होने से पहले अपने आप शुरू हो सकता है। जिन संस्करणों में रिवॉर्ड अक्षम हैं, वे रिवॉर्ड पंजीकरण नहीं करते हैं। यदि पहले किसी रिवॉर्ड-सक्षम संस्करण के उपयोग से रिकॉर्ड बनाए गए थे, तो रिवॉर्ड अक्षम करने या ऐप अनइंस्टॉल करने से वे रिकॉर्ड अपने आप नहीं मिटते और पहले से पहचाना गया डिवाइस नए रेफ़रल के रूप में पात्र नहीं बनता। डेटा रखने की अवधि और उसे मिटाने के अनुरोधों के लिए गोपनीयता नीति देखें।';

  @override
  String get termsConditionsSection8Title => 'अनुमतियाँ और कनेक्शन';

  @override
  String get termsConditionsSection8Paragraph1 =>
      'समर्थित स्टेटस दिखाने और सेव करने के लिए StatusMonkey आवश्यक फ़ाइल या फ़ोल्डर ऐक्सेस माँगता है। आप Android से इन अनुमतियों को नियंत्रित करते हैं।';

  @override
  String get termsConditionsSection8Paragraph2 =>
      'विज्ञापनों तथा रिवॉर्ड की उपलब्धता, पंजीकरण, पात्रता की पुष्टि और दावों के लिए संबंधित सेवाओं से काम करने वाला कनेक्शन आवश्यक है। फ़ाइल का डिवाइस पर सेव होना यह प्रमाण नहीं है कि सर्वर को पात्र सेव गतिविधि का अनुरोध मिला या उसने उसे स्वीकार किया।';

  @override
  String get termsConditionsSection8Paragraph3 =>
      'आवश्यक ऐक्सेस न देने या नेटवर्क अनुरोध विफल होने पर संबंधित सुविधा काम नहीं कर सकती। कनेक्शन लौटने पर टास्क की प्रगति जाँचें। सेवा द्वारा स्वीकार न की गई गतिविधि का श्रेय बाद में मिलने की गारंटी नहीं है।';

  @override
  String get termsConditionsSection9Title => 'सेव की गई फ़ाइलें';

  @override
  String get termsConditionsSection9Paragraph1 =>
      'StatusMonkey से सेव की गई फ़ोटो और वीडियो आपके डिवाइस पर रहती हैं। रिवॉर्ड सेवा आपके स्टेटस मीडिया की कॉपी रखने के बजाय पात्र सेव गतिविधि का मेटाडेटा उपयोग करती है।';

  @override
  String get termsConditionsSection9Paragraph2 =>
      'सेव की गई फ़ाइलों को प्रबंधित करना, सुरक्षित रखना, उनका बैकअप लेना और उन्हें हटाना आपकी ज़िम्मेदारी है। अपने डिवाइस और रिवॉर्ड जानकारी के ऐक्सेस को सुरक्षित रखें।';

  @override
  String get termsConditionsSection9Paragraph3 =>
      'लागू कानून द्वारा अनुमत सीमा तक, जिन फ़ाइलों को आप हटाते, स्थानांतरित, ओवरराइट या खो देते हैं, या जिनका ऐक्सेस समाप्त कर देते हैं, उनके लिए हम ज़िम्मेदार नहीं हैं। स्थानीय फ़ाइल हटाने से सर्वर के संबंधित गतिविधि रिकॉर्ड अपने-आप नहीं हटते।';

  @override
  String get termsConditionsSection10Title => 'StatusMonkey रिवॉर्ड कार्यक्रम';

  @override
  String get termsConditionsSection10Paragraph1 =>
      'StatusMonkey रिवॉर्ड कार्यक्रम नाइजीरिया के पात्र उपयोगकर्ताओं को उपलब्ध टास्क पूरे करके मोबाइल डेटा अर्जित करने की सुविधा देता है। टास्क में निर्धारित संख्या में अनोखे स्टेटस सेव करना या ऐसे नए उपयोगकर्ताओं को आमंत्रित करना शामिल हो सकता है जो दिखाई गई पात्रता की शर्तें पूरी करें। जहाँ पंजीकरण आवश्यक हो, ऑफ़र में शामिल हों और निर्धारित समय में उसकी शर्तें पूरी करें। आवश्यक सेव की संख्या, स्वीकार किए जाने वाले मीडिया प्रकार, स्रोत और रिवॉर्ड डेटा पैक हर ऑफ़र पर निर्भर करते हैं। एक जैसे कंटेंट हैश अतिरिक्त अनोखे सेव के रूप में नहीं गिने जाते। रिवॉर्ड तभी अर्जित होता है जब सर्वर आवश्यकताओं की पुष्टि करता है। मौजूदा रिवॉर्ड टास्क के लिए विज्ञापन देखना, उस पर क्लिक करना या उससे इंटरैक्ट करना आवश्यक नहीं है।';

  @override
  String get termsConditionsSection10Paragraph2 =>
      'रेफ़रल टास्क के लिए नए आमंत्रित उपयोगकर्ता का रेफ़रल आमंत्रित करने वाले से जुड़ा होना चाहिए और उसे ऑफ़र में आवश्यक पात्र गतिविधि पूरी करनी चाहिए। केवल लिंक शेयर करने या ऐप इंस्टॉल करने से टास्क पूरा नहीं होता। स्वीकार किया गया रेफ़रल किसी अन्य आमंत्रित करने वाले के नाम नहीं बदला जा सकता और पहले से पहचाने गए डिवाइस पर ऐप दोबारा इंस्टॉल करने से नया पात्र रेफ़रल नहीं बनता। दोहराए जाने वाले टास्क ऐप में दिखाई गई पात्रता के अनुसार दोबारा उपलब्ध होते हैं; केवल समय बीतने से रिवॉर्ड नहीं मिलता। केवल वर्तमान पात्र चक्र के लक्ष्य जितने योग्य रेफ़रल गिने जाते हैं। अतिरिक्त रेफ़रल न तो कतार में रखे जाते हैं और न अगले चक्र में ले जाए जाते हैं।';

  @override
  String get termsConditionsSection11Title =>
      'रिवॉर्ड प्राप्त करना और फ़ोन नंबर आरक्षण';

  @override
  String get termsConditionsSection11Paragraph1 =>
      'अर्जित रिवॉर्ड प्राप्त करने के लिए समर्थित नेटवर्क और ऐसा फ़ोन नंबर चुनें जिसके उपयोग की आपको अनुमति है। एक ही डिवाइस MTN, Airtel और Glo के कई अलग-अलग नंबर उपयोग कर सकता है, बशर्ते संबंधित नेटवर्क और डेटा पैक ऑफ़र में उपलब्ध हों। अनुरोध भेजने से पहले गंतव्य नंबर, नेटवर्क के वास्तविक डेटा पैक और उसकी वैधता जाँचें। एक रिवॉर्ड डिवाइस के लिए आरक्षित हर नंबर दूसरे डिवाइस पर उपयोग नहीं किया जा सकता, भले ही अलग नेटवर्क चुना जाए। एक ही नंबर का दोबारा उपयोग सिस्टम के नेटवर्क नियमों के अधीन है। रिवॉर्ड का अनुरोध भेजने के बाद उस ट्रांज़ैक्शन का गंतव्य नंबर और नेटवर्क लॉक रहते हैं। नया रिवॉर्ड इन नियमों के अनुसार किसी दूसरे पात्र नंबर पर माँगा जा सकता है।';

  @override
  String get termsConditionsSection11Paragraph2 =>
      'रिवॉर्ड अर्जित होना, दावा भेजना और डिलीवरी की पुष्टि अलग-अलग चरण हैं। डिलीवरी लंबित, प्रोसेसिंग में, समीक्षा में, पूरी या असफल हो सकती है। अनुरोध का समय समाप्त होना असफलता का प्रमाण नहीं है। दूसरा दावा करने से पहले मौजूदा ट्रांज़ैक्शन जाँचें या सहायता के लिए संपर्क करें। डिलीवरी का समय जाँच, VTpass और मोबाइल नेटवर्क पर निर्भर करता है; ऑफ़र में स्पष्ट रूप से न बताए जाने पर निश्चित समय का वादा नहीं किया जाता। कार्यक्रम मोबाइल डेटा पैक देता है, नकद भुगतान नहीं।';

  @override
  String get termsConditionsSection12Title =>
      'विज्ञापन और तीसरे पक्ष की सेवाएँ';

  @override
  String get termsConditionsSection12Paragraph1 =>
      'StatusMonkey Android, Google Play, होस्टिंग प्रदाताओं, VTpass, संबंधित मोबाइल नेटवर्क, Google AdMob और Google UMP का उपयोग करता है या उनके साथ काम करता है। रिवॉर्ड की उपलब्धता से अलग, लागू गोपनीयता विकल्पों और आवश्यकताओं के अनुसार विभिन्न देशों में विज्ञापन दिखाए जा सकते हैं। रिवॉर्ड डेटा पैक नेटवर्क के अनुसार अलग हो सकते हैं और प्रदाता वैधता, गंतव्य या नेटवर्क से जुड़े प्रतिबंध लागू कर सकते हैं।';

  @override
  String get termsConditionsSection12Paragraph2 =>
      'विज्ञापन दिखने का अर्थ यह नहीं है कि StatusMonkey संबंधित उत्पाद, सेवा या विज्ञापनदाता का समर्थन करता है। विज्ञापन से खुलने वाली वेबसाइटों और अन्य तीसरे पक्ष की सेवाओं की अपनी शर्तें और गोपनीयता नीतियाँ होती हैं; जानकारी देने या खरीदारी करने से पहले उन्हें पढ़ें। उनकी रुकावटें या प्रतिबंध उपलब्धता और डिलीवरी को प्रभावित कर सकते हैं। अनसुलझे रिवॉर्ड दावों के लिए StatusMonkey सहायता से संपर्क करें। तीसरे पक्ष की भागीदारी ऐसे दायित्वों या उपभोक्ता अधिकारों को समाप्त नहीं करती जिन्हें कानून के अनुसार हटाया नहीं जा सकता।';

  @override
  String get termsConditionsSection13Title => 'बौद्धिक संपदा';

  @override
  String get termsConditionsSection13Paragraph1 =>
      'जब तक अन्यथा न बताया गया हो, StatusMonkey का मूल सॉफ़्टवेयर, डिज़ाइन, ब्रांडिंग, इंटरफ़ेस, ग्राफ़िक्स, टेक्स्ट और अन्य मूल सामग्री लागू बौद्धिक संपदा कानूनों से सुरक्षित हैं।';

  @override
  String get termsConditionsSection13Paragraph2 =>
      'ऐप या उसके मूल हिस्सों को कॉपी, बदलना, वितरित करना, बेचना, उप-लाइसेंस देना या व्यावसायिक रूप से उपयोग करना अनुमत नहीं है, सिवाय जहाँ लागू कानून या संबंधित अधिकारधारक अनुमति दे। इससे आपकी अपनी सामग्री पर पहले से मौजूद अधिकार सीमित नहीं होते।';

  @override
  String get termsConditionsSection14Title => 'सेवा की उपलब्धता और बदलाव';

  @override
  String get termsConditionsSection14Paragraph1 =>
      'लागू कानून द्वारा अनुमत सीमा तक, StatusMonkey “जैसा है” और “जैसा उपलब्ध है” के आधार पर दिया जाता है। रुकावटें, त्रुटियाँ, देरी या संगतता की समस्याएँ हो सकती हैं।';

  @override
  String get termsConditionsSection14Paragraph2 =>
      'Android या WhatsApp अपडेट, डिवाइस सेटिंग्स, स्टोरेज की सीमाएँ, कनेक्शन, होस्टिंग में रुकावटें और प्रदाताओं के बदलाव कार्यक्षमता को प्रभावित कर सकते हैं। तकनीकी, परिचालन, सुरक्षा या कानूनी कारणों से हम सुविधाएँ और भविष्य के ऑफ़र बदल, रोक या बंद कर सकते हैं।';

  @override
  String get termsConditionsSection14Paragraph3 =>
      'मौजूदा प्रतिभागियों के दायित्वों या अर्जित रिवॉर्ड को प्रभावित करने वाले महत्वपूर्ण बदलाव बताए जाने चाहिए और लागू कानून के अनुसार निष्पक्ष तरीके से संभाले जाने चाहिए। सामान्य उपलब्धता संबंधी सीमाएँ वैध रूप से अर्जित रिवॉर्ड अपने-आप रद्द नहीं करतीं। पात्रता या डिलीवरी के अनसुलझे मुद्दों के लिए सहायता से संपर्क करें।';

  @override
  String get termsConditionsSection15Title => 'दायित्व की सीमा';

  @override
  String get termsConditionsSection15Paragraph1 =>
      'लागू कानून द्वारा अनुमत सीमा तक, StatusMonkey के उपयोग से उत्पन्न अप्रत्यक्ष, आकस्मिक, विशेष या परिणामी नुकसान के लिए हम उत्तरदायी नहीं हैं।';

  @override
  String get termsConditionsSection15Paragraph2 =>
      'जहाँ कानून अनुमति देता है, इसमें फ़ाइलों, डेटा या मुनाफ़े की हानि, या डिवाइस, कनेक्शन और तीसरे पक्ष की सेवाओं से हुई रुकावटें शामिल हो सकती हैं। ये सीमाएँ किसी वैध रिवॉर्ड दावे पर लागू विशेष दायित्वों को समाप्त नहीं करतीं।';

  @override
  String get termsConditionsSection15Paragraph3 =>
      'इन शर्तों का कोई हिस्सा ऐसे दायित्व, उपाय या उपभोक्ता अधिकार को हटाता या सीमित नहीं करता जिसे कानून के अनुसार हटाया या सीमित नहीं किया जा सकता।';

  @override
  String get termsConditionsSection16Title =>
      'प्रतिबंध, समीक्षा और उपयोग बंद करना';

  @override
  String get termsConditionsSection16Paragraph1 =>
      'आप किसी भी समय StatusMonkey का उपयोग बंद कर सकते हैं। ऐप अनइंस्टॉल करने से सर्वर रिकॉर्ड अपने-आप नहीं हटते, भेजा गया ट्रांज़ैक्शन रद्द नहीं होता और रेफ़रल की पात्रता रीसेट नहीं होती। मौजूदा दावों या डेटा हटाने के अनुरोध के लिए सहायता से संपर्क करें।';

  @override
  String get termsConditionsSection16Paragraph2 =>
      'धोखाधड़ी, दुरुपयोग, सुरक्षा जोखिम या ऑफ़र की शर्तों के उल्लंघन का प्रमाण होने पर हम भागीदारी सीमित कर सकते हैं या संबंधित रिवॉर्ड समीक्षा के लिए रोक सकते हैं। यदि कोई प्रतिबंध या पात्रता का निर्णय गलत लगता है, तो सहायता से संपर्क करें। प्रतिबंध लागू कानून के अनुसार संभाले जाने चाहिए।';

  @override
  String get termsConditionsSection17Title => 'इन शर्तों में बदलाव';

  @override
  String get termsConditionsSection17Paragraph1 =>
      'सुविधाओं, रिवॉर्ड नियमों, सेवा व्यवस्थाओं या लागू आवश्यकताओं में बदलाव होने पर हम इन शर्तों को अपडेट कर सकते हैं।';

  @override
  String get termsConditionsSection17Paragraph2 =>
      'शर्तें बदलने पर हम ऊपर दिया दिनांक अपडेट करेंगे और जहाँ आवश्यक होगा, अतिरिक्त सूचना देंगे या आपकी सहमति लेंगे।';

  @override
  String get termsConditionsSection17Paragraph3 =>
      'बदलाव लागू कानून और आवश्यक सूचना के अनुसार लागू होंगे। वे मौजूदा अधिकार अपने-आप समाप्त नहीं करते और पहले से पूरी की गई रिवॉर्ड आवश्यकताओं में अनुचित पिछली तारीख से बदलाव की अनुमति नहीं देते।';

  @override
  String get termsConditionsSection18Title => 'लागू कानून और उपभोक्ता अधिकार';

  @override
  String get termsConditionsSection18Paragraph1 =>
      'ये शर्तें लागू कानून के अधीन हैं, जिनमें सेवाओं और उनके उपयोग पर लागू अनिवार्य कानून शामिल हैं।';

  @override
  String get termsConditionsSection18Paragraph2 =>
      'इन शर्तों का कोई हिस्सा अनिवार्य उपभोक्ता संरक्षण कानूनों या अन्य लागू कानूनी आवश्यकताओं से मिलने वाले अधिकारों या उपायों को समाप्त नहीं करता।';

  @override
  String get termsConditionsSection19Title => 'संपर्क और रिवॉर्ड सहायता';

  @override
  String get termsConditionsSection19Paragraph1 =>
      'इन शर्तों, पात्रता, टास्क की प्रगति, रिवॉर्ड डिलीवरी या समीक्षा के निर्णय के बारे में प्रश्नों के लिए नीचे दिए विवरण से संपर्क करें। उपलब्ध होने पर संबंधित ऑफ़र और रिवॉर्ड या ट्रांज़ैक्शन संदर्भ शामिल करें। पासवर्ड या प्रमाणीकरण टोकन न भेजें।';

  @override
  String get termsConditionsContactName => 'Iszy_Man';

  @override
  String get termsConditionsContactEmail => 'iszifyaws@gmail.com';

  @override
  String get termsConditionsCopyright =>
      '© 2026 Iszy_Man. सर्वाधिकार सुरक्षित।';

  @override
  String get termsConditionsFooterDisclaimer =>
      'StatusMonkey एक स्वतंत्र ऐप है। इसकी सेवाओं और रिवॉर्ड ऑफ़र का WhatsApp या Meta Platforms, Inc. से कोई संबंध नहीं है।';

  @override
  String get status => 'स्टेटस';

  @override
  String get alreadySavedToGallery => 'आपकी गैलरी में पहले से सेव है।';

  @override
  String get savedToGallery => 'आपकी गैलरी में सेव हो गया।';

  @override
  String get unableToSaveStatus => 'स्टेटस सेव नहीं हो सका।';

  @override
  String unableToSaveStatusWithError(Object error) {
    return 'स्टेटस सेव नहीं हो सका: $error';
  }

  @override
  String get unableToShareStatus => 'स्टेटस शेयर नहीं हो सका।';

  @override
  String unableToShareStatusWithError(Object error) {
    return 'स्टेटस शेयर नहीं हो सका: $error';
  }

  @override
  String get videoFileDoesNotExist => 'वीडियो फ़ाइल मौजूद नहीं है।';

  @override
  String get videoFileIsEmpty => 'वीडियो फ़ाइल खाली है।';

  @override
  String get unableToPlayVideo => 'वीडियो नहीं चल सका।';

  @override
  String get saving => 'सेव हो रहा है...';

  @override
  String get download => 'डाउनलोड करें';

  @override
  String get sharing => 'शेयर हो रहा है...';

  @override
  String get share => 'शेयर करें';

  @override
  String saveSourceStatusTitle(Object sourceName) {
    return '$sourceName के स्टेटस सेव करें\nवीडियो और फ़ोटो';
  }

  @override
  String get allowAccessToStatusesFolder =>
      '\".Statuses\" फ़ोल्डर का\nऐक्सेस दें';

  @override
  String get allowAccessButton => 'ऐक्सेस दें 👈';

  @override
  String get repost => 'दोबारा पोस्ट करें';

  @override
  String get save => 'सेव करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get setupFolderInstructions =>
      '**स्टेटस का ऐक्सेस सेट करने के चरण**\n\n• नीचे अपना ऐप चुनें\n• **इस फ़ोल्डर का उपयोग करें** पर टैप करें\n• फिर स्टेटस देखने के लिए **अनुमति दें** पर टैप करें।';

  @override
  String get folderTab => 'फ़ोल्डर';

  @override
  String get folderNew => 'नया फ़ोल्डर';

  @override
  String get folderRename => 'फ़ोल्डर का नाम बदलें';

  @override
  String get folderName => 'फ़ोल्डर का नाम';

  @override
  String get folderCreate => 'बनाएँ';

  @override
  String get folderDuplicateName => 'इस नाम का फ़ोल्डर पहले से मौजूद है।';

  @override
  String get folderNameInvalid => '1 से 40 अक्षरों का नाम दर्ज करें।';

  @override
  String get folderOperationFailed =>
      'फ़ोल्डर अपडेट नहीं हो सके। फिर से कोशिश करें।';

  @override
  String get folderMoveTo => 'फ़ोल्डर में ले जाएँ';

  @override
  String get folderNoFolder => 'कोई फ़ोल्डर नहीं';

  @override
  String get folderKeepInAll => 'बिना फ़ोल्डर के फ़ोटो और वीडियो में रखें';

  @override
  String folderItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
      zero: 'कोई आइटम नहीं',
    );
    return '$_temp0';
  }

  @override
  String get folderOptions => 'विकल्प';

  @override
  String get folderSelect => 'चुनें';

  @override
  String get folderDelete => 'फ़ोल्डर हटाएँ';

  @override
  String folderDeleteTitle(String name) {
    return '“$name” हटाएँ?';
  }

  @override
  String get folderDeleteExplanation =>
      'आपकी फ़ोटो और वीडियो फ़ोटो और वीडियो वाले टैब में बनी रहेंगी। केवल यह फ़ोल्डर हटाया जाएगा।';

  @override
  String get folderItemsMoved => 'फ़ोल्डर अपडेट हो गया।';

  @override
  String get folderEmptyList =>
      'अपनी सेव की गई फ़ोटो और वीडियो व्यवस्थित करने के लिए पहला फ़ोल्डर बनाएँ।';

  @override
  String folderSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम चुने गए',
      one: '1 आइटम चुना गया',
      zero: 'कोई आइटम नहीं चुना गया',
    );
    return '$_temp0';
  }

  @override
  String get folderSelectAll => 'सभी चुनें';

  @override
  String get folderMove => 'स्थानांतरित करें';

  @override
  String get folderNoItems => 'यहाँ अभी कोई आइटम सेव नहीं है';

  @override
  String get folderAddHint =>
      'सेव किए गए टैब में फ़ोटो या वीडियो चुनें और फ़ोल्डर में ले जाएँ पर टैप करें।';

  @override
  String get folderSaveHint => 'सेव किए गए स्टेटस यहाँ दिखाई देंगे।';

  @override
  String get folderRetry => 'फिर से कोशिश करें';

  @override
  String get folderLoadFailed =>
      'सेव किया गया मीडिया या फ़ोल्डर लोड नहीं हो सके। फिर से कोशिश करें।';

  @override
  String get folderOpenFailed =>
      'यह सेव किया गया आइटम नहीं खुल सका। रीफ़्रेश करें और फिर से कोशिश करें।';

  @override
  String get folderStatusSaved => 'स्टेटस सेव हो गया';

  @override
  String get folderAddTo => 'फ़ोल्डर में जोड़ें';

  @override
  String folderMovedSuccess(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्टेटस सफलतापूर्वक “$name” में स्थानांतरित हो गए।',
      one: 'स्टेटस सफलतापूर्वक “$name” में स्थानांतरित हो गया।',
    );
    return '$_temp0';
  }

  @override
  String get shareApp => 'ऐप शेयर करें';

  @override
  String get shareAppSubtitle =>
      'अपने दोस्तों को StatusMonkey के बारे में बताएँ';

  @override
  String get shareAppTitle => 'StatusMonkey शेयर करें';

  @override
  String get shareAppSubject => 'StatusMonkey आज़माएँ';

  @override
  String get shareAppMessage =>
      'StatusMonkey से WhatsApp स्टेटस की फ़ोटो और वीडियो सेव करें, व्यवस्थित करें और शेयर करें। WhatsApp और WhatsApp Business दोनों के साथ काम करता है।\n\nGoogle Play से डाउनलोड करें:';

  @override
  String get shareAppError =>
      'शेयर करने के विकल्प नहीं खुल सके। कृपया दोबारा कोशिश करें।';

  @override
  String get videoEditor => 'एडिटर';

  @override
  String get videoEditorTitle => 'वीडियो एडिटर';

  @override
  String get videoEditorTrim => 'ट्रिम करें';

  @override
  String get videoEditorPause => 'प्रीव्यू रोकें';

  @override
  String get videoEditorPreview => 'चुना हुआ हिस्सा चलाएँ';

  @override
  String get videoEditorSave => 'वीडियो सेव करें';

  @override
  String get videoEditorError =>
      'इस वीडियो को प्रोसेस नहीं किया जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get videoEditorFilters => 'फ़िल्टर';

  @override
  String get videoEditorText => 'टेक्स्ट';

  @override
  String get videoEditorAddText => 'टेक्स्ट जोड़ें';

  @override
  String get videoEditorOriginal => 'मूल';

  @override
  String get videoEditorWarm => 'गर्म';

  @override
  String get videoEditorMonochrome => 'ब्लैक एंड व्हाइट';

  @override
  String get videoEditorFont => 'फ़ॉन्ट';

  @override
  String get videoEditorColor => 'रंग';

  @override
  String get videoEditorClassic => 'क्लासिक';

  @override
  String get videoEditorSerif => 'सेरिफ़';

  @override
  String get videoEditorMono => 'मोनो';

  @override
  String get videoEditorWhite => 'सफ़ेद';

  @override
  String get videoEditorMint => 'मिंट ग्रीन';

  @override
  String get videoEditorYellow => 'पीला';

  @override
  String get videoEditorCoral => 'कोरल';

  @override
  String get videoEditorBlue => 'नीला';

  @override
  String get videoEditorShareOptions => 'शेयर करने के विकल्प';

  @override
  String get videoEditorPreparing => 'वीडियो तैयार हो रहा है…';

  @override
  String get videoEditorBold => 'बोल्ड';

  @override
  String get videoEditorDragText => 'टेक्स्ट को खींचकर उसकी जगह बदलें';

  @override
  String get videoEditorCaptionHint => 'टेक्स्ट या इमोजी जोड़ें';

  @override
  String get videoEditorSize => 'आकार';

  @override
  String get videoEditorMoreFonts => 'और फ़ॉन्ट';

  @override
  String get videoEditorMoreColors => 'और रंग';

  @override
  String get videoEditorCondensed => 'संकरी';

  @override
  String get videoEditorLight => 'पतली';

  @override
  String get videoEditorScript => 'हस्तलिखित';

  @override
  String get videoEditorMute => 'वीडियो की आवाज़ बंद करें';

  @override
  String get videoEditorUnmute => 'वीडियो की आवाज़ चालू करें';

  @override
  String get videoEditorMuted => 'वीडियो की आवाज़ बंद है';

  @override
  String get videoEditorSoundRestored => 'वीडियो की आवाज़ फिर चालू है';

  @override
  String get videoEditorFilterCool => 'ठंडा';

  @override
  String get videoEditorFilterRose => 'गुलाबी';

  @override
  String get videoEditorFilterDusk => 'सांझ';
}
