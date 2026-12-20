// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'StatusMonkey';

  @override
  String get chooseLanguage => 'Elige tu idioma';

  @override
  String get selectPreferredLanguage => 'Selecciona tu idioma preferido';

  @override
  String get continueButton => 'Continuar';

  @override
  String get allowAccess => 'Permitir acceso';

  @override
  String get statuses => 'Estados';

  @override
  String get saved => 'Guardados';

  @override
  String get savedStatusesTitle => 'Estados guardados';

  @override
  String get settings => 'Configuración';

  @override
  String get language => 'Idioma';

  @override
  String get generalSettings => 'Configuración general';

  @override
  String get manageWhatsAppStatusSources =>
      'Administra tus preferencias y la configuración de la aplicación.';

  @override
  String get openWhatsApp => 'Abrir WhatsApp';

  @override
  String get returnDirectlyToWhatsApp => 'Volver directamente a WhatsApp';

  @override
  String get howToUseStatusly => 'Cómo usar StatusMonkey';

  @override
  String get learnHowToViewAndSaveStatuses => 'Aprende a ver y guardar estados';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get learnHowStatuslyHandlesInformation =>
      'Conoce cómo StatusMonkey gestiona tu información';

  @override
  String get termsAndConditions => 'Términos y condiciones';

  @override
  String get readTermsForUsingStatusly =>
      'Lee los términos para usar StatusMonkey';

  @override
  String get contactSupport => 'Contactar con soporte';

  @override
  String get getHelpWithStatusly => 'Obtén ayuda con StatusMonkey';

  @override
  String get statusAccessIsConfigured =>
      'El acceso a los estados está configurado';

  @override
  String get statusFolderNeedsConfiguration =>
      'Es necesario configurar la carpeta de estados';

  @override
  String get noEmailAppFound =>
      'No se encontró ninguna aplicación de correo en este dispositivo.';

  @override
  String get unableToOpenEmail => 'No se pudo abrir tu aplicación de correo.';

  @override
  String get onboardingDescription =>
      'Guarda fotos y vídeos de los estados de WhatsApp.';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get byContinuingYouAcknowledgeOur => 'Al continuar, reconoces nuestra';

  @override
  String get and => 'y';

  @override
  String get saveStatus => 'Guardar estado';

  @override
  String get savePhotosAndVideosFromWhatsAppStatuses =>
      'Guarda fotos y vídeos de tus estados de WhatsApp.';

  @override
  String get statusAccessIsReady => 'El acceso a los estados está listo';

  @override
  String get setUpStatusAccess => 'Configurar el acceso a los estados';

  @override
  String get whatsappNotFound => 'WhatsApp no encontrado';

  @override
  String get installWhatsAppOrBusinessToUseStatusly =>
      'Instala WhatsApp o WhatsApp Business para usar StatusMonkey.';

  @override
  String get noVideosFound => 'No se encontraron vídeos';

  @override
  String get noImagesFound => 'No se encontraron imágenes';

  @override
  String get videoStatusesWillAppearHere =>
      'Los estados de video aparecerán aquí. Si falta algún video, intenta verlo de principio a fin en WhatsApp o WhatsApp Business. Luego vuelve aquí y actualiza la lista.';

  @override
  String get imageStatusesWillAppearHere =>
      'Los estados de imagen aparecerán aquí.';

  @override
  String get noSavedVideos => 'No hay vídeos guardados';

  @override
  String get noSavedImages => 'No hay imágenes guardadas';

  @override
  String get videosYouSaveWillAppearHere =>
      'Los vídeos que guardes aparecerán aquí.';

  @override
  String get imagesYouSaveWillAppearHere =>
      'Las imágenes que guardes aparecerán aquí.';

  @override
  String get howToSaveAStatus => 'Cómo guardar un estado';

  @override
  String viewAStatusOn(Object sourceName) {
    return 'Ver un estado en $sourceName';
  }

  @override
  String get openSaveStatusly => 'Abrir StatusMonkey';

  @override
  String get returnToSaveStatuslyAfterViewing =>
      'Vuelve a StatusMonkey después de ver el estado.';

  @override
  String get saveOrDownloadTheStatus => 'Guardar o descargar el estado';

  @override
  String get viewedStatusWillAppearHere =>
      'El estado que hayas visto aparecerá aquí. Ábrelo y toca el botón Guardar o Descargar.';

  @override
  String openSource(Object sourceName) {
    return 'Abrir $sourceName';
  }

  @override
  String get exitStatusly => '¿Salir de StatusMonkey?';

  @override
  String get areYouSureYouWantToCloseTheApp =>
      '¿Estás seguro de que quieres cerrar la aplicación?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get exit => 'Salir';

  @override
  String get unableToOpenWhatsApp => 'No se pudo abrir WhatsApp.';

  @override
  String sourceNotInstalled(Object sourceName) {
    return '$sourceName no está instalado.';
  }

  @override
  String sourceStatusAccessReady(Object sourceName) {
    return 'El acceso a los estados de $sourceName está listo.';
  }

  @override
  String get pleaseSelectStatusesFolder => 'Selecciona la carpeta .Statuses.';

  @override
  String unableToSetUpStatusAccess(Object error) {
    return 'No se pudo configurar el acceso a los estados: $error';
  }

  @override
  String unableToOpenStatus(Object error) {
    return 'No se pudo abrir el estado: $error';
  }

  @override
  String get openWhatsAppTooltip => 'Abrir WhatsApp';

  @override
  String openSourceAndViewStatus(Object sourceName) {
    return 'Abre $sourceName y mira el estado de foto o vídeo que quieras guardar.';
  }

  @override
  String get images => 'Fotos';

  @override
  String get videos => 'Vídeos';

  @override
  String get statusPhotosAndVideoDownloader =>
      'Descargador de fotos y vídeos de estados';

  @override
  String get loading => 'Cargando...';

  @override
  String get howToUseDescription =>
      'Guarda fotos y vídeos de los estados de WhatsApp directamente en tu dispositivo.';

  @override
  String get howToUseStep1Title => 'Elegir WhatsApp';

  @override
  String get howToUseStep1Description =>
      'Selecciona WhatsApp o WhatsApp Business según la fuente de estados que quieras utilizar.';

  @override
  String get howToUseStep2Title =>
      'Permitir que StatusMonkey acceda a los estados';

  @override
  String get howToUseStep2Description =>
      'Android te pedirá que permitas a StatusMonkey acceder a la carpeta de estados de WhatsApp seleccionada. Sigue las indicaciones de Android y confirma la selección de la carpeta.';

  @override
  String get howToUseStep3Title => 'Ver los estados disponibles';

  @override
  String get howToUseStep3Description =>
      'Una vez configurado el acceso, StatusMonkey mostrará las fotos y vídeos de estado disponibles en la pestaña Estados.';

  @override
  String get howToUseStep4Title => 'Abrir un estado';

  @override
  String get howToUseStep4Description =>
      'Toca una foto o un vídeo para verlo. Los vídeos se pueden reproducir directamente dentro de StatusMonkey.';

  @override
  String get howToUseStep5Title => 'Guardar un estado';

  @override
  String get howToUseStep5Description =>
      'Usa la opción de guardar mientras ves un estado para guardar la foto o el vídeo seleccionado en tu dispositivo.';

  @override
  String get howToUseStep6Title => 'Encontrar tus archivos guardados';

  @override
  String get howToUseStep6Description =>
      'Las fotos y vídeos guardados están disponibles en la pestaña Guardados dentro de StatusMonkey. También se almacenan en tu dispositivo.';

  @override
  String get howToUseStep7Title => 'Compartir un estado';

  @override
  String get howToUseStep7Description =>
      'Usa la opción de compartir para enviar archivos multimedia compatibles mediante otras aplicaciones instaladas en tu dispositivo.';

  @override
  String get howToUseUsefulTips => 'Consejos útiles';

  @override
  String get howToUseTip1 =>
      'Si utilizas WhatsApp y WhatsApp Business, configura cada fuente por separado desde Configuración.';

  @override
  String get howToUseTip2 =>
      'StatusMonkey no sube tus fotos o vídeos de estado a ningún servidor de StatusMonkey. Los archivos multimedia compatibles se procesan localmente en tu dispositivo.';

  @override
  String get howToUseTip3 =>
      'Si un estado nuevo no aparece inmediatamente, vuelve a la pestaña Estados y actualiza la lista.';

  @override
  String get howToUseTip4 =>
      'Guarda o comparte únicamente archivos multimedia de estados que tengas permiso o autorización para utilizar.';

  @override
  String get howToUseNeedHelp => '¿Necesitas ayuda?';

  @override
  String get howToUseHelpDescription =>
      'Si tienes algún problema al utilizar StatusMonkey, contacta con soporte desde la pantalla de Configuración.';

  @override
  String get privacyPolicyTitle => 'Política de privacidad';

  @override
  String get privacyPolicyHeading => 'Política de privacidad de StatusMonkey';

  @override
  String get lastUpdated => 'Última actualización: 17 de noviembre de 2026';

  @override
  String get privacyPolicyIntro =>
      'StatusMonkey te ayuda a ver, guardar, organizar y compartir fotos y videos de estados de WhatsApp y WhatsApp Business. Las recompensas no están disponibles en todas las versiones de la aplicación. Las secciones sobre recompensas que aparecen a continuación solo se aplican cuando estas funciones están habilitadas. Las versiones con las recompensas deshabilitadas no realizan registros para recompensas, comprobaciones de elegibilidad ni envíos de registros de actividades que puedan cumplir los requisitos. Cuando las recompensas están habilitadas, su disponibilidad se limita a los usuarios elegibles en Nigeria y el país aproximado se comprueba mediante tu dirección IP. La publicidad es independiente de la elegibilidad para recompensas: las versiones con publicidad pueden mostrar anuncios dentro y fuera de Nigeria. El idioma seleccionado no determina tu país ni tu elegibilidad para recompensas. Las funciones y el procesamiento de datos dependen de la versión instalada de la aplicación.';

  @override
  String get privacySection1 => '1. Introducción';

  @override
  String get privacySection1Paragraph1 =>
      'Esta Política de privacidad explica cómo Iszy_Man, desarrollador de StatusMonkey, gestiona la información cuando utilizas la aplicación móvil StatusMonkey («StatusMonkey» o «la aplicación»).';

  @override
  String get privacySection1Paragraph2 =>
      'StatusMonkey procesa las fotos y los vídeos de estado localmente en tu dispositivo y no requiere un nombre de usuario ni una contraseña para sus funciones principales de guardado. Sus funciones de recompensas utilizan un perfil de dispositivo almacenado en el servidor para registrar la participación, las referencias, la actividad que cumple los requisitos y las solicitudes de recompensas. La ausencia de un inicio de sesión convencional no significa que no se recopile información.';

  @override
  String get privacySection1Paragraph3 =>
      'Esta política explica el tratamiento local de archivos multimedia y la información procesada por nuestra API de recompensas, los proveedores de alojamiento y los servicios publicitarios. Parte del tratamiento relacionado con las recompensas puede comenzar automáticamente al iniciar la aplicación en una región admitida, antes de unirse a una oferta. Las versiones con funciones publicitarias utilizan Google AdMob y la plataforma de mensajes para usuarios de Google, UMP, para ofrecer publicidad y gestionar las opciones de privacidad aplicables.';

  @override
  String get privacySection2 => '2. Información a la que accede StatusMonkey';

  @override
  String get privacySection2Paragraph1 =>
      'StatusMonkey puede acceder a fotos y vídeos almacenados en ubicaciones compatibles de archivos multimedia de estados de WhatsApp en tu dispositivo Android cuando otorgas a la aplicación el acceso necesario o seleccionas la carpeta correspondiente mediante el sistema de selección de archivos o carpetas de Android.';

  @override
  String get privacySection2Paragraph2 =>
      'Este acceso es necesario para la función principal de StatusMonkey: mostrar los archivos multimedia de estados de WhatsApp disponibles para que puedas verlos y guardarlos en tu dispositivo.';

  @override
  String get privacySection2Paragraph3 =>
      'Dependiendo de tu dispositivo, versión de Android y aplicaciones de WhatsApp instaladas, StatusMonkey puede admitir las carpetas de estados de WhatsApp y WhatsApp Business.';

  @override
  String get privacySection3 =>
      '3. Cómo utiliza StatusMonkey los archivos multimedia a los que accede';

  @override
  String get privacySection3Paragraph1 =>
      'StatusMonkey utiliza las fotos y los vídeos de estados a los que accede para proporcionar las funciones de la aplicación, entre ellas:';

  @override
  String get privacyBulletDisplayStatuses =>
      'Mostrar las fotos y los vídeos de estados disponibles.';

  @override
  String get privacyBulletViewStatuses =>
      'Permitir ver los archivos multimedia de los estados.';

  @override
  String get privacyBulletSaveStatuses =>
      'Permitir guardar los archivos multimedia de estados seleccionados.';

  @override
  String get privacyBulletViewSaved =>
      'Permitir ver los archivos multimedia guardados mediante la aplicación.';

  @override
  String get privacyBulletShareMedia =>
      'Permitir utilizar las funciones compatibles para compartir o abrir archivos en tu dispositivo.';

  @override
  String get privacySection3Paragraph2 =>
      'StatusMonkey no sube tus fotos ni vídeos de estado a su servidor de recompensas. Para comprobar el cumplimiento de los requisitos, la aplicación puede enviar un hash del contenido y metadatos de un estado guardado correctamente. Estos metadatos son distintos de la foto o el vídeo.';

  @override
  String get privacySection4 =>
      '4. Información tratada para recompensas y soporte';

  @override
  String get privacySection4Paragraph1 =>
      'Según las funciones que utilices y tu elegibilidad, StatusMonkey procesa la siguiente información para recompensas y soporte. La información relacionada con la publicidad se describe por separado en la sección 9:';

  @override
  String get privacyBulletName =>
      'Identificación del dispositivo: la aplicación envía tu Android ID a nuestra API, que genera un identificador de dispositivo mediante hash para el registro, la autenticación y la prevención del fraude. Este identificador es seudónimo, no anónimo.';

  @override
  String get privacyBulletPhone =>
      'Información de canje: el número de teléfono y la red móvil que seleccionas, la recompensa o el paquete solicitado, las referencias de transacción, los mensajes de procesamiento y el estado de entrega. También conservamos un hash del número, datos parciales del número y su asociación con un dispositivo para evitar que distintos dispositivos reserven el mismo número. Los números de destino completos también se procesan en los registros de canje.';

  @override
  String get privacyBulletEmail =>
      'Correspondencia de soporte: si nos contactas por correo electrónico, recibimos tu dirección y la información que incluyas en el mensaje.';

  @override
  String get privacyBulletWhatsAppCredentials =>
      'Información de referencias: códigos de referencia, atribución de instalación obtenida mediante Google Play cuando esté disponible, relaciones entre los dispositivos de quien invita y quien recibe la invitación, y registros de cumplimiento de los requisitos.';

  @override
  String get privacyBulletWhatsAppMessages =>
      'Información de guardados válidos: hash del contenido, tipo de archivo multimedia, categoría de la aplicación de origen, tamaño del archivo y marcas de tiempo de la actividad. Utilizamos estos registros para calcular el progreso de las tareas y detectar guardados duplicados.';

  @override
  String get privacyBulletWhatsAppContacts =>
      'Información de campañas y recompensas: ofertas a las que te has unido, progreso de tareas, recompensas obtenidas, elegibilidad para ciclos recurrentes e historial de canjes.';

  @override
  String get privacyBulletPasswords =>
      'Información de autenticación: los tokens del dispositivo para las recompensas se almacenan mediante el mecanismo de almacenamiento seguro de la aplicación. La API conserva hashes de los tokens e información sobre su caducidad.';

  @override
  String get privacyBulletPayment =>
      'Información de conexión: nuestros servidores y la infraestructura de alojamiento reciben tu dirección IP e información técnica de las solicitudes. Los registros operativos pueden contener marcas de tiempo e información de errores.';

  @override
  String get privacyBulletLocation =>
      'País aproximado: nuestra API utiliza tu dirección IP pública y una base de datos de países por IP almacenada en el servidor para comprobar la disponibilidad regional de las recompensas. Esto no requiere acceso al GPS ni determina tu nacionalidad o ubicación exacta. Las VPN, los viajes y el enrutamiento de red pueden afectar al resultado.';

  @override
  String get privacySection4Paragraph2 =>
      'StatusMonkey no solicita tu contraseña de WhatsApp, mensajes de chats privados, contactos, datos de tarjetas bancarias ni ubicación GPS para estas funciones. Es necesario proporcionar un número de teléfono al solicitar la entrega de una recompensa de datos móviles. No se requiere iniciar sesión con un nombre o una dirección de correo electrónico. La identificación del dispositivo para recompensas y los identificadores publicitarios tienen finalidades distintas.';

  @override
  String get privacySection5 =>
      '5. Almacenamiento local y preferencias de la aplicación';

  @override
  String get privacySection5Paragraph1 =>
      'StatusMonkey almacena preferencias en tu dispositivo, como el idioma seleccionado, el estado del proceso de bienvenida, la fuente de WhatsApp seleccionada, la organización de carpetas y otros ajustes.';

  @override
  String get privacySection5Paragraph2 =>
      'Los tokens de autenticación de recompensas se almacenan mediante el mecanismo de almacenamiento seguro de la aplicación. Los resultados de disponibilidad y otra información pueden guardarse temporalmente en la memoria para reducir las solicitudes repetidas.';

  @override
  String get privacySection5Paragraph3 =>
      'Los componentes publicitarios y de consentimiento de Google pueden almacenar información en tu dispositivo o acceder a ella, incluidos identificadores, el estado del consentimiento y las preferencias de privacidad, según su configuración y las opciones aplicables. La autenticación de recompensas y los registros del dispositivo en el servidor son independientes de las preferencias locales y pueden conservarse después de desinstalar la aplicación.';

  @override
  String get privacySection6 => '6. Fotos y vídeos guardados';

  @override
  String get privacySection6Paragraph1 =>
      'Cuando eliges guardar una foto o un vídeo mediante StatusMonkey, el archivo resultante se almacena en tu dispositivo de acuerdo con la función de guardado de la aplicación y el sistema de almacenamiento de Android.';

  @override
  String get privacySection6Paragraph2 =>
      'StatusMonkey no mantiene una copia de tus archivos multimedia de estados guardados en un servidor como parte del funcionamiento normal de la aplicación.';

  @override
  String get privacySection6Paragraph3 =>
      'Los archivos que guardas permanecen en tu dispositivo hasta que decidas eliminarlos mediante las funciones disponibles del dispositivo, la galería, el administrador de archivos o la aplicación.';

  @override
  String get privacySection7 => '7. Compartir información con terceros';

  @override
  String get privacySection7Paragraph1 =>
      'StatusMonkey comparte información cuando es necesario para operar sus funciones, entregar recompensas, ofrecer publicidad, gestionar opciones de privacidad y proteger contra el abuso. Google y los socios publicitarios correspondientes procesan información publicitaria y de consentimiento según se explica en la sección 9. Cuando se muestra un mensaje de consentimiento, este proporciona información sobre las finalidades pertinentes y los socios participantes.';

  @override
  String get privacySection7Paragraph2 =>
      'Los proveedores de alojamiento e infraestructura procesan la información necesaria para operar la API y almacenar sus registros. Cuando solicitas datos móviles, se envían los datos pertinentes, incluidos el número de destino, la red, el paquete seleccionado y la referencia de transacción, a VTpass y a los proveedores de entrega u operadores móviles correspondientes para procesar la entrega y comprobar su estado. También puede divulgarse información cuando sea necesario para cumplir obligaciones legales aplicables o solicitudes legales válidas.';

  @override
  String get privacySection7Paragraph3 =>
      'Si utilizas las funciones de Android para compartir, el contenido multimedia, enlace de la aplicación o enlace de referencia que selecciones se transmite a la aplicación o servicio que elijas. Los enlaces de referencia contienen un código de referencia. Las aplicaciones y los servicios externos tratan la información conforme a sus propias políticas.';

  @override
  String get privacySection8 => '8. Servicios de terceros y detección del país';

  @override
  String get privacySection8Paragraph1 =>
      'StatusMonkey utiliza software y servicios de terceros para la atribución de instalaciones y las actualizaciones mediante Google Play, el alojamiento de la API, la entrega de recompensas mediante VTpass, la publicidad mediante Google AdMob y la gestión de opciones de privacidad mediante Google UMP.';

  @override
  String get privacySection8Paragraph2 =>
      'La detección del país para las recompensas utiliza una base de datos de DB-IP almacenada en nuestro servidor. Esta consulta no envía la dirección IP de cada visitante a una API externa de DB-IP. Es independiente del tratamiento de direcciones IP que realiza Google para la publicidad. Geolocalización IP proporcionada por DB-IP: https://db-ip.com. Los datos de DB-IP Lite se ofrecen bajo la licencia Creative Commons Atribución 4.0 Internacional: https://creativecommons.org/licenses/by/4.0/. La detección del país por IP es aproximada y no determina tu nacionalidad ni tu ubicación física exacta. Las VPN, los viajes y el enrutamiento de red pueden afectar al resultado.';

  @override
  String get privacySection8Paragraph3 =>
      'Los proveedores de servicios pueden procesar información en infraestructuras ubicadas fuera de tu país. Su participación depende de la función utilizada, la configuración y las opciones aplicables. Si incorporamos servicios que cambien nuestras prácticas de tratamiento de datos, actualizaremos esta política y los avisos necesarios.';

  @override
  String get privacySection9 => '9. Publicidad y opciones de privacidad';

  @override
  String get privacySection9Paragraph1 =>
      'Las versiones de StatusMonkey con funciones publicitarias muestran anuncios de banner mediante Google AdMob para ayudar a mantener y desarrollar la aplicación. El SDK de Google Mobile Ads recopila y comparte información para publicidad, medición, análisis y prevención del fraude. Según la configuración y las opciones de privacidad disponibles, puede incluir direcciones IP utilizadas para estimar la ubicación aproximada; identificadores publicitarios, identificadores de conjunto de aplicaciones y otros identificadores descritos en la documentación de Google; interacciones con la aplicación y la publicidad, como aperturas, pulsaciones, impresiones y reproducciones de vídeo; e información de diagnóstico y rendimiento de la aplicación y del SDK publicitario. StatusMonkey no solicita permisos de GPS para su implementación actual de anuncios de banner. La publicidad puede estar disponible dentro y fuera de Nigeria, independientemente de la elegibilidad para recompensas.';

  @override
  String get privacySection9Paragraph2 =>
      'StatusMonkey utiliza la plataforma de mensajes para usuarios de Google, UMP, para solicitar y gestionar las opciones de privacidad cuando corresponda, incluidas las opciones pertinentes para usuarios del EEE, Reino Unido y Suiza. Los anuncios pueden ser personalizados, no personalizados o limitados, o no estar disponibles, según tus decisiones, los requisitos aplicables y las reglas de publicación de Google. Rechazar la publicidad personalizada no elimina necesariamente todos los anuncios ni detiene todo el tratamiento necesario para la publicidad permitida, la medición, la seguridad o la prevención del fraude. Cuando sea necesario, una opción de privacidad en Configuración permite volver a abrir el formulario y modificar o retirar las decisiones aplicables. Android también ofrece controles del identificador publicitario, según el dispositivo y la versión. Consulta la Política de privacidad de Google en https://policies.google.com/privacy y la información sobre aplicaciones asociadas en https://policies.google.com/technologies/partner-sites. También puedes gestionar opciones publicitarias en https://myadcenter.google.com/. Las ventanas emergentes de campañas de StatusMonkey son independientes de los anuncios de terceros. Las recompensas actuales basadas en tareas no requieren ver anuncios, hacer clic en ellos ni interactuar con ellos.';

  @override
  String get privacySection10 => '10. Seguridad de los datos';

  @override
  String get privacySection10Paragraph1 =>
      'Utilizamos controles de acceso, autenticación de dispositivos e identificadores mediante hash para ayudar a proteger la información de recompensas. Los identificadores de dispositivo y los hashes de números de teléfono siguen sujetos a protección de la privacidad; el hash no los convierte en datos anónimos.';

  @override
  String get privacySection10Paragraph2 =>
      'Las fotos y los vídeos de estado se procesan localmente y no se suben a la API de recompensas. La API de recompensas alojada utiliza HTTPS. El SDK de Google Mobile Ads utiliza transporte cifrado para los datos que transmite. El desarrollo local y las pruebas de sandbox están separados del funcionamiento público en producción.';

  @override
  String get privacySection10Paragraph3 =>
      'Sin embargo, ningún sistema de almacenamiento electrónico ni método de transmisión puede garantizar una seguridad completa. También debes utilizar las funciones de seguridad proporcionadas por tu dispositivo Android para proteger tus archivos e información.';

  @override
  String get privacySection11 =>
      '11. Conservación, eliminación y opciones sobre tus datos';

  @override
  String get privacySection11Paragraph1 =>
      'Aunque StatusMonkey no requiere un nombre de usuario ni una contraseña, mantiene perfiles de dispositivos para recompensas y registros de participación en el servidor. Estos registros permiten gestionar el progreso, las referencias, la entrega de recompensas, el soporte y la prevención del fraude, y se conservan mientras sean necesarios para esos fines.';

  @override
  String get privacySection11Paragraph2 =>
      'Desinstalar StatusMonkey o borrar sus datos puede eliminar las preferencias locales y la información de autenticación, según Android y la configuración de copias de seguridad. Esto no elimina automáticamente los registros de recompensas del servidor ni hace que un dispositivo ya reconocido vuelva a ser elegible como una nueva referencia.';

  @override
  String get privacySection11Paragraph3 =>
      'Las fotos y los vídeos guardados permanecen en tu dispositivo hasta que los elimines mediante StatusMonkey, la galería o un administrador de archivos. Puedes solicitar acceso, corrección o eliminación de la información que conservamos sobre tu dispositivo de recompensas o tus transacciones escribiendo a iszifyaws@gmail.com. Consideramos las solicitudes y otros derechos de privacidad aplicables conforme a las leyes que te correspondan. Podemos necesitar información limitada para verificar que la solicitud corresponde a tu dispositivo o transacciones. No envíes contraseñas ni tokens de autenticación.';

  @override
  String get privacySection11Paragraph4 =>
      'Conservamos la información de recompensas mientras sea necesaria para gestionar la participación, resolver solicitudes, prevenir abusos y cumplir obligaciones legales aplicables. Puede ser necesario conservar determinados registros de transacciones, identificadores o reservas de números para esos fines; explicaremos los motivos pertinentes al responder a una solicitud. La información no debe conservarse más tiempo del necesario. Google y otros proveedores gestionan sus propios registros conforme a sus políticas. Una solicitud a StatusMonkey no elimina automáticamente la información que esos proveedores conservan de forma independiente. Utiliza sus controles de privacidad o procedimientos de solicitud cuando corresponda. Cambiar el consentimiento publicitario no elimina automáticamente los registros anteriores.';

  @override
  String get privacySection12 => '12. Privacidad de los menores';

  @override
  String get privacySection12Paragraph1 =>
      'StatusMonkey no está diseñado específicamente para niños.';

  @override
  String get privacySection12Paragraph2 =>
      'Según la versión de la aplicación y las funciones disponibles, el tratamiento puede incluir identificadores para recompensas, información de actividad y datos relacionados con la publicidad. Si crees que se ha recopilado información de un menor de forma inadecuada, escribe a iszifyaws@gmail.com para que podamos investigar y tomar las medidas oportunas.';

  @override
  String get privacySection13 =>
      '13. Descargo de responsabilidad sobre WhatsApp y Meta';

  @override
  String get privacySection13Paragraph1 =>
      'StatusMonkey es una aplicación independiente y no está afiliada, respaldada, patrocinada ni conectada oficialmente con WhatsApp o Meta Platforms, Inc.';

  @override
  String get privacySection13Paragraph2 =>
      '\"WhatsApp\" y los nombres, marcas comerciales y logotipos relacionados pertenecen a sus respectivos propietarios.';

  @override
  String get privacySection13Paragraph3 =>
      'StatusMonkey es una herramienta de terceros destinada a ayudar a los usuarios a gestionar y guardar archivos multimedia de estados a los que están autorizados a acceder y guardar.';

  @override
  String get privacySection14 =>
      '14. Tu responsabilidad con respecto al contenido guardado';

  @override
  String get privacySection14Paragraph1 =>
      'StatusMonkey proporciona herramientas para guardar archivos multimedia que son accesibles para ti en tu dispositivo.';

  @override
  String get privacySection14Paragraph2 =>
      'Eres responsable de asegurarte de tener los derechos, permisos o autorizaciones correspondientes para guardar, copiar, compartir o utilizar de cualquier otra forma cualquier foto, vídeo u otro contenido al que accedas mediante la aplicación.';

  @override
  String get privacySection14Paragraph3 =>
      'Debes respetar la privacidad, los derechos de autor, la propiedad intelectual y otros derechos legales de los creadores de contenido y de otras personas.';

  @override
  String get privacySection15 => '15. Cambios en esta Política de privacidad';

  @override
  String get privacySection15Paragraph1 =>
      'Esta Política de privacidad puede actualizarse para reflejar cambios en StatusMonkey, sus servicios, las prácticas de tratamiento de datos o los requisitos aplicables.';

  @override
  String get privacySection15Paragraph2 =>
      'Cuando se realicen cambios, se actualizará la fecha de última actualización que aparece en la parte superior de esta página.';

  @override
  String get privacySection15Paragraph3 =>
      'Te recomendamos revisar esta política periódicamente. Se proporcionarán avisos adicionales dentro de la aplicación y se solicitará el consentimiento cuando sea necesario.';

  @override
  String get privacySection16 => '16. Contacto';

  @override
  String get privacySection16Paragraph1 =>
      'Para preguntas, inquietudes o solicitudes relacionadas con esta política o las prácticas de privacidad de StatusMonkey, contacta con Iszy_Man — StatusMonkey en iszifyaws@gmail.com:';

  @override
  String get privacyCopyright =>
      '© 2026 Iszy_Man. Todos los derechos reservados.';

  @override
  String get privacyDisclaimer =>
      'StatusMonkey es una aplicación independiente y no está afiliada a WhatsApp ni a Meta Platforms, Inc.';

  @override
  String get termsConditionsTitle => 'Términos y condiciones';

  @override
  String get termsConditionsDocumentTitle =>
      'Términos y condiciones de StatusMonkey';

  @override
  String get termsConditionsLastUpdated =>
      'Última actualización: 21 de noviembre de 2026';

  @override
  String get termsConditionsIntro =>
      'Lee estos Términos y Condiciones antes de usar StatusMonkey. Abarcan el guardado de estados, la organización en carpetas, el uso compartido, la republicación y la publicidad. El Programa de Recompensas de StatusMonkey no está disponible en todas las versiones de la aplicación. Las secciones relacionadas con las recompensas solo se aplican cuando estas funciones están habilitadas y existe una oferta aplicable disponible. Las versiones con las recompensas deshabilitadas no realizan registros para recompensas, comprobaciones de elegibilidad ni envíos de registros de actividades que puedan cumplir los requisitos. Guardar o compartir estados mientras las recompensas están deshabilitadas no genera recompensas ni acumula progreso para ofertas futuras. Cuando las recompensas están disponibles, cada oferta tiene sus propios requisitos, plazos y detalles de recompensa mostrados en la aplicación. La participación en las recompensas es opcional.';

  @override
  String get termsConditionsSection1Title => 'Aceptación de estos términos';

  @override
  String get termsConditionsSection1Paragraph1 =>
      'Estos Términos y condiciones («Términos») regulan el uso de la aplicación móvil StatusMonkey, proporcionada por Iszy_Man («StatusMonkey», «la aplicación» o «nosotros»).';

  @override
  String get termsConditionsSection1Paragraph2 =>
      'Al utilizar StatusMonkey, aceptas estos Términos en la medida permitida por la legislación aplicable y sujeto a cualquier proceso de aceptación exigido. Antes de unirte a una oferta de recompensas, revisa sus requisitos, criterios de elegibilidad, plazos y paquetes disponibles.';

  @override
  String get termsConditionsSection1Paragraph3 =>
      'Si no aceptas estos Términos, no debes utilizar la aplicación. La participación en ofertas de recompensas es opcional y no es necesaria para utilizar las funciones principales de guardado de estados.';

  @override
  String get termsConditionsSection2Title => 'Descripción de la aplicación';

  @override
  String get termsConditionsSection2Paragraph1 =>
      'StatusMonkey te ayuda a ver, guardar, organizar y compartir fotos y vídeos de estados compatibles de WhatsApp y WhatsApp Business a los que puedes acceder en tu dispositivo Android. Los usuarios elegibles también pueden obtener datos móviles mediante el Programa de recompensas de StatusMonkey al completar los requisitos de las ofertas disponibles.';

  @override
  String get termsConditionsSection2Paragraph2 =>
      'StatusMonkey no proporciona cuentas de WhatsApp, servicios de mensajería ni gestión de cuentas de WhatsApp. Instalar la aplicación, compartir un enlace de referencia o ver una oferta no genera automáticamente una recompensa. El servicio de recompensas debe verificar las condiciones correspondientes.';

  @override
  String get termsConditionsSection3Title =>
      'Elegibilidad y disponibilidad regional';

  @override
  String get termsConditionsSection3Paragraph1 =>
      'Eres responsable de asegurarte de que tu uso de StatusMonkey esté permitido por las leyes aplicables. Cuando las funciones de recompensas están habilitadas, las ofertas de recompensas de datos móviles se limitan a usuarios elegibles en Nigeria. Las versiones con recompensas habilitadas comprueban el país aproximado mediante la dirección IP para determinar la disponibilidad regional. El idioma seleccionado no determina tu país ni tu elegibilidad. La publicidad es independiente de la elegibilidad para recompensas y puede estar disponible fuera de Nigeria.';

  @override
  String get termsConditionsSection3Paragraph2 =>
      'Cada oferta puede tener restricciones adicionales de audiencia, plazos de inscripción y finalización, límites de participantes y límites de financiación. La disponibilidad puede cambiar y ver un anuncio no garantiza que puedas unirte. La detección del país por IP puede ser inexacta o verse afectada por el enrutamiento de red. Contacta con soporte si crees que se te ha excluido por error. No participes donde lo prohíba la legislación aplicable.';

  @override
  String get termsConditionsSection4Title =>
      'Uso adecuado y prevención del fraude';

  @override
  String get termsConditionsSection4Paragraph1 =>
      'Utiliza StatusMonkey únicamente con fines legales y conforme a estos Términos y a los requisitos de cada oferta. Realiza actividades auténticas y proporciona información de canje correcta.';

  @override
  String get termsConditionsSection4Paragraph2 => 'No debes:';

  @override
  String get termsConditionsSection4Bullet1 =>
      'Infringir leyes o normativas aplicables ni utilizar la aplicación para fomentar actividades ilegales.';

  @override
  String get termsConditionsSection4Bullet2 =>
      'Vulnerar los derechos de autor, marcas comerciales, privacidad, imagen, propiedad intelectual u otros derechos de otra persona.';

  @override
  String get termsConditionsSection4Bullet3 =>
      'Guardar, copiar, distribuir o utilizar contenido sin los permisos o las autorizaciones necesarios.';

  @override
  String get termsConditionsSection4Bullet4 =>
      'Acosar, amenazar, suplantar o perjudicar a otra persona, ni proporcionar un número de teléfono que no estés autorizado a utilizar.';

  @override
  String get termsConditionsSection4Bullet5 =>
      'Interferir, dañar o interrumpir la aplicación o sus sistemas, utilizar indebidamente tokens de autenticación o intentar eludir restricciones de dispositivos, campañas o titularidad de números de teléfono. Las restricciones de ingeniería inversa se aplican únicamente en la medida permitida por la legislación aplicable.';

  @override
  String get termsConditionsSection4Bullet6 =>
      'Inventar dispositivos, referencias o actividad de guardado; enviar registros manipulados; solicitar varias recompensas por la misma acción válida; utilizar autorreferencias u otros métodos fraudulentos; o generar impresiones o clics publicitarios artificiales. Las recompensas no requieren dejar una valoración ni una reseña, y no debes ofrecer recompensas en nuestro nombre a cambio de ellas. No automatices interacciones con anuncios ni animes a otras personas a manipular los ingresos publicitarios.';

  @override
  String get termsConditionsSection5Title =>
      'Responsabilidad sobre el contenido guardado';

  @override
  String get termsConditionsSection5Paragraph1 =>
      'StatusMonkey no determina si tienes permiso para guardar, copiar, compartir, publicar o utilizar de otra forma una foto o un vídeo concreto.';

  @override
  String get termsConditionsSection5Paragraph2 =>
      'Eres responsable de obtener los derechos o permisos necesarios para utilizar el contenido al que accedes mediante StatusMonkey. La existencia de una tarea de recompensas no concede permiso para utilizar contenido ajeno.';

  @override
  String get termsConditionsSection5Paragraph3 =>
      'Sigues siendo responsable de cómo utilizas el contenido guardado. Guarda o comparte únicamente contenido que estés autorizado a utilizar.';

  @override
  String get termsConditionsSection5Paragraph4 =>
      'Respeta la privacidad, los derechos y los deseos de los creadores, propietarios y personas representadas en el contenido.';

  @override
  String get termsConditionsSection6Title => 'Aviso sobre WhatsApp y Meta';

  @override
  String get termsConditionsSection6Paragraph1 =>
      'StatusMonkey es una aplicación independiente de terceros.';

  @override
  String get termsConditionsSection6Paragraph2 =>
      'StatusMonkey y sus ofertas de recompensas no están afiliadas, respaldadas, patrocinadas ni conectadas oficialmente con WhatsApp o Meta Platforms, Inc.';

  @override
  String get termsConditionsSection6Paragraph3 =>
      'WhatsApp, Meta y sus respectivos nombres, marcas comerciales, logotipos y propiedad intelectual relacionada pertenecen a sus respectivos propietarios.';

  @override
  String get termsConditionsSection6Paragraph4 =>
      'StatusMonkey no reclama la propiedad de las marcas comerciales ni de la propiedad intelectual de WhatsApp o Meta.';

  @override
  String get termsConditionsSection7Title =>
      'Privacidad y registros asociados al dispositivo';

  @override
  String get termsConditionsSection7Paragraph1 =>
      'Nuestra Política de privacidad explica el tratamiento de archivos multimedia locales, identificadores de dispositivo para recompensas, atribución de referencias, metadatos de guardados válidos, comprobaciones del país por IP, información de canje, información publicitaria, opciones de privacidad y correspondencia de soporte.';

  @override
  String get termsConditionsSection7Paragraph2 =>
      'StatusMonkey no requiere un nombre de usuario ni una contraseña convencionales. En las versiones con recompensas habilitadas, las recompensas utilizan registros de dispositivos en el servidor y el registro puede comenzar automáticamente para los usuarios elegibles antes de participar en una oferta. Las versiones con las recompensas deshabilitadas no realizan registros para recompensas. Si se crearon registros durante el uso anterior de versiones con recompensas habilitadas, deshabilitar las recompensas o desinstalar la aplicación no elimina automáticamente esos registros ni hace que un dispositivo previamente reconocido sea elegible como un nuevo referido. Consulta la Política de Privacidad para obtener información sobre la conservación de datos y las solicitudes de eliminación.';

  @override
  String get termsConditionsSection8Title => 'Permisos y conexión';

  @override
  String get termsConditionsSection8Paragraph1 =>
      'StatusMonkey solicita el acceso a archivos o carpetas necesario para mostrar y guardar los estados compatibles. Tú controlas estos permisos mediante Android.';

  @override
  String get termsConditionsSection8Paragraph2 =>
      'Las recompensas y la publicidad requieren conexión a la red. La disponibilidad, inscripción, validación y solicitud de recompensas requieren una conexión operativa con el servicio de recompensas. Guardar un archivo localmente no demuestra que el servidor haya recibido o aceptado una solicitud de guardado válido.';

  @override
  String get termsConditionsSection8Paragraph3 =>
      'Si deniegas el acceso necesario o falla una solicitud de red, la función afectada puede no funcionar. Comprueba el progreso de tus tareas cuando se restablezca la conexión. No se garantiza que las actividades no aceptadas por el servicio se acrediten retroactivamente.';

  @override
  String get termsConditionsSection9Title => 'Archivos guardados';

  @override
  String get termsConditionsSection9Paragraph1 =>
      'Las fotos y los vídeos guardados mediante StatusMonkey se almacenan en tu dispositivo. El servicio de recompensas utiliza metadatos de guardados válidos en lugar de almacenar una copia de los archivos multimedia.';

  @override
  String get termsConditionsSection9Paragraph2 =>
      'Eres responsable de gestionar, proteger, realizar copias de seguridad y eliminar los archivos guardados. Protege tu dispositivo y el acceso a tu información de recompensas.';

  @override
  String get termsConditionsSection9Paragraph3 =>
      'En la medida permitida por la legislación aplicable, no somos responsables de los archivos que elimines, muevas, sobrescribas, pierdas o hagas inaccesibles. Eliminar un archivo local no borra automáticamente los registros de actividad relacionados en el servidor.';

  @override
  String get termsConditionsSection10Title =>
      'Programa de recompensas de StatusMonkey';

  @override
  String get termsConditionsSection10Paragraph1 =>
      'El Programa de recompensas de StatusMonkey permite a los usuarios elegibles en Nigeria obtener datos móviles al completar las tareas disponibles. Las tareas pueden incluir guardar un número determinado de estados únicos o invitar a nuevos usuarios que cumplan los requisitos de calificación mostrados. Únete a la oferta cuando se requiera inscripción y completa sus condiciones dentro del plazo indicado. El número de guardados, los tipos de archivos multimedia, las fuentes aceptadas y los paquetes de recompensa dependen de cada oferta. Los hashes de contenido duplicados no cuentan como guardados únicos adicionales. Una recompensa se obtiene únicamente después de que el servidor verifique los requisitos. Las recompensas actuales basadas en tareas no requieren ver anuncios, hacer clic en ellos ni interactuar con ellos. Los anuncios de banner normales son independientes de las tareas de las campañas.';

  @override
  String get termsConditionsSection10Paragraph2 =>
      'Para las tareas de referencia, el nuevo invitado debe quedar vinculado a quien lo invitó y completar la actividad exigida por la oferta. Compartir un enlace o instalar la aplicación no completa por sí solo la tarea. Una atribución aceptada no puede sustituirse por la de otra persona, y reinstalar la aplicación en un dispositivo ya reconocido no crea otra referencia válida. Las tareas recurrentes vuelven a estar disponibles según la información de elegibilidad mostrada en la aplicación; el paso del tiempo no concede automáticamente una recompensa. Solo se acredita el número objetivo de referencias válidas del ciclo elegible actual. Las referencias adicionales no se ponen en cola ni se trasladan a ciclos posteriores.';

  @override
  String get termsConditionsSection11Title =>
      'Canje de recompensas y reserva de números';

  @override
  String get termsConditionsSection11Paragraph1 =>
      'Solicita una recompensa obtenida utilizando una red compatible y un número de teléfono que estés autorizado a usar. Revisa el destino, el paquete específico de la red y su vigencia antes de enviar la solicitud. Un mismo dispositivo puede canjear distintas recompensas en varios números de redes compatibles, incluidas MTN, Airtel y Glo cuando la oferta las admita. Cada número reservado es exclusivo de ese dispositivo de recompensas y no puede utilizarse desde otro dispositivo, aunque se seleccione una red diferente. La reutilización de un número reservado está sujeta a las reglas de red y destino del sistema. Una vez enviada una solicitud, el destino de esa transacción queda bloqueado. Otra recompensa obtenida puede canjearse en otro número elegible reservado al mismo dispositivo.';

  @override
  String get termsConditionsSection11Paragraph2 =>
      'Obtener una recompensa, enviar una solicitud y confirmar la entrega son etapas distintas. La entrega puede estar pendiente, en procesamiento, en revisión, entregada o haber fallado. Un tiempo de espera agotado no demuestra que haya fallado. Comprueba la transacción existente o contacta con soporte antes de intentar otra solicitud. La entrega depende de la verificación, de VTpass y de la red móvil correspondiente. No se promete un plazo fijo salvo que la oferta lo indique. El programa ofrece paquetes de datos móviles, no pagos en efectivo.';

  @override
  String get termsConditionsSection12Title =>
      'Publicidad y servicios de terceros';

  @override
  String get termsConditionsSection12Paragraph1 =>
      'StatusMonkey utiliza o interactúa con Android, Google Play, Google AdMob, la plataforma de mensajes para usuarios de Google, proveedores de alojamiento, VTpass y las redes móviles correspondientes. Las versiones con funciones publicitarias pueden mostrar anuncios de terceros dentro y fuera de Nigeria. Las prácticas de tratamiento de datos publicitarios y las opciones de privacidad se explican en la Política de privacidad. Los paquetes de recompensas pueden variar según la red y estar sujetos a restricciones específicas de los proveedores.';

  @override
  String get termsConditionsSection12Paragraph2 =>
      'Los servicios de terceros y los destinos de los anuncios tienen sus propios términos y políticas de privacidad. Un anuncio no significa que StatusMonkey respalde al anunciante ni sus afirmaciones. Revisa los términos del destino antes de proporcionar información o realizar una compra. Las interrupciones o restricciones de terceros pueden afectar al funcionamiento o la entrega. Contacta con el soporte de StatusMonkey por solicitudes de recompensas no resueltas. La participación de terceros no elimina obligaciones ni derechos del consumidor que no puedan excluirse legalmente.';

  @override
  String get termsConditionsSection13Title => 'Propiedad intelectual';

  @override
  String get termsConditionsSection13Paragraph1 =>
      'Salvo que se indique lo contrario, el software, diseño, marca, interfaz, gráficos, textos y demás materiales originales de StatusMonkey están protegidos por la legislación de propiedad intelectual aplicable.';

  @override
  String get termsConditionsSection13Paragraph2 =>
      'No puedes reproducir, modificar, distribuir, vender, sublicenciar ni explotar comercialmente la aplicación o sus componentes originales, salvo que lo permita la legislación aplicable o el titular correspondiente. Esto no restringe los derechos que ya tengas sobre tu propio contenido.';

  @override
  String get termsConditionsSection14Title =>
      'Disponibilidad y cambios del servicio';

  @override
  String get termsConditionsSection14Paragraph1 =>
      'En la medida permitida por la legislación aplicable, StatusMonkey se proporciona «tal cual» y «según disponibilidad». Pueden producirse interrupciones, errores, retrasos o problemas de compatibilidad.';

  @override
  String get termsConditionsSection14Paragraph2 =>
      'Las actualizaciones de Android o WhatsApp, la configuración del dispositivo, las limitaciones de almacenamiento, la conexión, las interrupciones del alojamiento y los cambios de proveedores pueden afectar al funcionamiento. Podemos modificar, pausar o finalizar funciones y ofertas futuras por motivos técnicos, operativos, de seguridad o legales.';

  @override
  String get termsConditionsSection14Paragraph3 =>
      'Los cambios importantes que afecten a las obligaciones de participantes existentes o a recompensas obtenidas deben comunicarse y gestionarse de forma justa, conforme a la legislación aplicable. Las limitaciones generales de disponibilidad no cancelan automáticamente recompensas obtenidas legítimamente. Contacta con soporte si tienes problemas de validación o entrega no resueltos.';

  @override
  String get termsConditionsSection15Title => 'Limitación de responsabilidad';

  @override
  String get termsConditionsSection15Paragraph1 =>
      'En la medida permitida por la legislación aplicable, no somos responsables de pérdidas indirectas, incidentales, especiales o consecuentes derivadas del uso de StatusMonkey.';

  @override
  String get termsConditionsSection15Paragraph2 =>
      'Cuando la ley lo permita, esto puede incluir pérdida de archivos, datos o beneficios, o interrupciones causadas por problemas del dispositivo, de conexión o de servicios de terceros. Estas limitaciones no anulan obligaciones específicas aplicables a una solicitud legítima de recompensa.';

  @override
  String get termsConditionsSection15Paragraph3 =>
      'Nada de lo dispuesto en estos Términos excluye ni limita responsabilidades, recursos o derechos del consumidor que no puedan excluirse o limitarse legalmente.';

  @override
  String get termsConditionsSection16Title =>
      'Restricciones, revisión y finalización del uso';

  @override
  String get termsConditionsSection16Paragraph1 =>
      'Puedes dejar de utilizar StatusMonkey en cualquier momento. Desinstalar la aplicación no elimina automáticamente los registros del servidor, cancela una transacción enviada ni restablece la elegibilidad para referencias. Contacta con soporte por solicitudes existentes o eliminación de datos.';

  @override
  String get termsConditionsSection16Paragraph2 =>
      'Podemos restringir la participación o retener temporalmente las recompensas afectadas para su revisión cuando existan indicios de fraude, abuso, riesgos de seguridad o incumplimiento de las condiciones de una oferta. Contacta con soporte si consideras incorrecta una restricción o decisión de elegibilidad. Las restricciones deben gestionarse conforme a la legislación aplicable.';

  @override
  String get termsConditionsSection17Title => 'Cambios en estos Términos';

  @override
  String get termsConditionsSection17Paragraph1 =>
      'Podemos actualizar estos Términos cuando cambien las funciones, las reglas de recompensas, los acuerdos de servicio o los requisitos aplicables.';

  @override
  String get termsConditionsSection17Paragraph2 =>
      'Cuando cambien estos Términos, actualizaremos la fecha indicada arriba y proporcionaremos avisos adicionales u obtendremos tu aceptación cuando sea necesario.';

  @override
  String get termsConditionsSection17Paragraph3 =>
      'Los cambios se aplicarán conforme a la legislación y a los avisos exigidos. No eliminan automáticamente derechos existentes ni permiten cambios retroactivos injustos en requisitos de recompensas ya completados.';

  @override
  String get termsConditionsSection18Title =>
      'Legislación aplicable y derechos del consumidor';

  @override
  String get termsConditionsSection18Paragraph1 =>
      'Estos Términos están sujetos a la legislación aplicable, incluidas las normas obligatorias que regulen los servicios y su utilización.';

  @override
  String get termsConditionsSection18Paragraph2 =>
      'Nada de lo dispuesto en estos Términos elimina derechos o recursos previstos en normas obligatorias de protección del consumidor u otros requisitos legales aplicables.';

  @override
  String get termsConditionsSection19Title =>
      'Contacto y soporte de recompensas';

  @override
  String get termsConditionsSection19Paragraph1 =>
      'Para preguntas sobre estos Términos, elegibilidad, progreso de tareas, entrega de recompensas o decisiones de revisión, contacta con nosotros mediante los datos siguientes. Incluye la oferta y la referencia de recompensa o transacción cuando estén disponibles. No envíes contraseñas ni tokens de autenticación.';

  @override
  String get termsConditionsContactName => 'Iszy_Man';

  @override
  String get termsConditionsContactEmail => 'iszifyaws@gmail.com';

  @override
  String get termsConditionsCopyright =>
      '© 2026 Iszy_Man. Todos los derechos reservados.';

  @override
  String get termsConditionsFooterDisclaimer =>
      'StatusMonkey es una aplicación independiente. Sus servicios y ofertas de recompensas no están afiliados a WhatsApp ni a Meta Platforms, Inc.';

  @override
  String get status => 'Estado';

  @override
  String get alreadySavedToGallery => 'Ya se ha guardado en tu galería.';

  @override
  String get savedToGallery => 'Guardado en tu galería.';

  @override
  String get unableToSaveStatus => 'No se pudo guardar el estado.';

  @override
  String unableToSaveStatusWithError(Object error) {
    return 'No se pudo guardar el estado: $error';
  }

  @override
  String get unableToShareStatus => 'No se pudo compartir el estado.';

  @override
  String unableToShareStatusWithError(Object error) {
    return 'No se pudo compartir el estado: $error';
  }

  @override
  String get videoFileDoesNotExist => 'El archivo de vídeo no existe.';

  @override
  String get videoFileIsEmpty => 'El archivo de vídeo está vacío.';

  @override
  String get unableToPlayVideo => 'No se pudo reproducir el vídeo.';

  @override
  String get saving => 'Guardando...';

  @override
  String get download => 'Descargar';

  @override
  String get sharing => 'Compartiendo...';

  @override
  String get share => 'Compartir';

  @override
  String saveSourceStatusTitle(Object sourceName) {
    return 'Guardar estados de $sourceName\nVídeos y fotos';
  }

  @override
  String get allowAccessToStatusesFolder =>
      'Permitir el acceso a la\ncarpeta \".Statuses\"';

  @override
  String get allowAccessButton => 'Permitir acceso 👈';

  @override
  String get repost => 'Republicar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get setupFolderInstructions =>
      '**Pasos para configurar el acceso a los estados**\n\n• Elige tu aplicación a continuación\n• Toca **Usar esta carpeta**\n• Luego toca **Permitir** para ver los estados.';

  @override
  String get folderTab => 'Carpetas';

  @override
  String get folderNew => 'Nueva carpeta';

  @override
  String get folderRename => 'Renombrar carpeta';

  @override
  String get folderName => 'Nombre de la carpeta';

  @override
  String get folderCreate => 'Crear';

  @override
  String get folderDuplicateName => 'Ya existe una carpeta con este nombre.';

  @override
  String get folderNameInvalid =>
      'Introduce un nombre de entre 1 y 40 caracteres.';

  @override
  String get folderOperationFailed =>
      'No se pudieron actualizar las carpetas. Inténtalo de nuevo.';

  @override
  String get folderMoveTo => 'Mover a una carpeta';

  @override
  String get folderNoFolder => 'Sin carpeta';

  @override
  String get folderKeepInAll => 'Mantener en Fotos y Vídeos sin una carpeta';

  @override
  String folderItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Sin elementos',
    );
    return '$_temp0';
  }

  @override
  String get folderOptions => 'Opciones';

  @override
  String get folderSelect => 'Seleccionar';

  @override
  String get folderDelete => 'Eliminar carpeta';

  @override
  String folderDeleteTitle(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get folderDeleteExplanation =>
      'Tus fotos y vídeos permanecerán en Fotos y Vídeos. Solo se eliminará esta carpeta.';

  @override
  String get folderItemsMoved => 'Carpeta actualizada.';

  @override
  String get folderEmptyList =>
      'Crea tu primera carpeta para organizar tus fotos y vídeos guardados.';

  @override
  String folderSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos seleccionados',
      one: '1 elemento seleccionado',
      zero: 'Ningún elemento seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get folderSelectAll => 'Seleccionar todo';

  @override
  String get folderMove => 'Mover';

  @override
  String get folderNoItems => 'Todavía no hay elementos guardados aquí';

  @override
  String get folderAddHint =>
      'En Guardados, selecciona fotos o vídeos y elige Mover a una carpeta.';

  @override
  String get folderSaveHint => 'Los estados que guardes aparecerán aquí.';

  @override
  String get folderRetry => 'Intentar de nuevo';

  @override
  String get folderLoadFailed =>
      'No se pudieron cargar los archivos guardados o las carpetas. Inténtalo de nuevo.';

  @override
  String get folderOpenFailed =>
      'No se pudo abrir este elemento guardado. Actualiza e inténtalo de nuevo.';

  @override
  String get folderStatusSaved => 'Estado guardado';

  @override
  String get folderAddTo => 'Añadir a una carpeta';

  @override
  String folderMovedSuccess(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estados movidos a «$name» correctamente.',
      one: 'Estado movido a «$name» correctamente.',
    );
    return '$_temp0';
  }

  @override
  String get shareApp => 'Compartir aplicación';

  @override
  String get shareAppSubtitle => 'Ayuda a tus amigos a descubrir StatusMonkey';

  @override
  String get shareAppTitle => 'Compartir StatusMonkey';

  @override
  String get shareAppSubject => 'Prueba StatusMonkey';

  @override
  String get shareAppMessage =>
      'Guarda, organiza y comparte fotos y vídeos de los estados de WhatsApp con StatusMonkey. Compatible con WhatsApp y WhatsApp Business.\n\nDescárgala en Google Play:';

  @override
  String get shareAppError =>
      'No se pudieron abrir las opciones para compartir. Inténtalo de nuevo.';

  @override
  String get videoEditor => 'Editor';

  @override
  String get videoEditorTitle => 'Editor de video';

  @override
  String get videoEditorTrim => 'Recortar';

  @override
  String get videoEditorPause => 'Pausar vista previa';

  @override
  String get videoEditorPreview => 'Reproducir selección';

  @override
  String get videoEditorSave => 'Guardar video';

  @override
  String get videoEditorError =>
      'No se pudo procesar este video. Inténtalo de nuevo.';

  @override
  String get videoEditorFilters => 'Filtros';

  @override
  String get videoEditorText => 'Texto';

  @override
  String get videoEditorAddText => 'Añadir texto';

  @override
  String get videoEditorOriginal => 'Original';

  @override
  String get videoEditorWarm => 'Cálido';

  @override
  String get videoEditorMonochrome => 'B/N';

  @override
  String get videoEditorFont => 'Fuente';

  @override
  String get videoEditorColor => 'Color';

  @override
  String get videoEditorClassic => 'Clásica';

  @override
  String get videoEditorSerif => 'Serif';

  @override
  String get videoEditorMono => 'Mono';

  @override
  String get videoEditorWhite => 'Blanco';

  @override
  String get videoEditorMint => 'Verde menta';

  @override
  String get videoEditorYellow => 'Amarillo';

  @override
  String get videoEditorCoral => 'Coral';

  @override
  String get videoEditorBlue => 'Azul';

  @override
  String get videoEditorShareOptions => 'Opciones para compartir';

  @override
  String get videoEditorPreparing => 'Preparando el video…';

  @override
  String get videoEditorBold => 'Negrita';

  @override
  String get videoEditorDragText => 'Arrastra el texto para moverlo';

  @override
  String get videoEditorCaptionHint => 'Añade texto o emojis';

  @override
  String get videoEditorSize => 'Tamaño';

  @override
  String get videoEditorMoreFonts => 'Más fuentes';

  @override
  String get videoEditorMoreColors => 'Más colores';

  @override
  String get videoEditorCondensed => 'Estrecha';

  @override
  String get videoEditorLight => 'Fina';

  @override
  String get videoEditorScript => 'Manuscrita';

  @override
  String get videoEditorMute => 'Silenciar video';

  @override
  String get videoEditorUnmute => 'Activar sonido';

  @override
  String get videoEditorMuted => 'Video silenciado';

  @override
  String get videoEditorSoundRestored => 'Sonido activado';

  @override
  String get videoEditorFilterCool => 'Frío';

  @override
  String get videoEditorFilterRose => 'Rosa';

  @override
  String get videoEditorFilterDusk => 'Anochecer';
}
