// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'StatusMonkey';

  @override
  String get chooseLanguage => 'Choisissez votre langue';

  @override
  String get selectPreferredLanguage => 'Sélectionnez votre langue préférée';

  @override
  String get continueButton => 'Continuer';

  @override
  String get allowAccess => 'Autoriser l\'accès';

  @override
  String get statuses => 'Statuts';

  @override
  String get saved => 'Enregistrés';

  @override
  String get savedStatusesTitle => 'Statuts enregistrés';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get generalSettings => 'Paramètres généraux';

  @override
  String get manageWhatsAppStatusSources =>
      'Gérez vos préférences et les paramètres de l’application.';

  @override
  String get openWhatsApp => 'Ouvrir WhatsApp';

  @override
  String get returnDirectlyToWhatsApp => 'Retourner directement sur WhatsApp';

  @override
  String get howToUseStatusly => 'Comment utiliser StatusMonkey';

  @override
  String get learnHowToViewAndSaveStatuses =>
      'Découvrez comment voir et enregistrer les statuts';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get learnHowStatuslyHandlesInformation =>
      'Découvrez comment StatusMonkey gère vos informations';

  @override
  String get termsAndConditions => 'Conditions générales';

  @override
  String get readTermsForUsingStatusly =>
      'Lisez les conditions d\'utilisation de StatusMonkey';

  @override
  String get contactSupport => 'Contacter le support';

  @override
  String get getHelpWithStatusly => 'Obtenez de l\'aide avec StatusMonkey';

  @override
  String get statusAccessIsConfigured => 'L\'accès aux statuts est configuré';

  @override
  String get statusFolderNeedsConfiguration =>
      'Le dossier des statuts doit être configuré';

  @override
  String get noEmailAppFound =>
      'Aucune application de messagerie n\'a été trouvée sur cet appareil.';

  @override
  String get unableToOpenEmail =>
      'Impossible d\'ouvrir votre application de messagerie.';

  @override
  String get onboardingDescription =>
      'Enregistrez des photos et des vidéos depuis les statuts WhatsApp.';

  @override
  String get getStarted => 'Commencer';

  @override
  String get byContinuingYouAcknowledgeOur =>
      'En continuant, vous reconnaissez notre';

  @override
  String get and => 'et';

  @override
  String get saveStatus => 'Enregistrer le statut';

  @override
  String get savePhotosAndVideosFromWhatsAppStatuses =>
      'Enregistrez les photos et vidéos de vos statuts WhatsApp.';

  @override
  String get statusAccessIsReady => 'L\'accès aux statuts est prêt';

  @override
  String get setUpStatusAccess => 'Configurer l’accès aux statuts';

  @override
  String get whatsappNotFound => 'WhatsApp introuvable';

  @override
  String get installWhatsAppOrBusinessToUseStatusly =>
      'Installez WhatsApp ou WhatsApp Business pour utiliser StatusMonkey.';

  @override
  String get noVideosFound => 'Aucune vidéo trouvée';

  @override
  String get noImagesFound => 'Aucune image trouvée';

  @override
  String get videoStatusesWillAppearHere =>
      'Les statuts vidéo apparaîtront ici. Si une vidéo manque, essayez de la regarder du début à la fin dans WhatsApp ou WhatsApp Business. Revenez ensuite ici et actualisez la liste.';

  @override
  String get imageStatusesWillAppearHere =>
      'Les statuts image apparaîtront ici.';

  @override
  String get noSavedVideos => 'Aucune vidéo enregistrée';

  @override
  String get noSavedImages => 'Aucune image enregistrée';

  @override
  String get videosYouSaveWillAppearHere =>
      'Les vidéos que vous enregistrez apparaîtront ici.';

  @override
  String get imagesYouSaveWillAppearHere =>
      'Les images que vous enregistrez apparaîtront ici.';

  @override
  String get howToSaveAStatus => 'Comment enregistrer un statut';

  @override
  String viewAStatusOn(Object sourceName) {
    return 'Voir un statut sur $sourceName';
  }

  @override
  String get openSaveStatusly => 'Ouvrir StatusMonkey';

  @override
  String get returnToSaveStatuslyAfterViewing =>
      'Retournez dans StatusMonkey après avoir consulté le statut.';

  @override
  String get saveOrDownloadTheStatus => 'Enregistrer ou télécharger le statut';

  @override
  String get viewedStatusWillAppearHere =>
      'Le statut consulté apparaîtra ici. Ouvrez-le et appuyez sur le bouton Enregistrer ou Télécharger.';

  @override
  String openSource(Object sourceName) {
    return 'Ouvrir $sourceName';
  }

  @override
  String get exitStatusly => 'Quitter StatusMonkey ?';

  @override
  String get areYouSureYouWantToCloseTheApp =>
      'Voulez-vous vraiment fermer l\'application ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get exit => 'Quitter';

  @override
  String get unableToOpenWhatsApp => 'Impossible d\'ouvrir WhatsApp.';

  @override
  String sourceNotInstalled(Object sourceName) {
    return '$sourceName n\'est pas installé.';
  }

  @override
  String sourceStatusAccessReady(Object sourceName) {
    return 'L\'accès aux statuts de $sourceName est prêt.';
  }

  @override
  String get pleaseSelectStatusesFolder =>
      'Veuillez sélectionner le dossier .Statuses.';

  @override
  String unableToSetUpStatusAccess(Object error) {
    return 'Impossible de configurer l\'accès aux statuts : $error';
  }

  @override
  String unableToOpenStatus(Object error) {
    return 'Impossible d\'ouvrir le statut : $error';
  }

  @override
  String get openWhatsAppTooltip => 'Ouvrir WhatsApp';

  @override
  String openSourceAndViewStatus(Object sourceName) {
    return 'Ouvrez $sourceName et consultez la photo ou la vidéo que vous souhaitez enregistrer.';
  }

  @override
  String get images => 'Images';

  @override
  String get videos => 'Vidéos';

  @override
  String get statusPhotosAndVideoDownloader =>
      'Téléchargeur de photos et vidéos de statuts';

  @override
  String get loading => 'Chargement...';

  @override
  String get howToUseDescription =>
      'Enregistrez les photos et vidéos des statuts WhatsApp directement sur votre appareil.';

  @override
  String get howToUseStep1Title => 'Choisir WhatsApp';

  @override
  String get howToUseStep1Description =>
      'Sélectionnez WhatsApp ou WhatsApp Business selon la source de statuts que vous souhaitez utiliser.';

  @override
  String get howToUseStep2Title =>
      'Autoriser StatusMonkey à accéder aux statuts';

  @override
  String get howToUseStep2Description =>
      'Android vous demandera d\'autoriser StatusMonkey à accéder au dossier de statuts WhatsApp sélectionné. Suivez les instructions d\'Android et confirmez la sélection du dossier.';

  @override
  String get howToUseStep3Title => 'Afficher les statuts disponibles';

  @override
  String get howToUseStep3Description =>
      'Une fois l\'accès configuré, StatusMonkey affichera les photos et vidéos de statut disponibles dans l\'onglet Statuts.';

  @override
  String get howToUseStep4Title => 'Ouvrir un statut';

  @override
  String get howToUseStep4Description =>
      'Appuyez sur une photo ou une vidéo pour la regarder. Les vidéos peuvent être lues directement dans StatusMonkey.';

  @override
  String get howToUseStep5Title => 'Enregistrer un statut';

  @override
  String get howToUseStep5Description =>
      'Utilisez l\'option d\'enregistrement lorsque vous consultez un statut pour enregistrer la photo ou la vidéo sélectionnée sur votre appareil.';

  @override
  String get howToUseStep6Title => 'Retrouver vos fichiers enregistrés';

  @override
  String get howToUseStep6Description =>
      'Les photos et vidéos enregistrées sont disponibles dans l\'onglet Enregistrés de StatusMonkey. Elles sont également stockées sur votre appareil.';

  @override
  String get howToUseStep7Title => 'Partager un statut';

  @override
  String get howToUseStep7Description =>
      'Utilisez l\'option de partage pour envoyer des fichiers multimédias compatibles via d\'autres applications installées sur votre appareil.';

  @override
  String get howToUseUsefulTips => 'Conseils utiles';

  @override
  String get howToUseTip1 =>
      'Si vous utilisez WhatsApp et WhatsApp Business, configurez chaque source séparément depuis les Paramètres.';

  @override
  String get howToUseTip2 =>
      'StatusMonkey n\'envoie pas vos photos ou vidéos de statut vers un serveur StatusMonkey. Les fichiers multimédias pris en charge sont traités localement sur votre appareil.';

  @override
  String get howToUseTip3 =>
      'Si un nouveau statut n\'apparaît pas immédiatement, revenez dans l\'onglet Statuts et actualisez la liste.';

  @override
  String get howToUseTip4 =>
      'Enregistrez ou partagez uniquement les fichiers multimédias de statut que vous êtes autorisé à utiliser.';

  @override
  String get howToUseNeedHelp => 'Besoin d\'aide ?';

  @override
  String get howToUseHelpDescription =>
      'Si vous rencontrez un problème lors de l\'utilisation de StatusMonkey, contactez le support depuis l\'écran Paramètres.';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get privacyPolicyHeading =>
      'Politique de confidentialité de StatusMonkey';

  @override
  String get lastUpdated => 'Dernière mise à jour : 17 novembre 2026';

  @override
  String get privacyPolicyIntro =>
      'StatusMonkey vous aide à consulter, enregistrer, organiser et partager les photos et vidéos de statut de WhatsApp et WhatsApp Business. Les récompenses ne sont pas disponibles dans toutes les versions de l’application. Les sections ci-dessous concernant les récompenses s’appliquent uniquement lorsque ces fonctionnalités sont activées. Les versions dans lesquelles les récompenses sont désactivées n’effectuent aucune inscription aux récompenses, aucune vérification d’éligibilité et aucune transmission de données sur les activités admissibles. Lorsque les récompenses sont activées, leur disponibilité est limitée aux utilisateurs éligibles au Nigeria et le pays approximatif est vérifié à partir de votre adresse IP. La publicité est indépendante de l’éligibilité aux récompenses : les versions avec publicité peuvent afficher des annonces au Nigeria et ailleurs. La langue sélectionnée ne détermine ni votre pays ni votre éligibilité aux récompenses. Les fonctionnalités et le traitement des données dépendent de la version installée de l’application.';

  @override
  String get privacySection1 => '1. Introduction';

  @override
  String get privacySection1Paragraph1 =>
      'Cette Politique de confidentialité explique comment StatusMonkey, proposée par Iszy_Man, traite les informations lorsque vous utilisez l\'application mobile StatusMonkey.';

  @override
  String get privacySection1Paragraph2 =>
      'StatusMonkey traite les photos et vidéos de statut localement sur votre appareil et ne nécessite ni nom d\'utilisateur ni mot de passe pour ses fonctionnalités principales. Ses fonctionnalités de récompenses utilisent un profil d\'appareil conservé sur le serveur pour enregistrer la participation, les parrainages, les activités admissibles et les demandes de récompenses. L\'absence de connexion classique ne signifie pas qu\'aucune information n\'est collectée.';

  @override
  String get privacySection1Paragraph3 =>
      'Cette politique explique le traitement local des médias ainsi que les informations traitées par notre API de récompenses, notre infrastructure d\'hébergement et nos prestataires de publicité et de gestion du consentement. Certains traitements liés aux récompenses peuvent commencer automatiquement au démarrage de l\'application dans une région éligible, avant que vous ne rejoigniez une offre. StatusMonkey utilise Google AdMob pour la publicité et la plateforme Google User Messaging Platform (UMP) pour les messages de confidentialité et les choix de consentement applicables.';

  @override
  String get privacySection2 =>
      '2. Informations auxquelles StatusMonkey accède';

  @override
  String get privacySection2Paragraph1 =>
      'StatusMonkey peut accéder aux photos et vidéos stockées dans les emplacements pris en charge des fichiers multimédias de statuts WhatsApp sur votre appareil Android lorsque vous accordez à l\'application les autorisations nécessaires ou sélectionnez le dossier approprié à l\'aide du système Android de sélection de fichiers ou de dossiers.';

  @override
  String get privacySection2Paragraph2 =>
      'Cet accès est nécessaire au fonctionnement principal de StatusMonkey : afficher les fichiers multimédias de statuts WhatsApp disponibles afin que vous puissiez les consulter et les enregistrer sur votre appareil.';

  @override
  String get privacySection2Paragraph3 =>
      'Selon votre appareil, votre version d\'Android et les applications WhatsApp installées, StatusMonkey peut prendre en charge les dossiers de statuts WhatsApp et WhatsApp Business.';

  @override
  String get privacySection3 =>
      '3. Utilisation des fichiers multimédias accessibles par StatusMonkey';

  @override
  String get privacySection3Paragraph1 =>
      'StatusMonkey utilise les photos et vidéos de statuts auxquelles il accède pour fournir les fonctionnalités de l\'application, notamment :';

  @override
  String get privacyBulletDisplayStatuses =>
      'Afficher les photos et vidéos de statuts disponibles.';

  @override
  String get privacyBulletViewStatuses =>
      'Vous permettre de consulter les fichiers multimédias des statuts.';

  @override
  String get privacyBulletSaveStatuses =>
      'Vous permettre d\'enregistrer les fichiers multimédias de statuts sélectionnés.';

  @override
  String get privacyBulletViewSaved =>
      'Vous permettre de consulter les fichiers multimédias enregistrés avec l\'application.';

  @override
  String get privacyBulletShareMedia =>
      'Vous permettre d\'utiliser les fonctions prises en charge de partage ou d\'ouverture sur votre appareil.';

  @override
  String get privacySection3Paragraph2 =>
      'StatusMonkey n\'envoie pas vos photos ou vidéos de statut à son serveur de récompenses. Pour vérifier les activités admissibles, l\'application peut transmettre une empreinte de hachage du contenu et des métadonnées relatives à un statut enregistré avec succès. Ces métadonnées sont distinctes de la photo ou de la vidéo.';

  @override
  String get privacySection4 =>
      '4. Informations traitées pour les récompenses et le support';

  @override
  String get privacySection4Paragraph1 =>
      'Selon votre éligibilité, la version installée et les fonctionnalités utilisées, StatusMonkey traite les informations suivantes pour les récompenses et le support. Les informations liées à la publicité sont décrites séparément à la section 9.';

  @override
  String get privacyBulletName =>
      'Identification de l\'appareil : l\'application transmet votre Android ID à notre API, qui en dérive un identifiant haché pour l\'enregistrement, l\'authentification et la prévention de la fraude. Cet identifiant est pseudonyme, et non anonyme.';

  @override
  String get privacyBulletPhone =>
      'Informations de livraison : le numéro de téléphone et le réseau mobile sélectionnés, la récompense ou le forfait demandé, les références de transaction, les messages de traitement et l\'état de livraison. Nous conservons également une empreinte hachée du numéro, des éléments partiels du numéro et son association avec un appareil afin d\'empêcher plusieurs appareils de réserver le même numéro. Les numéros de destination complets sont également traités dans les enregistrements des demandes de récompenses.';

  @override
  String get privacyBulletEmail =>
      'Correspondance avec le support : si vous nous contactez par e-mail, nous recevons votre adresse et les informations contenues dans votre message.';

  @override
  String get privacyBulletWhatsAppCredentials =>
      'Informations de parrainage : codes de parrainage, attribution d\'installation obtenue via Google Play lorsqu\'elle est disponible, relations entre les appareils du parrain et du filleul, et enregistrements de validation des critères.';

  @override
  String get privacyBulletWhatsAppMessages =>
      'Informations sur les enregistrements admissibles : empreinte hachée du contenu, type de média, catégorie de l\'application source, taille du fichier et horodatages de l\'activité. Ces informations servent à calculer la progression des tâches et à détecter les doublons.';

  @override
  String get privacyBulletWhatsAppContacts =>
      'Informations sur les campagnes et les récompenses : offres rejointes, progression des tâches, récompenses obtenues, éligibilité aux cycles récurrents et historique des demandes.';

  @override
  String get privacyBulletPasswords =>
      'Informations d\'authentification : les jetons d\'authentification de l\'appareil pour les récompenses sont conservés à l\'aide du mécanisme de stockage sécurisé de l\'application. L\'API conserve des empreintes hachées des jetons et des informations sur leur expiration.';

  @override
  String get privacyBulletPayment =>
      'Informations de connexion : nos serveurs et notre infrastructure d\'hébergement reçoivent votre adresse IP et des informations techniques sur les requêtes. Les journaux opérationnels peuvent contenir des horodatages et des informations sur les erreurs.';

  @override
  String get privacyBulletLocation =>
      'Pays approximatif : notre API utilise votre adresse IP publique et une base de données de pays par IP conservée sur le serveur pour vérifier la disponibilité régionale des récompenses. Cela ne nécessite pas d\'accès GPS et ne détermine ni votre nationalité ni votre position exacte. Les VPN, les déplacements et le routage réseau peuvent modifier le résultat.';

  @override
  String get privacySection4Paragraph2 =>
      'StatusMonkey ne demande ni votre mot de passe WhatsApp, ni vos messages privés, ni vos contacts, ni vos coordonnées de carte bancaire, ni votre position GPS pour ses fonctionnalités principales et ses récompenses. Un numéro de téléphone est nécessaire pour demander la livraison d\'une récompense en données mobiles. Aucune connexion avec un nom ou une adresse e-mail n\'est requise. L\'identifiant d\'appareil utilisé pour les récompenses est distinct des identifiants pouvant être utilisés par les services publicitaires.';

  @override
  String get privacySection5 =>
      '5. Stockage local et préférences de l\'application';

  @override
  String get privacySection5Paragraph1 =>
      'StatusMonkey conserve sur votre appareil des préférences telles que la langue sélectionnée, l\'état du parcours d\'accueil, la source WhatsApp sélectionnée, l\'organisation des dossiers et d\'autres réglages.';

  @override
  String get privacySection5Paragraph2 =>
      'Les jetons d\'authentification des récompenses sont conservés à l\'aide du mécanisme de stockage sécurisé de l\'application. Les résultats de disponibilité et d\'autres informations peuvent être temporairement mis en cache en mémoire afin de réduire les requêtes répétées.';

  @override
  String get privacySection5Paragraph3 =>
      'Les services Google de publicité et de gestion du consentement peuvent également stocker des informations sur votre appareil ou y accéder, notamment des identifiants, l\'état du consentement, les préférences de confidentialité et la configuration des messages. Les enregistrements de récompenses conservés sur le serveur sont distincts des préférences locales et peuvent subsister après la désinstallation.';

  @override
  String get privacySection6 => '6. Photos et vidéos enregistrées';

  @override
  String get privacySection6Paragraph1 =>
      'Lorsque vous choisissez d\'enregistrer une photo ou une vidéo avec StatusMonkey, le fichier résultant est stocké sur votre appareil conformément à la fonctionnalité d\'enregistrement de l\'application et au système de stockage Android.';

  @override
  String get privacySection6Paragraph2 =>
      'StatusMonkey ne conserve pas de copie sur serveur de vos fichiers multimédias de statuts enregistrés dans le cadre du fonctionnement normal de l\'application.';

  @override
  String get privacySection6Paragraph3 =>
      'Les fichiers que vous enregistrez restent sur votre appareil jusqu\'à ce que vous décidiez de les supprimer à l\'aide des fonctionnalités disponibles de votre appareil, de votre galerie, de votre gestionnaire de fichiers ou de l\'application.';

  @override
  String get privacySection7 => '7. Partage d\'informations avec des tiers';

  @override
  String get privacySection7Paragraph1 =>
      'Des informations peuvent être communiquées aux prestataires nécessaires au fonctionnement des fonctionnalités, à la livraison des récompenses, à la publicité, à la gestion des choix de confidentialité et à la prévention des abus. Google et les partenaires publicitaires applicables peuvent traiter des informations pour les finalités décrites dans cette politique et dans le message de consentement, lorsqu\'il s\'applique. Les partenaires et les finalités concernés peuvent être consultés dans ce message.';

  @override
  String get privacySection7Paragraph2 =>
      'Les prestataires d\'hébergement et d\'infrastructure traitent les informations nécessaires au fonctionnement de l\'API et au stockage de ses enregistrements. Lorsque vous demandez des données mobiles, les informations pertinentes, notamment le numéro de destination, le réseau, le forfait choisi et la référence de transaction, sont transmises à VTpass et aux prestataires de livraison ou opérateurs mobiles concernés pour effectuer la livraison et vérifier son état. Des informations peuvent également être communiquées lorsque cela est nécessaire pour respecter les obligations légales applicables ou des demandes légales valides.';

  @override
  String get privacySection7Paragraph3 =>
      'Si vous utilisez les fonctions de partage d\'Android, les médias, liens de l\'application ou liens de parrainage que vous sélectionnez sont transmis à l\'application ou au service choisi. Les liens de parrainage contiennent un code de parrainage. Les applications et services externes traitent les informations conformément à leurs propres politiques.';

  @override
  String get privacySection8 => '8. Services tiers et détection du pays';

  @override
  String get privacySection8Paragraph1 =>
      'StatusMonkey utilise des bibliothèques et services tiers pour des fonctions telles que l\'attribution d\'installations et les mises à jour via Google Play, l\'hébergement de l\'API, la livraison des récompenses via VTpass, la publicité via Google AdMob et la gestion du consentement via Google UMP.';

  @override
  String get privacySection8Paragraph2 =>
      'La détection du pays pour les récompenses utilise une base de données DB-IP conservée sur notre serveur. Cette consultation ne transmet pas l\'adresse IP de chaque visiteur à une API externe DB-IP. Géolocalisation IP fournie par DB-IP : https://db-ip.com. Les données DB-IP Lite sont proposées sous licence Creative Commons Attribution 4.0 International : https://creativecommons.org/licenses/by/4.0/. Cette estimation ne détermine ni votre nationalité ni votre position exacte et peut être affectée par les VPN, les déplacements et le routage réseau. Les services publicitaires de Google peuvent traiter votre adresse IP séparément pour leurs propres fonctions.';

  @override
  String get privacySection8Paragraph3 =>
      'Les prestataires peuvent traiter des informations sur des infrastructures situées hors de votre pays. Leur intervention dépend des fonctionnalités utilisées, de la configuration des services et de vos choix de confidentialité, lorsqu\'ils s\'appliquent. Si nous ajoutons des services qui modifient nos pratiques de traitement des données, nous mettrons à jour cette politique et les informations correspondantes.';

  @override
  String get privacySection9 => '9. Publicité et choix de confidentialité';

  @override
  String get privacySection9Paragraph1 =>
      'StatusMonkey utilise Google AdMob pour afficher des publicités, notamment des bannières, afin de contribuer au financement de l\'application. Le SDK Google Mobile Ads peut collecter et partager des informations pour la diffusion et la mesure des publicités, l\'analyse et la prévention de la fraude. Ces informations peuvent comprendre l\'adresse IP et la localisation approximative qui en est déduite, l\'identifiant publicitaire Android, l\'identifiant d\'ensemble d\'applications ou d\'autres identifiants décrits par Google, les interactions avec l\'application et les publicités, telles que les lancements, les appuis, les impressions ou les vues vidéo, ainsi que des informations de diagnostic et de performance. L\'intégration actuelle des bannières ne nécessite pas d\'autorisation GPS. La publicité est indépendante de l\'éligibilité aux récompenses et peut être disponible au Nigeria comme dans d\'autres pays.';

  @override
  String get privacySection9Paragraph2 =>
      'StatusMonkey utilise Google UMP pour demander les choix de confidentialité applicables, notamment dans l\'Espace économique européen, au Royaume-Uni et en Suisse. Selon vos choix, les exigences applicables et la configuration des services, des publicités personnalisées, non personnalisées ou limitées peuvent être diffusées, ou aucune publicité ne peut être affichée. Refuser la personnalisation ne signifie pas nécessairement qu\'aucune publicité ne sera affichée ou qu\'aucune information ne sera traitée. Lorsqu\'elle est requise, une option de confidentialité dans les Paramètres permet de rouvrir le formulaire pour modifier ou retirer votre consentement. Android propose également des contrôles relatifs à l\'identifiant publicitaire. Pour en savoir plus : https://policies.google.com/privacy ; https://policies.google.com/technologies/partner-sites ; https://myadcenter.google.com/. Les fenêtres présentant les campagnes de récompenses StatusMonkey sont distinctes des publicités de tiers. Les tâches de récompense actuelles ne nécessitent pas de regarder une publicité, de cliquer dessus ou d\'interagir avec elle.';

  @override
  String get privacySection10 => '10. Sécurité des données';

  @override
  String get privacySection10Paragraph1 =>
      'Nous utilisons des contrôles d\'accès, l\'authentification des appareils et des identifiants hachés pour contribuer à protéger les informations de récompenses. Les identifiants d\'appareil et les empreintes des numéros de téléphone restent soumis à la protection des données ; le hachage ne les rend pas anonymes.';

  @override
  String get privacySection10Paragraph2 =>
      'Les photos et vidéos de statut sont traitées localement et ne sont pas envoyées à l\'API de récompenses. L\'API hébergée de StatusMonkey utilise HTTPS pour les communications avec l\'application. Les services publicitaires de Google utilisent également des connexions chiffrées pour transmettre les données du SDK. Les configurations de développement et de test sont distinctes du service public.';

  @override
  String get privacySection10Paragraph3 =>
      'Cependant, aucun système de stockage électronique ni aucune méthode de transmission ne peut être garanti comme étant totalement sécurisé. Vous devez également utiliser les fonctions de sécurité fournies par votre appareil Android pour protéger vos fichiers et vos informations.';

  @override
  String get privacySection11 =>
      '11. Conservation, suppression et contrôle des données';

  @override
  String get privacySection11Paragraph1 =>
      'Bien que StatusMonkey ne nécessite ni nom d\'utilisateur ni mot de passe, des profils d\'appareil pour les récompenses et des enregistrements de participation sont conservés sur le serveur. Ils permettent de gérer la progression, les parrainages, la livraison des récompenses, le support et la prévention de la fraude, et sont conservés tant qu\'ils sont nécessaires à ces fins.';

  @override
  String get privacySection11Paragraph2 =>
      'La désinstallation de StatusMonkey ou l\'effacement de ses données peut supprimer les préférences locales et les informations d\'authentification, selon Android et les paramètres de sauvegarde. Cela ne supprime pas automatiquement les enregistrements de récompenses du serveur et ne rend pas un appareil déjà reconnu à nouveau éligible comme nouveau filleul.';

  @override
  String get privacySection11Paragraph3 =>
      'Les photos et vidéos enregistrées restent sur votre appareil jusqu\'à leur suppression avec StatusMonkey, votre galerie ou un gestionnaire de fichiers. Selon la législation applicable, vous pouvez demander l\'accès, la rectification ou la suppression des informations vous concernant conservées pour les récompenses et les transactions en écrivant à iszifyaws@gmail.com. Nous pouvons avoir besoin d\'informations limitées pour vérifier que la demande concerne votre appareil ou vos transactions. N\'envoyez ni mots de passe ni jetons d\'authentification.';

  @override
  String get privacySection11Paragraph4 =>
      'Certains enregistrements de transactions, identifiants d\'appareil ou réservations de numéros de téléphone peuvent devoir être conservés pour gérer les demandes, prévenir la fraude, résoudre des litiges ou respecter des obligations légales applicables. Lorsque cette conservation est nécessaire, nous expliquerons le motif concerné en répondant à votre demande. Les informations ne doivent pas être conservées plus longtemps que nécessaire pour leur finalité. Google et d\'autres prestataires peuvent conserver leurs propres enregistrements conformément à leurs politiques ; une demande adressée à StatusMonkey ne supprime pas automatiquement les informations détenues indépendamment par ces prestataires. Consultez leurs politiques et leurs contrôles de confidentialité. Modifier ou retirer un consentement ne supprime pas automatiquement les informations déjà traitées.';

  @override
  String get privacySection12 => '12. Protection de la vie privée des enfants';

  @override
  String get privacySection12Paragraph1 =>
      'StatusMonkey n\'est pas spécialement conçu pour les enfants.';

  @override
  String get privacySection12Paragraph2 =>
      'Les traitements liés aux récompenses et à la publicité peuvent inclure des identifiants d\'appareil et des informations d\'activité. Si vous pensez qu\'un enfant a fourni des informations qui n\'auraient pas dû être collectées, contactez-nous à iszifyaws@gmail.com afin que nous puissions enquêter et prendre les mesures appropriées.';

  @override
  String get privacySection13 => '13. Avis concernant WhatsApp et Meta';

  @override
  String get privacySection13Paragraph1 =>
      'StatusMonkey est une application indépendante et n\'est pas affiliée à WhatsApp ou Meta Platforms, Inc., ni approuvée, parrainée ou officiellement liée à ces sociétés.';

  @override
  String get privacySection13Paragraph2 =>
      '« WhatsApp » ainsi que les noms, marques commerciales et logos associés appartiennent à leurs propriétaires respectifs.';

  @override
  String get privacySection13Paragraph3 =>
      'StatusMonkey est un outil tiers destiné à aider les utilisateurs à gérer et à enregistrer les fichiers multimédias de statuts auxquels ils sont autorisés à accéder et qu\'ils sont autorisés à enregistrer.';

  @override
  String get privacySection14 =>
      '14. Votre responsabilité concernant le contenu enregistré';

  @override
  String get privacySection14Paragraph1 =>
      'StatusMonkey fournit des outils permettant d\'enregistrer les fichiers multimédias auxquels vous avez accès sur votre appareil.';

  @override
  String get privacySection14Paragraph2 =>
      'Vous êtes responsable de vous assurer que vous disposez des droits, autorisations ou permissions nécessaires pour enregistrer, copier, partager ou utiliser de toute autre manière toute photo, vidéo ou autre contenu auquel vous accédez via l\'application.';

  @override
  String get privacySection14Paragraph3 =>
      'Vous devez respecter la vie privée, les droits d\'auteur, la propriété intellectuelle et les autres droits légaux des créateurs de contenu et des autres personnes.';

  @override
  String get privacySection15 =>
      '15. Modifications de cette Politique de confidentialité';

  @override
  String get privacySection15Paragraph1 =>
      'Cette politique peut être mise à jour pour refléter les modifications de StatusMonkey, de ses services, des pratiques de traitement des données ou des exigences applicables.';

  @override
  String get privacySection15Paragraph2 =>
      'Lorsque des modifications sont apportées, la date de dernière mise à jour en haut de cette page est actualisée.';

  @override
  String get privacySection15Paragraph3 =>
      'Nous vous encourageons à consulter régulièrement cette politique. Des informations supplémentaires seront fournies dans l\'application et votre consentement sera demandé lorsque cela est nécessaire.';

  @override
  String get privacySection16 => '16. Contact';

  @override
  String get privacySection16Paragraph1 =>
      'Pour toute question, préoccupation ou demande concernant cette politique, vos droits relatifs aux données ou les pratiques de confidentialité de StatusMonkey, contactez Iszy_Man, développeur de StatusMonkey, à iszifyaws@gmail.com.';

  @override
  String get privacyCopyright => '© 2026 Iszy_Man. Tous droits réservés.';

  @override
  String get privacyDisclaimer =>
      'StatusMonkey est une application indépendante et n\'est pas affiliée à WhatsApp ni à Meta Platforms, Inc.';

  @override
  String get termsConditionsTitle => 'Conditions générales';

  @override
  String get termsConditionsDocumentTitle =>
      'Conditions générales de StatusMonkey';

  @override
  String get termsConditionsLastUpdated =>
      'Dernière mise à jour : 21 novembre 2026';

  @override
  String get termsConditionsIntro =>
      'Veuillez lire ces Conditions générales avant d’utiliser StatusMonkey. Elles couvrent l’enregistrement des statuts, leur organisation en dossiers, le partage, la republication et la publicité. Le programme de récompenses StatusMonkey n’est pas disponible dans toutes les versions de l’application. Les sections relatives aux récompenses s’appliquent uniquement lorsque ces fonctionnalités sont activées et qu’une offre applicable est disponible. Les versions dans lesquelles les récompenses sont désactivées n’effectuent aucune inscription aux récompenses, aucune vérification d’éligibilité et aucune transmission de données sur les activités admissibles. Enregistrer ou partager des statuts lorsque les récompenses sont désactivées ne permet ni de gagner des récompenses ni d’accumuler une progression pour de futures offres. Lorsque les récompenses sont disponibles, chaque offre possède ses propres exigences, échéances et détails de récompense affichés dans l’application. La participation aux récompenses est facultative.';

  @override
  String get termsConditionsSection1Title =>
      'Acceptation des présentes conditions';

  @override
  String get termsConditionsSection1Paragraph1 =>
      'Les présentes Conditions générales (« Conditions ») régissent votre utilisation de l\'application mobile StatusMonkey, proposée par Iszy_Man (« StatusMonkey », « l\'application » ou « nous »).';

  @override
  String get termsConditionsSection1Paragraph2 =>
      'Votre accord à ces Conditions est recueilli conformément à la législation applicable et aux procédures d\'acceptation requises. Avant de rejoindre une offre de récompenses, consultez ses exigences, ses critères d\'éligibilité, ses échéances et les forfaits proposés.';

  @override
  String get termsConditionsSection1Paragraph3 =>
      'Si vous n\'acceptez pas ces Conditions, vous ne devez pas utiliser l\'application. La participation aux offres de récompenses est facultative et n\'est pas nécessaire pour utiliser les fonctionnalités principales d\'enregistrement des statuts.';

  @override
  String get termsConditionsSection2Title => 'Description de l\'application';

  @override
  String get termsConditionsSection2Paragraph1 =>
      'StatusMonkey vous aide à consulter, enregistrer, organiser et partager les photos et vidéos de statuts WhatsApp et WhatsApp Business compatibles accessibles sur votre appareil Android. Le Programme de récompenses StatusMonkey permet également aux utilisateurs éligibles d\'obtenir des récompenses en données mobiles en remplissant les conditions des offres disponibles.';

  @override
  String get termsConditionsSection2Paragraph2 =>
      'StatusMonkey ne fournit ni comptes WhatsApp, ni services de messagerie, ni gestion de comptes WhatsApp. Installer l\'application, partager un lien de parrainage ou consulter une offre ne donne pas automatiquement droit à une récompense. Le service de récompenses doit vérifier les conditions applicables.';

  @override
  String get termsConditionsSection3Title =>
      'Éligibilité et disponibilité régionale';

  @override
  String get termsConditionsSection3Paragraph1 =>
      'Il vous appartient de vérifier que votre utilisation de StatusMonkey est autorisée par les lois applicables. Lorsque les fonctionnalités de récompenses sont activées, les offres de récompenses en données mobiles sont limitées aux utilisateurs éligibles au Nigeria. Les versions avec récompenses activées vérifient le pays approximatif à partir de l’adresse IP pour déterminer la disponibilité régionale. La langue sélectionnée ne détermine ni votre pays ni votre éligibilité. La publicité est indépendante de l’éligibilité aux récompenses et peut être disponible en dehors du Nigeria.';

  @override
  String get termsConditionsSection3Paragraph2 =>
      'Chaque offre peut prévoir des restrictions supplémentaires concernant le public, les dates limites d\'inscription et de réalisation, le nombre de participants et le financement. La disponibilité peut changer et l\'affichage d\'une annonce ne garantit pas votre inscription. La détection du pays par IP peut être inexacte ou affectée par le routage réseau. Contactez le support si vous pensez avoir été exclu par erreur. Ne participez pas lorsque la législation applicable l\'interdit.';

  @override
  String get termsConditionsSection4Title =>
      'Utilisation appropriée et prévention de la fraude';

  @override
  String get termsConditionsSection4Paragraph1 =>
      'Utilisez StatusMonkey uniquement à des fins légales, conformément aux présentes Conditions et aux exigences de chaque offre. Effectuez des activités authentiques et fournissez des informations exactes pour la livraison des récompenses.';

  @override
  String get termsConditionsSection4Paragraph2 => 'Vous ne devez pas :';

  @override
  String get termsConditionsSection4Bullet1 =>
      'Enfreindre les lois ou réglementations applicables, ni utiliser l\'application pour encourager des activités illégales.';

  @override
  String get termsConditionsSection4Bullet2 =>
      'Porter atteinte aux droits d\'auteur, marques, droits à la vie privée, droits à l\'image, droits de propriété intellectuelle ou autres droits d\'une personne.';

  @override
  String get termsConditionsSection4Bullet3 =>
      'Enregistrer, copier, distribuer ou utiliser du contenu sans les droits ou autorisations nécessaires.';

  @override
  String get termsConditionsSection4Bullet4 =>
      'Harceler, menacer, usurper l\'identité ou nuire à une personne, ni fournir un numéro de téléphone que vous n\'êtes pas autorisé à utiliser.';

  @override
  String get termsConditionsSection4Bullet5 =>
      'Perturber, endommager ou interrompre l\'application ou ses systèmes, utiliser abusivement des jetons d\'authentification ou tenter de contourner les restrictions relatives aux appareils, campagnes ou réservations de numéros. Les restrictions d\'ingénierie inverse s\'appliquent uniquement dans la mesure permise par la législation applicable.';

  @override
  String get termsConditionsSection4Bullet6 =>
      'Inventer des appareils, parrainages ou activités d\'enregistrement ; transmettre des données manipulées ; demander plusieurs récompenses pour une même action admissible ; pratiquer l\'auto-parrainage ou d\'autres méthodes frauduleuses ; générer artificiellement des impressions ou des clics publicitaires, automatiser ces interactions ou encourager d\'autres personnes à le faire. Les récompenses ne nécessitent aucune note ni aucun avis. Vous ne devez pas proposer de récompenses en notre nom en échange de notes ou d\'avis.';

  @override
  String get termsConditionsSection5Title =>
      'Responsabilité concernant le contenu enregistré';

  @override
  String get termsConditionsSection5Paragraph1 =>
      'StatusMonkey ne détermine pas si vous êtes autorisé à enregistrer, copier, partager, publier ou utiliser autrement une photo ou une vidéo particulière.';

  @override
  String get termsConditionsSection5Paragraph2 =>
      'Vous devez obtenir les droits ou autorisations nécessaires pour utiliser le contenu accessible via StatusMonkey. L\'existence d\'une tâche de récompense ne vous autorise pas à utiliser le contenu d\'autrui.';

  @override
  String get termsConditionsSection5Paragraph3 =>
      'Vous restez responsable de l\'utilisation du contenu enregistré. Enregistrez ou partagez uniquement le contenu que vous êtes autorisé à utiliser.';

  @override
  String get termsConditionsSection5Paragraph4 =>
      'Respectez la vie privée, les droits et les souhaits des créateurs, propriétaires et personnes représentées dans le contenu.';

  @override
  String get termsConditionsSection6Title => 'Avis concernant WhatsApp et Meta';

  @override
  String get termsConditionsSection6Paragraph1 =>
      'StatusMonkey est une application indépendante développée par un tiers.';

  @override
  String get termsConditionsSection6Paragraph2 =>
      'StatusMonkey et ses offres de récompenses ne sont ni affiliés à WhatsApp ou Meta Platforms, Inc., ni approuvés, parrainés ou officiellement liés à ces sociétés.';

  @override
  String get termsConditionsSection6Paragraph3 =>
      'WhatsApp, Meta ainsi que leurs noms, marques, logos et éléments de propriété intellectuelle respectifs appartiennent à leurs propriétaires.';

  @override
  String get termsConditionsSection6Paragraph4 =>
      'StatusMonkey ne revendique aucun droit de propriété sur les marques ou la propriété intellectuelle de WhatsApp ou de Meta.';

  @override
  String get termsConditionsSection7Title =>
      'Confidentialité et enregistrements liés à l\'appareil';

  @override
  String get termsConditionsSection7Paragraph1 =>
      'Notre Politique de confidentialité explique le traitement des médias locaux, identifiants d\'appareil, attributions de parrainage, métadonnées d\'enregistrements admissibles, vérifications du pays par IP, informations de livraison, échanges avec le support, données publicitaires et choix de confidentialité.';

  @override
  String get termsConditionsSection7Paragraph2 =>
      'StatusMonkey ne nécessite pas de nom d’utilisateur ni de mot de passe classiques. Dans les versions avec récompenses activées, les récompenses reposent sur des enregistrements d’appareils conservés sur le serveur, et l’inscription peut commencer automatiquement pour les utilisateurs éligibles avant leur participation à une offre. Les versions dans lesquelles les récompenses sont désactivées n’effectuent aucune inscription aux récompenses. Si des enregistrements ont été créés lors d’une utilisation antérieure de versions avec récompenses activées, désactiver les récompenses ou désinstaller l’application ne supprime pas automatiquement ces enregistrements et ne rend pas un appareil déjà reconnu éligible comme nouveau filleul. Consultez la Politique de confidentialité pour connaître les modalités de conservation des données et de demande de suppression.';

  @override
  String get termsConditionsSection8Title => 'Autorisations et connexion';

  @override
  String get termsConditionsSection8Paragraph1 =>
      'StatusMonkey demande l\'accès aux fichiers ou dossiers nécessaire pour afficher et enregistrer les statuts compatibles. Vous contrôlez ces autorisations via Android.';

  @override
  String get termsConditionsSection8Paragraph2 =>
      'La publicité ainsi que la disponibilité, l\'inscription, la validation et les demandes de récompenses nécessitent une connexion fonctionnelle aux services concernés. L\'enregistrement local d\'un fichier ne prouve pas que le serveur a reçu ou accepté une activité admissible.';

  @override
  String get termsConditionsSection8Paragraph3 =>
      'Si l\'accès nécessaire est refusé ou si une requête réseau échoue, la fonctionnalité concernée peut ne pas fonctionner. Vérifiez la progression de vos tâches après le rétablissement de la connexion. L\'attribution rétroactive des activités non acceptées par le service n\'est pas garantie.';

  @override
  String get termsConditionsSection9Title => 'Fichiers enregistrés';

  @override
  String get termsConditionsSection9Paragraph1 =>
      'Les photos et vidéos enregistrées via StatusMonkey sont stockées sur votre appareil. Le service de récompenses utilise des métadonnées d\'enregistrement plutôt qu\'une copie de vos médias.';

  @override
  String get termsConditionsSection9Paragraph2 =>
      'Vous êtes responsable de la gestion, de la protection, de la sauvegarde et de la suppression des fichiers enregistrés. Protégez votre appareil et l\'accès à vos informations de récompenses.';

  @override
  String get termsConditionsSection9Paragraph3 =>
      'Dans la mesure permise par la législation applicable, nous ne sommes pas responsables des fichiers que vous supprimez, déplacez, écrasez, perdez ou rendez inaccessibles. Supprimer un fichier local ne supprime pas automatiquement les enregistrements d\'activité associés sur le serveur.';

  @override
  String get termsConditionsSection10Title =>
      'Programme de récompenses StatusMonkey';

  @override
  String get termsConditionsSection10Paragraph1 =>
      'Le Programme de récompenses StatusMonkey permet aux utilisateurs éligibles au Nigeria de gagner des données mobiles en accomplissant les tâches disponibles. Ces tâches peuvent consister à enregistrer un nombre défini de statuts uniques ou à inviter de nouveaux utilisateurs qui remplissent les critères de qualification affichés. Rejoignez l\'offre lorsqu\'une inscription est nécessaire et remplissez ses conditions dans le délai indiqué. Le nombre d\'enregistrements, les types de médias, les sources acceptées et les forfaits de récompense dépendent de chaque offre. Les empreintes de contenu identiques ne comptent pas comme des enregistrements uniques supplémentaires. Une récompense est obtenue uniquement après vérification des exigences par le serveur. Les tâches de récompense actuelles ne nécessitent pas de regarder une publicité, de cliquer dessus ou d\'interagir avec elle.';

  @override
  String get termsConditionsSection10Paragraph2 =>
      'Pour les tâches de parrainage, le nouveau filleul doit être attribué au parrain et accomplir l\'activité exigée par l\'offre. Partager un lien ou installer l\'application ne suffit pas à terminer la tâche. Une attribution acceptée ne peut pas être remplacée par un autre parrain, et réinstaller l\'application sur un appareil déjà reconnu ne crée pas un nouveau parrainage admissible. Les tâches récurrentes redeviennent disponibles selon les informations d\'éligibilité affichées dans l\'application ; le seul écoulement du temps n\'accorde pas de récompense. Seul le nombre cible de parrainages qualifiés du cycle éligible actuel est crédité. Les parrainages supplémentaires ne sont ni mis en attente ni reportés sur les cycles suivants.';

  @override
  String get termsConditionsSection11Title =>
      'Demande de récompenses et réservation des numéros';

  @override
  String get termsConditionsSection11Paragraph1 =>
      'Demandez une récompense obtenue en utilisant un réseau compatible et un numéro de téléphone que vous êtes autorisé à utiliser. Un même appareil peut utiliser plusieurs numéros distincts sur les réseaux MTN, Airtel et Glo, selon les réseaux et les forfaits proposés par l\'offre. Vérifiez le destinataire, le forfait propre au réseau et sa durée de validité avant l\'envoi. Chaque numéro réservé à un appareil de récompenses ne peut pas être utilisé par un autre appareil, même avec un réseau différent. La réutilisation d\'un même numéro reste soumise aux règles du système relatives au réseau. Après l\'envoi d\'une demande de récompense, son numéro de destination et son réseau restent verrouillés pour cette transaction. Une nouvelle récompense peut être demandée avec un autre numéro admissible conformément à ces règles.';

  @override
  String get termsConditionsSection11Paragraph2 =>
      'Une récompense obtenue, une demande envoyée et une livraison confirmée sont des étapes distinctes. La livraison peut être en attente, en cours de traitement, en vérification, effectuée ou avoir échoué. Un délai d\'attente dépassé ne prouve pas un échec. Vérifiez la transaction existante ou contactez le support avant une autre demande. Les délais dépendent des vérifications, de VTpass et des opérateurs mobiles ; aucun délai fixe n\'est promis sauf indication dans l\'offre. Le programme propose des forfaits de données mobiles, et non des paiements en espèces.';

  @override
  String get termsConditionsSection12Title => 'Publicité et services tiers';

  @override
  String get termsConditionsSection12Paragraph1 =>
      'StatusMonkey utilise ou interagit avec Android, Google Play, des hébergeurs, VTpass, les opérateurs mobiles concernés, Google AdMob et Google UMP. Des publicités peuvent être affichées dans différents pays, indépendamment de la disponibilité des récompenses et sous réserve des choix de confidentialité et des exigences applicables. Les forfaits de récompense peuvent varier selon le réseau, et les prestataires peuvent appliquer des restrictions de validité, de destination ou de compatibilité.';

  @override
  String get termsConditionsSection12Paragraph2 =>
      'L\'affichage d\'une publicité ne constitue pas une approbation du produit, du service ou de l\'annonceur par StatusMonkey. Les destinations publicitaires et autres services tiers ont leurs propres conditions et politiques de confidentialité ; consultez-les avant de communiquer des informations ou d\'effectuer un achat. Leurs interruptions ou restrictions peuvent affecter la disponibilité ou la livraison. Contactez le support de StatusMonkey pour toute demande de récompense non résolue. L\'intervention de tiers ne supprime pas les obligations ni les droits des consommateurs qui ne peuvent être légalement exclus.';

  @override
  String get termsConditionsSection13Title => 'Propriété intellectuelle';

  @override
  String get termsConditionsSection13Paragraph1 =>
      'Sauf indication contraire, les logiciels, designs, marques, interfaces, graphiques, textes et autres éléments originaux de StatusMonkey sont protégés par la législation applicable en matière de propriété intellectuelle.';

  @override
  String get termsConditionsSection13Paragraph2 =>
      'Vous ne pouvez pas reproduire, modifier, distribuer, vendre, concéder en sous-licence ou exploiter commercialement l\'application ou ses composants originaux, sauf autorisation de la législation applicable ou du titulaire concerné. Cela ne limite pas les droits que vous possédez déjà sur votre propre contenu.';

  @override
  String get termsConditionsSection14Title =>
      'Disponibilité et modifications du service';

  @override
  String get termsConditionsSection14Paragraph1 =>
      'Dans la mesure permise par la législation applicable, StatusMonkey est fournie « telle quelle » et « selon sa disponibilité ». Des interruptions, erreurs, retards ou problèmes de compatibilité peuvent survenir.';

  @override
  String get termsConditionsSection14Paragraph2 =>
      'Les mises à jour d\'Android ou de WhatsApp, les réglages de l\'appareil, les limites de stockage, la connexion, les interruptions d\'hébergement et les changements des prestataires peuvent affecter le fonctionnement. Nous pouvons modifier, suspendre ou arrêter des fonctionnalités et de futures offres pour des raisons techniques, opérationnelles, de sécurité ou juridiques.';

  @override
  String get termsConditionsSection14Paragraph3 =>
      'Les modifications importantes affectant les obligations des participants existants ou les récompenses obtenues doivent être communiquées et traitées équitablement, sous réserve de la législation applicable. Les limites générales de disponibilité n\'annulent pas automatiquement les récompenses légitimement obtenues. Contactez le support pour les problèmes de qualification ou de livraison non résolus.';

  @override
  String get termsConditionsSection15Title => 'Limitation de responsabilité';

  @override
  String get termsConditionsSection15Paragraph1 =>
      'Dans la mesure permise par la législation applicable, nous ne sommes pas responsables des pertes indirectes, accessoires, spéciales ou consécutives résultant de l\'utilisation de StatusMonkey.';

  @override
  String get termsConditionsSection15Paragraph2 =>
      'Lorsque la loi le permet, cela peut inclure la perte de fichiers, de données ou de bénéfices, ou des interruptions dues à l\'appareil, à la connexion ou à des services tiers. Ces limitations ne remplacent pas les obligations spécifiques applicables à une demande légitime de récompense.';

  @override
  String get termsConditionsSection15Paragraph3 =>
      'Aucune disposition des présentes Conditions n\'exclut ni ne limite les responsabilités, recours ou droits des consommateurs qui ne peuvent être légalement exclus ou limités.';

  @override
  String get termsConditionsSection16Title =>
      'Restrictions, vérification et arrêt de l\'utilisation';

  @override
  String get termsConditionsSection16Paragraph1 =>
      'Vous pouvez arrêter d\'utiliser StatusMonkey à tout moment. La désinstallation ne supprime pas automatiquement les enregistrements du serveur, n\'annule pas une transaction envoyée et ne réinitialise pas l\'éligibilité au parrainage. Contactez le support au sujet des demandes existantes ou de la suppression des données.';

  @override
  String get termsConditionsSection16Paragraph2 =>
      'Nous pouvons restreindre la participation ou suspendre les récompenses concernées pour vérification lorsqu\'il existe des éléments indiquant une fraude, un abus, un risque de sécurité ou le non-respect des conditions d\'une offre. Contactez le support si vous estimez qu\'une restriction ou une décision de qualification est incorrecte. Les restrictions doivent être appliquées conformément à la législation applicable.';

  @override
  String get termsConditionsSection17Title =>
      'Modifications des présentes Conditions';

  @override
  String get termsConditionsSection17Paragraph1 =>
      'Nous pouvons mettre à jour ces Conditions lorsque les fonctionnalités, règles de récompenses, modalités de service ou exigences applicables changent.';

  @override
  String get termsConditionsSection17Paragraph2 =>
      'Lorsque ces Conditions changent, nous actualisons la date ci-dessus et fournissons des informations supplémentaires ou recueillons votre accord lorsque cela est nécessaire.';

  @override
  String get termsConditionsSection17Paragraph3 =>
      'Les modifications s\'appliquent sous réserve de la législation et des notifications requises. Elles ne suppriment pas automatiquement les droits existants et n\'autorisent pas des modifications rétroactives injustes des exigences de récompenses déjà remplies.';

  @override
  String get termsConditionsSection18Title =>
      'Droit applicable et droits des consommateurs';

  @override
  String get termsConditionsSection18Paragraph1 =>
      'Ces Conditions sont soumises à la législation applicable, notamment aux règles impératives régissant les services et leur utilisation.';

  @override
  String get termsConditionsSection18Paragraph2 =>
      'Aucune disposition de ces Conditions ne supprime les droits ou recours prévus par les lois impératives de protection des consommateurs ou d\'autres exigences légales applicables.';

  @override
  String get termsConditionsSection19Title =>
      'Contact et assistance pour les récompenses';

  @override
  String get termsConditionsSection19Paragraph1 =>
      'Pour toute question sur ces Conditions, l\'éligibilité, la progression des tâches, la livraison des récompenses ou une décision de vérification, contactez-nous aux coordonnées ci-dessous. Indiquez l\'offre et la référence de récompense ou de transaction lorsqu\'elles sont disponibles. N\'envoyez ni mots de passe ni jetons d\'authentification.';

  @override
  String get termsConditionsContactName => 'Iszy_Man';

  @override
  String get termsConditionsContactEmail => 'iszifyaws@gmail.com';

  @override
  String get termsConditionsCopyright =>
      '© 2026 Iszy_Man. Tous droits réservés.';

  @override
  String get termsConditionsFooterDisclaimer =>
      'StatusMonkey est une application indépendante. Ses services et offres de récompenses ne sont pas affiliés à WhatsApp ni à Meta Platforms, Inc.';

  @override
  String get status => 'Statut';

  @override
  String get alreadySavedToGallery => 'Déjà enregistré dans votre galerie.';

  @override
  String get savedToGallery => 'Enregistré dans votre galerie.';

  @override
  String get unableToSaveStatus => 'Impossible d’enregistrer le statut.';

  @override
  String unableToSaveStatusWithError(Object error) {
    return 'Impossible d’enregistrer le statut : $error';
  }

  @override
  String get unableToShareStatus => 'Impossible de partager le statut.';

  @override
  String unableToShareStatusWithError(Object error) {
    return 'Impossible de partager le statut : $error';
  }

  @override
  String get videoFileDoesNotExist => 'Le fichier vidéo n’existe pas.';

  @override
  String get videoFileIsEmpty => 'Le fichier vidéo est vide.';

  @override
  String get unableToPlayVideo => 'Impossible de lire la vidéo.';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get download => 'Télécharger';

  @override
  String get sharing => 'Partage...';

  @override
  String get share => 'Partager';

  @override
  String saveSourceStatusTitle(Object sourceName) {
    return 'Enregistrer les statuts de $sourceName\nVidéos et photos';
  }

  @override
  String get allowAccessToStatusesFolder =>
      'Autoriser l’accès au\ndossier \".Statuses\"';

  @override
  String get allowAccessButton => 'Autoriser l’accès 👈';

  @override
  String get repost => 'Republier';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get setupFolderInstructions =>
      '**Étapes pour configurer l’accès aux statuts**\n\n• Choisissez votre application ci-dessous\n• Appuyez sur **Utiliser ce dossier**\n• Puis appuyez sur **Autoriser** pour afficher les statuts.';

  @override
  String get folderTab => 'Dossiers';

  @override
  String get folderNew => 'Nouveau dossier';

  @override
  String get folderRename => 'Renommer le dossier';

  @override
  String get folderName => 'Nom du dossier';

  @override
  String get folderCreate => 'Créer';

  @override
  String get folderDuplicateName => 'Un dossier portant ce nom existe déjà.';

  @override
  String get folderNameInvalid => 'Saisissez un nom de 1 à 40 caractères.';

  @override
  String get folderOperationFailed =>
      'Impossible de mettre à jour les dossiers. Réessayez.';

  @override
  String get folderMoveTo => 'Déplacer vers un dossier';

  @override
  String get folderNoFolder => 'Sans dossier';

  @override
  String get folderKeepInAll => 'Conserver dans Photos et Vidéos sans dossier';

  @override
  String folderItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
      zero: 'Aucun élément',
    );
    return '$_temp0';
  }

  @override
  String get folderOptions => 'Options';

  @override
  String get folderSelect => 'Sélectionner';

  @override
  String get folderDelete => 'Supprimer le dossier';

  @override
  String folderDeleteTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get folderDeleteExplanation =>
      'Vos photos et vidéos resteront dans Photos et Vidéos. Seul ce dossier sera supprimé.';

  @override
  String get folderItemsMoved => 'Dossier mis à jour.';

  @override
  String get folderEmptyList =>
      'Créez votre premier dossier pour organiser vos photos et vidéos enregistrées.';

  @override
  String folderSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments sélectionnés',
      one: '1 élément sélectionné',
      zero: 'Aucun élément sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get folderSelectAll => 'Tout sélectionner';

  @override
  String get folderMove => 'Déplacer';

  @override
  String get folderNoItems => 'Aucun élément enregistré ici pour le moment';

  @override
  String get folderAddHint =>
      'Dans Enregistrés, sélectionnez des photos ou vidéos, puis choisissez Déplacer vers un dossier.';

  @override
  String get folderSaveHint =>
      'Les statuts que vous enregistrez apparaîtront ici.';

  @override
  String get folderRetry => 'Réessayer';

  @override
  String get folderLoadFailed =>
      'Impossible de charger les médias enregistrés ou les dossiers. Réessayez.';

  @override
  String get folderOpenFailed =>
      'Impossible d’ouvrir cet élément enregistré. Actualisez et réessayez.';

  @override
  String get folderStatusSaved => 'Statut enregistré';

  @override
  String get folderAddTo => 'Ajouter à un dossier';

  @override
  String folderMovedSuccess(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count statuts déplacés vers « $name » avec succès.',
      one: 'Statut déplacé vers « $name » avec succès.',
    );
    return '$_temp0';
  }

  @override
  String get shareApp => 'Partager l’application';

  @override
  String get shareAppSubtitle => 'Faites découvrir StatusMonkey à vos amis';

  @override
  String get shareAppTitle => 'Partager StatusMonkey';

  @override
  String get shareAppSubject => 'Essayez StatusMonkey';

  @override
  String get shareAppMessage =>
      'Enregistrez, organisez et partagez les photos et vidéos des statuts WhatsApp avec StatusMonkey. Compatible avec WhatsApp et WhatsApp Business.\n\nTéléchargez l’application sur Google Play :';

  @override
  String get shareAppError =>
      'Impossible d’ouvrir les options de partage. Veuillez réessayer.';

  @override
  String get videoEditor => 'Éditeur';

  @override
  String get videoEditorTitle => 'Éditeur vidéo';

  @override
  String get videoEditorTrim => 'Rogner';

  @override
  String get videoEditorPause => 'Mettre l’aperçu en pause';

  @override
  String get videoEditorPreview => 'Lire la sélection';

  @override
  String get videoEditorSave => 'Enregistrer la vidéo';

  @override
  String get videoEditorError =>
      'Impossible de traiter cette vidéo. Veuillez réessayer.';

  @override
  String get videoEditorFilters => 'Filtres';

  @override
  String get videoEditorText => 'Texte';

  @override
  String get videoEditorAddText => 'Ajouter du texte';

  @override
  String get videoEditorOriginal => 'Original';

  @override
  String get videoEditorWarm => 'Chaud';

  @override
  String get videoEditorMonochrome => 'N&B';

  @override
  String get videoEditorFont => 'Police';

  @override
  String get videoEditorColor => 'Couleur';

  @override
  String get videoEditorClassic => 'Classique';

  @override
  String get videoEditorSerif => 'Serif';

  @override
  String get videoEditorMono => 'Mono';

  @override
  String get videoEditorWhite => 'Blanc';

  @override
  String get videoEditorMint => 'Vert menthe';

  @override
  String get videoEditorYellow => 'Jaune';

  @override
  String get videoEditorCoral => 'Corail';

  @override
  String get videoEditorBlue => 'Bleu';

  @override
  String get videoEditorShareOptions => 'Options de partage';

  @override
  String get videoEditorPreparing => 'Préparation de la vidéo…';

  @override
  String get videoEditorBold => 'Gras';

  @override
  String get videoEditorDragText => 'Fais glisser le texte pour le déplacer';

  @override
  String get videoEditorCaptionHint => 'Ajouter du texte ou des emojis';

  @override
  String get videoEditorSize => 'Taille';

  @override
  String get videoEditorMoreFonts => 'Plus de polices';

  @override
  String get videoEditorMoreColors => 'Plus de couleurs';

  @override
  String get videoEditorCondensed => 'Condensée';

  @override
  String get videoEditorLight => 'Fine';

  @override
  String get videoEditorScript => 'Manuscrite';

  @override
  String get videoEditorMute => 'Couper le son';

  @override
  String get videoEditorUnmute => 'Rétablir le son';

  @override
  String get videoEditorMuted => 'Son coupé';

  @override
  String get videoEditorSoundRestored => 'Son rétabli';

  @override
  String get videoEditorFilterCool => 'Froid';

  @override
  String get videoEditorFilterRose => 'Rose';

  @override
  String get videoEditorFilterDusk => 'Crépuscule';
}
