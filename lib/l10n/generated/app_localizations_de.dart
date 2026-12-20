// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'StatusMonkey';

  @override
  String get chooseLanguage => 'Wählen Sie Ihre Sprache';

  @override
  String get selectPreferredLanguage => 'Wählen Sie Ihre bevorzugte Sprache';

  @override
  String get continueButton => 'Weiter';

  @override
  String get allowAccess => 'Zugriff erlauben';

  @override
  String get statuses => 'Status';

  @override
  String get saved => 'Gespeichert';

  @override
  String get savedStatusesTitle => 'Gespeicherte Statusmeldungen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get language => 'Sprache';

  @override
  String get generalSettings => 'Allgemeine Einstellungen';

  @override
  String get manageWhatsAppStatusSources =>
      'Verwalte deine Einstellungen und App-Präferenzen.';

  @override
  String get openWhatsApp => 'WhatsApp öffnen';

  @override
  String get returnDirectlyToWhatsApp => 'Direkt zu WhatsApp zurückkehren';

  @override
  String get howToUseStatusly => 'So verwenden Sie StatusMonkey';

  @override
  String get learnHowToViewAndSaveStatuses =>
      'Erfahren Sie, wie Sie Status ansehen und speichern';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get learnHowStatuslyHandlesInformation =>
      'Erfahren Sie, wie StatusMonkey Ihre Informationen verarbeitet';

  @override
  String get termsAndConditions => 'Allgemeine Geschäftsbedingungen';

  @override
  String get readTermsForUsingStatusly =>
      'Lesen Sie die Bedingungen für die Nutzung von StatusMonkey';

  @override
  String get contactSupport => 'Support kontaktieren';

  @override
  String get getHelpWithStatusly => 'Hilfe bei StatusMonkey erhalten';

  @override
  String get statusAccessIsConfigured => 'Statuszugriff ist konfiguriert';

  @override
  String get statusFolderNeedsConfiguration =>
      'Statusordner muss konfiguriert werden';

  @override
  String get noEmailAppFound =>
      'Auf diesem Gerät wurde keine E-Mail-App gefunden.';

  @override
  String get unableToOpenEmail =>
      'Ihre E-Mail-App konnte nicht geöffnet werden.';

  @override
  String get onboardingDescription =>
      'Speichern Sie Fotos und Videos aus WhatsApp-Statusmeldungen.';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get byContinuingYouAcknowledgeOur =>
      'Indem Sie fortfahren, bestätigen Sie unsere';

  @override
  String get and => 'und';

  @override
  String get saveStatus => 'Status speichern';

  @override
  String get savePhotosAndVideosFromWhatsAppStatuses =>
      'Speichern Sie Fotos und Videos aus Ihren WhatsApp-Statusmeldungen.';

  @override
  String get statusAccessIsReady => 'Statuszugriff ist bereit';

  @override
  String get setUpStatusAccess => 'Statuszugriff einrichten';

  @override
  String get whatsappNotFound => 'WhatsApp nicht gefunden';

  @override
  String get installWhatsAppOrBusinessToUseStatusly =>
      'Installieren Sie WhatsApp oder WhatsApp Business, um StatusMonkey zu verwenden.';

  @override
  String get noVideosFound => 'Keine Videos gefunden';

  @override
  String get noImagesFound => 'Keine Bilder gefunden';

  @override
  String get videoStatusesWillAppearHere =>
      'Videostatus werden hier angezeigt. Wenn ein Video fehlt, versuche, es in WhatsApp oder WhatsApp Business von Anfang bis Ende anzusehen. Kehre anschließend hierher zurück und aktualisiere die Liste.';

  @override
  String get imageStatusesWillAppearHere => 'Bildstatus werden hier angezeigt.';

  @override
  String get noSavedVideos => 'Keine gespeicherten Videos';

  @override
  String get noSavedImages => 'Keine gespeicherten Bilder';

  @override
  String get videosYouSaveWillAppearHere =>
      'Gespeicherte Videos werden hier angezeigt.';

  @override
  String get imagesYouSaveWillAppearHere =>
      'Gespeicherte Bilder werden hier angezeigt.';

  @override
  String get howToSaveAStatus => 'So speichern Sie einen Status';

  @override
  String viewAStatusOn(Object sourceName) {
    return 'Status auf $sourceName ansehen';
  }

  @override
  String get openSaveStatusly => 'StatusMonkey öffnen';

  @override
  String get returnToSaveStatuslyAfterViewing =>
      'Kehren Sie nach dem Ansehen des Status zu StatusMonkey zurück.';

  @override
  String get saveOrDownloadTheStatus => 'Status speichern oder herunterladen';

  @override
  String get viewedStatusWillAppearHere =>
      'Der angesehene Status wird hier angezeigt. Öffnen Sie ihn und tippen Sie auf Speichern oder Herunterladen.';

  @override
  String openSource(Object sourceName) {
    return '$sourceName öffnen';
  }

  @override
  String get exitStatusly => 'StatusMonkey beenden?';

  @override
  String get areYouSureYouWantToCloseTheApp =>
      'Möchten Sie die App wirklich schließen?';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get exit => 'Beenden';

  @override
  String get unableToOpenWhatsApp => 'WhatsApp konnte nicht geöffnet werden.';

  @override
  String sourceNotInstalled(Object sourceName) {
    return '$sourceName ist nicht installiert.';
  }

  @override
  String sourceStatusAccessReady(Object sourceName) {
    return 'Der Statuszugriff für $sourceName ist bereit.';
  }

  @override
  String get pleaseSelectStatusesFolder =>
      'Bitte wählen Sie den Ordner .Statuses aus.';

  @override
  String unableToSetUpStatusAccess(Object error) {
    return 'Der Statuszugriff konnte nicht eingerichtet werden: $error';
  }

  @override
  String unableToOpenStatus(Object error) {
    return 'Der Status konnte nicht geöffnet werden: $error';
  }

  @override
  String get openWhatsAppTooltip => 'WhatsApp öffnen';

  @override
  String openSourceAndViewStatus(Object sourceName) {
    return 'Öffnen Sie $sourceName und sehen Sie sich den Foto- oder Videostatus an, den Sie speichern möchten.';
  }

  @override
  String get images => 'Bilder';

  @override
  String get videos => 'Videos';

  @override
  String get statusPhotosAndVideoDownloader =>
      'Downloader für Statusfotos und -videos';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get howToUseDescription =>
      'Speichere Fotos und Videos aus WhatsApp-Statusmeldungen direkt auf deinem Gerät.';

  @override
  String get howToUseStep1Title => 'WhatsApp auswählen';

  @override
  String get howToUseStep1Description =>
      'Wähle WhatsApp oder WhatsApp Business aus, je nachdem, welche Statusquelle du verwenden möchtest.';

  @override
  String get howToUseStep2Title =>
      'StatusMonkey den Zugriff auf Statusmeldungen erlauben';

  @override
  String get howToUseStep2Description =>
      'Android fordert dich auf, StatusMonkey den Zugriff auf den ausgewählten WhatsApp-Statusordner zu erlauben. Folge der Android-Anweisung und bestätige die Auswahl des Ordners.';

  @override
  String get howToUseStep3Title => 'Verfügbare Statusmeldungen anzeigen';

  @override
  String get howToUseStep3Description =>
      'Sobald der Zugriff eingerichtet ist, zeigt StatusMonkey verfügbare Statusfotos und -videos im Tab Status an.';

  @override
  String get howToUseStep4Title => 'Eine Statusmeldung öffnen';

  @override
  String get howToUseStep4Description =>
      'Tippe auf ein Foto oder Video, um es anzusehen. Videos können direkt in StatusMonkey abgespielt werden.';

  @override
  String get howToUseStep5Title => 'Eine Statusmeldung speichern';

  @override
  String get howToUseStep5Description =>
      'Verwende beim Anzeigen einer Statusmeldung die Speicheroption, um das ausgewählte Foto oder Video auf deinem Gerät zu speichern.';

  @override
  String get howToUseStep6Title => 'Gespeicherte Medien finden';

  @override
  String get howToUseStep6Description =>
      'Gespeicherte Fotos und Videos sind im Tab Gespeichert in StatusMonkey verfügbar. Sie werden auch auf deinem Gerät gespeichert.';

  @override
  String get howToUseStep7Title => 'Eine Statusmeldung teilen';

  @override
  String get howToUseStep7Description =>
      'Verwende die Teilen-Option, um unterstützte Medien über andere auf deinem Gerät installierte Apps zu senden.';

  @override
  String get howToUseUsefulTips => 'Nützliche Tipps';

  @override
  String get howToUseTip1 =>
      'Wenn du sowohl WhatsApp als auch WhatsApp Business verwendest, konfiguriere jede Quelle separat über die Einstellungen.';

  @override
  String get howToUseTip2 =>
      'StatusMonkey lädt deine Statusfotos oder -videos nicht auf einen StatusMonkey-Server hoch. Unterstützte Statusmedien werden lokal auf deinem Gerät verarbeitet.';

  @override
  String get howToUseTip3 =>
      'Wenn ein neuer Status nicht sofort angezeigt wird, kehre zum Tab Status zurück und aktualisiere die Liste.';

  @override
  String get howToUseTip4 =>
      'Speichere oder teile nur Statusmedien, für deren Nutzung du die entsprechende Erlaubnis oder Genehmigung hast.';

  @override
  String get howToUseNeedHelp => 'Brauchst du Hilfe?';

  @override
  String get howToUseHelpDescription =>
      'Wenn du bei der Verwendung von StatusMonkey ein Problem hast, kontaktiere den Support über den Einstellungsbildschirm.';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get privacyPolicyHeading => 'Datenschutzerklärung von StatusMonkey';

  @override
  String get lastUpdated => 'Zuletzt aktualisiert: 17. November 2026';

  @override
  String get privacyPolicyIntro =>
      'StatusMonkey hilft dir, Statusfotos und -videos aus WhatsApp und WhatsApp Business anzusehen, zu speichern, zu organisieren und zu teilen. Prämien sind nicht in jeder App-Version verfügbar. Die folgenden Abschnitte zu Prämien gelten nur, wenn diese Funktionen aktiviert sind. Versionen mit deaktivierten Prämien führen keine Prämienregistrierung, keine Berechtigungsprüfungen und keine Übermittlung von Daten zu anrechenbaren Aktivitäten durch. Wenn Prämien aktiviert sind, sind sie nur für berechtigte Nutzer in Nigeria verfügbar. Das ungefähre Land wird anhand deiner IP-Adresse geprüft. Werbung ist von der Prämienberechtigung unabhängig: Versionen mit Werbung können Anzeigen innerhalb und außerhalb Nigerias zeigen. Deine gewählte Sprache bestimmt weder dein Land noch deine Prämienberechtigung. Funktionen und Datenverarbeitung hängen von der installierten App-Version ab.';

  @override
  String get privacySection1 => '1. Einleitung';

  @override
  String get privacySection1Paragraph1 =>
      'Diese Datenschutzerklärung erläutert, wie Iszy_Man, der Entwickler von StatusMonkey, Informationen verarbeitet, wenn du die mobile Anwendung StatusMonkey („StatusMonkey“ oder „die App“) verwendest.';

  @override
  String get privacySection1Paragraph2 =>
      'StatusMonkey verarbeitet Statusfotos und -videos lokal auf deinem Gerät. Für die grundlegenden Speicherfunktionen sind weder Benutzername noch Passwort erforderlich. Die Belohnungsfunktionen verwenden ein serverseitiges Geräteprofil, um Teilnahme, Empfehlungen, anrechenbare Aktivitäten und die Einlösung von Belohnungen zu erfassen. Dass keine herkömmliche Anmeldung erforderlich ist, bedeutet nicht, dass keine Informationen erhoben werden.';

  @override
  String get privacySection1Paragraph3 =>
      'Diese Erklärung beschreibt die lokale Medienverarbeitung sowie Informationen, die unsere Belohnungs-API, Hosting-Anbieter und Werbedienste verarbeiten. Bestimmte Vorgänge im Zusammenhang mit Belohnungen können automatisch beim Start der App in einer berechtigten Region beginnen, bevor du einem Angebot beitrittst. Versionen mit Werbefunktionen verwenden Google AdMob und die User Messaging Platform von Google, um Werbung bereitzustellen und geltende Datenschutzeinstellungen zu verwalten.';

  @override
  String get privacySection2 =>
      '2. Auf welche Informationen StatusMonkey zugreift';

  @override
  String get privacySection2Paragraph1 =>
      'StatusMonkey kann auf Fotos und Videos zugreifen, die an unterstützten Speicherorten für WhatsApp-Statusmedien auf deinem Android-Gerät gespeichert sind, wenn du der App den erforderlichen Zugriff gewährst oder den entsprechenden Ordner über das Datei- oder Ordnerauswahlsystem von Android auswählst.';

  @override
  String get privacySection2Paragraph2 =>
      'Dieser Zugriff ist für die Hauptfunktion von StatusMonkey erforderlich: verfügbare WhatsApp-Statusmedien anzuzeigen, damit du sie ansehen und auf deinem Gerät speichern kannst.';

  @override
  String get privacySection2Paragraph3 =>
      'Abhängig von deinem Gerät, deiner Android-Version und den installierten WhatsApp-Anwendungen unterstützt StatusMonkey möglicherweise Statusordner von WhatsApp und WhatsApp Business.';

  @override
  String get privacySection3 =>
      '3. Wie StatusMonkey aufgerufene Medien verwendet';

  @override
  String get privacySection3Paragraph1 =>
      'StatusMonkey verwendet die Statusfotos und -videos, auf die es zugreift, um die Funktionen der App bereitzustellen, darunter:';

  @override
  String get privacyBulletDisplayStatuses =>
      'Verfügbare Statusfotos und -videos anzeigen.';

  @override
  String get privacyBulletViewStatuses =>
      'Dir das Anzeigen von Statusmedien ermöglichen.';

  @override
  String get privacyBulletSaveStatuses =>
      'Dir das Speichern ausgewählter Statusmedien ermöglichen.';

  @override
  String get privacyBulletViewSaved =>
      'Dir das Anzeigen von mit der App gespeicherten Medien ermöglichen.';

  @override
  String get privacyBulletShareMedia =>
      'Dir die Nutzung unterstützter Funktionen zum Teilen oder Öffnen auf deinem Gerät ermöglichen.';

  @override
  String get privacySection3Paragraph2 =>
      'StatusMonkey lädt deine Statusfotos oder -videos nicht auf seinen Belohnungsserver hoch. Zur Prüfung anrechenbarer Aktivitäten kann die App einen Hashwert des Inhalts und Metadaten einer erfolgreich gespeicherten Statusmeldung übertragen. Diese Metadaten sind vom eigentlichen Foto oder Video getrennt.';

  @override
  String get privacySection4 => '4. Informationen für Belohnungen und Support';

  @override
  String get privacySection4Paragraph1 =>
      'Abhängig von den verwendeten Funktionen und deiner Teilnahmeberechtigung verarbeitet StatusMonkey die folgenden Informationen für Belohnungen und Support. Informationen zur Verarbeitung für Werbung findest du gesondert in Abschnitt 9:';

  @override
  String get privacyBulletName =>
      'Geräteidentifikation: Die App sendet deine Android ID an unsere API. Daraus wird eine gehashte Gerätekennung für Registrierung, Authentifizierung und Betrugsprävention abgeleitet. Diese Kennung ist pseudonym, nicht anonym.';

  @override
  String get privacyBulletPhone =>
      'Einlösungsinformationen: die ausgewählte Telefonnummer und das Mobilfunknetz, die angeforderte Belohnung oder das Datenpaket, Transaktionsreferenzen, Verarbeitungsmeldungen und der Lieferstatus. Wir speichern außerdem einen Hashwert der Telefonnummer, Teile der Nummer und ihre Zuordnung zu einem Gerät, um zu verhindern, dass verschiedene Geräte dieselbe Nummer reservieren. Vollständige Zielrufnummern werden ebenfalls in den Einlösungsdatensätzen verarbeitet.';

  @override
  String get privacyBulletEmail =>
      'Supportkorrespondenz: Wenn du uns per E-Mail kontaktierst, erhalten wir deine E-Mail-Adresse und die Informationen in deiner Nachricht.';

  @override
  String get privacyBulletWhatsAppCredentials =>
      'Empfehlungsinformationen: Empfehlungscodes, soweit verfügbar über Google Play erhaltene Installationszuordnungen, Beziehungen zwischen den Geräten von Einladenden und Eingeladenen sowie Aufzeichnungen über die Erfüllung der Voraussetzungen.';

  @override
  String get privacyBulletWhatsAppMessages =>
      'Informationen über anrechenbare Speichervorgänge: Hashwert des Inhalts, Medientyp, Kategorie der Quell-App, Dateigröße und Zeitstempel der Aktivität. Diese Angaben werden verwendet, um den Aufgabenfortschritt zu berechnen und doppelte Speichervorgänge zu erkennen.';

  @override
  String get privacyBulletWhatsAppContacts =>
      'Kampagnen- und Belohnungsinformationen: beigetretene Angebote, Aufgabenfortschritt, verdiente Belohnungen, Berechtigung für wiederkehrende Zyklen und Einlösungsverlauf.';

  @override
  String get privacyBulletPasswords =>
      'Authentifizierungsinformationen: Geräte-Authentifizierungstoken für Belohnungen werden mit dem sicheren Speichermechanismus der App aufbewahrt. Die API speichert Hashwerte der Token und Informationen zu ihrer Gültigkeitsdauer.';

  @override
  String get privacyBulletPayment =>
      'Verbindungsinformationen: Unsere Server und die Hosting-Infrastruktur erhalten deine IP-Adresse und technische Anfrageinformationen. Betriebsprotokolle können Zeitstempel und Fehlerinformationen enthalten.';

  @override
  String get privacyBulletLocation =>
      'Ungefähres Land: Unsere API verwendet deine öffentliche IP-Adresse und eine serverseitige IP-Länderdatenbank, um die regionale Verfügbarkeit von Belohnungen zu prüfen. Dafür ist kein GPS-Zugriff erforderlich. Die Prüfung bestimmt weder deine Staatsangehörigkeit noch deinen genauen Standort. VPNs, Reisen und Netzwerkrouting können das Ergebnis beeinflussen.';

  @override
  String get privacySection4Paragraph2 =>
      'Für diese Funktionen fragt StatusMonkey weder dein WhatsApp-Passwort noch private Chatnachrichten, Kontakte, Bankkartendaten oder deinen GPS-Standort ab. Zur Anforderung einer Belohnung in Form von mobilem Datenvolumen ist eine Telefonnummer erforderlich. Eine Anmeldung mit Namen oder E-Mail-Adresse ist nicht erforderlich. Gerätekennungen für Belohnungen und Werbekennungen erfüllen unterschiedliche Zwecke.';

  @override
  String get privacySection5 => '5. Lokaler Speicher und App-Einstellungen';

  @override
  String get privacySection5Paragraph1 =>
      'StatusMonkey speichert Einstellungen wie deine ausgewählte Sprache, den Status der Ersteinrichtung, die ausgewählte WhatsApp-Quelle, die Ordnerorganisation und weitere Einstellungen auf deinem Gerät.';

  @override
  String get privacySection5Paragraph2 =>
      'Authentifizierungstoken für Belohnungen werden mit dem sicheren Speichermechanismus der App aufbewahrt. Verfügbarkeitsergebnisse und andere Informationen können vorübergehend im Arbeitsspeicher zwischengespeichert werden, um wiederholte Anfragen zu reduzieren.';

  @override
  String get privacySection5Paragraph3 =>
      'Die Werbe- und Einwilligungskomponenten von Google können entsprechend ihrer Konfiguration und den geltenden Auswahlmöglichkeiten Informationen auf deinem Gerät speichern oder darauf zugreifen. Dazu gehören Kennungen, Einwilligungsstatus und Datenschutzeinstellungen. Die Authentifizierung für Belohnungen und serverseitige Gerätedatensätze sind von lokalen Einstellungen getrennt und können nach der Deinstallation bestehen bleiben.';

  @override
  String get privacySection6 => '6. Gespeicherte Fotos und Videos';

  @override
  String get privacySection6Paragraph1 =>
      'Wenn du ein Foto oder Video mit StatusMonkey speicherst, wird die resultierende Datei entsprechend der Speicherfunktion der App und dem Android-Speichersystem auf deinem Gerät gespeichert.';

  @override
  String get privacySection6Paragraph2 =>
      'StatusMonkey speichert im normalen Betrieb der App keine serverseitige Kopie deiner gespeicherten Statusmedien.';

  @override
  String get privacySection6Paragraph3 =>
      'Von dir gespeicherte Dateien bleiben auf deinem Gerät, bis du sie über die verfügbaren Funktionen deines Geräts, der Galerie, des Dateimanagers oder der App löschst.';

  @override
  String get privacySection7 => '7. Weitergabe von Informationen an Dritte';

  @override
  String get privacySection7Paragraph1 =>
      'StatusMonkey gibt Informationen weiter, soweit dies für den Betrieb der Funktionen, die Bereitstellung von Belohnungen, Werbung, die Verwaltung von Datenschutzeinstellungen und den Schutz vor Missbrauch erforderlich ist. Google und die jeweils beteiligten Werbepartner verarbeiten Werbe- und Einwilligungsinformationen wie in Abschnitt 9 beschrieben. Wenn eine Einwilligungsnachricht angezeigt wird, enthält sie Informationen zu den relevanten Zwecken und beteiligten Partnern.';

  @override
  String get privacySection7Paragraph2 =>
      'Hosting- und Infrastrukturdienstleister verarbeiten Informationen, die zum Betrieb der API und zur Speicherung ihrer Datensätze erforderlich sind. Wenn du mobiles Datenvolumen anforderst, werden relevante Angaben wie Zielrufnummer, Mobilfunknetz, ausgewähltes Paket und Transaktionsreferenz an VTpass und die beteiligten Erfüllungsdienstleister oder Mobilfunkanbieter übermittelt, um die Lieferung auszuführen und ihren Status zu prüfen. Informationen können außerdem offengelegt werden, soweit dies zur Erfüllung geltender gesetzlicher Pflichten oder gültiger rechtlicher Anfragen erforderlich ist.';

  @override
  String get privacySection7Paragraph3 =>
      'Wenn du die Teilen-Funktionen von Android verwendest, werden die ausgewählten Medien, App-Links oder Empfehlungslinks an die von dir gewählte App oder den Dienst übergeben. Empfehlungslinks enthalten einen Empfehlungscode. Externe Apps und Dienste verarbeiten Informationen nach ihren eigenen Richtlinien.';

  @override
  String get privacySection8 => '8. Drittanbieterdienste und Ländererkennung';

  @override
  String get privacySection8Paragraph1 =>
      'StatusMonkey verwendet Software und Dienste von Drittanbietern für Installationszuordnung und App-Updates über Google Play, API-Hosting, die Bereitstellung von Belohnungen über VTpass, Werbung über Google AdMob sowie die Verwaltung von Datenschutzeinstellungen über Google UMP.';

  @override
  String get privacySection8Paragraph2 =>
      'Die Ländererkennung für Belohnungen verwendet eine auf unserem Server gespeicherte DB-IP-Datenbank. Dabei wird nicht die IP-Adresse jedes Besuchers an eine externe DB-IP-Abfrage-API gesendet. Diese Prüfung ist von der Verarbeitung von IP-Adressen durch Google für Werbung getrennt. IP-Geolokalisierung durch DB-IP: https://db-ip.com. Die DB-IP-Lite-Daten stehen unter der Lizenz Creative Commons Namensnennung 4.0 International: https://creativecommons.org/licenses/by/4.0/. Die IP-Ländererkennung ist nur eine Schätzung und bestimmt weder Staatsangehörigkeit noch genauen Standort. VPNs, Reisen und Netzwerkrouting können das Ergebnis beeinflussen.';

  @override
  String get privacySection8Paragraph3 =>
      'Dienstleister können Informationen auf Infrastruktur außerhalb deines Landes verarbeiten. Ihre Beteiligung hängt von der verwendeten Funktion, der Konfiguration und den geltenden Auswahlmöglichkeiten ab. Wenn zusätzliche Dienste unsere Datenverarbeitung ändern, aktualisieren wir diese Erklärung und die erforderlichen Hinweise.';

  @override
  String get privacySection9 => '9. Werbung und Datenschutzeinstellungen';

  @override
  String get privacySection9Paragraph1 =>
      'Versionen von StatusMonkey mit Werbefunktionen zeigen Bannerwerbung über Google AdMob an, um Betrieb und Weiterentwicklung der App zu unterstützen. Das Google Mobile Ads SDK erhebt und übermittelt Informationen für Werbung, Messung, Analysen und Betrugsprävention. Abhängig von Konfiguration und verfügbaren Datenschutzeinstellungen können dazu IP-Adressen zur Schätzung des ungefähren Standorts, Werbekennungen, App-Set-Kennungen und weitere in Googles SDK-Hinweisen beschriebene Kennungen gehören. Verarbeitet werden können außerdem App- und Werbeinteraktionen wie App-Starts, Tippen, Anzeigenimpressionen und Videoaufrufe sowie Diagnose- und Leistungsinformationen zur App und zum Werbe-SDK. Für die aktuelle Bannerwerbung fordert StatusMonkey keine GPS-Berechtigung an. Werbung kann unabhängig von der Teilnahmeberechtigung für Belohnungen innerhalb und außerhalb Nigerias verfügbar sein.';

  @override
  String get privacySection9Paragraph2 =>
      'StatusMonkey verwendet die User Messaging Platform von Google, um Datenschutzeinstellungen abzufragen und zu verwalten, soweit dies erforderlich ist. Dazu gehören relevante Auswahlmöglichkeiten für Nutzer im EWR, im Vereinigten Königreich und in der Schweiz. Abhängig von deinen Entscheidungen, geltenden Anforderungen und Googles Regeln können personalisierte, nicht personalisierte oder eingeschränkte Anzeigen oder keine Anzeigen ausgeliefert werden. Die Ablehnung personalisierter Werbung entfernt nicht unbedingt sämtliche Anzeigen und beendet nicht jede Verarbeitung, die für zulässige Werbung, Messung, Sicherheit oder Betrugsprävention benötigt wird. Soweit erforderlich, kannst du über einen Eintrag für Datenschutzoptionen in den Einstellungen das Formular erneut öffnen und geltende Entscheidungen ändern oder Einwilligungen widerrufen. Android bietet außerdem je nach Gerät und Version Einstellungen zur Werbe-ID. Weitere Informationen findest du in Googles Datenschutzerklärung unter https://policies.google.com/privacy und zu Partner-Apps unter https://policies.google.com/technologies/partner-sites. Zusätzliche Werbeeinstellungen findest du unter https://myadcenter.google.com/. StatusMonkey-Kampagnen-Pop-ups sind von Drittanbieterwerbung getrennt. Die aktuellen aufgabenbasierten Belohnungen setzen weder das Ansehen noch das Anklicken oder sonstige Interaktionen mit Werbung voraus.';

  @override
  String get privacySection10 => '10. Datensicherheit';

  @override
  String get privacySection10Paragraph1 =>
      'Wir verwenden Zugriffskontrollen, Geräteauthentifizierung und gehashte Kennungen, um Belohnungsinformationen zu schützen. Gerätekennungen und Hashwerte von Telefonnummern unterliegen weiterhin dem Datenschutz; durch Hashing werden sie nicht anonym.';

  @override
  String get privacySection10Paragraph2 =>
      'Statusfotos und -videos werden lokal verarbeitet und nicht auf die Belohnungs-API hochgeladen. Die gehostete Belohnungs-API verwendet HTTPS. Das Google Mobile Ads SDK überträgt seine Daten verschlüsselt. Lokale Entwicklung und Sandbox-Tests sind vom öffentlichen Produktivbetrieb getrennt.';

  @override
  String get privacySection10Paragraph3 =>
      'Allerdings kann kein elektronisches Speichersystem und keine Übertragungsmethode als vollständig sicher garantiert werden. Du solltest außerdem die Sicherheitsfunktionen deines Android-Geräts verwenden, um deine Dateien und Informationen zu schützen.';

  @override
  String get privacySection11 =>
      '11. Aufbewahrung, Löschung und deine Wahlmöglichkeiten';

  @override
  String get privacySection11Paragraph1 =>
      'Obwohl StatusMonkey weder Benutzernamen noch Passwort erfordert, werden Geräteprofile für Belohnungen und Teilnahmedatensätze auf dem Server geführt. Diese unterstützen Aufgabenfortschritt, Empfehlungsprüfung, Bereitstellung von Belohnungen, Support und Betrugsprävention und werden aufbewahrt, solange sie für diese Zwecke erforderlich sind.';

  @override
  String get privacySection11Paragraph2 =>
      'Die Deinstallation von StatusMonkey oder das Löschen der App-Daten kann je nach Android- und Sicherungseinstellungen lokale Einstellungen und Authentifizierungsinformationen entfernen. Dadurch werden serverseitige Belohnungsdatensätze nicht automatisch gelöscht, und ein bereits erkanntes Gerät wird nicht erneut als neue Empfehlung teilnahmeberechtigt.';

  @override
  String get privacySection11Paragraph3 =>
      'Gespeicherte Fotos und Videos bleiben auf deinem Gerät, bis du sie mit StatusMonkey, deiner Galerie oder einem Dateimanager löschst. Unter iszifyaws@gmail.com kannst du Auskunft über sowie Berichtigung oder Löschung von Informationen anfordern, die wir zu deinem Belohnungsgerät oder deinen Transaktionen speichern. Wir bearbeiten Anfragen und andere geltende Datenschutzrechte nach den für dich anwendbaren Gesetzen. Möglicherweise benötigen wir begrenzte Informationen, um zu prüfen, ob die Anfrage dein Gerät oder deine Transaktionen betrifft. Sende keine Passwörter oder Authentifizierungstoken.';

  @override
  String get privacySection11Paragraph4 =>
      'Wir bewahren Belohnungsinformationen auf, solange sie zur Verwaltung der Teilnahme, Klärung von Ansprüchen, Missbrauchsprävention oder Erfüllung gesetzlicher Pflichten erforderlich sind. Bestimmte Transaktionsdatensätze, Kennungen oder Telefonnummernreservierungen müssen dafür möglicherweise aufbewahrt werden; relevante Gründe erläutern wir bei der Beantwortung einer Anfrage. Informationen sollen nicht länger als erforderlich gespeichert werden. Google und andere Anbieter verwalten ihre eigenen Datensätze nach ihren Richtlinien. Eine Anfrage an StatusMonkey löscht nicht automatisch Informationen, die diese Anbieter eigenständig speichern. Nutze gegebenenfalls deren Datenschutzeinstellungen oder Anfrageverfahren. Eine Änderung der Werbeeinwilligung löscht frühere Datensätze nicht automatisch.';

  @override
  String get privacySection12 => '12. Datenschutz für Kinder';

  @override
  String get privacySection12Paragraph1 =>
      'StatusMonkey wurde nicht speziell für Kinder entwickelt.';

  @override
  String get privacySection12Paragraph2 =>
      'Abhängig von App-Version und verfügbaren Funktionen kann die Verarbeitung Gerätekennungen für Belohnungen, Aktivitätsinformationen und werbebezogene Daten umfassen. Wenn du glaubst, dass Informationen über ein Kind unzulässig erhoben wurden, kontaktiere iszifyaws@gmail.com, damit wir den Sachverhalt prüfen und geeignete Maßnahmen ergreifen können.';

  @override
  String get privacySection13 => '13. Haftungsausschluss zu WhatsApp und Meta';

  @override
  String get privacySection13Paragraph1 =>
      'StatusMonkey ist eine unabhängige Anwendung und steht nicht mit WhatsApp oder Meta Platforms, Inc. in Verbindung, wird von ihnen nicht unterstützt oder gesponsert und ist nicht offiziell mit ihnen verbunden.';

  @override
  String get privacySection13Paragraph2 =>
      '„WhatsApp“ sowie die zugehörigen Namen, Marken und Logos gehören ihren jeweiligen Eigentümern.';

  @override
  String get privacySection13Paragraph3 =>
      'StatusMonkey ist ein Dienstprogramm eines Drittanbieters, das Nutzern dabei helfen soll, Statusmedien zu verwalten und zu speichern, auf die sie zugreifen und die sie speichern dürfen.';

  @override
  String get privacySection14 =>
      '14. Deine Verantwortung für gespeicherte Inhalte';

  @override
  String get privacySection14Paragraph1 =>
      'StatusMonkey stellt Werkzeuge zum Speichern von Medien bereit, auf die du auf deinem Gerät zugreifen kannst.';

  @override
  String get privacySection14Paragraph2 =>
      'Du bist dafür verantwortlich sicherzustellen, dass du über die erforderlichen Rechte, Genehmigungen oder Erlaubnisse verfügst, um Fotos, Videos oder andere Inhalte, auf die du über die App zugreifst, zu speichern, zu kopieren, zu teilen oder anderweitig zu verwenden.';

  @override
  String get privacySection14Paragraph3 =>
      'Du solltest die Privatsphäre, Urheberrechte, geistigen Eigentumsrechte und sonstigen gesetzlichen Rechte von Inhaltserstellern und anderen Personen respektieren.';

  @override
  String get privacySection15 => '15. Änderungen dieser Datenschutzerklärung';

  @override
  String get privacySection15Paragraph1 =>
      'Diese Erklärung kann aktualisiert werden, um Änderungen an StatusMonkey, seinen Diensten, der Datenverarbeitung oder geltenden Anforderungen widerzuspiegeln.';

  @override
  String get privacySection15Paragraph2 =>
      'Bei Änderungen wird das Aktualisierungsdatum oben auf dieser Seite angepasst.';

  @override
  String get privacySection15Paragraph3 =>
      'Wir empfehlen dir, diese Erklärung regelmäßig zu lesen. Zusätzliche Hinweise innerhalb der App und Einwilligungen werden bereitgestellt beziehungsweise eingeholt, soweit dies erforderlich ist.';

  @override
  String get privacySection16 => '16. Kontakt';

  @override
  String get privacySection16Paragraph1 =>
      'Bei Fragen, Bedenken oder Anfragen zu dieser Erklärung oder den Datenschutzpraktiken von StatusMonkey kontaktiere Iszy_Man — StatusMonkey unter iszifyaws@gmail.com:';

  @override
  String get privacyCopyright => '© 2026 Iszy_Man. Alle Rechte vorbehalten.';

  @override
  String get privacyDisclaimer =>
      'StatusMonkey ist eine unabhängige Anwendung und steht nicht mit WhatsApp oder Meta Platforms, Inc. in Verbindung.';

  @override
  String get termsConditionsTitle => 'Allgemeine Geschäftsbedingungen';

  @override
  String get termsConditionsDocumentTitle =>
      'Allgemeine Geschäftsbedingungen von StatusMonkey';

  @override
  String get termsConditionsLastUpdated =>
      'Zuletzt aktualisiert: 21. November 2026';

  @override
  String get termsConditionsIntro =>
      'Bitte lies diese Allgemeinen Geschäftsbedingungen, bevor du StatusMonkey verwendest. Sie betreffen das Speichern von Statusmedien, die Organisation in Ordnern, das Teilen, das erneute Veröffentlichen und Werbung. Das StatusMonkey-Prämienprogramm ist nicht in jeder App-Version verfügbar. Die prämienbezogenen Abschnitte gelten nur, wenn diese Funktionen aktiviert sind und ein entsprechendes Angebot verfügbar ist. Versionen mit deaktivierten Prämien führen keine Prämienregistrierung, keine Berechtigungsprüfungen und keine Übermittlung von Daten zu anrechenbaren Aktivitäten durch. Das Speichern oder Teilen von Statusmedien bei deaktivierten Prämien führt weder zu Prämien noch zu angesammeltem Fortschritt für zukünftige Angebote. Wenn Prämien verfügbar sind, gelten für jedes Angebot eigene Anforderungen, Fristen und Prämiendetails, die in der App angezeigt werden. Die Teilnahme am Prämienprogramm ist freiwillig.';

  @override
  String get termsConditionsSection1Title => 'Annahme dieser Bedingungen';

  @override
  String get termsConditionsSection1Paragraph1 =>
      'Diese Allgemeinen Geschäftsbedingungen („Bedingungen“) regeln deine Nutzung der von Iszy_Man bereitgestellten mobilen Anwendung StatusMonkey („StatusMonkey“, „die App“ oder „wir“).';

  @override
  String get termsConditionsSection1Paragraph2 =>
      'Durch die Nutzung von StatusMonkey stimmst du diesen Bedingungen im gesetzlich zulässigen Umfang und vorbehaltlich eines erforderlichen Zustimmungsverfahrens zu. Prüfe vor dem Beitritt zu einem Belohnungsangebot dessen Anforderungen, Teilnahmevoraussetzungen, Fristen und verfügbare Datenpakete.';

  @override
  String get termsConditionsSection1Paragraph3 =>
      'Wenn du diesen Bedingungen nicht zustimmst, solltest du die App nicht verwenden. Die Teilnahme an Belohnungsangeboten ist freiwillig und für die grundlegenden Funktionen zum Speichern von Statusmeldungen nicht erforderlich.';

  @override
  String get termsConditionsSection2Title => 'Beschreibung der App';

  @override
  String get termsConditionsSection2Paragraph1 =>
      'StatusMonkey hilft dir, unterstützte Statusfotos und -videos von WhatsApp und WhatsApp Business, auf die du auf deinem Android-Gerät zugreifen kannst, anzusehen, zu speichern, zu organisieren und zu teilen. Teilnahmeberechtigte Nutzer können außerdem durch das StatusMonkey-Belohnungsprogramm mobiles Datenvolumen verdienen, indem sie die Anforderungen verfügbarer Angebote erfüllen.';

  @override
  String get termsConditionsSection2Paragraph2 =>
      'StatusMonkey stellt keine WhatsApp-Konten, Nachrichtendienste oder Kontoverwaltungsdienste bereit. Die Installation der App, das Teilen eines Empfehlungslinks oder das Anzeigen eines Angebots führt nicht automatisch zu einer Belohnung. Der Belohnungsdienst muss die Erfüllung der jeweiligen Bedingungen bestätigen.';

  @override
  String get termsConditionsSection3Title =>
      'Teilnahmeberechtigung und regionale Verfügbarkeit';

  @override
  String get termsConditionsSection3Paragraph1 =>
      'Du bist dafür verantwortlich sicherzustellen, dass deine Nutzung von StatusMonkey nach geltendem Recht zulässig ist. Wenn die Prämienfunktionen aktiviert sind, sind Angebote für mobile Datenprämien auf berechtigte Nutzer in Nigeria beschränkt. Versionen mit aktivierten Prämien prüfen das ungefähre Land anhand der IP-Adresse, um die regionale Verfügbarkeit festzustellen. Deine gewählte Sprache bestimmt weder dein Land noch deine Berechtigung. Werbung ist von der Prämienberechtigung unabhängig und kann auch außerhalb Nigerias verfügbar sein.';

  @override
  String get termsConditionsSection3Paragraph2 =>
      'Für einzelne Angebote können zusätzliche Zielgruppenbeschränkungen, Anmelde- und Abschlussfristen sowie Teilnehmer- und Finanzierungsgrenzen gelten. Die Verfügbarkeit kann sich ändern. Eine angezeigte Ankündigung garantiert nicht, dass du beitreten kannst. Die IP-Ländererkennung kann ungenau sein oder durch Netzwerkrouting beeinflusst werden. Kontaktiere den Support, wenn du dich irrtümlich ausgeschlossen fühlst. Nimm nicht teil, wenn dies nach geltendem Recht verboten ist.';

  @override
  String get termsConditionsSection4Title =>
      'Ordnungsgemäße Nutzung und Betrugsprävention';

  @override
  String get termsConditionsSection4Paragraph1 =>
      'Verwende StatusMonkey nur für rechtmäßige Zwecke und entsprechend diesen Bedingungen sowie den Anforderungen des jeweiligen Angebots. Führe echte Aktivitäten aus und gib korrekte Informationen zur Einlösung an.';

  @override
  String get termsConditionsSection4Paragraph2 => 'Du darfst nicht:';

  @override
  String get termsConditionsSection4Bullet1 =>
      'Geltende Gesetze oder Vorschriften verletzen oder die App zur Förderung rechtswidriger Aktivitäten verwenden.';

  @override
  String get termsConditionsSection4Bullet2 =>
      'Urheberrechte, Markenrechte, Datenschutzrechte, Persönlichkeitsrechte, geistige Eigentumsrechte oder andere Rechte einer Person verletzen.';

  @override
  String get termsConditionsSection4Bullet3 =>
      'Inhalte ohne die erforderlichen Rechte oder Genehmigungen speichern, kopieren, verbreiten oder verwenden.';

  @override
  String get termsConditionsSection4Bullet4 =>
      'Personen belästigen, bedrohen, ihre Identität missbrauchen oder ihnen schaden oder eine Telefonnummer angeben, zu deren Nutzung du nicht berechtigt bist.';

  @override
  String get termsConditionsSection4Bullet5 =>
      'Die App oder ihre Systeme beeinträchtigen, beschädigen oder unterbrechen, Authentifizierungstoken missbrauchen oder versuchen, Geräte-, Kampagnen- oder Telefonnummernbeschränkungen zu umgehen. Beschränkungen der Rückentwicklung gelten nur im gesetzlich zulässigen Umfang.';

  @override
  String get termsConditionsSection4Bullet6 =>
      'Geräte, Empfehlungen oder Speicheraktivitäten erfinden, manipulierte Datensätze übermitteln, mehrere Belohnungen für dieselbe anrechenbare Handlung beanspruchen, Selbstempfehlungen oder andere betrügerische Methoden verwenden oder künstliche Anzeigenimpressionen oder Klicks erzeugen. Für Belohnungen sind keine Bewertungen oder Rezensionen erforderlich. Du darfst in unserem Namen keine Belohnungen dafür anbieten. Automatisiere keine Werbeinteraktionen und fordere andere nicht dazu auf, Werbeeinnahmen zu manipulieren.';

  @override
  String get termsConditionsSection5Title =>
      'Verantwortung für gespeicherte Inhalte';

  @override
  String get termsConditionsSection5Paragraph1 =>
      'StatusMonkey stellt nicht fest, ob du ein bestimmtes Foto oder Video speichern, kopieren, teilen, veröffentlichen oder anderweitig verwenden darfst.';

  @override
  String get termsConditionsSection5Paragraph2 =>
      'Du bist dafür verantwortlich, die erforderlichen Rechte oder Genehmigungen für die Nutzung der über StatusMonkey zugänglichen Inhalte einzuholen. Eine Belohnungsaufgabe erteilt keine Erlaubnis zur Nutzung fremder Inhalte.';

  @override
  String get termsConditionsSection5Paragraph3 =>
      'Du bleibst für die Verwendung gespeicherter Inhalte verantwortlich. Speichere oder teile nur Inhalte, zu deren Nutzung du berechtigt bist.';

  @override
  String get termsConditionsSection5Paragraph4 =>
      'Respektiere die Privatsphäre, Rechte und Wünsche der Ersteller, Eigentümer und der in den Inhalten dargestellten Personen.';

  @override
  String get termsConditionsSection6Title => 'Hinweis zu WhatsApp und Meta';

  @override
  String get termsConditionsSection6Paragraph1 =>
      'StatusMonkey ist eine unabhängige Anwendung eines Drittanbieters.';

  @override
  String get termsConditionsSection6Paragraph2 =>
      'StatusMonkey und seine Belohnungsangebote sind weder mit WhatsApp oder Meta Platforms, Inc. verbunden noch von diesen Unternehmen unterstützt, gesponsert oder offiziell anerkannt.';

  @override
  String get termsConditionsSection6Paragraph3 =>
      'WhatsApp, Meta sowie ihre jeweiligen Namen, Marken, Logos und damit verbundenen geistigen Eigentumsrechte gehören den jeweiligen Rechteinhabern.';

  @override
  String get termsConditionsSection6Paragraph4 =>
      'StatusMonkey erhebt keinen Eigentumsanspruch an den Marken oder dem geistigen Eigentum von WhatsApp oder Meta.';

  @override
  String get termsConditionsSection7Title =>
      'Datenschutz und gerätebezogene Datensätze';

  @override
  String get termsConditionsSection7Paragraph1 =>
      'Unsere Datenschutzerklärung erläutert die Verarbeitung lokaler Medien, Gerätekennungen für Belohnungen, Empfehlungszuordnungen, Metadaten anrechenbarer Speichervorgänge, IP-Länderprüfungen, Einlösungsinformationen, Werbeinformationen, Datenschutzeinstellungen und Supportkorrespondenz.';

  @override
  String get termsConditionsSection7Paragraph2 =>
      'StatusMonkey benötigt keinen herkömmlichen Benutzernamen und kein Passwort. In Versionen mit aktivierten Prämien werden serverseitige Gerätedatensätze für das Prämienprogramm verwendet. Die Registrierung kann für berechtigte Nutzer automatisch beginnen, bevor sie einem Angebot beitreten. Versionen mit deaktivierten Prämien führen keine Prämienregistrierung durch. Falls bei einer früheren Nutzung von Versionen mit aktivierten Prämien Datensätze angelegt wurden, werden diese durch das Deaktivieren von Prämien oder das Deinstallieren der App nicht automatisch gelöscht. Ein bereits erkanntes Gerät wird dadurch auch nicht als neue geworbene Installation berechtigt. Informationen zur Aufbewahrung und zu Löschanfragen findest du in der Datenschutzerklärung.';

  @override
  String get termsConditionsSection8Title => 'Berechtigungen und Verbindung';

  @override
  String get termsConditionsSection8Paragraph1 =>
      'StatusMonkey fordert den Datei- oder Ordnerzugriff an, der zum Anzeigen und Speichern unterstützter Statusmedien erforderlich ist. Du verwaltest diese Berechtigungen über Android.';

  @override
  String get termsConditionsSection8Paragraph2 =>
      'Belohnungen und Werbung erfordern eine Netzwerkverbindung. Verfügbarkeitsprüfungen, Anmeldung, Qualifizierung und Einlösung von Belohnungen erfordern eine funktionierende Verbindung zum Belohnungsdienst. Eine lokal gespeicherte Datei beweist nicht, dass der Server eine entsprechende anrechenbare Aktivität erhalten oder akzeptiert hat.';

  @override
  String get termsConditionsSection8Paragraph3 =>
      'Wenn erforderlicher Zugriff verweigert wird oder eine Netzwerkanfrage fehlschlägt, funktioniert die betreffende Funktion möglicherweise nicht. Prüfe deinen Aufgabenfortschritt, sobald die Verbindung wiederhergestellt ist. Eine nachträgliche Gutschrift von Aktivitäten, die der Dienst nicht akzeptiert hat, ist nicht garantiert.';

  @override
  String get termsConditionsSection9Title => 'Gespeicherte Dateien';

  @override
  String get termsConditionsSection9Paragraph1 =>
      'Mit StatusMonkey gespeicherte Fotos und Videos werden auf deinem Gerät abgelegt. Der Belohnungsdienst verwendet Metadaten anrechenbarer Speichervorgänge, statt eine Kopie deiner Statusmedien zu speichern.';

  @override
  String get termsConditionsSection9Paragraph2 =>
      'Du bist für die Verwaltung, den Schutz, die Sicherung und die Löschung gespeicherter Dateien verantwortlich. Schütze dein Gerät und den Zugriff auf deine Belohnungsinformationen.';

  @override
  String get termsConditionsSection9Paragraph3 =>
      'Soweit gesetzlich zulässig, sind wir nicht für Dateien verantwortlich, die du löschst, verschiebst, überschreibst, verlierst oder unzugänglich machst. Das Löschen einer lokalen Datei entfernt nicht automatisch die zugehörigen serverseitigen Aktivitätsdatensätze.';

  @override
  String get termsConditionsSection10Title => 'StatusMonkey-Belohnungsprogramm';

  @override
  String get termsConditionsSection10Paragraph1 =>
      'Das StatusMonkey-Belohnungsprogramm ermöglicht teilnahmeberechtigten Nutzern in Nigeria, durch das Erfüllen verfügbarer Aufgaben mobiles Datenvolumen zu verdienen. Aufgaben können darin bestehen, eine bestimmte Anzahl eindeutiger Statusmeldungen zu speichern oder neue Nutzer einzuladen, die die angezeigten Qualifizierungsanforderungen erfüllen. Tritt dem Angebot bei, wenn eine Anmeldung erforderlich ist, und erfülle seine Bedingungen innerhalb der angegebenen Frist. Die erforderliche Anzahl an Speichervorgängen, akzeptierte Medientypen, Quellen und Belohnungspakete hängen vom jeweiligen Angebot ab. Identische Inhaltshashes zählen nicht als zusätzliche eindeutige Speichervorgänge. Eine Belohnung wird erst nach Prüfung durch den Server verdient. Die aktuellen aufgabenbasierten Belohnungen setzen weder das Ansehen noch das Anklicken oder sonstige Interaktionen mit Werbung voraus. Gewöhnliche Bannerwerbung ist von Kampagnenaufgaben getrennt.';

  @override
  String get termsConditionsSection10Paragraph2 =>
      'Bei Empfehlungsaufgaben muss der neue Eingeladene der einladenden Person zugeordnet sein und die vom Angebot verlangte anrechenbare Aktivität abschließen. Das Teilen eines Links oder die Installation der App allein schließt die Aufgabe nicht ab. Eine akzeptierte Zuordnung kann nicht durch eine andere einladende Person ersetzt werden. Eine Neuinstallation auf einem bereits erkannten Gerät erzeugt keine weitere qualifizierende Empfehlung. Wiederkehrende Aufgaben werden entsprechend den in der App angezeigten Teilnahmeinformationen erneut verfügbar; allein durch Zeitablauf entsteht keine Belohnung. Nur die Zielanzahl qualifizierter Empfehlungen des aktuellen berechtigten Zyklus wird angerechnet. Überschüssige Empfehlungen werden weder vorgemerkt noch in spätere Zyklen übertragen.';

  @override
  String get termsConditionsSection11Title =>
      'Einlösung von Belohnungen und Telefonnummernreservierung';

  @override
  String get termsConditionsSection11Paragraph1 =>
      'Löse eine verdiente Belohnung mit einem unterstützten Mobilfunknetz und einer Telefonnummer ein, zu deren Nutzung du berechtigt bist. Prüfe vor dem Absenden die Zielrufnummer, das tatsächliche netzspezifische Paket und seine Gültigkeitsdauer. Ein Gerät kann verschiedene Belohnungen für mehrere Nummern unterstützter Netze einlösen, darunter MTN, Airtel und Glo, soweit das Angebot diese unterstützt. Jede reservierte Nummer ist ausschließlich diesem Belohnungsgerät zugeordnet und kann nicht von einem anderen Gerät verwendet werden, auch nicht unter einem anderen Mobilfunknetz. Die erneute Verwendung einer reservierten Nummer unterliegt den Netz- und Zielregeln des Systems. Nach dem Absenden ist das Ziel dieser Transaktion gesperrt. Eine andere verdiente Belohnung kann für eine andere berechtigte Nummer desselben Geräts eingelöst werden.';

  @override
  String get termsConditionsSection11Paragraph2 =>
      'Eine verdiente Belohnung, eine abgesendete Einlösung und eine bestätigte Lieferung sind unterschiedliche Schritte. Die Lieferung kann ausstehend, in Bearbeitung, in Prüfung, abgeschlossen oder fehlgeschlagen sein. Eine Zeitüberschreitung beweist keinen Fehlschlag. Prüfe die bestehende Transaktion oder kontaktiere den Support, bevor du eine weitere Einlösung versuchst. Die Lieferung hängt von Prüfungen, VTpass und dem jeweiligen Mobilfunknetz ab. Eine feste Lieferfrist wird nur zugesagt, wenn sie im Angebot genannt ist. Das Programm bietet mobile Datenpakete, keine Barauszahlungen.';

  @override
  String get termsConditionsSection12Title =>
      'Werbung und Dienste von Drittanbietern';

  @override
  String get termsConditionsSection12Paragraph1 =>
      'StatusMonkey verwendet oder interagiert mit Android, Google Play, Google AdMob, der User Messaging Platform von Google, Hosting-Anbietern, VTpass und den beteiligten Mobilfunknetzen. Versionen mit Werbefunktionen können innerhalb und außerhalb Nigerias Drittanbieterwerbung anzeigen. Informationen zur Verarbeitung für Werbung und zu Datenschutzeinstellungen findest du in der Datenschutzerklärung. Belohnungspakete können je nach Netz unterschiedlich sein und anbieterspezifischen Beschränkungen unterliegen.';

  @override
  String get termsConditionsSection12Paragraph2 =>
      'Drittanbieterdienste und über Werbung aufgerufene Angebote haben eigene Bedingungen und Datenschutzrichtlinien. Eine Anzeige bedeutet nicht, dass StatusMonkey den Werbetreibenden oder seine Aussagen unterstützt. Prüfe die Bedingungen des Zielangebots, bevor du Informationen bereitstellst oder etwas kaufst. Ausfälle oder Beschränkungen von Drittanbietern können Funktionen oder Lieferungen beeinträchtigen. Wende dich bei ungelösten Belohnungsanfragen an den StatusMonkey-Support. Die Beteiligung Dritter beseitigt keine Pflichten oder Verbraucherrechte, die gesetzlich nicht ausgeschlossen werden dürfen.';

  @override
  String get termsConditionsSection13Title => 'Geistiges Eigentum';

  @override
  String get termsConditionsSection13Paragraph1 =>
      'Sofern nicht anders angegeben, sind die ursprüngliche Software, das Design, die Marken, die Benutzeroberfläche, Grafiken, Texte und sonstigen Originalmaterialien von StatusMonkey durch das geltende Recht zum geistigen Eigentum geschützt.';

  @override
  String get termsConditionsSection13Paragraph2 =>
      'Du darfst die App oder ihre ursprünglichen Bestandteile nicht vervielfältigen, ändern, verbreiten, verkaufen, unterlizenzieren oder kommerziell verwerten, außer soweit geltendes Recht oder der jeweilige Rechteinhaber dies erlaubt. Bereits bestehende Rechte an deinen eigenen Inhalten werden dadurch nicht eingeschränkt.';

  @override
  String get termsConditionsSection14Title =>
      'Verfügbarkeit und Änderungen des Dienstes';

  @override
  String get termsConditionsSection14Paragraph1 =>
      'Soweit gesetzlich zulässig, wird StatusMonkey „wie besehen“ und „wie verfügbar“ bereitgestellt. Unterbrechungen, Fehler, Verzögerungen oder Kompatibilitätsprobleme können auftreten.';

  @override
  String get termsConditionsSection14Paragraph2 =>
      'Android- oder WhatsApp-Updates, Geräteeinstellungen, Speichergrenzen, Verbindungen, Hosting-Ausfälle und Anbieteränderungen können die Funktion beeinträchtigen. Wir können Funktionen und zukünftige Angebote aus technischen, betrieblichen, sicherheitsbezogenen oder rechtlichen Gründen ändern, pausieren oder einstellen.';

  @override
  String get termsConditionsSection14Paragraph3 =>
      'Wesentliche Änderungen, die Pflichten bestehender Teilnehmer oder verdiente Belohnungen betreffen, sollen mitgeteilt und nach geltendem Recht fair behandelt werden. Allgemeine Verfügbarkeitsbeschränkungen heben rechtmäßig verdiente Belohnungen nicht automatisch auf. Kontaktiere den Support bei ungelösten Qualifizierungs- oder Lieferproblemen.';

  @override
  String get termsConditionsSection15Title => 'Haftungsbeschränkung';

  @override
  String get termsConditionsSection15Paragraph1 =>
      'Soweit gesetzlich zulässig, haften wir nicht für indirekte, beiläufig entstandene oder besondere Verluste sowie Folgeschäden aus der Nutzung von StatusMonkey.';

  @override
  String get termsConditionsSection15Paragraph2 =>
      'Dies kann, soweit rechtlich zulässig, Datei- und Datenverlust, entgangenen Gewinn oder Unterbrechungen durch Geräteprobleme, Verbindungen oder Drittanbieterdienste umfassen. Diese Beschränkungen setzen keine besonderen Pflichten außer Kraft, die für eine berechtigte Belohnungsanfrage gelten.';

  @override
  String get termsConditionsSection15Paragraph3 =>
      'Keine Bestimmung dieser Bedingungen schließt Haftung, Rechtsbehelfe oder Verbraucherrechte aus oder beschränkt sie, soweit dies gesetzlich unzulässig ist.';

  @override
  String get termsConditionsSection16Title =>
      'Beschränkungen, Prüfung und Beendigung der Nutzung';

  @override
  String get termsConditionsSection16Paragraph1 =>
      'Du kannst StatusMonkey jederzeit nicht mehr verwenden. Eine Deinstallation löscht nicht automatisch Serverdatensätze, storniert keine abgesendete Transaktion und setzt die Empfehlungsberechtigung nicht zurück. Kontaktiere den Support zu bestehenden Anfragen oder zur Datenlöschung.';

  @override
  String get termsConditionsSection16Paragraph2 =>
      'Wir können die Teilnahme beschränken oder betroffene Belohnungen zur Prüfung zurückhalten, wenn Hinweise auf Betrug, Missbrauch, Sicherheitsrisiken oder die Nichterfüllung von Angebotsbedingungen vorliegen. Kontaktiere den Support, wenn du eine Beschränkung oder Qualifizierungsentscheidung für falsch hältst. Beschränkungen müssen nach geltendem Recht behandelt werden.';

  @override
  String get termsConditionsSection17Title => 'Änderungen dieser Bedingungen';

  @override
  String get termsConditionsSection17Paragraph1 =>
      'Wir können diese Bedingungen aktualisieren, wenn sich Funktionen, Belohnungsregeln, Dienstleistungsvereinbarungen oder geltende Anforderungen ändern.';

  @override
  String get termsConditionsSection17Paragraph2 =>
      'Bei Änderungen aktualisieren wir das oben angegebene Datum und stellen zusätzliche Hinweise bereit oder holen deine Zustimmung ein, soweit erforderlich.';

  @override
  String get termsConditionsSection17Paragraph3 =>
      'Änderungen gelten nach Maßgabe des anwendbaren Rechts und erforderlicher Mitteilungen. Sie beseitigen bestehende Rechte nicht automatisch und erlauben keine unfairen rückwirkenden Änderungen bereits erfüllter Belohnungsanforderungen.';

  @override
  String get termsConditionsSection18Title =>
      'Anwendbares Recht und Verbraucherrechte';

  @override
  String get termsConditionsSection18Paragraph1 =>
      'Diese Bedingungen unterliegen dem anwendbaren Recht, einschließlich zwingender Vorschriften über die Dienste und deren Nutzung.';

  @override
  String get termsConditionsSection18Paragraph2 =>
      'Keine Bestimmung dieser Bedingungen hebt Rechte oder Rechtsbehelfe auf, die sich aus zwingenden Verbraucherschutzgesetzen oder anderen geltenden gesetzlichen Anforderungen ergeben.';

  @override
  String get termsConditionsSection19Title => 'Kontakt und Belohnungssupport';

  @override
  String get termsConditionsSection19Paragraph1 =>
      'Bei Fragen zu diesen Bedingungen, zur Teilnahmeberechtigung, zum Aufgabenfortschritt, zur Lieferung von Belohnungen oder zu einer Prüfentscheidung kontaktiere uns über die folgenden Angaben. Nenne das betreffende Angebot und, soweit vorhanden, die Belohnungs- oder Transaktionsreferenz. Sende keine Passwörter oder Authentifizierungstoken.';

  @override
  String get termsConditionsContactName => 'Iszy_Man';

  @override
  String get termsConditionsContactEmail => 'iszifyaws@gmail.com';

  @override
  String get termsConditionsCopyright =>
      '© 2026 Iszy_Man. Alle Rechte vorbehalten.';

  @override
  String get termsConditionsFooterDisclaimer =>
      'StatusMonkey ist eine unabhängige Anwendung. Seine Dienste und Belohnungsangebote sind nicht mit WhatsApp oder Meta Platforms, Inc. verbunden.';

  @override
  String get status => 'Status';

  @override
  String get alreadySavedToGallery => 'Bereits in deiner Galerie gespeichert.';

  @override
  String get savedToGallery => 'In deiner Galerie gespeichert.';

  @override
  String get unableToSaveStatus => 'Status konnte nicht gespeichert werden.';

  @override
  String unableToSaveStatusWithError(Object error) {
    return 'Status konnte nicht gespeichert werden: $error';
  }

  @override
  String get unableToShareStatus => 'Status konnte nicht geteilt werden.';

  @override
  String unableToShareStatusWithError(Object error) {
    return 'Status konnte nicht geteilt werden: $error';
  }

  @override
  String get videoFileDoesNotExist => 'Die Videodatei existiert nicht.';

  @override
  String get videoFileIsEmpty => 'Die Videodatei ist leer.';

  @override
  String get unableToPlayVideo => 'Video konnte nicht wiedergegeben werden.';

  @override
  String get saving => 'Wird gespeichert...';

  @override
  String get download => 'Herunterladen';

  @override
  String get sharing => 'Wird geteilt...';

  @override
  String get share => 'Teilen';

  @override
  String saveSourceStatusTitle(Object sourceName) {
    return 'Status von $sourceName speichern\nVideos und Fotos';
  }

  @override
  String get allowAccessToStatusesFolder =>
      'Zugriff auf den\n\".Statuses\"-Ordner erlauben';

  @override
  String get allowAccessButton => 'Zugriff erlauben 👈';

  @override
  String get repost => 'Erneut posten';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get setupFolderInstructions =>
      '**Schritte zum Einrichten des Statuszugriffs**\n\n• Wähle unten deine App aus\n• Tippe auf **Diesen Ordner verwenden**\n• Tippe anschließend auf **Zulassen**, um Statusmeldungen anzuzeigen.';

  @override
  String get folderTab => 'Ordner';

  @override
  String get folderNew => 'Neuer Ordner';

  @override
  String get folderRename => 'Ordner umbenennen';

  @override
  String get folderName => 'Ordnername';

  @override
  String get folderCreate => 'Erstellen';

  @override
  String get folderDuplicateName =>
      'Ein Ordner mit diesem Namen ist bereits vorhanden.';

  @override
  String get folderNameInvalid => 'Gib einen Namen mit 1 bis 40 Zeichen ein.';

  @override
  String get folderOperationFailed =>
      'Die Ordner konnten nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get folderMoveTo => 'In einen Ordner verschieben';

  @override
  String get folderNoFolder => 'Ohne Ordner';

  @override
  String get folderKeepInAll => 'Ohne Ordner unter Fotos und Videos behalten';

  @override
  String folderItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
      zero: 'Keine Elemente',
    );
    return '$_temp0';
  }

  @override
  String get folderOptions => 'Optionen';

  @override
  String get folderSelect => 'Auswählen';

  @override
  String get folderDelete => 'Ordner löschen';

  @override
  String folderDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get folderDeleteExplanation =>
      'Deine Fotos und Videos bleiben unter Fotos und Videos erhalten. Nur dieser Ordner wird gelöscht.';

  @override
  String get folderItemsMoved => 'Ordner aktualisiert.';

  @override
  String get folderEmptyList =>
      'Erstelle deinen ersten Ordner, um deine gespeicherten Fotos und Videos zu organisieren.';

  @override
  String folderSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente ausgewählt',
      one: '1 Element ausgewählt',
      zero: 'Keine Elemente ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get folderSelectAll => 'Alle auswählen';

  @override
  String get folderMove => 'Verschieben';

  @override
  String get folderNoItems => 'Hier sind noch keine Elemente gespeichert';

  @override
  String get folderAddHint =>
      'Wähle unter Gespeichert Fotos oder Videos aus und tippe auf In einen Ordner verschieben.';

  @override
  String get folderSaveHint =>
      'Gespeicherte Statusmeldungen werden hier angezeigt.';

  @override
  String get folderRetry => 'Erneut versuchen';

  @override
  String get folderLoadFailed =>
      'Gespeicherte Medien oder Ordner konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get folderOpenFailed =>
      'Dieses gespeicherte Element konnte nicht geöffnet werden. Aktualisiere die Ansicht und versuche es erneut.';

  @override
  String get folderStatusSaved => 'Status gespeichert';

  @override
  String get folderAddTo => 'Zu einem Ordner hinzufügen';

  @override
  String folderMovedSuccess(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Statusmeldungen erfolgreich nach „$name“ verschoben.',
      one: 'Status erfolgreich nach „$name“ verschoben.',
    );
    return '$_temp0';
  }

  @override
  String get shareApp => 'App teilen';

  @override
  String get shareAppSubtitle => 'Lass deine Freunde StatusMonkey entdecken';

  @override
  String get shareAppTitle => 'StatusMonkey teilen';

  @override
  String get shareAppSubject => 'Probiere StatusMonkey aus';

  @override
  String get shareAppMessage =>
      'Speichere, organisiere und teile Fotos und Videos aus dem WhatsApp-Status mit StatusMonkey. Unterstützt WhatsApp und WhatsApp Business.\n\nJetzt bei Google Play herunterladen:';

  @override
  String get shareAppError =>
      'Die Freigabeoptionen konnten nicht geöffnet werden. Bitte versuche es erneut.';

  @override
  String get videoEditor => 'Editor';

  @override
  String get videoEditorTitle => 'Video-Editor';

  @override
  String get videoEditorTrim => 'Kürzen';

  @override
  String get videoEditorPause => 'Vorschau pausieren';

  @override
  String get videoEditorPreview => 'Auswahl abspielen';

  @override
  String get videoEditorSave => 'Video speichern';

  @override
  String get videoEditorError =>
      'Dieses Video konnte nicht verarbeitet werden. Bitte versuche es erneut.';

  @override
  String get videoEditorFilters => 'Filter';

  @override
  String get videoEditorText => 'Text';

  @override
  String get videoEditorAddText => 'Text hinzufügen';

  @override
  String get videoEditorOriginal => 'Original';

  @override
  String get videoEditorWarm => 'Warm';

  @override
  String get videoEditorMonochrome => 'S/W';

  @override
  String get videoEditorFont => 'Schrift';

  @override
  String get videoEditorColor => 'Farbe';

  @override
  String get videoEditorClassic => 'Klassisch';

  @override
  String get videoEditorSerif => 'Serif';

  @override
  String get videoEditorMono => 'Mono';

  @override
  String get videoEditorWhite => 'Weiß';

  @override
  String get videoEditorMint => 'Mintgrün';

  @override
  String get videoEditorYellow => 'Gelb';

  @override
  String get videoEditorCoral => 'Koralle';

  @override
  String get videoEditorBlue => 'Blau';

  @override
  String get videoEditorShareOptions => 'Optionen zum Teilen';

  @override
  String get videoEditorPreparing => 'Video wird vorbereitet…';

  @override
  String get videoEditorBold => 'Fett';

  @override
  String get videoEditorDragText => 'Ziehe den Text an die gewünschte Stelle';

  @override
  String get videoEditorCaptionHint => 'Text oder Emoji hinzufügen';

  @override
  String get videoEditorSize => 'Größe';

  @override
  String get videoEditorMoreFonts => 'Weitere Schriftarten';

  @override
  String get videoEditorMoreColors => 'Weitere Farben';

  @override
  String get videoEditorCondensed => 'Schmal';

  @override
  String get videoEditorLight => 'Dünn';

  @override
  String get videoEditorScript => 'Schreibschrift';

  @override
  String get videoEditorMute => 'Video stummschalten';

  @override
  String get videoEditorUnmute => 'Ton einschalten';

  @override
  String get videoEditorMuted => 'Video stummgeschaltet';

  @override
  String get videoEditorSoundRestored => 'Ton wieder eingeschaltet';

  @override
  String get videoEditorFilterCool => 'Kühl';

  @override
  String get videoEditorFilterRose => 'Rosé';

  @override
  String get videoEditorFilterDusk => 'Abenddämmerung';
}
