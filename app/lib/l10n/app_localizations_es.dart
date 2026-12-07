// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Se pierde un hexágono cuando vence su arrendamiento. Renovarlo restablece el plazo a 90 días.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Un supervisor aumenta la producción de un hexágono y la formación mejora su rendimiento. Cada nivel del Campus aporta otros 10 supervisores. La formación requiere libros y créditos, y cada etapa parte de la anterior.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Un supervisor mejora la producción de un hexágono: +25 % incluso sin formación, hasta +200 % con un máster. Pulsa Asignar para enviar automáticamente a tu mejor supervisor disponible.';

  @override
  String get above => 'Por encima: ';

  @override
  String get account => 'Cuenta';

  @override
  String get achievements => 'Logros';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Logros: $p1 de $p2';
  }

  @override
  String get active => 'ACTIVO';

  @override
  String get activityLog => 'Registro de actividad';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Añade un valor de ꞓ$p1 por hora';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Añade un valor de ꞓ$p1 por hora en el nivel 1';
  }

  @override
  String get all => 'Todo';

  @override
  String get allLevels => 'Todos los niveles';

  @override
  String get allowLocation => 'Permitir ubicación';

  @override
  String get allowPreciseLocation => 'Permitir ubicación precisa';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Arriba, el satélite muestra u oculta los colores del estudio y el hexágono muestra u oculta hexágonos y Campus. A la derecha: volver a tu ubicación, acercar y alejar. También puedes ampliar con dos dedos.';

  @override
  String get alreadyHere => 'Ya está aquí';

  @override
  String get alwaysPresent => 'Siempre visible';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 por hora';
  }

  @override
  String get anotherCompany => 'otra empresa';

  @override
  String get appAppearance => 'Apariencia de la aplicación';

  @override
  String get appleIsLinkedOnAnIphone =>
      'Apple está vinculado en un iPhone. Inicia sesión aquí con Google en su lugar.';

  @override
  String get appoint => 'Asignar';

  @override
  String get appointed => 'Asignado';

  @override
  String get atTheBestPrice => 'Al mejor precio';

  @override
  String get back => 'Atrás';

  @override
  String get backToHexes => 'Volver a los hexágonos';

  @override
  String get backgroundColour => 'Color de fondo';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Antes de construir puedes ver la calidad, el Valor / h, el precio de construcción y el alquiler de 90 días. $p1';
  }

  @override
  String get beforeYouPlay => 'Antes de jugar';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Mejor precio $p1$p2: $p3 compra $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Negro: pantallas totalmente negras (ahorra batería en pantallas OLED).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 libros · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 libros';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 libros · $p3 · +$p4 % en un hexágono';
  }

  @override
  String get bottomBar => 'Barra inferior';

  @override
  String boughtQtyName(Object name, Object qty) {
    return 'Comprado $qty × $name';
  }

  @override
  String get build => 'Construir';

  @override
  String get buildAPlant => 'Construir una fábrica';

  @override
  String get buildFailed => 'Error al construir';

  @override
  String get buildHere => 'Construir aquí';

  @override
  String get buildYourFirstHex => 'Construye tu primer hexágono';

  @override
  String get buildingFailedTheHexIsOut =>
      'Construcción fallida: el hexágono está fuera de alcance.';

  @override
  String built(Object p1) {
    return '¡$p1 construido!';
  }

  @override
  String get buyOrder => 'Orden de compra';

  @override
  String get byTappingIAgreeYouAccept =>
      'Al pulsar «Acepto», aceptas las Condiciones de uso y la Política de privacidad.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · nivel del Campus $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Campus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Nivel $lv';
  }

  @override
  String get campusLevels => 'Niveles del Campus';

  @override
  String get campusMoveStarted24Hours =>
      'Traslado del Campus iniciado: 24 horas';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus trasladándose aquí';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus colocado. ¡Bienvenido a OpenRes!';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelFullRefund => 'Cancelar, reembolso completo';

  @override
  String get cancelLease => '¿Cancelar arrendamiento?';

  @override
  String get cancelLease2 => 'Cancelar arrendamiento';

  @override
  String get cancelMove => 'Cancelar traslado';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Cancelado: devueltos $p1 libros y $p2';
  }

  @override
  String get centralStorage => 'Almacén central';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'El Almacén central está vacío.\nConstruye hexágonos en el mapa para producir materias primas.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Nivel del Almacén central $p1';
  }

  @override
  String get changeCompanyName => 'Cambiar nombre de empresa';

  @override
  String get changeName => 'Cambiar nombre';

  @override
  String get cheatingNotAllowed => 'Prohibido hacer trampas';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Comprueba tu conexión a Internet e inténtalo de nuevo.';

  @override
  String get choosePlace => 'Elegir lugar';

  @override
  String get claim => 'Reclamar';

  @override
  String get claimOnceADayTheReward2 =>
      'Reclama la recompensa una vez al día. Aumenta en los días 7, 14 y 30, con una bonificación cada 7.º y 30.º día. Se perdona un día perdido; dos seguidos reinician la racha desde el día 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Reclama la recompensa diaria para mantener una racha: crece e incluye una bonificación cada 7.º y 30.º día. Se perdona un día perdido; dos reinician la racha. Debajo hay 3 misiones al día, cada una con recompensa al completarla; una siempre es rápida.';

  @override
  String get claimTodaySReward => 'Reclamar la recompensa de hoy';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Iconos de reloj, batería y notificaciones. Desliza hacia abajo desde el borde superior para verlos.';

  @override
  String get close => 'Cerrar';

  @override
  String get colorPalette => 'Paleta de colores';

  @override
  String get colorsMapPanelsFullScreen =>
      'Colores · paneles del mapa · pantalla completa';

  @override
  String get comeWithin200MOnceA2 =>
      'Acércate a menos de 200 m de tu Campus una vez por semana. Cada semana que faltes reduce la producción de tu empresa un 10 % (nunca por debajo del 30 %).';

  @override
  String get comingSoon => '¡Próximamente!';

  @override
  String get companies => 'Empresas';

  @override
  String get companiesThatBuildWithin30S =>
      'Las empresas que construyen con menos de 30 s de diferencia comparten un hexágono.';

  @override
  String get company => 'Empresa';

  @override
  String get companyName => 'Nombre de la empresa';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Nombre de la empresa, nivel del Campus y créditos';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Nombre de la empresa · cuentas vinculadas · eliminar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get connected => 'Conectado';

  @override
  String get connectedAccounts => 'Cuentas vinculadas';

  @override
  String get connectedTapToUnlink => 'Conectado. Toca para desvincular.';

  @override
  String get copied => 'Copiado';

  @override
  String get couldNotCancel => 'No se pudo cancelar. Inténtalo de nuevo.';

  @override
  String get couldNotClaim => 'No se pudo reclamar';

  @override
  String get couldNotClaimTheRewardTry =>
      'No se pudo reclamar la recompensa. Inténtalo de nuevo.';

  @override
  String get couldNotDoThatCheckYour =>
      'No se pudo realizar la acción. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get couldNotGetYourLocation => 'No se pudo obtener tu ubicación';

  @override
  String get couldNotLoad => 'No se pudo cargar';

  @override
  String get couldNotLoadThePrices => 'No se pudieron cargar los precios';

  @override
  String get couldNotLoadYourPlants => 'No se pudieron cargar tus fábricas.';

  @override
  String get couldNotMoveItTryAgain => 'No se pudo mover. Inténtalo de nuevo.';

  @override
  String get couldNotPlaceIt => 'No se pudo colocar';

  @override
  String get couldNotReachTheServer => 'No se pudo conectar con el servidor.';

  @override
  String get couldNotRenew => 'No se pudo renovar';

  @override
  String get couldNotSell => 'No se pudo vender';

  @override
  String get couldNotSendTheReport => 'No se pudo enviar el informe';

  @override
  String get couldNotShipTheGoodsTry =>
      'No se pudieron enviar los productos. Inténtalo de nuevo.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'No se pudo suministrar. Inténtalo de nuevo.';

  @override
  String get country => 'País';

  @override
  String get create => 'Crear';

  @override
  String get credits => 'Créditos';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String dLeft(Object p1) {
    return 'Quedan $p1 d';
  }

  @override
  String get dailyReward => 'Recompensa diaria';

  @override
  String get darkMatter => 'Materia oscura';

  @override
  String get darker => 'Más oscuro';

  @override
  String day(Object p1) {
    return 'Día $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Día $p1: añadidos ꞓ$p2';
  }

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String deliver(Object p1, Object p2) {
    return 'Entregar $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Entregado: $amount';
  }

  @override
  String get deliveryQuests => 'MISIONES DE ENTREGA';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Las misiones de entrega se desbloquean en el nivel $p1 del Campus';
  }

  @override
  String get display => 'Pantalla';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Desplaza el mapa hasta que la mira esté sobre una zona prometedora dentro del círculo que te rodea. El botón se activa cuando el hexágono está a tu alcance: tócalo.';

  @override
  String get dueNow => 'Pendiente ahora';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Cada tipo se puede desactivar y limitar por día (o dejar Ilimitado).';

  @override
  String get editMyOrder => 'Editar mi orden';

  @override
  String get educationLabel => 'Formación';

  @override
  String get educationQueue => 'Cola de formación';

  @override
  String get efficiency => 'Eficiencia';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % de eficiencia';
  }

  @override
  String get empty => 'Vacío';

  @override
  String get enableNotifications => 'Activar notificaciones';

  @override
  String get enterCompanyName => 'Introduce el nombre de tu empresa';

  @override
  String get enterPassword => 'Introduce una contraseña';

  @override
  String errorWith(Object error) {
    return 'Error: $error';
  }

  @override
  String get eventTypes => 'Tipos de eventos';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Cada nivel del Campus proporciona 10 supervisores. Envía uno a un curso con tus libros: pulsa Formar. Los niveles superiores dan bonificaciones mayores. Durante la formación, el supervisor sigue trabajando en su hexágono con el nivel anterior y recibe la nueva mejora al terminar. Asignar siempre elige al mejor supervisor libre, así que retíralo y asígnalo de nuevo cuando termine de formarse.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Todos tienen la formación máxima.';

  @override
  String get everyoneQueued =>
      'Todos los supervisores que pueden formarse ya están en la cola';

  @override
  String get everythingACompanyMakesInAn =>
      'Todo lo que produce una empresa en una hora (hexágonos y fábricas), valorado a precios de mercado.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Aquí está todo lo que tienes alquilado. Cada alquiler dura 90 días: renuévalo a tiempo o perderás el hexágono. Los hexágonos nuevos son baratos al principio y alcanzan su precio completo en el nivel 10 del Campus, así que construye muchos cuanto antes.\n\nUn supervisor mejora la producción de un hexágono: +25 % sin formación, hasta +200 % con un máster. Toca tus remolachas azucareras para asignar uno.';

  @override
  String get findAPictureOrAuthor => 'Buscar imagen o autor';

  @override
  String get findAnItem => 'Buscar artículo';

  @override
  String get findTheBestSpot => 'Encuentra el mejor lugar';

  @override
  String get findingYou => 'Buscando tu ubicación';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Terminado. Mañana habrá una nueva misión.';

  @override
  String get firstChangeFreeThenCredits =>
      'Primer cambio gratis, después cuesta créditos';

  @override
  String get firstNameChangeFree => 'Tu primer cambio de nombre es gratis.';

  @override
  String get frameRateGps => 'Fotogramas · GPS';

  @override
  String get freePlace => 'Lugar libre';

  @override
  String get freeStartATrainingOnThe =>
      'Libre: inicia una formación desde la página del Campus';

  @override
  String get full => 'Lleno';

  @override
  String get fullGame => 'Juego completo';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Ten hasta $full hexágonos en vez de $free y haz crecer tu campus más allá del nivel 5 hasta el nivel 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Desbloquear por $price';
  }

  @override
  String get fullGameFreeCode =>
      '¿No puedes pagar ahora? Escríbenos a support@vrabac.eu y te enviaremos un código gratuito para la tienda.';

  @override
  String get fullGamePending =>
      'El pago aún no ha terminado. El juego se desbloquea en cuanto termine.';

  @override
  String get fullGameRestore => 'Restaurar compra';

  @override
  String get fullGameSupport =>
      'Desarrollar y mantener el juego cuesta dinero. Apoya el juego y desbloquea el juego completo: esta única compra nos mantiene en marcha. ¡Gracias!';

  @override
  String get fullGameThanks =>
      'Tienes el juego completo. ¡Gracias por apoyar OpenRes!';

  @override
  String get fullGameUnavailable =>
      'La tienda no está disponible ahora. Inténtalo más tarde.';

  @override
  String get fullScreen => 'Pantalla completa';

  @override
  String get game => 'Juego';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Los bienes salen del Almacén central. Cualquiera que cubra una necesidad llena su barra según su valor; lo que no quepa permanece almacenado.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Se ha detectado un emulador GPS o una herramienta para falsificar la ubicación.\n\nDesactívalo para volver a abrir el juego.';

  @override
  String get gpsRefreshInterval => 'Intervalo de actualización GPS';

  @override
  String get grossProfitH => 'Beneficio bruto / h';

  @override
  String get hexesLeased => 'Hexágonos arrendados';

  @override
  String hLeft(Object p1) {
    return 'Quedan $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Mapa de calor';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Aquí compras lo que necesitas y vendes lo que produces. Comprar está libre de impuestos; los vendedores pagan entre un 5 y un 25 % de impuesto sobre las ventas, menos en los artículos que producen pocas empresas. También puedes colocar órdenes de compra y dejar que otras empresas te vendan.\n\nLos supervisores aprenden con libros. Toca Libros para comprar algunos.';

  @override
  String get hexNotFound => 'Hexágono no encontrado';

  @override
  String get hexes => 'Hexágonos';

  @override
  String get hexesAndCampuses => 'Hexágonos y campus';

  @override
  String get hexesOnThisSpot => 'Hexágonos en este lugar';

  @override
  String get hidden => 'Oculto';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Oculto: tus créditos aparecen en medio de los botones del mapa';

  @override
  String get hideBalance => 'Ocultar saldo';

  @override
  String get hideNavigationBar => 'Ocultar barra de navegación';

  @override
  String get hideStatusBar => 'Ocultar barra de estado';

  @override
  String get hold5SToDelete => 'Mantén pulsado 5 s para eliminar';

  @override
  String get holdToSelect => 'Mantén pulsado para seleccionar';

  @override
  String get howOftenThePhoneReadsYour =>
      'Frecuencia con la que el teléfono lee tu ubicación (GPS, Wi-Fi, antenas móviles y sensores de movimiento combinados, como Google Maps). 1 s ofrece la máxima precisión, pero gasta más batería; los intervalos largos ahorran energía y el punto sigue moviéndose suavemente entre lecturas. No se usa GPS mientras la aplicación está en segundo plano. Para mayor precisión, activa la precisión de ubicación de Google y la búsqueda de Wi-Fi.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Transparencia de los paneles que cubren el mapa (botones de exploración, selector de recursos y barra superior). Al 100 % tienen exactamente el mismo aspecto que la barra inferior.';

  @override
  String get howSupervisorsWork => 'Cómo funcionan los supervisores';

  @override
  String get iAgree => 'Acepto';

  @override
  String get iconSymbolColour => 'Color de iconos y símbolos';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Iconos, botones, controles deslizantes y elementos resaltados.';

  @override
  String get idle => 'INACTIVO';

  @override
  String get imageCredits => 'Créditos de imágenes';

  @override
  String inH(Object p1) {
    return 'En $p1 h';
  }

  @override
  String get inResearch => 'En investigación';

  @override
  String get inTheAppSSettingsOpen =>
      'En los ajustes de la aplicación, abre Permisos, Ubicación, elige Permitir solo mientras se usa la aplicación y activa Usar ubicación precisa.';

  @override
  String get inTraining => 'En formación';

  @override
  String inTraining2(Object p1) {
    return 'En formación · $p1';
  }

  @override
  String get interface => 'Interfaz';

  @override
  String get intlWaters => 'Aguas internacionales';

  @override
  String get isItWorthIt => '¿Merece la pena?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item de otra empresa';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op de otra empresa';
  }

  @override
  String get keepIt => 'Conservar';

  @override
  String get kwhMakingH => 'kWh producidos / h';

  @override
  String get kwhUsingH => 'kWh consumidos / h';

  @override
  String get language => 'Idioma';

  @override
  String get languageDevice => 'Idioma del dispositivo';

  @override
  String get later => 'Más tarde';

  @override
  String get laterWithABiggerCampus => 'Más adelante, con un Campus más grande';

  @override
  String leaseExpiresIn(Object p1) {
    return 'El alquiler vence en: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Alquiler de 90 días, renovar';

  @override
  String level(Object p1) {
    return 'Nivel $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Nivel $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Nv. $level';
  }

  @override
  String get lighter => 'Más claro';

  @override
  String get linkAppleAccount => 'Vincula tu cuenta de Apple en un iPhone';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get linkGoogleAccount => 'Vincula tu cuenta de Google';

  @override
  String get linkedYouCanSignInWith =>
      'Vinculado: ya puedes iniciar sesión con esta cuenta.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'No se pudo vincular. Inténtalo de nuevo.';

  @override
  String get location => 'Ubicación';

  @override
  String get logABuyer => 'un comprador';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Compraste $qty $name por $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Compraste $qty $name a $seller por $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Construiste un hexágono de $name (calidad $quality) por $cost';
  }

  @override
  String get logCampusMove => 'Comenzó el traslado del Campus';

  @override
  String get logCampusMoveCancelled => 'Traslado del Campus cancelado';

  @override
  String get logCampusMoved => 'Campus trasladado';

  @override
  String get logCampusPlaced => 'Campus colocado';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus mejorado al nivel $level por $cost';
  }

  @override
  String get logCampusVisit => 'Campus visitado';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Recompensa diaria, día $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Investigación de materia oscura, nivel $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Un supervisor comenzó $step ($cost, $books libros)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Abandonaste un hexágono de $name (reembolso: $refund)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Abandonaste $n hexágonos (reembolso: $refund)';
  }

  @override
  String get logIn => 'Iniciar sesión';

  @override
  String get logOut => 'Cerrar sesión';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Construiste $name por $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return 'Mejoraste $name al nivel $level por $cost';
  }

  @override
  String logRename(Object name) {
    return 'Empresa renombrada a $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Renovaste el arrendamiento de un hexágono de $name por $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Renovaste $n arrendamientos por $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Vendiste $qty$unit de $name por $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Vendiste $qty de $name a $buyer por $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Almacén central mejorado al nivel $level por $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Prospección gubernamental, $radius m, por $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Cambiaste un hexágono a $name (calidad $quality) por $cost';
  }

  @override
  String get logToday => 'Hoy';

  @override
  String get logYesterday => 'Ayer';

  @override
  String get look => 'Apariencia';

  @override
  String lv(Object p1) {
    return 'Nv. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Fabrica los bienes en tus fábricas o cómpralos en el Mercado, y después envíalos desde el Almacén central. Una entrega paga entre un 10 y un 50 % más de lo que valen los productos. Al día siguiente de completar una misión aparece otra.';

  @override
  String get makesHour => 'Producción / hora';

  @override
  String get mapBehindTheStatusBar => 'Mapa detrás de la barra de estado';

  @override
  String get mapPanels => 'Paneles del mapa';

  @override
  String get market => 'Mercado';

  @override
  String get marketAboveAsk => 'Por encima del precio ASK del sistema.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorización: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorización:';

  @override
  String get marketBackToMarket => 'Volver al Mercado';

  @override
  String get marketBelowBid => 'Por debajo del precio BID del sistema.';

  @override
  String get marketBuyFromSystem => 'Comprar al sistema';

  @override
  String get marketBuyOrderPlaced => 'Orden de compra creada';

  @override
  String get marketBuyOrderUpdated => 'Orden de compra actualizada';

  @override
  String get marketBuyOrders => 'Órdenes de compra';

  @override
  String get marketEditBuyOrder => 'Editar orden de compra';

  @override
  String get marketEscrowNote =>
      'La autorización reserva ese importe para ejecutar la orden de mercado, como un depósito en garantía. La cantidad no ejecutada se devuelve al cancelar o tras 2 días. Cambiar el precio coloca la orden detrás de otras más antiguas al mismo precio.';

  @override
  String get marketNoBuyOrders => 'Aún no hay órdenes de compra de jugadores.';

  @override
  String get marketNoneInStorage => 'Nada en el almacén';

  @override
  String get marketNoneToSell => 'No tienes nada para vender.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'No hay créditos ni espacio suficientes en el Almacén central.';

  @override
  String get marketNothingToSell => 'Nada que vender';

  @override
  String get marketOrderCancelled => 'Orden cancelada, créditos devueltos';

  @override
  String get marketOrderFailed =>
      'La orden no se completó. Inténtalo de nuevo.';

  @override
  String get marketPlaceBuyOrder => 'Crear orden de compra';

  @override
  String get marketPlayerPays => 'un jugador paga';

  @override
  String get marketPricePerUnit => 'Precio por unidad';

  @override
  String marketQuantity(Object qty) {
    return 'Cantidad: $qty';
  }

  @override
  String get marketSalesTax => 'Impuesto sobre ventas';

  @override
  String marketSellUpTo(Object amount) {
    return 'Vender · hasta $amount';
  }

  @override
  String get marketSellingFills =>
      'Las ventas atienden primero las mejores órdenes y después al sistema. El vendedor paga el impuesto sobre ventas; comprar está exento. A igual precio, se atiende antes la orden más antigua.';

  @override
  String get marketSortAtoZ => 'De A a Z';

  @override
  String get marketSortLowestTax => 'Impuesto más bajo';

  @override
  String get marketSortYouOwn => 'Tienes';

  @override
  String get marketSystemPays => 'el sistema paga';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Los vendedores pagan un impuesto sobre ventas del $minPct al $maxPct %, menor para artículos que producen pocas empresas. Comprar está exento.';
  }

  @override
  String get marketTaxShort => 'impuesto';

  @override
  String get marketTheSystem => 'El sistema';

  @override
  String get marketTutBuyBody =>
      'El sistema siempre vende a este precio y comprar está exento. Pulsa aquí y compra los 10 libros que necesita tu primer Curso.';

  @override
  String marketYouHave(Object amount) {
    return 'Tienes $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Tienes $owned · espacio para $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Tu orden de compra: $qty a $price';
  }

  @override
  String get marketYourBuyOrders => 'Tus órdenes de compra';

  @override
  String get masterOnOffForAllGame =>
      'Interruptor general de todas las alertas del juego';

  @override
  String maximumHelper(Object max) {
    return 'Máximo: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Miembro desde $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Quedan $p1 min';
  }

  @override
  String get more => 'Más';

  @override
  String get moreOverflow => 'Más / desbordamiento';

  @override
  String moreWaiting(Object p1) {
    return '$p1 más en espera';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % más con $p2';
  }

  @override
  String get mostEverMade => 'Máximo producido hasta ahora';

  @override
  String get moveHere => 'Mover aquí';

  @override
  String get moveYourCampus => 'Trasladar tu Campus';

  @override
  String get moveYourCampusHere => '¿Mover tu Campus aquí?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Traslado en $p1. Tus fábricas se detienen hasta entonces.';
  }

  @override
  String get myCountry => 'Mi país';

  @override
  String get myLocation => 'Mi ubicación';

  @override
  String get nameMustBe20CharactersOr =>
      'El nombre debe tener 20 caracteres como máximo';

  @override
  String get nameYourCompany => 'Pon nombre a tu empresa';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Se necesitan $p1 libros, tienes $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Necesita $amount';
  }

  @override
  String get netProfitH => 'Beneficio neto / h';

  @override
  String get newCompanyName => 'Nuevo nombre de empresa';

  @override
  String get next => 'Siguiente';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Próxima bonificación el día $p1';
  }

  @override
  String get nextLevel => 'Siguiente nivel';

  @override
  String noAtThisSpot(Object p1) {
    return 'No hay $p1 en este lugar.';
  }

  @override
  String get noCampusYet => 'Todavía no hay Campus';

  @override
  String get noFpsLimit => 'Sin límite de FPS';

  @override
  String get noHexesLeftHere => 'No quedan hexágonos libres aquí.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Aún no tienes hexágonos. Haz un estudio en el mapa y construye donde los colores sean más cálidos.';

  @override
  String get noLocationYet => 'Sin ubicación todavía';

  @override
  String get noOneHasMadeAnyYet =>
      'Nadie ha producido ninguno todavía. Sé el primero.';

  @override
  String get noPriceData => 'Sin datos de precios';

  @override
  String get noQuestsRightNow => 'No hay misiones ahora';

  @override
  String get noSupervisor => 'Sin supervisor';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Sin pestañas fijadas: todas aparecen en Más';

  @override
  String get notAvailable => 'N/D';

  @override
  String get notEnoughCredits => 'Créditos insuficientes';

  @override
  String get notEnoughCreditsYet => 'Aún no tienes suficientes créditos';

  @override
  String get notEnoughYet => 'Todavía no es suficiente';

  @override
  String get notForSaleForDarkMatter =>
      'No se vende: reservado para investigar materia oscura';

  @override
  String get notNow => 'Ahora no';

  @override
  String get nothingFound => 'No se encontró nada';

  @override
  String get nothingYet => 'Todavía nada';

  @override
  String get notifications => 'Notificaciones';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Ahora +$p1 % · tienes $p2 de $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 de $p2 completados';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 en almacén · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 de $p2 estrellas';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 unidades ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Una vez al mes, como al colocar un hexágono: a menos de 100 m de ti. Tarda 24 horas.';

  @override
  String get oneLevel => '1 nivel';

  @override
  String get onePlaceInClass => 'una plaza más en clase';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Un supervisor se forma en la plaza de formación y los demás esperan en la cola; el nivel del Campus añade plazas. Arrastra los que esperan para cambiar el orden y cancela uno para recuperar todo. Toca aquí para ver los tuyos.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Un supervisor se forma y los demás esperan; al subir el Campus se añaden plazas. Arrastra para cambiar el orden; cancelar uno en espera devuelve todo. La formación que ya ha comenzado no se puede cancelar.';

  @override
  String get onlyLettersAllowed =>
      'Solo se permiten letras, números, espacios y . , [ ] ( ) -';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Opacidad';

  @override
  String get opacityPalette => 'Opacidad · paleta';

  @override
  String get openAppSettings => 'Abrir ajustes de la aplicación';

  @override
  String get openLocationSettings => 'Abrir ajustes de ubicación';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes se juega en un mapa real y utiliza tu ubicación mientras la aplicación está abierta: para mostrar tu entorno en el mapa y comprobar distancias al explorar, construir o visitar tu Campus.\n\nTu posición solo se envía al servidor del juego al realizar esas acciones. Nunca se utiliza para anuncios ni se vende, y no se recopila cuando la aplicación está cerrada. Los demás jugadores solo ven los hexágonos y Campus que colocas, no tu ubicación.\n\nMás información en Más › Política de privacidad.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes se juega en el mapa real, así que la ubicación del teléfono debe estar activada.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes se juega en el mapa real y necesita tu posición exacta mientras la aplicación esté abierta.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes necesita tu posición exacta: los hexágonos y las exploraciones dependen de dónde estés realmente. La ubicación aproximada puede fallar por kilómetros.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Disponible en el nivel $p1 del Campus';
  }

  @override
  String get openstreetmapContributors => '© colaboradores de OpenStreetMap';

  @override
  String get other => 'Otro';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % de +$p2 % de eficiencia';
  }

  @override
  String get overall => 'General';

  @override
  String get password => 'Contraseña';

  @override
  String get perDay => 'Por día: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 por unidad$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 por unidad, incl. $p2% de impuestos';
  }

  @override
  String get performance => 'Rendimiento';

  @override
  String get pinToBar => 'Fijar en la barra';

  @override
  String get pinnedTabsDragToReorder =>
      'Pestañas fijadas (arrastra para reordenar)';

  @override
  String get placeHere => 'Colocar aquí';

  @override
  String get placeIt => 'Colocar';

  @override
  String get placeOrder => 'Crear orden';

  @override
  String get placeYourCampus => 'Coloca tu Campus';

  @override
  String get placeYourCampusHere => '¿Colocar tu Campus aquí?';

  @override
  String get placeYourCampusOnTheMap =>
      'Coloca primero tu Campus en el mapa: las fábricas se construyen dentro de él.';

  @override
  String get plants => 'Fábricas';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'Las fábricas se construyen dentro de tu Campus y convierten las materias primas en productos de mayor valor, como madera en tablones y luego en muebles. Necesitan materias primas y electricidad almacenadas; genera energía con granjas solares, parques eólicos o centrales eléctricas.';

  @override
  String get playGamesFailed =>
      'No se pudo iniciar sesión en Play Games. Usa Iniciar sesión con Google.';

  @override
  String get player => 'Jugador';

  @override
  String get playersPaidDailyAverageDashed =>
      'Jugadores pagados (media diaria, línea discontinua)';

  @override
  String get pleaseTryAgain => 'Inténtalo de nuevo.';

  @override
  String get powerSupply => 'Suministro eléctrico';

  @override
  String get powerSupplyInfo =>
      'El porcentaje muestra cuánta de la electricidad que necesitan tus plantas en marcha se produce ahora: 0 % sin energía, 100 % justo lo necesario, más de 100 % más de lo necesario. Rojo hasta 50 %, naranja hasta 75 %, verde por encima.';

  @override
  String get priceHistory => 'Historial de precios';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get production => 'Producción';

  @override
  String get productionLabel => 'Producción';

  @override
  String get profileSettingsOverflow => 'Perfil, ajustes y más opciones';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Comprar juego completo';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Invierte Tántalo-180m en investigación: cada nivel añade permanentemente un 1 % a toda la producción de tu empresa.';

  @override
  String get quality => 'Calidad';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · calidad $p2 %';
  }

  @override
  String get qualityIsLow =>
      'La calidad es baja. Consulta el estudio: los colores más cálidos son mejores.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Calidad $quality % · $lease';
  }

  @override
  String get quantity => 'Cantidad';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Las misiones son adicionales: cada una paga al completarla y siempre hay una rápida. Terminan a medianoche (UTC) y aparecen otras nuevas a diario. No afectan a tu racha.';

  @override
  String get queue => 'Cola:';

  @override
  String radiusM(Object p1) {
    return 'Radio: $p1 m';
  }

  @override
  String get rank => 'Posición';

  @override
  String get rankedByCampusLevel => 'Ordenado por nivel de Campus.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Alcanza el nivel $p1 del Campus para ver lo siguiente';
  }

  @override
  String get recall => 'Retirar';

  @override
  String get removeFromBar => 'Quitar de la barra';

  @override
  String get removeThisCompanyAndAllIts =>
      'Eliminar esta empresa y todos sus datos';

  @override
  String renew(Object p1) {
    return 'Renovar $p1';
  }

  @override
  String renew2(Object p1) {
    return 'Renovar por ꞓ$p1';
  }

  @override
  String renew3(Object p1) {
    return 'Renovar: $p1';
  }

  @override
  String renewAll(Object p1) {
    return 'Renovar todo $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Renovar todo: un alquiler puede renovarse un día después de construirse o de su última renovación (próxima en $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Renovable en $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Renovar restablece el alquiler a 90 días. El precio sube con los días usados y es máximo desde el día 30: al renovar cerca del final obtienes más días por el mismo precio.';

  @override
  String get report => 'Denunciar';

  @override
  String get reportThisCompany => 'Denunciar esta empresa';

  @override
  String get research => 'Investigación';

  @override
  String get resetToDefault => 'Restablecer valores predeterminados';

  @override
  String get resetToDefault2 => 'Restablecer valores predeterminados';

  @override
  String get resources => 'Recursos';

  @override
  String get resourcesLabel => 'Recursos';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get retry => 'Reintentar';

  @override
  String rewardAmount(Object amount) {
    return 'Recompensa: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Capacidad total para $p1 unidades. La electricidad cuenta por kWh.';
  }

  @override
  String get salesTax => 'impuesto sobre ventas';

  @override
  String get save => 'Guardar';

  @override
  String get score => 'Puntuación';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Puntuación: valor de tu empresa (créditos, almacén y todas las construcciones).';

  @override
  String get seeTheFirstStepsAgain => 'Ver de nuevo los primeros pasos';

  @override
  String get seeThroughTabBarOnThe =>
      'Barra de pestañas transparente sobre el mapa';

  @override
  String get sell => 'Vender';

  @override
  String sellItem(Object item) {
    return 'Vender $item';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get ship => 'Enviar';

  @override
  String get showOlder => 'Mostrar anteriores';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get signInWithPlayGames => 'Iniciar sesión con Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Inicia sesión con tu cuenta de Google para jugar. ¿Eres nuevo? Después elegirás un nombre para tu empresa.';

  @override
  String get skipTutorial => 'Saltar tutorial';

  @override
  String get slideToInvest => 'Desliza para invertir';

  @override
  String get slideToSurveyTheLandAround =>
      'Desliza para estudiar el terreno alrededor de la mira. El mapa se coloreará: los colores más cálidos indican remolachas azucareras de mayor calidad. Arrastra el mapa para explorar.';

  @override
  String get slideToUpgrade => 'Desliza para mejorar';

  @override
  String soldFor(Object p1, Object p2) {
    return 'Vendido por ꞓ$p1$p2';
  }

  @override
  String soldQtyName(Object name, Object qty) {
    return 'Vendido $qty × $name';
  }

  @override
  String get somethingWentWrongHereTapTo =>
      'Algo ha salido mal. Toca para volver a cargar.';

  @override
  String get sortLease => 'Alquiler';

  @override
  String get sortOutput => 'Producción';

  @override
  String get sortQuality => 'Calidad';

  @override
  String get staffSupplies => 'Suministros del personal';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'El personal bien atendido aumenta toda la producción: +$p1 % por cada necesidad cubierta. Una barra llena dura $p2 días y toda la bonificación se mantiene mientras esté al menos a la mitad. Se desbloquean nuevas necesidades al mejorar el Campus.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name en el nivel $level';
  }

  @override
  String get standby => 'EN ESPERA';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 permanece en el almacén';
  }

  @override
  String get storage => 'Almacén';

  @override
  String get storageIsFullHexesAndPlants =>
      'Almacén lleno: los hexágonos y las fábricas dejan de añadir productos';

  @override
  String get strong => 'Fuerte';

  @override
  String get subtle => 'Sutil';

  @override
  String get sugarBeet => 'Remolacha azucarera';

  @override
  String get supervisor => 'Supervisor';

  @override
  String supervisor2(Object p1, Object p2) {
    return 'Supervisor: $p1 (+$p2 %)';
  }

  @override
  String get supervisors => 'Supervisores';

  @override
  String supervisorsAppointed(Object p1) {
    return 'supervisores / $p1 asignados';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Suministrado: $p1 $p2';
  }

  @override
  String get supplies => 'Suministros';

  @override
  String get supply => 'Suministro';

  @override
  String supplyQty(Object qty) {
    return 'Suministrar $qty';
  }

  @override
  String get surveyFailed => 'Error al realizar el estudio';

  @override
  String get surveyHeatmap => 'Mapa de calor del estudio';

  @override
  String get surveyHere => 'Estudiar aquí';

  @override
  String get surveySettings => 'Ajustes del estudio';

  @override
  String surveyTax(Object p1) {
    return 'Impuesto de exploración: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'Los estudios los realiza el Gobierno. Comprueba el desarrollo de tu empresa y permite estudios más amplios a medida que creces; curiosamente, se fija en tu Campus.';

  @override
  String get switchProduct => 'Cambiar producto';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Cambiar producto (cuesta una renovación del arrendamiento)';

  @override
  String get switchedOffSwitchItOnTo => 'Apagado. Actívalo para que funcione.';

  @override
  String get system => 'Sistema';

  @override
  String get systemBuysAtBid => 'El sistema compra a (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Precio del sistema $p1$p2 (sin órdenes de compra superiores)';
  }

  @override
  String get systemSellsAtAsk => 'El sistema vende a (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 letras, números, espacios y . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Continuar';

  @override
  String get tRequired => 'Obligatorio';

  @override
  String get ta => 'Ta';

  @override
  String get tabCampus => 'Campus';

  @override
  String get tabCompany => 'Empresa';

  @override
  String get tabCountries => 'Países';

  @override
  String get tabHexes => 'Hexágonos';

  @override
  String get tabLeaderboard => 'Clasificación';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabMarket => 'Mercado';

  @override
  String get tabProduction => 'Producción';

  @override
  String get tabRewards => 'Recompensas';

  @override
  String get tabStorage => 'Almacén';

  @override
  String get tabTantalum => 'Tántalo';

  @override
  String get tantalum => 'Tántalo';

  @override
  String get tantalum180m => 'Tántalo-180m';

  @override
  String get tantalumRank => 'Clasificación de tantalio';

  @override
  String get tapTheTopBarToOpen => 'Pulsa la barra superior para abrir Empresa';

  @override
  String get termsOfUse => 'Condiciones de uso';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Color del texto';

  @override
  String get thankYouAModeratorWillLook => 'Gracias. Un moderador lo revisará.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'Las imágenes del Campus y los iconos pequeños se dibujaron para este juego. Las demás imágenes son fotografías utilizadas bajo las licencias indicadas (recortadas y redimensionadas). Toca una para copiar el enlace a su fuente.';

  @override
  String get theEducationQueue => 'Cola de formación';

  @override
  String get theGesturePillOrTheBack =>
      'La barra de gestos o los botones Atrás/Inicio. Desliza hacia arriba desde el borde inferior para usarlos.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'El hexágono se destruye y el lugar queda libre. Recibes el 30 % del alquiler restante: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'El hexágono está a $p1 m: construye a menos de 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Los hexágonos vuelven a estar disponibles y cualquiera puede construir allí. Recuperas ꞓ$p1 (30 % del valor restante de sus alquileres).';
  }

  @override
  String get theLast7DaysTapA =>
      'Los últimos 7 días. Pulsa un lugar para verlo en el mapa.';

  @override
  String get theMapButtons => 'Botones del mapa';

  @override
  String get theMapShowsUnderTheBottom =>
      'El mapa aparece bajo las pestañas inferiores; las demás páginas tienen su propio fondo';

  @override
  String get theMoreTabHoldsEveryOther =>
      'La pestaña Más contiene todas las demás páginas y Ajustes. En Ajustes puedes fijar tus pestañas favoritas en la barra inferior. Puedes volver a ver este tutorial cuando quieras: Más › Ajustes › Juego › Tutorial.';

  @override
  String get theOneCompanyThatMadeThe =>
      'La empresa que más ha producido. La clasificación de tantalio ordena lo que las empresas han invertido en investigación.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Suma de las puntuaciones totales de todas las empresas de un país.';

  @override
  String get theQueueIsFullWaitFor =>
      'La cola está llena: espera a que haya sitio';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'El isótopo natural más raro que conocemos: nadie ha observado nunca su desintegración. Tu laboratorio de isótopos lo fabrica con tantalio y superordenadores. No se puede vender; solo producir e invertir en la investigación de materia oscura del Campus: cada nivel añade permanentemente un 1 % a toda tu producción. La investigación se desbloquea cuando los 500 supervisores alcanzan el máster (Campus nivel 50).';

  @override
  String get theRealWorldIsYourMap =>
      'El mundo real es tu mapa. Diriges una empresa: busca buen terreno, alquila hexágonos y vende lo que producen.\n\nPuedes ver de nuevo este tutorial cuando quieras en Más › Ajustes › Juego › Tutorial.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Después desliza para construir.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Esta versión no contiene imágenes de terceros.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Este cambio cuesta ꞓ$p1 (tienes ꞓ$p2). Cada cambio posterior cuesta ꞓ$p3 más.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Esto es lo que producen tus hexágonos. Al principio es remolacha azucarera: crece bien casi en todas partes y cualquier empresa puede utilizarla. Más adelante escogerás otros recursos aquí y otras categorías al lado.';

  @override
  String get thisNeedsPreciseLocation => 'Esto requiere ubicación precisa';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Para conseguirlo: ꞓ$p1$p2, Almacén central nivel $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Ya tienes la recompensa de hoy. Vuelve mañana.';

  @override
  String get todayYouGet => 'Hoy recibes';

  @override
  String get tooFar => 'Demasiado lejos';

  @override
  String get topBar => 'Barra superior';

  @override
  String topUpdates(Object top) {
    return 'Primeros $top · se actualiza cada 5 minutos';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Primeros $p1 · se actualiza cada 5 minutos';
  }

  @override
  String get train => 'Formar';

  @override
  String get trainASupervisor => 'Formar a un supervisor';

  @override
  String trainingFor(Object p1) {
    return 'Formación para $p1';
  }

  @override
  String get trainingSlot => 'Plaza de formación:';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get turnOnLocation => 'Activar ubicación';

  @override
  String get turnOnPreciseLocation => 'Activar ubicación precisa';

  @override
  String get tutorial => 'Tutorial';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitKwhSpaced => ' kWh';

  @override
  String get unitQa => 'Qa';

  @override
  String get unitQi => 'Qi';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String get unlink => 'Desvincular';

  @override
  String unlink2(Object p1) {
    return '¿Desvincular $p1?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 desvinculado.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Desbloqueado en el nivel $p1 del Campus';
  }

  @override
  String get unlockFullGame => 'Desbloquear juego completo';

  @override
  String get unlocks => 'Desbloquea';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Se desbloquea en el Campus $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Hasta +$p1 % con todas las necesidades cubiertas';
  }

  @override
  String get update => 'Actualizar';

  @override
  String get updatedTerms => 'Condiciones actualizadas';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Actualiza inmediatamente el mapa de calor actual.';

  @override
  String get upgradeFailed => 'Error al mejorar';

  @override
  String upgradeToLevel(Object level) {
    return 'Mejorar al nivel $level';
  }

  @override
  String get usePreciseLocation => 'Usar ubicación precisa';

  @override
  String get outputH => 'Producción / h';

  @override
  String get valueH => 'Valor / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Valor / h: $value sin supervisor';
  }

  @override
  String get view => 'Ver';

  @override
  String get visit => 'Visitar';

  @override
  String get visitDone =>
      'Visita completada: tu empresa funciona a pleno rendimiento esta semana';

  @override
  String get visitToGetBackTo100 => 'Visita para recuperar el 100 %';

  @override
  String get waiting => 'Esperando';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Esperando $p1 en el Almacén central.';
  }

  @override
  String get waitingForLocation => 'Esperando tu ubicación…';

  @override
  String waitingReadyIn(Object p1) {
    return 'En espera · listo en $p1';
  }

  @override
  String get warning => 'ADVERTENCIA';

  @override
  String get weeklyVisit => 'Visita semanal';

  @override
  String get welcomeBackTheDeletionOfYour =>
      '¡Bienvenido de nuevo! Se canceló la eliminación de tu empresa.';

  @override
  String welcomeName(Object name) {
    return '¡Bienvenido, $name!';
  }

  @override
  String get welcomeToOpenres => 'Bienvenido a OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'De qué te informa el juego';

  @override
  String get whenTheStatusBarShowsThe =>
      'Cuando se muestra la barra de estado, el mapa queda detrás en vez de una franja sólida.';

  @override
  String get whyAreYouReportingItA =>
      '¿Por qué denuncias esta empresa? Un moderador revisará el caso y la empresa no sabrá quién la denunció.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Funcionando: toma insumos del Almacén central y deposita allí sus productos.';

  @override
  String worth(Object p1) {
    return 'Valor $p1';
  }

  @override
  String get you => 'Tú';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Consumes más electricidad de la que produces';

  @override
  String get youCanLinkItAgainLater =>
      'Puedes volver a vincularla después. La empresa debe conservar otra forma de iniciar sesión.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Puedes trasladarte de nuevo el $p1.';
  }

  @override
  String get youGotToday => 'Recibido hoy';

  @override
  String get youHave => 'Tienes';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Tienes $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'No tienes supervisores aptos para esta formación';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Ayer faltaste, pero tu racha sigue activa. Reclama hoy para mantenerla.';

  @override
  String get youWillPay => 'Pagarás:';

  @override
  String get youWillReceive => 'Recibirás:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Tu Campus permite hasta $p1 m: 100 m por cada nivel de Campus (5 km en el nivel 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Tu Campus tiene 50 niveles. Cada uno cuesta créditos y materiales del Almacén y desbloquea nuevos recursos y fábricas. Visítalo una vez a la semana, a menos de 200 m: cada semana que faltes reduce la producción un 10 %, hasta el 30 %.';

  @override
  String get yourCampusHighest => 'Tu Campus ha alcanzado el nivel máximo';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Tu Campus es la sede de tu empresa: 7 hexágonos que evolucionan desde un campamento de tiendas hasta un complejo empresarial. Abre el mapa y colócalo como un hexágono a menos de 100 m de ti.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Tu Campus es tu hogar en el mapa. Mueve el mapa hasta que la mira esté donde quieras dentro del círculo que te rodea y después desliza aquí para colocarlo.';

  @override
  String get yourCampusMovesToThese72 =>
      'Tu Campus se traslada a estos 7 hexágonos. Tarda 24 horas. Las fábricas se detienen hasta terminar, pero los hexágonos siguen produciendo. Puedes cancelar el traslado antes de acabar. Podrás volver a trasladarte 30 días después de que termine.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Tu Campus ocupa estos 7 hexágonos. Puedes trasladarlo una vez al mes.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Tu empresa y todos sus datos (Campus, hexágonos, fábricas y almacén) se eliminarán en $p1 días. Iniciar sesión durante ese plazo cancela la eliminación. El nombre de empresa volverá a estar disponible.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Tu empresa y todos sus datos (Campus, hexágonos, fábricas y almacén) se eliminarán ahora. Esto no se puede deshacer. El nombre de empresa volverá a estar disponible.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Tu tarjeta de empresa con sus estadísticas';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'Tu empresa ya tiene programada su eliminación para el $p1. Iniciar sesión de nuevo la cancela.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Tu empresa ahora se llama $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Tu empresa se eliminará el $p1. Inicia sesión antes para cancelarlo.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Tus créditos no aparecen en la barra superior ni en el mapa';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Tus hexágonos llenan el Almacén central a todas horas. Toca tu remolacha azucarera y vende un poco. El almacén tiene una capacidad compartida para todos los artículos y la producción se detiene cuando se llena, así que amplíalo a medida que crezcas.';

  @override
  String get yourLocation => 'Tu ubicación';

  @override
  String get yourPassword => 'Tu contraseña';

  @override
  String get yourPlants => 'Tus fábricas';

  @override
  String get yours => 'tuyos';

  @override
  String get zoomIn => 'Acercar';

  @override
  String get zoomOut => 'Alejar';

  @override
  String nextVisitWithin(String duration) {
    return 'Próxima visita dentro de $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Se requiere $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: logros';
  }

  @override
  String levelsCount(String count) {
    return '$count niveles';
  }

  @override
  String get age => 'Edad';

  @override
  String daysShort(String n) {
    return '$n d';
  }

  @override
  String get overallRank => 'Clasificación general';

  @override
  String get hexesRank => 'Clasificación de hexágonos';

  @override
  String qualityShort(String q) {
    return 'C $q%';
  }

  @override
  String get newUpdateAvailable => 'Nueva actualización disponible';

  @override
  String fastestRefreshRate(String hz) {
    return 'Usar la máxima frecuencia de actualización de la pantalla$hz. Más fluido, pero consume más batería.';
  }

  @override
  String newVersionReady(String app) {
    return 'Hay una nueva versión de $app en Google Play. Actualiza ahora para obtener las últimas correcciones y funciones.';
  }

  @override
  String get best => 'mejor';

  @override
  String get thirtyDayBonus => 'Bonificación de 30 días';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Se desbloquea en el nivel $level del Campus';
  }

  @override
  String get sevenDayBonus => 'Bonificación de 7 días';

  @override
  String get notifOrderFilled => 'Orden de compra completada';

  @override
  String get notifEducationDone => 'Formación completada';

  @override
  String get notifLeasesEnding => 'Alquileres que vencen en 3 días';

  @override
  String get notifCampusMoved => 'Campus trasladado';

  @override
  String get notifStorageFilling => 'El almacén central se está llenando';

  @override
  String get notifStorageFull => 'Almacén central lleno';

  @override
  String get bestPriceOnly => 'Solo el mejor precio';

  @override
  String upToPercentLess(Object pct) {
    return 'Hasta un $pct % menos';
  }

  @override
  String get googleNotSetUpVersion =>
      'El inicio de sesión de Google aún no está configurado para esta versión de la aplicación (error 10).';

  @override
  String get noConnectionGoogle =>
      'Sin conexión con Google. Comprueba Internet e inténtalo de nuevo.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Error al iniciar sesión con Google ($code). Inténtalo de nuevo.';
  }

  @override
  String get appleSignInFailed =>
      'Error al iniciar sesión con Apple. Inténtalo de nuevo.';

  @override
  String get signInFailed => 'Error al iniciar sesión';

  @override
  String get couldNotReachServer =>
      'No se pudo conectar al servidor. Comprueba tu conexión.';

  @override
  String serverError(String code) {
    return 'Error del servidor ($code)';
  }

  @override
  String get couldNotDoThat =>
      'No se pudo realizar la acción. Inténtalo de nuevo.';

  @override
  String get downToSystemPrice => 'Hasta el precio del sistema';

  @override
  String get reportReasonInsults =>
      'Insultos, discursos de odio, palabrotas, burlas, palabras sexualizadas o propaganda';

  @override
  String get gameAlerts => 'Alertas del juego';

  @override
  String get solarFarm => 'Parque solar';

  @override
  String get windFarm => 'Parque eólico';

  @override
  String get reasonOffensiveName => 'Nombre de empresa ofensivo';

  @override
  String get reasonCheating => 'Trampas';

  @override
  String get reasonCheatingDetail => 'Ubicación falsa, bots o varias empresas';

  @override
  String get reasonSomethingElse => 'Otra cosa';

  @override
  String get reasonSomethingElseDetail =>
      'Cualquier otra cosa que deba revisar un moderador';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString alquileres renovados: 90 días cada uno',
      one: '1 alquiler renovado: 90 días cada uno',
    );
    return '$_temp0';
  }

  @override
  String cancelLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cancelar $countString alquileres',
      one: 'Cancelar 1 alquiler',
    );
    return '$_temp0';
  }

  @override
  String cancelledLeases(int count, String refund) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString alquileres cancelados: $refund devueltos',
      one: '1 alquiler cancelado: $refund devueltos',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Autor desconocido';

  @override
  String get gpsPrivacyText =>
      'OpenRes se juega en un mapa real y utiliza tu ubicación mientras la aplicación está abierta: para mostrar tu entorno en el mapa y comprobar distancias al explorar, construir o visitar tu Campus.\n\nTu posición solo se envía al servidor del juego al realizar esas acciones. Nunca se utiliza para anuncios ni se vende, y no se recopila cuando la aplicación está cerrada. Los demás jugadores solo ven los hexágonos y Campus que colocas, no tu ubicación.\n\nMás información en Más › Política de privacidad.';

  @override
  String get noSupervisorBase =>
      'Sin supervisor: este hexágono produce la cantidad base';

  @override
  String get supervisorAppointed => 'Supervisor asignado';

  @override
  String get supervisorWentBack => 'El supervisor regresó al campus';

  @override
  String get startPlaying => 'Empezar a jugar';

  @override
  String get nothingHereYet => 'Aún no hay nada aquí';

  @override
  String get heatmapClassic => 'Clásico';

  @override
  String get heatmapCold => 'Frío';

  @override
  String get heatmapContrast => 'Contraste';

  @override
  String get suffixDc => 'Dc';

  @override
  String get suffixNo => 'No';

  @override
  String get suffixOc => 'Oc';

  @override
  String get suffixSp => 'Sp';

  @override
  String get suffixSx => 'Sx';

  @override
  String get suffixQi => 'Qi';

  @override
  String get suffixQ => 'Q';

  @override
  String get suffixT => 'T';

  @override
  String get suffixB => 'B';

  @override
  String get suffixM => 'M';

  @override
  String get suffixK => 'K';

  @override
  String get worthHelp =>
      'Suma el precio de construcción y el alquiler, y divide entre Valor / h: esas son las horas necesarias para recuperar la inversión. Un alquiler dura 2160 horas, así que busca una cifra bastante menor, porque el impuesto sobre las ventas reduce tus ganancias.';

  @override
  String get catRawOres => 'Minerales sin procesar';

  @override
  String get catForestry => 'Silvicultura';

  @override
  String get catAgriculture => 'Agricultura';

  @override
  String get catLivestock => 'Ganadería';

  @override
  String get catFish => 'Pesca';

  @override
  String get catPower => 'Energía';

  @override
  String get groupRawMaterials => 'Materias primas';

  @override
  String get groupProducts => 'Productos';

  @override
  String get groupSpecial => 'Especial';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Veterano';

  @override
  String get achTitleBalance => 'Magnate';

  @override
  String get achTitleValue => 'Récord';

  @override
  String get achTitleHexes => 'Terrateniente';

  @override
  String get achTitlePlants => 'Industrial';

  @override
  String get achTitleMasters => 'Academia';

  @override
  String get achTitleTantalum => 'Cazador de isótopos';

  @override
  String get achTitleDarkMatter => 'Materia oscura';

  @override
  String get achTitleSurveys => 'Topógrafo';

  @override
  String get achTitleTrader => 'Comerciante';

  @override
  String get achTitleStorage => 'Almacenero';

  @override
  String get achTitleStreak => 'Leal';

  @override
  String get achDescCampus => 'Alcanzar nivel del campus';

  @override
  String get achDescAge => 'Antigüedad de la cuenta';

  @override
  String get achDescBalance => 'Saldo de la cuenta';

  @override
  String get achDescValue => 'Valor de la empresa';

  @override
  String get achDescHexes => 'Hexágonos arrendados';

  @override
  String get achDescPlants => 'Niveles totales de fábricas';

  @override
  String get achDescMasters => 'Supervisores con máster';

  @override
  String get achDescTantalum => 'Tantalio-180m producido';

  @override
  String get achDescDarkMatter => 'Nivel de investigación de materia oscura';

  @override
  String get achDescSurveys => 'Estudios gubernamentales';

  @override
  String get achDescTrader => 'Intercambios en el mercado';

  @override
  String get achDescStorage => 'Nivel del almacén central';

  @override
  String get achDescStreak => 'Racha de recompensa diaria';

  @override
  String get achLabelCampus => 'Nivel del campus';

  @override
  String get achLabelAge => 'Días';

  @override
  String get achLabelBalance => 'Créditos';

  @override
  String get achLabelValue => 'Valor';

  @override
  String get achLabelHexes => 'Hexágonos';

  @override
  String get achLabelPlants => 'Niveles de fábricas';

  @override
  String get achLabelMasters => 'Másteres';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Nivel de investigación';

  @override
  String get achLabelSurveys => 'Estudios';

  @override
  String get achLabelTrader => 'Intercambios';

  @override
  String get achLabelStorage => 'Nivel de almacén';

  @override
  String get achLabelStreak => 'Días de racha';

  @override
  String get achTitleQuests => 'Cumplidor';

  @override
  String get achDescQuests => 'Misiones diarias completadas';

  @override
  String get achLabelQuests => 'Misiones';

  @override
  String get achTitleDeliveries => 'Mensajero';

  @override
  String get achDescDeliveries => 'Entregas realizadas';

  @override
  String get achLabelDeliveries => 'Entregas';

  @override
  String get achTitleSupplies => 'Cuidador';

  @override
  String get achDescSupplies => 'Personal abastecido, cada barra llena';

  @override
  String get achLabelSupplies => 'Barras llenadas';

  @override
  String get achTitleMoves => 'Nómada';

  @override
  String get achDescMoves => 'Traslados del campus';

  @override
  String get achLabelMoves => 'Traslados';

  @override
  String get achTitleBeta => 'Probador de la beta cerrada';

  @override
  String get achDescBeta => 'Participó en la prueba cerrada';

  @override
  String get achTitleCredits => 'Créditos finales';

  @override
  String get achDescCredits => 'Vio los créditos de las imágenes';

  @override
  String get achTitleLegal => 'Letra pequeña';

  @override
  String get achDescLegal =>
      'Leyó los términos de uso y la política de privacidad';

  @override
  String get achTitlePolyglot => 'Políglota';

  @override
  String get achDescPolyglot => 'Jugó en todos los idiomas del juego';

  @override
  String get achHiddenLabel => 'Logro oculto';

  @override
  String get achBetaThanks =>
      '¡Gracias por jugar en la prueba cerrada y ayudar a construir OpenRes!';

  @override
  String get highestLevel => ' (máximo)';

  @override
  String get creditGroupFlags => 'Banderas e iconos de la aplicación';

  @override
  String get creditGroupMapData => 'Datos del mapa';

  @override
  String get publicDomain => 'Dominio público';

  @override
  String get durExpired => 'caducado';

  @override
  String durDaysHours(String days, String hours) {
    return '$days días $hours h';
  }

  @override
  String durDays(String days) {
    return '$days días';
  }

  @override
  String durMinSec(String min, String sec) {
    return '$min min $sec s';
  }

  @override
  String durSec(String sec) {
    return '$sec s';
  }

  @override
  String leaseDH(String days, String hours) {
    return '$days d $hours h';
  }

  @override
  String leaseH(String hours) {
    return '$hours h';
  }

  @override
  String durMin(String min) {
    return '$min min';
  }

  @override
  String durHours(String hours) {
    return '$hours h';
  }

  @override
  String get leaseRenewed90 => 'Arrendamiento renovado: 90 días';

  @override
  String buyFromSystemAt(String price) {
    return 'Comprar al sistema por $price';
  }

  @override
  String get creditGroupItems => 'Artículos';

  @override
  String get creditGroupPlants => 'Fábricas';

  @override
  String get creditGroupOperations => 'Operaciones';

  @override
  String get creditGroupLand => 'Terrenos';

  @override
  String get todaysQuests => 'MISIONES DE HOY';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done de $total entregados';
  }

  @override
  String campusSupervisorsCount(String count) {
    return '$count supervisores';
  }

  @override
  String educationSlots(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString plazas de formación',
      one: '1 plaza de formación',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Formar a uno para $name';
  }

  @override
  String tabsPinned(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pestañas fijadas',
      one: '1 pestaña fijada',
    );
    return '$_temp0';
  }

  @override
  String gpsSeconds(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString segundos',
      one: '$countString segundo',
    );
    return '$_temp0';
  }

  @override
  String leasesEndWithin(int count, int days) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString arrendamientos vencen en $days días',
      one: '1 arrendamiento vence en $days días',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count seleccionados';
  }

  @override
  String hexesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hexágonos',
      one: '1 hexágono',
    );
    return '$_temp0';
  }

  @override
  String perHourAmount(String amount) {
    return '$amount por hora';
  }

  @override
  String get iDontAgree => 'No estoy de acuerdo';

  @override
  String streakAmount(String amount) {
    return ' · Racha: $amount';
  }

  @override
  String questBuildHexes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arrendar $countString hexágonos nuevos',
      one: 'Arrendar 1 hexágono nuevo',
    );
    return '$_temp0';
  }

  @override
  String questSurvey(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Realizar $countString estudios gubernamentales',
      one: 'Realizar 1 estudio gubernamental',
    );
    return '$_temp0';
  }

  @override
  String questPlant(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Construir o mejorar $countString plantas',
      one: 'Construir o mejorar 1 planta',
    );
    return '$_temp0';
  }

  @override
  String questEducate(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar a $countString supervisores a formación',
      one: 'Enviar a 1 supervisor a formación',
    );
    return '$_temp0';
  }

  @override
  String questTrade(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Realizar $countString operaciones en el mercado',
      one: 'Realizar 1 operación en el mercado',
    );
    return '$_temp0';
  }

  @override
  String questRenew(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Renovar los alquileres de $countString hexágonos',
      one: 'Renovar el alquiler de 1 hexágono',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Visita tu Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Asignar $countString supervisores a hexágonos',
      one: 'Asignar 1 supervisor a un hexágono',
    );
    return '$_temp0';
  }

  @override
  String questBuyOrder(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crear $countString órdenes de compra en el mercado',
      one: 'Crear una orden de compra en el mercado',
    );
    return '$_temp0';
  }

  @override
  String get questExplore => 'Realiza un estudio al menos a 1 km de tu Campus';

  @override
  String get questPlaceCampus => 'Coloca tu Campus';

  @override
  String surveysDist(String dist) {
    return 'Estudios $dist';
  }

  @override
  String campusLevelReached(String level) {
    return '¡Campus de nivel $level!';
  }

  @override
  String rewardBooksSuffix(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' y $countString libros',
      one: ' y 1 libro',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' por $unit';
  }

  @override
  String get restartForLanguage =>
      'Reinicia la aplicación para que se aplique el cambio de idioma.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
