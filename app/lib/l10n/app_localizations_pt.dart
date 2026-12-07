// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Um hexágono cujo arrendamento expira é perdido. Renovar redefine o prazo para 90 dias.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Um supervisor em um hexágono aumenta sua produção, e a educação melhora seu desempenho. Cada nível do Campus traz mais 10 supervisores. A educação exige livros e créditos, e cada etapa depende da anterior.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Um supervisor melhora a produção de um hexágono: +25 % mesmo sem treinamento, até +200 % com mestrado. Toque em Designar para enviar automaticamente o melhor supervisor disponível.';

  @override
  String get above => 'Acima: ';

  @override
  String get account => 'Conta';

  @override
  String get achievements => 'Conquistas';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Conquistas: $p1 de $p2';
  }

  @override
  String get active => 'ATIVO';

  @override
  String get activityLog => 'Registro de atividades';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Adiciona ꞓ$p1 de valor por hora';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Adiciona ꞓ$p1 de valor por hora no nível 1';
  }

  @override
  String get all => 'Todos';

  @override
  String get allLevels => 'Todos os níveis';

  @override
  String get allowLocation => 'Permitir localização';

  @override
  String get allowPreciseLocation => 'Permitir localização precisa';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Na parte superior, o satélite mostra ou oculta as cores da pesquisa, e o hexágono mostra ou oculta hexágonos e Campi. À direita: voltar à sua localização, ampliar e reduzir o zoom. Também é possível ampliar com dois dedos.';

  @override
  String get alreadyHere => 'Já está aqui';

  @override
  String get alwaysPresent => 'Sempre visível';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 por hora';
  }

  @override
  String get anotherCompany => 'outra empresa';

  @override
  String get appAppearance => 'Aparência do aplicativo';

  @override
  String get appleIsLinkedOnAnIphone =>
      'A Apple está vinculada em um iPhone. Entre aqui com o Google.';

  @override
  String get appoint => 'Designar';

  @override
  String get appointed => 'Designado';

  @override
  String get atTheBestPrice => 'Pelo melhor preço';

  @override
  String get back => 'Voltar';

  @override
  String get backToHexes => 'Voltar aos hexágonos';

  @override
  String get backgroundColour => 'Cor de fundo';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Antes de construir, você vê a qualidade, o Valor / h, o preço de construção e o arrendamento de 90 dias. $p1';
  }

  @override
  String get beforeYouPlay => 'Antes de jogar';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Melhor preço $p1$p2: $p3 compra $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Preto: telas totalmente pretas (economiza bateria em telas OLED).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 livros · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 livros';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 livros · $p3 · +$p4 % em um hexágono';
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
  String get buildAPlant => 'Construir fábrica';

  @override
  String get buildFailed => 'Falha na construção';

  @override
  String get buildHere => 'Construir aqui';

  @override
  String get buildYourFirstHex => 'Construa seu primeiro hexágono';

  @override
  String get buildingFailedTheHexIsOut =>
      'Falha na construção: o hexágono está fora do alcance.';

  @override
  String built(Object p1) {
    return '$p1 construído!';
  }

  @override
  String get buyOrder => 'Ordem de compra';

  @override
  String get byTappingIAgreeYouAccept =>
      'Ao tocar em \"Concordo\", você aceita os Termos de uso e a Política de privacidade.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · nível do Campus $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Campus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Nível $lv';
  }

  @override
  String get campusLevels => 'Níveis do Campus';

  @override
  String get campusMoveStarted24Hours => 'Mudança do Campus iniciada: 24 horas';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus se mudando para cá';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus colocado. Boas-vindas ao OpenRes!';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelFullRefund => 'Cancelar, reembolso integral';

  @override
  String get cancelLease => 'Cancelar arrendamento?';

  @override
  String get cancelLease2 => 'Cancelar arrendamento';

  @override
  String get cancelMove => 'Cancelar mudança';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Cancelado: $p1 livros e $p2 devolvidos';
  }

  @override
  String get centralStorage => 'Armazém central';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'O Armazenamento Central está vazio.\nConstrua hexágonos no mapa para produzir matérias-primas.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Nível do Armazenamento Central $p1';
  }

  @override
  String get changeCompanyName => 'Alterar nome da empresa';

  @override
  String get changeName => 'Alterar nome';

  @override
  String get cheatingNotAllowed => 'Trapaças são proibidas';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Verifique sua conexão com a internet e tente novamente.';

  @override
  String get choosePlace => 'Escolher local';

  @override
  String get claim => 'Resgatar';

  @override
  String get claimOnceADayTheReward2 =>
      'Resgate a recompensa uma vez por dia. Ela aumenta nos dias 7, 14 e 30, com bônus a cada 7º e 30º dia. Um dia perdido é perdoado; dois consecutivos reiniciam a sequência no dia 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Resgate a recompensa diária para manter a sequência: ela aumenta, com bônus a cada 7º e 30º dia. Um dia perdido é perdoado; dois reiniciam a sequência. Abaixo há 3 missões por dia, cada uma paga ao terminar; uma é sempre rápida.';

  @override
  String get claimTodaySReward => 'Resgatar recompensa de hoje';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Ícones de relógio, bateria e notificações. Deslize para baixo a partir da borda superior para vê-los.';

  @override
  String get close => 'Fechar';

  @override
  String get colorPalette => 'Paleta de cores';

  @override
  String get colorsMapPanelsFullScreen =>
      'Cores · painéis do mapa · tela cheia';

  @override
  String get comeWithin200MOnceA2 =>
      'Aproxime-se a até 200 m do seu Campus uma vez por semana. Cada semana perdida reduz a produção da empresa em 10 % (nunca abaixo de 30 %).';

  @override
  String get comingSoon => 'Em breve!';

  @override
  String get companies => 'Empresas';

  @override
  String get companiesThatBuildWithin30S =>
      'Empresas que constroem com até 30 s de diferença compartilham um hexágono.';

  @override
  String get company => 'Empresa';

  @override
  String get companyName => 'Nome da empresa';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Nome da empresa, nível do Campus e créditos';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Nome da empresa · contas vinculadas · excluir';

  @override
  String get confirm => 'Confirmar';

  @override
  String get connected => 'Conectado';

  @override
  String get connectedAccounts => 'Contas vinculadas';

  @override
  String get connectedTapToUnlink => 'Conectado. Toque para desvincular.';

  @override
  String get copied => 'Copiado';

  @override
  String get couldNotCancel => 'Não foi possível cancelar. Tente novamente.';

  @override
  String get couldNotClaim => 'Não foi possível resgatar';

  @override
  String get couldNotClaimTheRewardTry =>
      'Não foi possível resgatar a recompensa. Tente novamente.';

  @override
  String get couldNotDoThatCheckYour =>
      'Não foi possível realizar a ação. Verifique sua conexão e tente novamente.';

  @override
  String get couldNotGetYourLocation =>
      'Não foi possível obter sua localização';

  @override
  String get couldNotLoad => 'Não foi possível carregar';

  @override
  String get couldNotLoadThePrices => 'Não foi possível carregar os preços';

  @override
  String get couldNotLoadYourPlants =>
      'Não foi possível carregar suas fábricas.';

  @override
  String get couldNotMoveItTryAgain =>
      'Não foi possível mover. Tente novamente.';

  @override
  String get couldNotPlaceIt => 'Não foi possível posicionar';

  @override
  String get couldNotReachTheServer => 'Não foi possível conectar ao servidor.';

  @override
  String get couldNotRenew => 'Não foi possível renovar';

  @override
  String get couldNotSell => 'Não foi possível vender';

  @override
  String get couldNotSendTheReport => 'Não foi possível enviar a denúncia';

  @override
  String get couldNotShipTheGoodsTry =>
      'Não foi possível enviar os produtos. Tente novamente.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Não foi possível abastecer. Tente novamente.';

  @override
  String get country => 'País';

  @override
  String get create => 'Criar';

  @override
  String get credits => 'Créditos';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String dLeft(Object p1) {
    return 'Restam $p1 d';
  }

  @override
  String get dailyReward => 'Recompensa diária';

  @override
  String get darkMatter => 'Matéria escura';

  @override
  String get darker => 'Mais escuro';

  @override
  String day(Object p1) {
    return 'Dia $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Dia $p1: ꞓ$p2 adicionados';
  }

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String deliver(Object p1, Object p2) {
    return 'Entregar $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Entregue: $amount';
  }

  @override
  String get deliveryQuests => 'MISSÕES DE ENTREGA';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Missões de entrega desbloqueadas no nível $p1 do Campus';
  }

  @override
  String get display => 'Exibição';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Arraste o mapa até que a mira esteja sobre um ponto promissor dentro do círculo ao seu redor. O botão se ativa quando o hexágono está ao alcance: toque nele.';

  @override
  String get dueNow => 'Prazo agora';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Cada tipo pode ser desativado e limitado por dia (ou Ilimitado).';

  @override
  String get editMyOrder => 'Editar minha ordem';

  @override
  String get educationLabel => 'Formação';

  @override
  String get educationQueue => 'Fila de formação';

  @override
  String get efficiency => 'Eficiência';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % de eficiência';
  }

  @override
  String get empty => 'Vazio';

  @override
  String get enableNotifications => 'Ativar notificações';

  @override
  String get enterCompanyName => 'Digite o nome da sua empresa';

  @override
  String get enterPassword => 'Digite uma senha';

  @override
  String errorWith(Object error) {
    return 'Erro: $error';
  }

  @override
  String get eventTypes => 'Tipos de eventos';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Cada nível do Campus concede 10 supervisores. Envie um para um curso usando seus livros: toque em Treinar. Etapas mais altas dão bônus maiores. Um supervisor em treinamento continua trabalhando no hexágono no nível antigo e recebe o novo bônus quando termina. Designar sempre envia o melhor supervisor livre, então retire e designe novamente quem acabou de concluir o treinamento.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Todos atingiram o nível máximo de formação.';

  @override
  String get everyoneQueued =>
      'Todos os supervisores aptos ao treinamento já estão na fila';

  @override
  String get everythingACompanyMakesInAn =>
      'Tudo o que uma empresa produz por hora (hexágonos e fábricas), avaliado pelos preços de mercado.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Tudo o que você arrenda está aqui. Um arrendamento dura 90 dias: renove a tempo ou perderá o hexágono. Novos hexágonos são baratos no início e atingem o preço total no nível 10 do Campus; construa bastante cedo.\n\nUm supervisor aumenta a produção de um hexágono: +25 % sem treinamento, até +200 % com mestrado. Toque na beterraba açucareira para designar um.';

  @override
  String get findAPictureOrAuthor => 'Buscar imagem ou autor';

  @override
  String get findAnItem => 'Buscar item';

  @override
  String get findTheBestSpot => 'Encontre o melhor local';

  @override
  String get findingYou => 'Localizando você';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Concluído. Uma nova missão chega amanhã.';

  @override
  String get firstChangeFreeThenCredits =>
      'Primeira alteração grátis, depois custa créditos';

  @override
  String get firstNameChangeFree => 'A primeira alteração de nome é grátis.';

  @override
  String get frameRateGps => 'Taxa de quadros · GPS';

  @override
  String get freePlace => 'Espaço livre';

  @override
  String get freeStartATrainingOnThe =>
      'Livre: inicie um treinamento na página do Campus';

  @override
  String get full => 'Cheio';

  @override
  String get fullGame => 'Jogo completo';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Tenha até $full hexágonos em vez de $free e faça o campus crescer além do nível 5 até ao nível 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Desbloquear por $price';
  }

  @override
  String get fullGameFreeCode =>
      'Não pode pagar agora? Escreva-nos para support@vrabac.eu e enviamos-lhe um código gratuito para a loja.';

  @override
  String get fullGamePending =>
      'O pagamento ainda não terminou. O jogo desbloqueia assim que terminar.';

  @override
  String get fullGameRestore => 'Restaurar compra';

  @override
  String get fullGameSupport =>
      'Desenvolver e manter o jogo custa dinheiro. Apoie o jogo e desbloqueie o jogo completo: esta única compra mantém-nos a funcionar. Obrigado!';

  @override
  String get fullGameThanks =>
      'Tem o jogo completo. Obrigado por apoiar o OpenRes!';

  @override
  String get fullGameUnavailable =>
      'A loja não está disponível agora. Tente mais tarde.';

  @override
  String get fullScreen => 'Tela cheia';

  @override
  String get game => 'Jogo';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Os produtos vêm do Armazenamento Central. Qualquer produto que atenda à necessidade preenche a barra conforme seu valor; o excedente permanece armazenado.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Foi detectado um emulador de GPS ou falsificador de localização.\n\nDesative-o para abrir o jogo novamente.';

  @override
  String get gpsRefreshInterval => 'Intervalo de atualização do GPS';

  @override
  String get grossProfitH => 'Lucro bruto / h';

  @override
  String get hexesLeased => 'Hexágonos arrendados';

  @override
  String hLeft(Object p1) {
    return 'Restam $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Mapa de calor';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Aqui você compra o que precisa e vende o que produz. Compras não pagam imposto; vendedores pagam de 5 a 25 % de imposto sobre vendas, menor para produtos fabricados por poucas empresas. Você também pode criar ordens de compra e deixar outras empresas venderem para você.\n\nSupervisores aprendem com livros. Toque em Livros para comprar alguns.';

  @override
  String get hexNotFound => 'Hexágono não encontrado';

  @override
  String get hexes => 'Hexágonos';

  @override
  String get hexesAndCampuses => 'Hexágonos e campus';

  @override
  String get hexesOnThisSpot => 'Hexágonos neste local';

  @override
  String get hidden => 'Oculto';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Oculto: seus créditos aparecem no meio dos botões do mapa';

  @override
  String get hideBalance => 'Ocultar saldo';

  @override
  String get hideNavigationBar => 'Ocultar barra de navegação';

  @override
  String get hideStatusBar => 'Ocultar barra de status';

  @override
  String get hold5SToDelete => 'Segure por 5 s para excluir';

  @override
  String get holdToSelect => 'Segure para selecionar';

  @override
  String get howOftenThePhoneReadsYour =>
      'Frequência com que o telefone lê sua localização (GPS, Wi-Fi, torres de celular e sensores de movimento combinados, como Google Maps). 1 s oferece mais precisão e consome mais bateria; intervalos maiores economizam energia, e o ponto continua se movendo suavemente entre leituras. O GPS não é usado com o aplicativo em segundo plano. Para melhorar a precisão, mantenha a Precisão de Localização do Google e a busca por Wi-Fi ativadas.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Transparência dos painéis sobre o mapa (botões de pesquisa, seleção de recursos e barra superior). Em 100 %, os painéis ficam iguais à barra de navegação inferior.';

  @override
  String get howSupervisorsWork => 'Como funcionam os supervisores';

  @override
  String get iAgree => 'Concordo';

  @override
  String get iconSymbolColour => 'Cor dos ícones e símbolos';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Ícones, botões, controles deslizantes e destaques.';

  @override
  String get idle => 'INATIVO';

  @override
  String get imageCredits => 'Créditos das imagens';

  @override
  String inH(Object p1) {
    return 'Em $p1 h';
  }

  @override
  String get inResearch => 'Em pesquisa';

  @override
  String get inTheAppSSettingsOpen =>
      'Nas configurações do aplicativo, abra Permissões, Localização, selecione Permitir somente durante o uso e ative Usar localização precisa.';

  @override
  String get inTraining => 'Em treinamento';

  @override
  String inTraining2(Object p1) {
    return 'Em treinamento · $p1';
  }

  @override
  String get interface => 'Interface';

  @override
  String get intlWaters => 'Águas internacionais';

  @override
  String get isItWorthIt => 'Vale a pena?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item de outra empresa';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op de outra empresa';
  }

  @override
  String get keepIt => 'Manter';

  @override
  String get kwhMakingH => 'kWh produzidos / h';

  @override
  String get kwhUsingH => 'kWh consumidos / h';

  @override
  String get language => 'Idioma';

  @override
  String get languageDevice => 'Idioma do dispositivo';

  @override
  String get later => 'Mais tarde';

  @override
  String get laterWithABiggerCampus => 'Mais tarde, com um Campus maior';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Arrendamento termina em: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Arrendamento de 90 dias, renovar';

  @override
  String level(Object p1) {
    return 'Nível $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Nível $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Nv. $level';
  }

  @override
  String get lighter => 'Mais claro';

  @override
  String get linkAppleAccount => 'Vincule sua conta Apple em um iPhone';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get linkGoogleAccount => 'Vincule sua conta Google';

  @override
  String get linkedYouCanSignInWith =>
      'Vinculado: agora você pode entrar com esta conta.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Não foi possível vincular. Tente novamente.';

  @override
  String get location => 'Localização';

  @override
  String get logABuyer => 'um comprador';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Comprou $qty $name por $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Comprou $qty $name de $seller por $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Construiu um hexágono de $name (qualidade $quality) por $cost';
  }

  @override
  String get logCampusMove => 'Mudança do Campus iniciada';

  @override
  String get logCampusMoveCancelled => 'Mudança do Campus cancelada';

  @override
  String get logCampusMoved => 'Campus transferido';

  @override
  String get logCampusPlaced => 'Campus posicionado';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus melhorado para o nível $level por $cost';
  }

  @override
  String get logCampusVisit => 'Campus visitado';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Recompensa diária, dia $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Pesquisa de matéria escura nível $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Um supervisor iniciou $step ($cost, $books livros)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Abandonou um hexágono de $name ($refund reembolsados)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Abandonou $n hexágonos ($refund reembolsados)';
  }

  @override
  String get logIn => 'Entrar';

  @override
  String get logOut => 'Sair';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Construiu $name por $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return 'Melhorou $name para o nível $level por $cost';
  }

  @override
  String logRename(Object name) {
    return 'Empresa renomeada para $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Renovou o arrendamento de um hexágono de $name por $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Renovou $n arrendamentos por $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Vendeu $qty$unit de $name por $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Vendeu $qty de $name para $buyer por $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Armazém central melhorado para o nível $level por $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Pesquisa governamental, $radius m, por $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Alterou um hexágono para $name (qualidade $quality) por $cost';
  }

  @override
  String get logToday => 'Hoje';

  @override
  String get logYesterday => 'Ontem';

  @override
  String get look => 'Aparência';

  @override
  String lv(Object p1) {
    return 'Nv. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Produza os itens em suas fábricas ou compre no Mercado, depois envie do Armazenamento Central. Uma entrega paga de 10 a 50 % mais que o valor dos produtos. Uma nova missão aparece no dia seguinte à conclusão.';

  @override
  String get makesHour => 'Produção / hora';

  @override
  String get mapBehindTheStatusBar => 'Mapa atrás da barra de status';

  @override
  String get mapPanels => 'Painéis do mapa';

  @override
  String get market => 'Mercado';

  @override
  String get marketAboveAsk => 'Acima do preço ASK do sistema.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorização: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorização:';

  @override
  String get marketBackToMarket => 'Voltar ao Mercado';

  @override
  String get marketBelowBid => 'Abaixo do preço BID do sistema.';

  @override
  String get marketBuyFromSystem => 'Comprar do sistema';

  @override
  String get marketBuyOrderPlaced => 'Ordem de compra criada';

  @override
  String get marketBuyOrderUpdated => 'Ordem de compra atualizada';

  @override
  String get marketBuyOrders => 'Ordens de compra';

  @override
  String get marketEditBuyOrder => 'Editar ordem de compra';

  @override
  String get marketEscrowNote =>
      'A autorização reserva esse valor para executar a ordem de mercado, como uma garantia. A quantidade não executada é reembolsada ao cancelar ou após 2 dias. Alterar o preço coloca a ordem atrás das mais antigas no mesmo preço.';

  @override
  String get marketNoBuyOrders => 'Ainda não há ordens de compra de jogadores.';

  @override
  String get marketNoneInStorage => 'Nada no estoque';

  @override
  String get marketNoneToSell => 'Você não tem nada para vender.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Créditos ou espaço insuficientes no Armazém central.';

  @override
  String get marketNothingToSell => 'Nada para vender';

  @override
  String get marketOrderCancelled => 'Ordem cancelada, créditos devolvidos';

  @override
  String get marketOrderFailed => 'A ordem não foi concluída. Tente novamente.';

  @override
  String get marketPlaceBuyOrder => 'Criar ordem de compra';

  @override
  String get marketPlayerPays => 'um jogador paga';

  @override
  String get marketPricePerUnit => 'Preço por unidade';

  @override
  String marketQuantity(Object qty) {
    return 'Quantidade: $qty';
  }

  @override
  String get marketSalesTax => 'Imposto sobre vendas';

  @override
  String marketSellUpTo(Object amount) {
    return 'Vender · até $amount';
  }

  @override
  String get marketSellingFills =>
      'A venda atende primeiro às melhores ordens, depois ao sistema. O vendedor paga imposto sobre vendas; a compra é isenta. Com preços iguais, a ordem mais antiga é atendida primeiro.';

  @override
  String get marketSortAtoZ => 'De A a Z';

  @override
  String get marketSortLowestTax => 'Menor imposto';

  @override
  String get marketSortYouOwn => 'Você possui';

  @override
  String get marketSystemPays => 'o sistema paga';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Vendedores pagam imposto sobre vendas de $minPct a $maxPct %, menor para itens produzidos por poucas empresas. Comprar é isento.';
  }

  @override
  String get marketTaxShort => 'imposto';

  @override
  String get marketTheSystem => 'O sistema';

  @override
  String get marketTutBuyBody =>
      'O sistema sempre vende por este preço, e a compra é isenta. Toque aqui e compre os 10 livros necessários para seu primeiro Curso.';

  @override
  String marketYouHave(Object amount) {
    return 'Você tem $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Você tem $owned · espaço para $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Sua ordem de compra: $qty por $price';
  }

  @override
  String get marketYourBuyOrders => 'Suas ordens de compra';

  @override
  String get masterOnOffForAllGame =>
      'Controle geral de todos os alertas do jogo';

  @override
  String maximumHelper(Object max) {
    return 'Máximo: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Membro desde $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Restam $p1 min';
  }

  @override
  String get more => 'Mais';

  @override
  String get moreOverflow => 'Mais / extras';

  @override
  String moreWaiting(Object p1) {
    return 'Mais $p1 aguardando';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % a mais com $p2';
  }

  @override
  String get mostEverMade => 'Maior produção já registrada';

  @override
  String get moveHere => 'Mover para cá';

  @override
  String get moveYourCampus => 'Mover seu Campus';

  @override
  String get moveYourCampusHere => 'Mover seu Campus para cá?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Mudança concluída em $p1. Suas fábricas param até lá.';
  }

  @override
  String get myCountry => 'Meu país';

  @override
  String get myLocation => 'Minha localização';

  @override
  String get nameMustBe20CharactersOr =>
      'O nome deve ter no máximo 20 caracteres';

  @override
  String get nameYourCompany => 'Dê um nome à sua empresa';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Precisa de $p1 livros, você tem $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Precisa de $amount';
  }

  @override
  String get netProfitH => 'Lucro líquido / h';

  @override
  String get newCompanyName => 'Novo nome da empresa';

  @override
  String get next => 'Próximo';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Próximo bônus no dia $p1';
  }

  @override
  String get nextLevel => 'Próximo nível';

  @override
  String noAtThisSpot(Object p1) {
    return 'Não há $p1 neste local.';
  }

  @override
  String get noCampusYet => 'Nenhum Campus ainda';

  @override
  String get noFpsLimit => 'Sem limite de FPS';

  @override
  String get noHexesLeftHere => 'Não há hexágonos livres aqui.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Você ainda não tem hexágonos. Faça uma pesquisa no mapa e construa onde as cores forem mais quentes.';

  @override
  String get noLocationYet => 'Sem localização ainda';

  @override
  String get noOneHasMadeAnyYet =>
      'Ninguém produziu nenhum ainda. Seja o primeiro.';

  @override
  String get noPriceData => 'Sem dados de preços';

  @override
  String get noQuestsRightNow => 'Nenhuma missão no momento';

  @override
  String get noSupervisor => 'Sem supervisor';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Nenhuma aba fixada: todas aparecem em Mais';

  @override
  String get notAvailable => 'N/D';

  @override
  String get notEnoughCredits => 'Créditos insuficientes';

  @override
  String get notEnoughCreditsYet => 'Créditos ainda insuficientes';

  @override
  String get notEnoughYet => 'Ainda não é suficiente';

  @override
  String get notForSaleForDarkMatter =>
      'Não está à venda: reservado à pesquisa de matéria escura';

  @override
  String get notNow => 'Agora não';

  @override
  String get nothingFound => 'Nada encontrado';

  @override
  String get nothingYet => 'Nada ainda';

  @override
  String get notifications => 'Notificações';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Agora +$p1 % · você tem $p2 de $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 de $p2 concluídos';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 armazenados · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 de $p2 estrelas';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 unidades ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Uma vez por mês, como posicionar um hexágono: a até 100 m de você. Leva 24 horas.';

  @override
  String get oneLevel => '1 nível';

  @override
  String get onePlaceInClass => 'mais uma vaga na turma';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Um supervisor treina na vaga de treinamento; os outros aguardam na fila, que aumenta com os níveis do Campus. Arraste os que aguardam para mudar a ordem e cancele um para receber tudo de volta. Toque aqui para ver os seus.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Um supervisor está em treinamento e os outros aguardam; novos espaços surgem com o nível do Campus. Arraste para reordenar; cancelar quem espera devolve tudo. Não é possível cancelar um treinamento em andamento.';

  @override
  String get onlyLettersAllowed =>
      'Apenas letras, números, espaços e . , [ ] ( ) - são permitidos';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Opacidade';

  @override
  String get opacityPalette => 'Opacidade · paleta';

  @override
  String get openAppSettings => 'Abrir configurações do aplicativo';

  @override
  String get openLocationSettings => 'Abrir configurações de localização';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes é jogado em um mapa real, por isso usa sua localização enquanto o aplicativo está aberto: para mostrar o mapa ao redor e verificar distâncias ao pesquisar, construir ou visitar seu Campus.\n\nSua posição só é enviada ao servidor do jogo nessas ações. Ela nunca é usada para anúncios nem vendida, e não é coletada quando o aplicativo está fechado. Outros jogadores veem apenas os hexágonos e Campi que você coloca, não onde você está.\n\nSaiba mais em Mais › Política de privacidade.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes é jogado no mapa real, então a localização do telefone precisa estar ativada.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes é jogado no mapa real e precisa da sua localização exata enquanto o aplicativo estiver aberto.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes precisa da sua posição exata: hexágonos e pesquisas dependem de onde você realmente está. A localização aproximada pode errar por quilômetros.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Disponível no nível $p1 do Campus';
  }

  @override
  String get openstreetmapContributors => '© colaboradores do OpenStreetMap';

  @override
  String get other => 'Outro';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % de +$p2 % de eficiência';
  }

  @override
  String get overall => 'Geral';

  @override
  String get password => 'Senha';

  @override
  String get perDay => 'Por dia: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 por unidade$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 por unidade incl. $p2% de imposto';
  }

  @override
  String get performance => 'Desempenho';

  @override
  String get pinToBar => 'Fixar na barra';

  @override
  String get pinnedTabsDragToReorder => 'Abas fixadas (arraste para reordenar)';

  @override
  String get placeHere => 'Colocar aqui';

  @override
  String get placeIt => 'Colocar';

  @override
  String get placeOrder => 'Criar ordem';

  @override
  String get placeYourCampus => 'Posicione seu Campus';

  @override
  String get placeYourCampusHere => 'Colocar seu Campus aqui?';

  @override
  String get placeYourCampusOnTheMap =>
      'Coloque seu Campus no mapa primeiro: as fábricas são construídas dentro dele.';

  @override
  String get plants => 'Fábricas';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'As fábricas ficam dentro do Campus e transformam matérias-primas em produtos de maior valor, como madeira em tábuas e depois móveis. Elas precisam de insumos e eletricidade no Armazenamento; produza energia com fazendas solares, eólicas ou usinas.';

  @override
  String get playGamesFailed =>
      'O login do Play Games falhou. Use Entrar com Google.';

  @override
  String get player => 'Jogador';

  @override
  String get playersPaidDailyAverageDashed =>
      'Jogadores pagos (média diária, linha tracejada)';

  @override
  String get pleaseTryAgain => 'Tente novamente.';

  @override
  String get powerSupply => 'Fornecimento elétrico';

  @override
  String get powerSupplyInfo =>
      'A percentagem mostra quanto da eletricidade de que as suas fábricas em funcionamento precisam está a ser produzida agora: 0 % sem energia, 100 % exatamente o suficiente, acima de 100 % mais do que o necessário. Vermelho até 50 %, laranja até 75 %, verde acima.';

  @override
  String get priceHistory => 'Histórico de preços';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get production => 'Produção';

  @override
  String get productionLabel => 'Produção';

  @override
  String get profileSettingsOverflow => 'Perfil, configurações e mais opções';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Comprar jogo completo';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Use Tântalo-180m em pesquisas: cada nível aumenta permanentemente em 1 % toda a produção da sua empresa.';

  @override
  String get quality => 'Qualidade';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · qualidade $p2 %';
  }

  @override
  String get qualityIsLow =>
      'A qualidade é baixa. Confira a pesquisa: cores mais quentes são melhores.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Qualidade $quality % · $lease';
  }

  @override
  String get quantity => 'Quantidade';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Missões são extras: cada uma paga ao terminar e sempre há uma rápida. Elas acabam à meia-noite (UTC) e novas chegam todos os dias. Não afetam sua sequência.';

  @override
  String get queue => 'Fila:';

  @override
  String radiusM(Object p1) {
    return 'Raio: $p1 m';
  }

  @override
  String get rank => 'Classificação';

  @override
  String get rankedByCampusLevel => 'Classificado pelo nível do Campus.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Alcance o nível $p1 do Campus para ver o que vem a seguir';
  }

  @override
  String get recall => 'Retirar';

  @override
  String get removeFromBar => 'Remover da barra';

  @override
  String get removeThisCompanyAndAllIts =>
      'Excluir esta empresa e todos os seus dados';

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
    return 'Renovar todos $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Renovar todos: é possível renovar um arrendamento um dia após a construção ou última renovação (próxima em $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Renovável em $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Renovar redefine o prazo para 90 dias. O preço aumenta conforme os dias usados e atinge o máximo no dia 30: renovar perto do fim dá mais dias pelo mesmo preço.';

  @override
  String get report => 'Denunciar';

  @override
  String get reportThisCompany => 'Denunciar esta empresa';

  @override
  String get research => 'Pesquisa';

  @override
  String get resetToDefault => 'Restaurar padrão';

  @override
  String get resetToDefault2 => 'Restaurar padrão';

  @override
  String get resources => 'Recursos';

  @override
  String get resourcesLabel => 'Recursos';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get retry => 'Tentar novamente';

  @override
  String rewardAmount(Object amount) {
    return 'Recompensa: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Espaço total para $p1 unidades. Eletricidade conta por kWh.';
  }

  @override
  String get salesTax => 'imposto sobre vendas';

  @override
  String get save => 'Salvar';

  @override
  String get score => 'Pontuação';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Pontuação: valor da sua empresa (créditos, armazenamento e todas as construções).';

  @override
  String get seeTheFirstStepsAgain => 'Rever os primeiros passos';

  @override
  String get seeThroughTabBarOnThe => 'Barra de abas transparente no mapa';

  @override
  String get sell => 'Vender';

  @override
  String sellItem(Object item) {
    return 'Vender $item';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get ship => 'Enviar';

  @override
  String get showOlder => 'Mostrar anteriores';

  @override
  String get signInWithGoogle => 'Entrar com Google';

  @override
  String get signInWithPlayGames => 'Entrar com Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Entre com sua conta do Google para jogar. É novo aqui? Depois você escolhe o nome da empresa.';

  @override
  String get skipTutorial => 'Pular tutorial';

  @override
  String get slideToInvest => 'Deslize para investir';

  @override
  String get slideToSurveyTheLandAround =>
      'Deslize para pesquisar o terreno ao redor da mira. O mapa ganha cores: tons mais quentes significam beterraba açucareira de melhor qualidade. Arraste o mapa para explorar.';

  @override
  String get slideToUpgrade => 'Deslize para melhorar';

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
      'Algo deu errado. Toque para recarregar.';

  @override
  String get sortLease => 'Arrendamento';

  @override
  String get sortOutput => 'Produção';

  @override
  String get sortQuality => 'Qualidade';

  @override
  String get staffSupplies => 'Suprimentos da equipe';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Funcionários bem cuidados aumentam a produção de tudo: +$p1 % por necessidade atendida. Uma barra cheia dura $p2 dias e todo o bônus permanece enquanto estiver pelo menos pela metade. Novas necessidades surgem conforme o Campus cresce.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name no nível $level';
  }

  @override
  String get standby => 'EM ESPERA';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 permanece armazenado';
  }

  @override
  String get storage => 'Armazenamento';

  @override
  String get storageIsFullHexesAndPlants =>
      'Armazenamento cheio: hexágonos e fábricas param de adicionar produtos';

  @override
  String get strong => 'Forte';

  @override
  String get subtle => 'Sutil';

  @override
  String get sugarBeet => 'Beterraba açucareira';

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
    return 'supervisores / $p1 designados';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Abastecido: $p1 $p2';
  }

  @override
  String get supplies => 'Suprimentos';

  @override
  String get supply => 'Suprimento';

  @override
  String supplyQty(Object qty) {
    return 'Abastecer $qty';
  }

  @override
  String get surveyFailed => 'Falha na sondagem';

  @override
  String get surveyHeatmap => 'Mapa de calor da pesquisa';

  @override
  String get surveyHere => 'Pesquisar aqui';

  @override
  String get surveySettings => 'Configurações de pesquisa';

  @override
  String surveyTax(Object p1) {
    return 'Taxa de pesquisa: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'As pesquisas são feitas pelo Governo. Ele verifica o avanço da empresa e permite pesquisas maiores conforme ela cresce; curiosamente, usa seu Campus como referência.';

  @override
  String get switchProduct => 'Trocar produto';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Trocar produto (custa uma renovação de arrendamento)';

  @override
  String get switchedOffSwitchItOnTo => 'Desligado. Ligue para funcionar.';

  @override
  String get system => 'Sistema';

  @override
  String get systemBuysAtBid => 'O sistema compra por (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Preço do sistema $p1$p2 (sem ordens de compra acima)';
  }

  @override
  String get systemSellsAtAsk => 'Sistema vende por (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 letras, números, espaços e . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Continuar';

  @override
  String get tRequired => 'Obrigatório';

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
  String get tabLeaderboard => 'Classificação';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabMarket => 'Mercado';

  @override
  String get tabProduction => 'Produção';

  @override
  String get tabRewards => 'Recompensas';

  @override
  String get tabStorage => 'Armazém';

  @override
  String get tabTantalum => 'Tântalo';

  @override
  String get tantalum => 'Tântalo';

  @override
  String get tantalum180m => 'Tântalo-180m';

  @override
  String get tantalumRank => 'Classificação de tântalo';

  @override
  String get tapTheTopBarToOpen => 'Toque na barra superior para abrir Empresa';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Cor do texto';

  @override
  String get thankYouAModeratorWillLook =>
      'Obrigado. Um moderador vai analisar.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'As imagens do Campus e os ícones pequenos foram desenhados para este jogo. As demais imagens são fotos usadas conforme as licenças abaixo (cortadas e redimensionadas). Toque para copiar o link da fonte.';

  @override
  String get theEducationQueue => 'Fila de treinamento';

  @override
  String get theGesturePillOrTheBack =>
      'A barra de gestos ou os botões Voltar/Início. Deslize para cima a partir da borda inferior para usá-los.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'O hexágono é destruído e o terreno fica livre. Você recupera 30 % do arrendamento restante: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'O hexágono está a $p1 m: construa dentro de 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Os hexágonos são liberados para qualquer pessoa construir. Você recebe ꞓ$p1 de volta (30 % do valor restante dos arrendamentos).';
  }

  @override
  String get theLast7DaysTapA =>
      'Os últimos 7 dias. Toque em um lugar para vê-lo no mapa.';

  @override
  String get theMapButtons => 'Botões do mapa';

  @override
  String get theMapShowsUnderTheBottom =>
      'O mapa aparece sob as abas inferiores; outras páginas têm seu próprio fundo';

  @override
  String get theMoreTabHoldsEveryOther =>
      'A aba Mais contém todas as outras páginas e Configurações. Nas Configurações você pode fixar as abas favoritas na barra inferior. Veja este tutorial novamente quando quiser: Mais › Configurações › Jogo › Tutorial.';

  @override
  String get theOneCompanyThatMadeThe =>
      'A empresa que mais produziu. A classificação de tântalo considera o que as empresas investiram em pesquisa.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Soma das pontuações gerais de todas as empresas de um país.';

  @override
  String get theQueueIsFullWaitFor => 'A fila está cheia: aguarde uma vaga';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'O isótopo natural mais raro conhecido: ninguém jamais observou seu decaimento. Seu laboratório de isótopos o produz com tântalo e supercomputadores. Não pode ser vendido, apenas produzido e investido na pesquisa de matéria escura no Campus: cada nível aumenta permanentemente toda a produção em 1 %. A pesquisa abre quando os 500 supervisores chegam ao mestrado (Campus nível 50).';

  @override
  String get theRealWorldIsYourMap =>
      'O mundo real é seu mapa. Você administra uma empresa: encontre bons terrenos, arrende hexágonos e venda o que produzem.\n\nVeja este tutorial novamente quando quiser em Mais › Configurações › Jogo › Tutorial.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Depois deslize para construir.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Esta versão não tem imagens de terceiros.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Esta mudança custa ꞓ$p1 (você tem ꞓ$p2). Cada mudança seguinte custa mais ꞓ$p3.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Isso é o que seus hexágonos produzem. No início é beterraba açucareira: cresce bem em quase todo lugar e qualquer empresa pode usar. Depois você escolhe outros recursos aqui e outras categorias ao lado.';

  @override
  String get thisNeedsPreciseLocation => 'Isso exige localização precisa';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Para alcançar: ꞓ$p1$p2, Armazenamento Central nível $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Você já recebeu a recompensa de hoje. Volte amanhã.';

  @override
  String get todayYouGet => 'Hoje você recebe';

  @override
  String get tooFar => 'Muito longe';

  @override
  String get topBar => 'Barra superior';

  @override
  String topUpdates(Object top) {
    return 'Top $top · atualizado a cada 5 minutos';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Top $p1 · atualizado a cada 5 minutos';
  }

  @override
  String get train => 'Treinar';

  @override
  String get trainASupervisor => 'Treinar um supervisor';

  @override
  String trainingFor(Object p1) {
    return 'Treinamento para $p1';
  }

  @override
  String get trainingSlot => 'Vaga de treinamento:';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get turnOnLocation => 'Ativar localização';

  @override
  String get turnOnPreciseLocation => 'Ativar localização precisa';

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
    return 'Desvincular $p1?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 desvinculado.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Desbloqueado no nível $p1 do Campus';
  }

  @override
  String get unlockFullGame => 'Desbloquear jogo completo';

  @override
  String get unlocks => 'Desbloqueia';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Desbloqueia no Campus $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Até +$p1 % com todas as necessidades atendidas';
  }

  @override
  String get update => 'Atualizar';

  @override
  String get updatedTerms => 'Termos atualizados';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Atualiza imediatamente o mapa de calor atual.';

  @override
  String get upgradeFailed => 'Falha na melhoria';

  @override
  String upgradeToLevel(Object level) {
    return 'Melhorar para o nível $level';
  }

  @override
  String get usePreciseLocation => 'Usar localização precisa';

  @override
  String get outputH => 'Produção / h';

  @override
  String get valueH => 'Valor / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Valor / h: $value sem supervisor';
  }

  @override
  String get view => 'Ver';

  @override
  String get visit => 'Visitar';

  @override
  String get visitDone =>
      'Visita concluída: sua empresa opera a todo vapor nesta semana';

  @override
  String get visitToGetBackTo100 => 'Visite para voltar a 100 %';

  @override
  String get waiting => 'Aguardando';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Aguardando $p1 no Armazenamento Central.';
  }

  @override
  String get waitingForLocation => 'Aguardando sua localização…';

  @override
  String waitingReadyIn(Object p1) {
    return 'Aguardando · pronto em $p1';
  }

  @override
  String get warning => 'AVISO';

  @override
  String get weeklyVisit => 'Visita semanal';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Boas-vindas de volta! A exclusão da sua empresa foi cancelada.';

  @override
  String welcomeName(Object name) {
    return 'Boas-vindas, $name!';
  }

  @override
  String get welcomeToOpenres => 'Boas-vindas ao OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'O que o jogo informa a você';

  @override
  String get whenTheStatusBarShowsThe =>
      'Quando a barra de status aparece, o mapa fica atrás dela em vez de uma faixa sólida.';

  @override
  String get whyAreYouReportingItA =>
      'Por que você está denunciando esta empresa? Um moderador vai analisar, e a empresa não saberá quem denunciou.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Funcionando: usa insumos do Armazenamento Central e devolve os produtos para lá.';

  @override
  String worth(Object p1) {
    return 'Valor $p1';
  }

  @override
  String get you => 'Você';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Você usa mais eletricidade do que produz';

  @override
  String get youCanLinkItAgainLater =>
      'Você pode vincular novamente depois. A empresa precisa manter outra forma de entrar.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Você poderá se mudar novamente em $p1.';
  }

  @override
  String get youGotToday => 'Recebido hoje';

  @override
  String get youHave => 'Você tem';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Você tem $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Você não tem supervisores elegíveis para esta formação';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Você perdeu ontem, mas sua sequência continua ativa. Resgate hoje para mantê-la.';

  @override
  String get youWillPay => 'Você pagará:';

  @override
  String get youWillReceive => 'Você receberá:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Seu Campus permite até $p1 m: 100 m por nível do Campus (5 km no nível 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Seu Campus tem 50 níveis. Cada um custa créditos e materiais do Armazenamento e libera novos recursos e fábricas. Visite-o uma vez por semana a até 200 m: cada semana perdida reduz a produção em 10 %, até o mínimo de 30 %.';

  @override
  String get yourCampusHighest => 'Seu Campus está no nível máximo';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Seu Campus é a sede da sua empresa: 7 hexágonos que evoluem de um acampamento de barracas para um complexo corporativo. Abra o mapa e coloque-o como um hexágono, a até 100 m de você.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Seu Campus é sua base no mapa. Mova o mapa até a mira ficar no local desejado dentro do círculo ao seu redor, depois deslize aqui para colocá-lo.';

  @override
  String get yourCampusMovesToThese72 =>
      'Seu Campus será transferido para estes 7 hexágonos. A mudança leva 24 horas. As fábricas param até terminar; os hexágonos continuam produzindo e você pode cancelar antes de concluir. A próxima mudança poderá acontecer 30 dias após esta terminar.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Seu Campus ocupa estes 7 hexágonos. Você pode movê-lo uma vez por mês.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Sua empresa e todos os dados (Campus, hexágonos, fábricas, armazenamento) serão excluídos em $p1 dias. Entrar durante esse prazo cancela a exclusão. O nome da empresa ficará disponível novamente.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Sua empresa e todos os dados (Campus, hexágonos, fábricas, armazenamento) serão excluídos agora. Isso não pode ser desfeito. O nome da empresa ficará disponível novamente.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Cartão da sua empresa com estatísticas';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'A exclusão da sua empresa já está programada para $p1. Entrar novamente cancela a exclusão.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Sua empresa agora se chama $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Sua empresa será excluída em $p1. Entre antes disso para cancelar.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Seus créditos não aparecem na barra superior nem no mapa';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Seus hexágonos enchem o Armazenamento Central o tempo todo. Toque na beterraba açucareira e venda um pouco. O armazenamento tem uma capacidade total compartilhada por todos os itens e a produção para quando ele está cheio, então melhore-o conforme crescer.';

  @override
  String get yourLocation => 'Sua localização';

  @override
  String get yourPassword => 'Sua senha';

  @override
  String get yourPlants => 'Suas fábricas';

  @override
  String get yours => 'seus';

  @override
  String get zoomIn => 'Aproximar';

  @override
  String get zoomOut => 'Diminuir zoom';

  @override
  String nextVisitWithin(String duration) {
    return 'Próxima visita dentro de $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Necessário: $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: conquistas';
  }

  @override
  String levelsCount(String count) {
    return '$count níveis';
  }

  @override
  String get age => 'Idade';

  @override
  String daysShort(String n) {
    return '$n d';
  }

  @override
  String get overallRank => 'Classificação geral';

  @override
  String get hexesRank => 'Classificação de hexágonos';

  @override
  String qualityShort(String q) {
    return 'Q $q%';
  }

  @override
  String get newUpdateAvailable => 'Nova atualização disponível';

  @override
  String fastestRefreshRate(String hz) {
    return 'Usar a taxa de atualização máxima da tela$hz. Mais suave, mas consome mais bateria.';
  }

  @override
  String newVersionReady(String app) {
    return 'Uma nova versão de $app está disponível no Google Play. Atualize para receber as últimas correções e funções.';
  }

  @override
  String get best => 'melhor';

  @override
  String get thirtyDayBonus => 'Bônus de 30 dias';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Desbloqueia no nível $level do Campus';
  }

  @override
  String get sevenDayBonus => 'Bônus de 7 dias';

  @override
  String get notifOrderFilled => 'Pedido de compra atendido';

  @override
  String get notifEducationDone => 'Treinamento concluído';

  @override
  String get notifLeasesEnding => 'Arrendamentos terminam em até 3 dias';

  @override
  String get notifCampusMoved => 'Campus transferido';

  @override
  String get notifStorageFilling => 'Armazenamento central ficando cheio';

  @override
  String get notifStorageFull => 'Armazenamento central cheio';

  @override
  String get bestPriceOnly => 'Somente o melhor preço';

  @override
  String upToPercentLess(Object pct) {
    return 'Até $pct % menos';
  }

  @override
  String get googleNotSetUpVersion =>
      'O login com Google ainda não foi configurado para esta versão do aplicativo (erro 10).';

  @override
  String get noConnectionGoogle =>
      'Sem conexão com o Google. Verifique sua internet e tente novamente.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Falha no login com Google ($code). Tente novamente.';
  }

  @override
  String get appleSignInFailed =>
      'Falha ao iniciar sessão com a Apple. Tente novamente.';

  @override
  String get signInFailed => 'Falha no login';

  @override
  String get couldNotReachServer =>
      'Servidor inacessível. Verifique sua conexão.';

  @override
  String serverError(String code) {
    return 'Erro do servidor ($code)';
  }

  @override
  String get couldNotDoThat =>
      'Não foi possível realizar a ação. Tente novamente.';

  @override
  String get downToSystemPrice => 'Até o preço do sistema';

  @override
  String get reportReasonInsults =>
      'Insultos, discurso de ódio, palavrões, zombaria, palavras sexualizadas ou propaganda';

  @override
  String get gameAlerts => 'Alertas do jogo';

  @override
  String get solarFarm => 'Parque solar';

  @override
  String get windFarm => 'Parque eólico';

  @override
  String get reasonOffensiveName => 'Nome de empresa ofensivo';

  @override
  String get reasonCheating => 'Trapaça';

  @override
  String get reasonCheatingDetail =>
      'Localização falsa, bots ou várias empresas';

  @override
  String get reasonSomethingElse => 'Outra coisa';

  @override
  String get reasonSomethingElseDetail =>
      'Outra coisa que um moderador deva verificar';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString arrendamentos renovados: 90 dias cada',
      one: '1 arrendamento renovado: 90 dias cada',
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
      other: 'Cancelar $countString arrendamentos',
      one: 'Cancelar 1 arrendamento',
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
      other: '$countString arrendamentos cancelados: $refund devolvidos',
      one: '1 arrendamento cancelado: $refund devolvidos',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Autor desconhecido';

  @override
  String get gpsPrivacyText =>
      'OpenRes é jogado em um mapa real, por isso usa sua localização enquanto o aplicativo está aberto: para mostrar o mapa ao redor e verificar distâncias ao pesquisar, construir ou visitar seu Campus.\n\nSua posição só é enviada ao servidor do jogo nessas ações. Ela nunca é usada para anúncios nem vendida, e não é coletada quando o aplicativo está fechado. Outros jogadores veem apenas os hexágonos e Campi que você coloca, não onde você está.\n\nSaiba mais em Mais › Política de privacidade.';

  @override
  String get noSupervisorBase =>
      'Sem supervisor: este hexágono produz a quantidade base';

  @override
  String get supervisorAppointed => 'Supervisor designado';

  @override
  String get supervisorWentBack => 'O supervisor voltou ao Campus';

  @override
  String get startPlaying => 'Começar a jogar';

  @override
  String get nothingHereYet => 'Nada aqui ainda';

  @override
  String get heatmapClassic => 'Clássico';

  @override
  String get heatmapCold => 'Frio';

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
      'Some o custo de construção e do arrendamento, depois divida por Valor / h: esse é o número de horas para recuperar o investimento. Um arrendamento dura 2.160 horas, portanto tente ficar bem abaixo disso, pois o imposto sobre vendas reduz o lucro.';

  @override
  String get catRawOres => 'Minérios brutos';

  @override
  String get catForestry => 'Silvicultura';

  @override
  String get catAgriculture => 'Agricultura';

  @override
  String get catLivestock => 'Pecuária';

  @override
  String get catFish => 'Peixes';

  @override
  String get catPower => 'Energia';

  @override
  String get groupRawMaterials => 'Matérias-primas';

  @override
  String get groupProducts => 'Produtos';

  @override
  String get groupSpecial => 'Especial';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Veterano';

  @override
  String get achTitleBalance => 'Magnata';

  @override
  String get achTitleValue => 'Recorde de pontos';

  @override
  String get achTitleHexes => 'Proprietário de terras';

  @override
  String get achTitlePlants => 'Industrial';

  @override
  String get achTitleMasters => 'Academia';

  @override
  String get achTitleTantalum => 'Caçador de isótopos';

  @override
  String get achTitleDarkMatter => 'Matéria escura';

  @override
  String get achTitleSurveys => 'Topógrafo';

  @override
  String get achTitleTrader => 'Comerciante';

  @override
  String get achTitleStorage => 'Estoquista';

  @override
  String get achTitleStreak => 'Fiel';

  @override
  String get achDescCampus => 'Alcance o nível do Campus';

  @override
  String get achDescAge => 'Idade da conta';

  @override
  String get achDescBalance => 'Saldo da conta';

  @override
  String get achDescValue => 'Valor da empresa';

  @override
  String get achDescHexes => 'Hexágonos arrendados';

  @override
  String get achDescPlants => 'Total de níveis das fábricas';

  @override
  String get achDescMasters => 'Supervisores com mestrado';

  @override
  String get achDescTantalum => 'Tântalo-180m produzido';

  @override
  String get achDescDarkMatter => 'Nível de pesquisa de matéria escura';

  @override
  String get achDescSurveys => 'Pesquisas governamentais';

  @override
  String get achDescTrader => 'Negociações no mercado';

  @override
  String get achDescStorage => 'Nível do Armazém Central';

  @override
  String get achDescStreak => 'Sequência de recompensas diárias';

  @override
  String get achLabelCampus => 'Nível do Campus';

  @override
  String get achLabelAge => 'Dias';

  @override
  String get achLabelBalance => 'Créditos';

  @override
  String get achLabelValue => 'Valor';

  @override
  String get achLabelHexes => 'Hexágonos';

  @override
  String get achLabelPlants => 'Níveis das fábricas';

  @override
  String get achLabelMasters => 'Mestrados';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Nível de pesquisa';

  @override
  String get achLabelSurveys => 'Pesquisas';

  @override
  String get achLabelTrader => 'Negociações';

  @override
  String get achLabelStorage => 'Nível do armazém';

  @override
  String get achLabelStreak => 'Dias consecutivos';

  @override
  String get achTitleQuests => 'Mestre das tarefas';

  @override
  String get achDescQuests => 'Missões diárias concluídas';

  @override
  String get achLabelQuests => 'Missões';

  @override
  String get achTitleDeliveries => 'Entregador';

  @override
  String get achDescDeliveries => 'Entregas realizadas';

  @override
  String get achLabelDeliveries => 'Entregas';

  @override
  String get achTitleSupplies => 'Zelador';

  @override
  String get achDescSupplies => 'Equipe abastecida, a cada barra cheia';

  @override
  String get achLabelSupplies => 'Barras enchidas';

  @override
  String get achTitleMoves => 'Nômade';

  @override
  String get achDescMoves => 'Mudanças do Campus';

  @override
  String get achLabelMoves => 'Mudanças';

  @override
  String get achTitleBeta => 'Testador do beta fechado';

  @override
  String get achDescBeta => 'Participou do teste fechado';

  @override
  String get achTitleCredits => 'Créditos finais';

  @override
  String get achDescCredits => 'Viu os créditos das imagens';

  @override
  String get achTitleLegal => 'Letras miúdas';

  @override
  String get achDescLegal => 'Leu os termos de uso e a política de privacidade';

  @override
  String get achTitlePolyglot => 'Poliglota';

  @override
  String get achDescPolyglot => 'Jogou em todos os idiomas do jogo';

  @override
  String get achHiddenLabel => 'Conquista oculta';

  @override
  String get achBetaThanks =>
      'Obrigado por jogar no teste fechado e por ajudar a construir o OpenRes!';

  @override
  String get highestLevel => ' (máximo)';

  @override
  String get creditGroupFlags => 'Bandeiras e ícones do aplicativo';

  @override
  String get creditGroupMapData => 'Dados do mapa';

  @override
  String get publicDomain => 'Domínio público';

  @override
  String get durExpired => 'expirado';

  @override
  String durDaysHours(String days, String hours) {
    return '$days dias $hours h';
  }

  @override
  String durDays(String days) {
    return '$days dias';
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
  String get leaseRenewed90 => 'Arrendamento renovado: 90 dias';

  @override
  String buyFromSystemAt(String price) {
    return 'Comprar do sistema por $price';
  }

  @override
  String get creditGroupItems => 'Itens';

  @override
  String get creditGroupPlants => 'Fábricas';

  @override
  String get creditGroupOperations => 'Operações';

  @override
  String get creditGroupLand => 'Terrenos';

  @override
  String get todaysQuests => 'MISSÕES DE HOJE';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done de $total entregues';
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
      other: '$countString vagas de treinamento',
      one: '1 vaga de treinamento',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Treinar um para $name';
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
      other: '$countString abas fixadas',
      one: '1 aba fixada',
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
      other: '$countString arrendamentos vencem em $days dias',
      one: '1 arrendamento vence em $days dias',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count selecionados';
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
  String get iDontAgree => 'Não concordo';

  @override
  String streakAmount(String amount) {
    return ' · Sequência: $amount';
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
      other: 'Arrendar $countString hexágonos novos',
      one: 'Arrendar 1 hexágono novo',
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
      other: 'Fazer $countString levantamentos governamentais',
      one: 'Fazer 1 levantamento governamental',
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
      other: 'Construir ou melhorar $countString fábricas',
      one: 'Construir ou melhorar 1 fábrica',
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
      other: 'Enviar $countString supervisores para treinamento',
      one: 'Enviar 1 supervisor para treinamento',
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
      other: 'Fazer $countString negociações no Mercado',
      one: 'Fazer 1 negociação no Mercado',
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
      other: 'Renovar os arrendamentos de $countString hexágonos',
      one: 'Renovar o arrendamento de 1 hexágono',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Visite seu Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Designar $countString supervisores para hexágonos',
      one: 'Designar 1 supervisor para um hexágono',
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
      other: 'Fazer $countString ordens de compra no Mercado',
      one: 'Fazer uma ordem de compra no Mercado',
    );
    return '$_temp0';
  }

  @override
  String get questExplore =>
      'Faça um levantamento a pelo menos 1 km do seu Campus';

  @override
  String get questPlaceCampus => 'Posicione seu Campus';

  @override
  String surveysDist(String dist) {
    return 'Levantamentos $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campus nível $level alcançado!';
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
      other: ' e $countString livros',
      one: ' e 1 livro',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' por $unit';
  }

  @override
  String get restartForLanguage =>
      'Reinicie o aplicativo para que a alteração de idioma entre em vigor.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get aHexWhoseLeaseRunsOut =>
      'Um hexágono cujo arrendamento expira é perdido. Renovar redefine o prazo para 90 dias.';

  @override
  String get aSupervisorOnAHexMakes2 =>
      'Um supervisor em um hexágono aumenta sua produção, e a educação melhora seu desempenho. Cada nível do Campus traz mais 10 supervisores. A educação exige livros e créditos, e cada etapa depende da anterior.';

  @override
  String get aSupervisorRunsAHexBetter =>
      'Um supervisor melhora a produção de um hexágono: +25 % mesmo sem treinamento, até +200 % com mestrado. Toque em Designar para enviar automaticamente o melhor supervisor disponível.';

  @override
  String get above => 'Acima: ';

  @override
  String get account => 'Conta';

  @override
  String get achievements => 'Conquistas';

  @override
  String achievementsOutOf(Object p1, Object p2) {
    return 'Conquistas: $p1 de $p2';
  }

  @override
  String get active => 'ATIVO';

  @override
  String get activityLog => 'Registro de atividades';

  @override
  String addsOfValuePerHour(Object p1) {
    return 'Adiciona ꞓ$p1 de valor por hora';
  }

  @override
  String addsOfValuePerHourAt(Object p1) {
    return 'Adiciona ꞓ$p1 de valor por hora no nível 1';
  }

  @override
  String get all => 'Todos';

  @override
  String get allLevels => 'Todos os níveis';

  @override
  String get allowLocation => 'Permitir localização';

  @override
  String get allowPreciseLocation => 'Permitir localização precisa';

  @override
  String get alongTheTopTheSatelliteHides =>
      'Na parte superior, o satélite mostra ou oculta as cores da pesquisa, e o hexágono mostra ou oculta hexágonos e Campi. À direita: voltar à sua localização, ampliar e reduzir o zoom. Também é possível ampliar com dois dedos.';

  @override
  String get alreadyHere => 'Já está aqui';

  @override
  String get alwaysPresent => 'Sempre visível';

  @override
  String anHour(Object p1) {
    return 'ꞓ$p1 por hora';
  }

  @override
  String get anotherCompany => 'outra empresa';

  @override
  String get appAppearance => 'Aparência do aplicativo';

  @override
  String get appleIsLinkedOnAnIphone =>
      'A Apple está vinculada em um iPhone. Entre aqui com o Google.';

  @override
  String get appoint => 'Designar';

  @override
  String get appointed => 'Designado';

  @override
  String get atTheBestPrice => 'Pelo melhor preço';

  @override
  String get back => 'Voltar';

  @override
  String get backToHexes => 'Voltar aos hexágonos';

  @override
  String get backgroundColour => 'Cor de fundo';

  @override
  String beforeYouBuildYouSeeThe(Object p1) {
    return 'Antes de construir, você vê a qualidade, o Valor / h, o preço de construção e o arrendamento de 90 dias. $p1';
  }

  @override
  String get beforeYouPlay => 'Antes de jogar';

  @override
  String bestPriceBuys(Object p1, Object p2, Object p3, Object p4) {
    return 'Melhor preço $p1$p2: $p3 compra $p4';
  }

  @override
  String get blackTrueBlackScreensSavesBattery =>
      'Preto: telas totalmente pretas (economiza bateria em telas OLED).';

  @override
  String books(Object p1, Object p2, Object p3) {
    return '$p1 · $p2 livros · $p3';
  }

  @override
  String books2(Object p1) {
    return '+$p1 livros';
  }

  @override
  String booksOnAHex(Object p1, Object p2, Object p3, Object p4) {
    return '$p1 · $p2 livros · $p3 · +$p4 % em um hexágono';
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
  String get buildAPlant => 'Construir fábrica';

  @override
  String get buildFailed => 'Falha na construção';

  @override
  String get buildHere => 'Construir aqui';

  @override
  String get buildYourFirstHex => 'Construa seu primeiro hexágono';

  @override
  String get buildingFailedTheHexIsOut =>
      'Falha na construção: o hexágono está fora do alcance.';

  @override
  String built(Object p1) {
    return '$p1 construído!';
  }

  @override
  String get buyOrder => 'Ordem de compra';

  @override
  String get byTappingIAgreeYouAccept =>
      'Ao tocar em \"Concordo\", você aceita os Termos de uso e a Política de privacidade.';

  @override
  String get campus => 'Campus';

  @override
  String campus2(Object p1) {
    return 'Campus $p1';
  }

  @override
  String campusLevel(Object p1, Object p2) {
    return '$p1 · nível do Campus $p2';
  }

  @override
  String campusLevelNum(Object level) {
    return 'Campus $level';
  }

  @override
  String campusLevelShort(Object lv) {
    return 'Nível $lv';
  }

  @override
  String get campusLevels => 'Níveis do Campus';

  @override
  String get campusMoveStarted24Hours => 'Mudança do Campus iniciada: 24 horas';

  @override
  String campusMovingHere(Object p1) {
    return '$p1 · Campus se mudando para cá';
  }

  @override
  String get campusPlacedWelcomeToOpenres =>
      'Campus colocado. Boas-vindas ao OpenRes!';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelFullRefund => 'Cancelar, reembolso integral';

  @override
  String get cancelLease => 'Cancelar arrendamento?';

  @override
  String get cancelLease2 => 'Cancelar arrendamento';

  @override
  String get cancelMove => 'Cancelar mudança';

  @override
  String cancelledBooksAndBack(Object p1, Object p2) {
    return 'Cancelado: $p1 livros e $p2 devolvidos';
  }

  @override
  String get centralStorage => 'Armazém central';

  @override
  String get centralStorageIsEmptyBuildHexes =>
      'O Armazenamento Central está vazio.\nConstrua hexágonos no mapa para produzir matérias-primas.';

  @override
  String centralStorageLevel(Object p1) {
    return 'Nível do Armazenamento Central $p1';
  }

  @override
  String get changeCompanyName => 'Alterar nome da empresa';

  @override
  String get changeName => 'Alterar nome';

  @override
  String get cheatingNotAllowed => 'Trapaças são proibidas';

  @override
  String get checkYourInternetConnectionAndTry =>
      'Verifique sua conexão com a internet e tente novamente.';

  @override
  String get choosePlace => 'Escolher local';

  @override
  String get claim => 'Resgatar';

  @override
  String get claimOnceADayTheReward2 =>
      'Resgate a recompensa uma vez por dia. Ela aumenta nos dias 7, 14 e 30, com bônus a cada 7º e 30º dia. Um dia perdido é perdoado; dois consecutivos reiniciam a sequência no dia 1.';

  @override
  String get claimTheDailyRewardEveryDay =>
      'Resgate a recompensa diária para manter a sequência: ela aumenta, com bônus a cada 7º e 30º dia. Um dia perdido é perdoado; dois reiniciam a sequência. Abaixo há 3 missões por dia, cada uma paga ao terminar; uma é sempre rápida.';

  @override
  String get claimTodaySReward => 'Resgatar recompensa de hoje';

  @override
  String get clockBatteryAndNotificationIconsSwipe =>
      'Ícones de relógio, bateria e notificações. Deslize para baixo a partir da borda superior para vê-los.';

  @override
  String get close => 'Fechar';

  @override
  String get colorPalette => 'Paleta de cores';

  @override
  String get colorsMapPanelsFullScreen =>
      'Cores · painéis do mapa · tela cheia';

  @override
  String get comeWithin200MOnceA2 =>
      'Aproxime-se a até 200 m do seu Campus uma vez por semana. Cada semana perdida reduz a produção da empresa em 10 % (nunca abaixo de 30 %).';

  @override
  String get comingSoon => 'Em breve!';

  @override
  String get companies => 'Empresas';

  @override
  String get companiesThatBuildWithin30S =>
      'Empresas que constroem com até 30 s de diferença compartilham um hexágono.';

  @override
  String get company => 'Empresa';

  @override
  String get companyName => 'Nome da empresa';

  @override
  String get companyNameCampusLevelAndCredits =>
      'Nome da empresa, nível do Campus e créditos';

  @override
  String get companyNameConnectedAccountsDelete =>
      'Nome da empresa · contas vinculadas · excluir';

  @override
  String get confirm => 'Confirmar';

  @override
  String get connected => 'Conectado';

  @override
  String get connectedAccounts => 'Contas vinculadas';

  @override
  String get connectedTapToUnlink => 'Conectado. Toque para desvincular.';

  @override
  String get copied => 'Copiado';

  @override
  String get couldNotCancel => 'Não foi possível cancelar. Tente novamente.';

  @override
  String get couldNotClaim => 'Não foi possível resgatar';

  @override
  String get couldNotClaimTheRewardTry =>
      'Não foi possível resgatar a recompensa. Tente novamente.';

  @override
  String get couldNotDoThatCheckYour =>
      'Não foi possível realizar a ação. Verifique sua conexão e tente novamente.';

  @override
  String get couldNotGetYourLocation =>
      'Não foi possível obter sua localização';

  @override
  String get couldNotLoad => 'Não foi possível carregar';

  @override
  String get couldNotLoadThePrices => 'Não foi possível carregar os preços';

  @override
  String get couldNotLoadYourPlants =>
      'Não foi possível carregar suas fábricas.';

  @override
  String get couldNotMoveItTryAgain =>
      'Não foi possível mover. Tente novamente.';

  @override
  String get couldNotPlaceIt => 'Não foi possível posicionar';

  @override
  String get couldNotReachTheServer => 'Não foi possível conectar ao servidor.';

  @override
  String get couldNotRenew => 'Não foi possível renovar';

  @override
  String get couldNotSell => 'Não foi possível vender';

  @override
  String get couldNotSendTheReport => 'Não foi possível enviar a denúncia';

  @override
  String get couldNotShipTheGoodsTry =>
      'Não foi possível enviar os produtos. Tente novamente.';

  @override
  String get couldNotSupplyThatTryAgain =>
      'Não foi possível abastecer. Tente novamente.';

  @override
  String get country => 'País';

  @override
  String get create => 'Criar';

  @override
  String get credits => 'Créditos';

  @override
  String get currentPassword => 'Senha atual';

  @override
  String dLeft(Object p1) {
    return 'Restam $p1 d';
  }

  @override
  String get dailyReward => 'Recompensa diária';

  @override
  String get darkMatter => 'Matéria escura';

  @override
  String get darker => 'Mais escuro';

  @override
  String day(Object p1) {
    return 'Dia $p1';
  }

  @override
  String dayAdded(Object p1, Object p2) {
    return 'Dia $p1: ꞓ$p2 adicionados';
  }

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String deliver(Object p1, Object p2) {
    return 'Entregar $p1 $p2';
  }

  @override
  String deliveredAmount(Object amount) {
    return 'Entregue: $amount';
  }

  @override
  String get deliveryQuests => 'MISSÕES DE ENTREGA';

  @override
  String deliveryQuestsOpenAtCampusLevel(Object p1) {
    return 'Missões de entrega desbloqueadas no nível $p1 do Campus';
  }

  @override
  String get display => 'Exibição';

  @override
  String get dragTheMapUntilTheCrosshair =>
      'Arraste o mapa até que a mira esteja sobre um ponto promissor dentro do círculo ao seu redor. O botão se ativa quando o hexágono está ao alcance: toque nele.';

  @override
  String get dueNow => 'Prazo agora';

  @override
  String get eachKindCanBeSwitchedOff =>
      'Cada tipo pode ser desativado e limitado por dia (ou Ilimitado).';

  @override
  String get editMyOrder => 'Editar minha ordem';

  @override
  String get educationLabel => 'Formação';

  @override
  String get educationQueue => 'Fila de formação';

  @override
  String get efficiency => 'Eficiência';

  @override
  String efficiency2(Object p1) {
    return '+$p1 % de eficiência';
  }

  @override
  String get empty => 'Vazio';

  @override
  String get enableNotifications => 'Ativar notificações';

  @override
  String get enterCompanyName => 'Digite o nome da sua empresa';

  @override
  String get enterPassword => 'Digite uma senha';

  @override
  String errorWith(Object error) {
    return 'Erro: $error';
  }

  @override
  String get eventTypes => 'Tipos de eventos';

  @override
  String get everyCampusLevelGives10Supervisors =>
      'Cada nível do Campus concede 10 supervisores. Envie um para um curso usando seus livros: toque em Treinar. Etapas mais altas dão bônus maiores. Um supervisor em treinamento continua trabalhando no hexágono no nível antigo e recebe o novo bônus quando termina. Designar sempre envia o melhor supervisor livre, então retire e designe novamente quem acabou de concluir o treinamento.';

  @override
  String get everyoneHasTheHighestEducation =>
      'Todos atingiram o nível máximo de formação.';

  @override
  String get everyoneQueued =>
      'Todos os supervisores aptos ao treinamento já estão na fila';

  @override
  String get everythingACompanyMakesInAn =>
      'Tudo o que uma empresa produz por hora (hexágonos e fábricas), avaliado pelos preços de mercado.';

  @override
  String get everythingYouLeaseIsHereA =>
      'Tudo o que você arrenda está aqui. Um arrendamento dura 90 dias: renove a tempo ou perderá o hexágono. Novos hexágonos são baratos no início e atingem o preço total no nível 10 do Campus; construa bastante cedo.\n\nUm supervisor aumenta a produção de um hexágono: +25 % sem treinamento, até +200 % com mestrado. Toque na beterraba açucareira para designar um.';

  @override
  String get findAPictureOrAuthor => 'Buscar imagem ou autor';

  @override
  String get findAnItem => 'Buscar item';

  @override
  String get findTheBestSpot => 'Encontre o melhor local';

  @override
  String get findingYou => 'Localizando você';

  @override
  String get finishedANewQuestComesTomorrow =>
      'Concluído. Uma nova missão chega amanhã.';

  @override
  String get firstChangeFreeThenCredits =>
      'Primeira alteração grátis, depois custa créditos';

  @override
  String get firstNameChangeFree => 'A primeira alteração de nome é grátis.';

  @override
  String get frameRateGps => 'Taxa de quadros · GPS';

  @override
  String get freePlace => 'Espaço livre';

  @override
  String get freeStartATrainingOnThe =>
      'Livre: inicie um treinamento na página do Campus';

  @override
  String get full => 'Cheio';

  @override
  String get fullGame => 'Jogo completo';

  @override
  String fullGameBenefit(Object free, Object full) {
    return 'Tenha até $full hexágonos em vez de $free e faça o campus crescer além do nível 5 até o nível 50.';
  }

  @override
  String fullGameBuy(Object price) {
    return 'Desbloquear por $price';
  }

  @override
  String get fullGameFreeCode =>
      'Não pode pagar agora? Escreva para support@vrabac.eu e enviaremos um código gratuito para a loja.';

  @override
  String get fullGamePending =>
      'O pagamento ainda não terminou. O jogo é desbloqueado assim que terminar.';

  @override
  String get fullGameRestore => 'Restaurar compra';

  @override
  String get fullGameSupport =>
      'Desenvolver e manter o jogo custa dinheiro. Apoie o jogo e desbloqueie o jogo completo: esta única compra nos mantém funcionando. Obrigado!';

  @override
  String get fullGameThanks =>
      'Você tem o jogo completo. Obrigado por apoiar o OpenRes!';

  @override
  String get fullGameUnavailable =>
      'A loja não está disponível agora. Tente mais tarde.';

  @override
  String get fullScreen => 'Tela cheia';

  @override
  String get game => 'Jogo';

  @override
  String get goodsComeFromCentralStorageAny2 =>
      'Os produtos vêm do Armazenamento Central. Qualquer produto que atenda à necessidade preenche a barra conforme seu valor; o excedente permanece armazenado.';

  @override
  String get gps => 'GPS';

  @override
  String get gpsEmulatorWarning =>
      'Foi detectado um emulador de GPS ou falsificador de localização.\n\nDesative-o para abrir o jogo novamente.';

  @override
  String get gpsRefreshInterval => 'Intervalo de atualização do GPS';

  @override
  String get grossProfitH => 'Lucro bruto / h';

  @override
  String get hexesLeased => 'Hexágonos arrendados';

  @override
  String hLeft(Object p1) {
    return 'Restam $p1 h';
  }

  @override
  String hMin(Object p1, Object p2) {
    return '$p1 h $p2 min';
  }

  @override
  String get heatmap => 'Mapa de calor';

  @override
  String get hereYouBuyWhatYouNeed =>
      'Aqui você compra o que precisa e vende o que produz. Compras não pagam imposto; vendedores pagam de 5 a 25 % de imposto sobre vendas, menor para produtos fabricados por poucas empresas. Você também pode criar ordens de compra e deixar outras empresas venderem para você.\n\nSupervisores aprendem com livros. Toque em Livros para comprar alguns.';

  @override
  String get hexNotFound => 'Hexágono não encontrado';

  @override
  String get hexes => 'Hexágonos';

  @override
  String get hexesAndCampuses => 'Hexágonos e campus';

  @override
  String get hexesOnThisSpot => 'Hexágonos neste local';

  @override
  String get hidden => 'Oculto';

  @override
  String get hiddenYourCreditsShowInThe =>
      'Oculto: seus créditos aparecem no meio dos botões do mapa';

  @override
  String get hideBalance => 'Ocultar saldo';

  @override
  String get hideNavigationBar => 'Ocultar barra de navegação';

  @override
  String get hideStatusBar => 'Ocultar barra de status';

  @override
  String get hold5SToDelete => 'Segure por 5 s para excluir';

  @override
  String get holdToSelect => 'Segure para selecionar';

  @override
  String get howOftenThePhoneReadsYour =>
      'Frequência com que o telefone lê sua localização (GPS, Wi-Fi, torres de celular e sensores de movimento combinados, como Google Maps). 1 s oferece mais precisão e consome mais bateria; intervalos maiores economizam energia, e o ponto continua se movendo suavemente entre leituras. O GPS não é usado com o aplicativo em segundo plano. Para melhorar a precisão, mantenha a Precisão de Localização do Google e a busca por Wi-Fi ativadas.';

  @override
  String get howSeeThroughThePanelsOver =>
      'Transparência dos painéis sobre o mapa (botões de pesquisa, seleção de recursos e barra superior). Em 100 %, os painéis ficam iguais à barra de navegação inferior.';

  @override
  String get howSupervisorsWork => 'Como funcionam os supervisores';

  @override
  String get iAgree => 'Concordo';

  @override
  String get iconSymbolColour => 'Cor dos ícones e símbolos';

  @override
  String get iconsButtonsSlidersAndHighlights =>
      'Ícones, botões, controles deslizantes e destaques.';

  @override
  String get idle => 'INATIVO';

  @override
  String get imageCredits => 'Créditos das imagens';

  @override
  String inH(Object p1) {
    return 'Em $p1 h';
  }

  @override
  String get inResearch => 'Em pesquisa';

  @override
  String get inTheAppSSettingsOpen =>
      'Nas configurações do aplicativo, abra Permissões, Localização, selecione Permitir somente durante o uso e ative Usar localização precisa.';

  @override
  String get inTraining => 'Em treinamento';

  @override
  String inTraining2(Object p1) {
    return 'Em treinamento · $p1';
  }

  @override
  String get interface => 'Interface';

  @override
  String get intlWaters => 'Águas internacionais';

  @override
  String get isItWorthIt => 'Vale a pena?';

  @override
  String itemOfAnotherCompany(Object item) {
    return '$item de outra empresa';
  }

  @override
  String itemOpOfAnotherCompany(Object item, Object op) {
    return '$item · $op de outra empresa';
  }

  @override
  String get keepIt => 'Manter';

  @override
  String get kwhMakingH => 'kWh produzidos / h';

  @override
  String get kwhUsingH => 'kWh consumidos / h';

  @override
  String get language => 'Idioma';

  @override
  String get languageDevice => 'Idioma do dispositivo';

  @override
  String get later => 'Mais tarde';

  @override
  String get laterWithABiggerCampus => 'Mais tarde, com um Campus maior';

  @override
  String leaseExpiresIn(Object p1) {
    return 'Arrendamento termina em: $p1';
  }

  @override
  String get leaseNinetyRenew => 'Arrendamento de 90 dias, renovar';

  @override
  String level(Object p1) {
    return 'Nível $p1';
  }

  @override
  String levelOfTotal(Object lv, Object total) {
    return 'Nível $lv / $total';
  }

  @override
  String levelShort(Object level) {
    return 'Nv. $level';
  }

  @override
  String get lighter => 'Mais claro';

  @override
  String get linkAppleAccount => 'Vincule sua conta Apple em um iPhone';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get linkGoogleAccount => 'Vincule sua conta Google';

  @override
  String get linkedYouCanSignInWith =>
      'Vinculado: agora você pode entrar com esta conta.';

  @override
  String get linkingDidNotWorkPleaseTry =>
      'Não foi possível vincular. Tente novamente.';

  @override
  String get location => 'Localização';

  @override
  String get logABuyer => 'um comprador';

  @override
  String logBought(Object cost, Object name, Object qty) {
    return 'Comprou $qty $name por $cost';
  }

  @override
  String logBoughtFrom(Object cost, Object name, Object qty, Object seller) {
    return 'Comprou $qty $name de $seller por $cost';
  }

  @override
  String logBuiltHex(Object cost, Object name, Object quality) {
    return 'Construiu um hexágono de $name (qualidade $quality) por $cost';
  }

  @override
  String get logCampusMove => 'Mudança do Campus iniciada';

  @override
  String get logCampusMoveCancelled => 'Mudança do Campus cancelada';

  @override
  String get logCampusMoved => 'Campus transferido';

  @override
  String get logCampusPlaced => 'Campus posicionado';

  @override
  String logCampusUpgrade(Object cost, Object level) {
    return 'Campus melhorado para o nível $level por $cost';
  }

  @override
  String get logCampusVisit => 'Campus visitado';

  @override
  String logDailyReward(Object credits, Object day) {
    return 'Recompensa diária, dia $day: $credits';
  }

  @override
  String logDarkMatter(Object level) {
    return 'Pesquisa de matéria escura nível $level';
  }

  @override
  String logEducation(Object books, Object cost, Object step) {
    return 'Um supervisor iniciou $step ($cost, $books livros)';
  }

  @override
  String logGaveUpHex(Object name, Object refund) {
    return 'Abandonou um hexágono de $name ($refund reembolsados)';
  }

  @override
  String logGaveUpHexes(Object n, Object refund) {
    return 'Abandonou $n hexágonos ($refund reembolsados)';
  }

  @override
  String get logIn => 'Entrar';

  @override
  String get logOut => 'Sair';

  @override
  String logPlantFirst(Object cost, Object name) {
    return 'Construiu $name por $cost';
  }

  @override
  String logPlantLevel(Object cost, Object level, Object name) {
    return 'Melhorou $name para o nível $level por $cost';
  }

  @override
  String logRename(Object name) {
    return 'Empresa renomeada para $name';
  }

  @override
  String logRenewedHex(Object cost, Object name) {
    return 'Renovou o arrendamento de um hexágono de $name por $cost';
  }

  @override
  String logRenewedLeases(Object cost, Object n) {
    return 'Renovou $n arrendamentos por $cost';
  }

  @override
  String logSold(Object credits, Object name, Object qty, Object unit) {
    return 'Vendeu $qty$unit de $name por $credits';
  }

  @override
  String logSoldTo(Object buyer, Object earned, Object name, Object qty) {
    return 'Vendeu $qty de $name para $buyer por $earned';
  }

  @override
  String logStorageUpgrade(Object cost, Object level) {
    return 'Armazém central melhorado para o nível $level por $cost';
  }

  @override
  String logSurvey(Object cost, Object radius) {
    return 'Pesquisa governamental, $radius m, por $cost';
  }

  @override
  String logSwitchedHex(Object cost, Object name, Object quality) {
    return 'Alterou um hexágono para $name (qualidade $quality) por $cost';
  }

  @override
  String get logToday => 'Hoje';

  @override
  String get logYesterday => 'Ontem';

  @override
  String get look => 'Aparência';

  @override
  String lv(Object p1) {
    return 'Nv. $p1';
  }

  @override
  String get makeTheGoodsInYourPlants2 =>
      'Produza os itens em suas fábricas ou compre no Mercado, depois envie do Armazenamento Central. Uma entrega paga de 10 a 50 % mais que o valor dos produtos. Uma nova missão aparece no dia seguinte à conclusão.';

  @override
  String get makesHour => 'Produção / hora';

  @override
  String get mapBehindTheStatusBar => 'Mapa atrás da barra de status';

  @override
  String get mapPanels => 'Painéis do mapa';

  @override
  String get market => 'Mercado';

  @override
  String get marketAboveAsk => 'Acima do preço ASK do sistema.';

  @override
  String marketAuthorization(Object amount) {
    return 'Autorização: $amount';
  }

  @override
  String get marketAuthorizationLabel => 'Autorização:';

  @override
  String get marketBackToMarket => 'Voltar ao Mercado';

  @override
  String get marketBelowBid => 'Abaixo do preço BID do sistema.';

  @override
  String get marketBuyFromSystem => 'Comprar do sistema';

  @override
  String get marketBuyOrderPlaced => 'Ordem de compra criada';

  @override
  String get marketBuyOrderUpdated => 'Ordem de compra atualizada';

  @override
  String get marketBuyOrders => 'Ordens de compra';

  @override
  String get marketEditBuyOrder => 'Editar ordem de compra';

  @override
  String get marketEscrowNote =>
      'A autorização reserva esse valor para executar a ordem de mercado, como uma garantia. A quantidade não executada é reembolsada ao cancelar ou após 2 dias. Alterar o preço coloca a ordem atrás das mais antigas no mesmo preço.';

  @override
  String get marketNoBuyOrders => 'Ainda não há ordens de compra de jogadores.';

  @override
  String get marketNoneInStorage => 'Nada no estoque';

  @override
  String get marketNoneToSell => 'Você não tem nada para vender.';

  @override
  String get marketNotEnoughCreditsOrRoom =>
      'Créditos ou espaço insuficientes no Armazém central.';

  @override
  String get marketNothingToSell => 'Nada para vender';

  @override
  String get marketOrderCancelled => 'Ordem cancelada, créditos devolvidos';

  @override
  String get marketOrderFailed => 'A ordem não foi concluída. Tente novamente.';

  @override
  String get marketPlaceBuyOrder => 'Criar ordem de compra';

  @override
  String get marketPlayerPays => 'um jogador paga';

  @override
  String get marketPricePerUnit => 'Preço por unidade';

  @override
  String marketQuantity(Object qty) {
    return 'Quantidade: $qty';
  }

  @override
  String get marketSalesTax => 'Imposto sobre vendas';

  @override
  String marketSellUpTo(Object amount) {
    return 'Vender · até $amount';
  }

  @override
  String get marketSellingFills =>
      'A venda atende primeiro às melhores ordens, depois ao sistema. O vendedor paga imposto sobre vendas; a compra é isenta. Com preços iguais, a ordem mais antiga é atendida primeiro.';

  @override
  String get marketSortAtoZ => 'De A a Z';

  @override
  String get marketSortLowestTax => 'Menor imposto';

  @override
  String get marketSortYouOwn => 'Você possui';

  @override
  String get marketSystemPays => 'o sistema paga';

  @override
  String marketTaxNote(Object maxPct, Object minPct) {
    return 'Vendedores pagam imposto sobre vendas de $minPct a $maxPct %, menor para itens produzidos por poucas empresas. Comprar é isento.';
  }

  @override
  String get marketTaxShort => 'imposto';

  @override
  String get marketTheSystem => 'O sistema';

  @override
  String get marketTutBuyBody =>
      'O sistema sempre vende por este preço, e a compra é isenta. Toque aqui e compre os 10 livros necessários para seu primeiro Curso.';

  @override
  String marketYouHave(Object amount) {
    return 'Você tem $amount';
  }

  @override
  String marketYouHaveRoom(Object owned, Object space, Object unit) {
    return 'Você tem $owned · espaço para $space$unit';
  }

  @override
  String marketYourBuyOrder(Object price, Object qty) {
    return 'Sua ordem de compra: $qty por $price';
  }

  @override
  String get marketYourBuyOrders => 'Suas ordens de compra';

  @override
  String get masterOnOffForAllGame =>
      'Controle geral de todos os alertas do jogo';

  @override
  String maximumHelper(Object max) {
    return 'Máximo: $max';
  }

  @override
  String memberSince(Object p1) {
    return 'Membro desde $p1';
  }

  @override
  String minLeft(Object p1) {
    return 'Restam $p1 min';
  }

  @override
  String get more => 'Mais';

  @override
  String get moreOverflow => 'Mais / extras';

  @override
  String moreWaiting(Object p1) {
    return 'Mais $p1 aguardando';
  }

  @override
  String moreWith(Object p1, Object p2) {
    return '+$p1 % a mais com $p2';
  }

  @override
  String get mostEverMade => 'Maior produção já registrada';

  @override
  String get moveHere => 'Mover para cá';

  @override
  String get moveYourCampus => 'Mover seu Campus';

  @override
  String get moveYourCampusHere => 'Mover seu Campus para cá?';

  @override
  String movedInYourPlantsPauseUntil(Object p1) {
    return 'Mudança concluída em $p1. Suas fábricas param até lá.';
  }

  @override
  String get myCountry => 'Meu país';

  @override
  String get myLocation => 'Minha localização';

  @override
  String get nameMustBe20CharactersOr =>
      'O nome deve ter no máximo 20 caracteres';

  @override
  String get nameYourCompany => 'Dê um nome à sua empresa';

  @override
  String needsBooksYouHave(Object p1, Object p2) {
    return 'Precisa de $p1 livros, você tem $p2';
  }

  @override
  String needsCredits(Object amount) {
    return 'Precisa de $amount';
  }

  @override
  String get netProfitH => 'Lucro líquido / h';

  @override
  String get newCompanyName => 'Novo nome da empresa';

  @override
  String get next => 'Próximo';

  @override
  String nextBonusOnDay(Object p1) {
    return 'Próximo bônus no dia $p1';
  }

  @override
  String get nextLevel => 'Próximo nível';

  @override
  String noAtThisSpot(Object p1) {
    return 'Não há $p1 neste local.';
  }

  @override
  String get noCampusYet => 'Nenhum Campus ainda';

  @override
  String get noFpsLimit => 'Sem limite de FPS';

  @override
  String get noHexesLeftHere => 'Não há hexágonos livres aqui.';

  @override
  String get noHexesYetSurveyOnThe =>
      'Você ainda não tem hexágonos. Faça uma pesquisa no mapa e construa onde as cores forem mais quentes.';

  @override
  String get noLocationYet => 'Sem localização ainda';

  @override
  String get noOneHasMadeAnyYet =>
      'Ninguém produziu nenhum ainda. Seja o primeiro.';

  @override
  String get noPriceData => 'Sem dados de preços';

  @override
  String get noQuestsRightNow => 'Nenhuma missão no momento';

  @override
  String get noSupervisor => 'Sem supervisor';

  @override
  String get noTabsPinnedAllAppearIn =>
      'Nenhuma aba fixada: todas aparecem em Mais';

  @override
  String get notAvailable => 'N/D';

  @override
  String get notEnoughCredits => 'Créditos insuficientes';

  @override
  String get notEnoughCreditsYet => 'Créditos ainda insuficientes';

  @override
  String get notEnoughYet => 'Ainda não é suficiente';

  @override
  String get notForSaleForDarkMatter =>
      'Não está à venda: reservado à pesquisa de matéria escura';

  @override
  String get notNow => 'Agora não';

  @override
  String get nothingFound => 'Nada encontrado';

  @override
  String get nothingYet => 'Nada ainda';

  @override
  String get notifications => 'Notificações';

  @override
  String nowYouHaveOf(Object p1, Object p2, Object p3) {
    return 'Agora +$p1 % · você tem $p2 de $p3';
  }

  @override
  String ofDone(Object p1, Object p2) {
    return '$p1 de $p2 concluídos';
  }

  @override
  String ofInStorage(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 armazenados · $p3';
  }

  @override
  String ofStars(Object p1, Object p2) {
    return '$p1 de $p2 estrelas';
  }

  @override
  String ofUnits(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 unidades ($p3 %)';
  }

  @override
  String get onceAMonthLikePlacingA =>
      'Uma vez por mês, como posicionar um hexágono: a até 100 m de você. Leva 24 horas.';

  @override
  String get oneLevel => '1 nível';

  @override
  String get onePlaceInClass => 'mais uma vaga na turma';

  @override
  String get oneSupervisorTrainsInTheTraining =>
      'Um supervisor treina na vaga de treinamento; os outros aguardam na fila, que aumenta com os níveis do Campus. Arraste os que aguardam para mudar a ordem e cancele um para receber tudo de volta. Toque aqui para ver os seus.';

  @override
  String get oneTrainsInTheTrainingSlot2 =>
      'Um supervisor está em treinamento e os outros aguardam; novos espaços surgem com o nível do Campus. Arraste para reordenar; cancelar quem espera devolve tudo. Não é possível cancelar um treinamento em andamento.';

  @override
  String get onlyLettersAllowed =>
      'Apenas letras, números, espaços e . , [ ] ( ) - são permitidos';

  @override
  String opOwnerLine(Object op, Object owner) {
    return '$op · $owner';
  }

  @override
  String get opacity => 'Opacidade';

  @override
  String get opacityPalette => 'Opacidade · paleta';

  @override
  String get openAppSettings => 'Abrir configurações do aplicativo';

  @override
  String get openLocationSettings => 'Abrir configurações de localização';

  @override
  String get openresIsPlayedOnAReal =>
      'OpenRes é jogado em um mapa real, por isso usa sua localização enquanto o aplicativo está aberto: para mostrar o mapa ao redor e verificar distâncias ao pesquisar, construir ou visitar seu Campus.\n\nSua posição só é enviada ao servidor do jogo nessas ações. Ela nunca é usada para anúncios nem vendida, e não é coletada quando o aplicativo está fechado. Outros jogadores veem apenas os hexágonos e Campi que você coloca, não onde você está.\n\nSaiba mais em Mais › Política de privacidade.';

  @override
  String get openresIsPlayedOnTheReal =>
      'OpenRes é jogado no mapa real, então a localização do telefone precisa estar ativada.';

  @override
  String get openresIsPlayedOnTheReal2 =>
      'OpenRes é jogado no mapa real e precisa da sua localização exata enquanto o aplicativo estiver aberto.';

  @override
  String get openresNeedsYourExactPositionHexes =>
      'OpenRes precisa da sua posição exata: hexágonos e pesquisas dependem de onde você realmente está. A localização aproximada pode errar por quilômetros.';

  @override
  String opensAtCampusLevel(Object p1) {
    return 'Disponível no nível $p1 do Campus';
  }

  @override
  String get openstreetmapContributors => '© colaboradores do OpenStreetMap';

  @override
  String get other => 'Outro';

  @override
  String outOfEfficiency(Object p1, Object p2) {
    return '+$p1 % de +$p2 % de eficiência';
  }

  @override
  String get overall => 'Geral';

  @override
  String get password => 'Senha';

  @override
  String get perDay => 'Por dia: ';

  @override
  String perUnit(String p1, String p2) {
    return '$p1 por unidade$p2';
  }

  @override
  String perUnitInclTax(Object p1, Object p2) {
    return '$p1 por unidade incl. $p2% de imposto';
  }

  @override
  String get performance => 'Desempenho';

  @override
  String get pinToBar => 'Fixar na barra';

  @override
  String get pinnedTabsDragToReorder => 'Abas fixadas (arraste para reordenar)';

  @override
  String get placeHere => 'Colocar aqui';

  @override
  String get placeIt => 'Colocar';

  @override
  String get placeOrder => 'Criar ordem';

  @override
  String get placeYourCampus => 'Posicione seu Campus';

  @override
  String get placeYourCampusHere => 'Colocar seu Campus aqui?';

  @override
  String get placeYourCampusOnTheMap =>
      'Coloque seu Campus no mapa primeiro: as fábricas são construídas dentro dele.';

  @override
  String get plants => 'Fábricas';

  @override
  String get plantsSitInsideYourCampusAnd =>
      'As fábricas ficam dentro do Campus e transformam matérias-primas em produtos de maior valor, como madeira em tábuas e depois móveis. Elas precisam de insumos e eletricidade no Armazenamento; produza energia com fazendas solares, eólicas ou usinas.';

  @override
  String get playGamesFailed =>
      'O login do Play Games falhou. Use Entrar com Google.';

  @override
  String get player => 'Jogador';

  @override
  String get playersPaidDailyAverageDashed =>
      'Jogadores pagos (média diária, linha tracejada)';

  @override
  String get pleaseTryAgain => 'Tente novamente.';

  @override
  String get powerSupply => 'Fornecimento elétrico';

  @override
  String get powerSupplyInfo =>
      'A porcentagem mostra quanto da eletricidade que suas fábricas em funcionamento precisam está sendo produzida agora: 0 % sem energia, 100 % exatamente o suficiente, acima de 100 % mais do que o necessário. Vermelho até 50 %, laranja até 75 %, verde acima.';

  @override
  String get priceHistory => 'Histórico de preços';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get production => 'Produção';

  @override
  String get productionLabel => 'Produção';

  @override
  String get profileSettingsOverflow => 'Perfil, configurações e mais opções';

  @override
  String progressOf(Object p1, Object p2, Object p3) {
    return '$p1 de $p2 · $p3';
  }

  @override
  String get providerApple => 'Apple';

  @override
  String get providerGoogle => 'Google';

  @override
  String get purchaseFullGame => 'Comprar jogo completo';

  @override
  String get putTantalum180mIntoResearchEvery =>
      'Use Tântalo-180m em pesquisas: cada nível aumenta permanentemente em 1 % toda a produção da sua empresa.';

  @override
  String get quality => 'Qualidade';

  @override
  String quality2(Object p1, Object p2) {
    return '$p1 · qualidade $p2 %';
  }

  @override
  String get qualityIsLow =>
      'A qualidade é baixa. Confira a pesquisa: cores mais quentes são melhores.';

  @override
  String qualityLease(Object lease, Object quality) {
    return 'Qualidade $quality % · $lease';
  }

  @override
  String get quantity => 'Quantidade';

  @override
  String get questsAreExtraEachOnePays2 =>
      'Missões são extras: cada uma paga ao terminar e sempre há uma rápida. Elas acabam à meia-noite (UTC) e novas chegam todos os dias. Não afetam sua sequência.';

  @override
  String get queue => 'Fila:';

  @override
  String radiusM(Object p1) {
    return 'Raio: $p1 m';
  }

  @override
  String get rank => 'Classificação';

  @override
  String get rankedByCampusLevel => 'Classificado pelo nível do Campus.';

  @override
  String reachCampusLevelToSeeWhat(Object p1) {
    return 'Alcance o nível $p1 do Campus para ver o que vem a seguir';
  }

  @override
  String get recall => 'Retirar';

  @override
  String get removeFromBar => 'Remover da barra';

  @override
  String get removeThisCompanyAndAllIts =>
      'Excluir esta empresa e todos os seus dados';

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
    return 'Renovar todos $p1';
  }

  @override
  String renewAllALeaseCanBe(Object p1) {
    return 'Renovar todos: é possível renovar um arrendamento um dia após a construção ou última renovação (próxima em $p1 h).';
  }

  @override
  String renewableInH(Object p1) {
    return 'Renovável em $p1 h';
  }

  @override
  String get renewingSetsItBackTo902 =>
      'Renovar redefine o prazo para 90 dias. O preço aumenta conforme os dias usados e atinge o máximo no dia 30: renovar perto do fim dá mais dias pelo mesmo preço.';

  @override
  String get report => 'Denunciar';

  @override
  String get reportThisCompany => 'Denunciar esta empresa';

  @override
  String get research => 'Pesquisa';

  @override
  String get resetToDefault => 'Restaurar padrão';

  @override
  String get resetToDefault2 => 'Restaurar padrão';

  @override
  String get resources => 'Recursos';

  @override
  String get resourcesLabel => 'Recursos';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get retry => 'Tentar novamente';

  @override
  String rewardAmount(Object amount) {
    return 'Recompensa: $amount';
  }

  @override
  String roomForUnitsInAllElectricity(Object p1) {
    return 'Espaço total para $p1 unidades. Eletricidade conta por kWh.';
  }

  @override
  String get salesTax => 'imposto sobre vendas';

  @override
  String get save => 'Salvar';

  @override
  String get score => 'Pontuação';

  @override
  String get scoreYourCompanyValueCreditsStorage =>
      'Pontuação: valor da sua empresa (créditos, armazenamento e todas as construções).';

  @override
  String get seeTheFirstStepsAgain => 'Rever os primeiros passos';

  @override
  String get seeThroughTabBarOnThe => 'Barra de abas transparente no mapa';

  @override
  String get sell => 'Vender';

  @override
  String sellItem(Object item) {
    return 'Vender $item';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get ship => 'Enviar';

  @override
  String get showOlder => 'Mostrar anteriores';

  @override
  String get signInWithGoogle => 'Entrar com Google';

  @override
  String get signInWithPlayGames => 'Entrar com Play Games';

  @override
  String get signInWithYourGoogleAccount =>
      'Entre com sua conta do Google para jogar. É novo aqui? Depois você escolhe o nome da empresa.';

  @override
  String get skipTutorial => 'Pular tutorial';

  @override
  String get slideToInvest => 'Deslize para investir';

  @override
  String get slideToSurveyTheLandAround =>
      'Deslize para pesquisar o terreno ao redor da mira. O mapa ganha cores: tons mais quentes significam beterraba açucareira de melhor qualidade. Arraste o mapa para explorar.';

  @override
  String get slideToUpgrade => 'Deslize para melhorar';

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
      'Algo deu errado. Toque para recarregar.';

  @override
  String get sortLease => 'Arrendamento';

  @override
  String get sortOutput => 'Produção';

  @override
  String get sortQuality => 'Qualidade';

  @override
  String get staffSupplies => 'Suprimentos da equipe';

  @override
  String staffWhoAreLookedAfterMake(Object p1, Object p2) {
    return 'Funcionários bem cuidados aumentam a produção de tudo: +$p1 % por necessidade atendida. Uma barra cheia dura $p2 dias e todo o bônus permanece enquanto estiver pelo menos pela metade. Novas necessidades surgem conforme o Campus cresce.';
  }

  @override
  String stageAtLevel(Object level, Object name) {
    return '$name no nível $level';
  }

  @override
  String get standby => 'EM ESPERA';

  @override
  String staysInStorage(Object p1, Object p2) {
    return '$p1$p2 permanece armazenado';
  }

  @override
  String get storage => 'Armazenamento';

  @override
  String get storageIsFullHexesAndPlants =>
      'Armazenamento cheio: hexágonos e fábricas param de adicionar produtos';

  @override
  String get strong => 'Forte';

  @override
  String get subtle => 'Sutil';

  @override
  String get sugarBeet => 'Beterraba açucareira';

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
    return 'supervisores / $p1 designados';
  }

  @override
  String supplied(Object p1, Object p2) {
    return 'Abastecido: $p1 $p2';
  }

  @override
  String get supplies => 'Suprimentos';

  @override
  String get supply => 'Suprimento';

  @override
  String supplyQty(Object qty) {
    return 'Abastecer $qty';
  }

  @override
  String get surveyFailed => 'Falha na sondagem';

  @override
  String get surveyHeatmap => 'Mapa de calor da pesquisa';

  @override
  String get surveyHere => 'Pesquisar aqui';

  @override
  String get surveySettings => 'Configurações de pesquisa';

  @override
  String surveyTax(Object p1) {
    return 'Taxa de pesquisa: ꞓ$p1';
  }

  @override
  String get surveysAreMadeByTheGovernment2 =>
      'As pesquisas são feitas pelo Governo. Ele verifica o avanço da empresa e permite pesquisas maiores conforme ela cresce; curiosamente, usa seu Campus como referência.';

  @override
  String get switchProduct => 'Trocar produto';

  @override
  String get switchProductCostsOneLeaseRenewal =>
      'Trocar produto (custa uma renovação de arrendamento)';

  @override
  String get switchedOffSwitchItOnTo => 'Desligado. Ligue para funcionar.';

  @override
  String get system => 'Sistema';

  @override
  String get systemBuysAtBid => 'O sistema compra por (BID)';

  @override
  String systemPriceNoBuyOrdersAbove(Object p1, Object p2) {
    return 'Preço do sistema $p1$p2 (sem ordens de compra acima)';
  }

  @override
  String get systemSellsAtAsk => 'Sistema vende por (ASK)';

  @override
  String get t30D => '30 d';

  @override
  String get t325LettersDigitsSpacesAnd =>
      '3–25 letras, números, espaços e . , [ ] ( ) -';

  @override
  String get t365D => '365 d';

  @override
  String get t7D => '7 d';

  @override
  String get tContinue => 'Continuar';

  @override
  String get tRequired => 'Obrigatório';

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
  String get tabLeaderboard => 'Classificação';

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabMarket => 'Mercado';

  @override
  String get tabProduction => 'Produção';

  @override
  String get tabRewards => 'Recompensas';

  @override
  String get tabStorage => 'Armazém';

  @override
  String get tabTantalum => 'Tântalo';

  @override
  String get tantalum => 'Tântalo';

  @override
  String get tantalum180m => 'Tântalo-180m';

  @override
  String get tantalumRank => 'Classificação de tântalo';

  @override
  String get tapTheTopBarToOpen => 'Toque na barra superior para abrir Empresa';

  @override
  String get termsOfUse => 'Termos de uso';

  @override
  String text(Object p1) {
    return '$p1 %';
  }

  @override
  String get textColour => 'Cor do texto';

  @override
  String get thankYouAModeratorWillLook =>
      'Obrigado. Um moderador vai analisar.';

  @override
  String get theCampusPicturesAndTheSmall2 =>
      'As imagens do Campus e os ícones pequenos foram desenhados para este jogo. As demais imagens são fotos usadas conforme as licenças abaixo (cortadas e redimensionadas). Toque para copiar o link da fonte.';

  @override
  String get theEducationQueue => 'Fila de treinamento';

  @override
  String get theGesturePillOrTheBack =>
      'A barra de gestos ou os botões Voltar/Início. Deslize para cima a partir da borda inferior para usá-los.';

  @override
  String theHexIsDestroyedAndThe(Object p1) {
    return 'O hexágono é destruído e o terreno fica livre. Você recupera 30 % do arrendamento restante: $p1.';
  }

  @override
  String theHexIsMAwayBuild(Object p1) {
    return 'O hexágono está a $p1 m: construa dentro de 100 m.';
  }

  @override
  String theHexesAreGivenBackAnd(Object p1) {
    return 'Os hexágonos são liberados para qualquer pessoa construir. Você recebe ꞓ$p1 de volta (30 % do valor restante dos arrendamentos).';
  }

  @override
  String get theLast7DaysTapA =>
      'Os últimos 7 dias. Toque em um lugar para vê-lo no mapa.';

  @override
  String get theMapButtons => 'Botões do mapa';

  @override
  String get theMapShowsUnderTheBottom =>
      'O mapa aparece sob as abas inferiores; outras páginas têm seu próprio fundo';

  @override
  String get theMoreTabHoldsEveryOther =>
      'A aba Mais contém todas as outras páginas e Configurações. Nas Configurações você pode fixar as abas favoritas na barra inferior. Veja este tutorial novamente quando quiser: Mais › Configurações › Jogo › Tutorial.';

  @override
  String get theOneCompanyThatMadeThe =>
      'A empresa que mais produziu. A classificação de tântalo considera o que as empresas investiram em pesquisa.';

  @override
  String get theOverallScoresOfEveryCompany =>
      'Soma das pontuações gerais de todas as empresas de um país.';

  @override
  String get theQueueIsFullWaitFor => 'A fila está cheia: aguarde uma vaga';

  @override
  String get theRarestNaturalIsotopeWeKnow2 =>
      'O isótopo natural mais raro conhecido: ninguém jamais observou seu decaimento. Seu laboratório de isótopos o produz com tântalo e supercomputadores. Não pode ser vendido, apenas produzido e investido na pesquisa de matéria escura no Campus: cada nível aumenta permanentemente toda a produção em 1 %. A pesquisa abre quando os 500 supervisores chegam ao mestrado (Campus nível 50).';

  @override
  String get theRealWorldIsYourMap =>
      'O mundo real é seu mapa. Você administra uma empresa: encontre bons terrenos, arrende hexágonos e venda o que produzem.\n\nVeja este tutorial novamente quando quiser em Mais › Configurações › Jogo › Tutorial.';

  @override
  String thenSlideToBuild(Object p1) {
    return '$p1 Depois deslize para construir.';
  }

  @override
  String get thisBuildHasNoThirdParty =>
      'Esta versão não tem imagens de terceiros.';

  @override
  String thisChangeCostsYouHaveEvery(Object p1, Object p2, Object p3) {
    return 'Esta mudança custa ꞓ$p1 (você tem ꞓ$p2). Cada mudança seguinte custa mais ꞓ$p3.';
  }

  @override
  String get thisIsWhatYourHexesProduce =>
      'Isso é o que seus hexágonos produzem. No início é beterraba açucareira: cresce bem em quase todo lugar e qualquer empresa pode usar. Depois você escolhe outros recursos aqui e outras categorias ao lado.';

  @override
  String get thisNeedsPreciseLocation => 'Isso exige localização precisa';

  @override
  String toReachItCentralStorageLevel(Object p1, Object p2, Object p3) {
    return 'Para alcançar: ꞓ$p1$p2, Armazenamento Central nível $p3';
  }

  @override
  String get todaySRewardIsYoursCome =>
      'Você já recebeu a recompensa de hoje. Volte amanhã.';

  @override
  String get todayYouGet => 'Hoje você recebe';

  @override
  String get tooFar => 'Muito longe';

  @override
  String get topBar => 'Barra superior';

  @override
  String topUpdates(Object top) {
    return 'Top $top · atualizado a cada 5 minutos';
  }

  @override
  String topUpdatesEvery5Minutes(Object p1) {
    return 'Top $p1 · atualizado a cada 5 minutos';
  }

  @override
  String get train => 'Treinar';

  @override
  String get trainASupervisor => 'Treinar um supervisor';

  @override
  String trainingFor(Object p1) {
    return 'Treinamento para $p1';
  }

  @override
  String get trainingSlot => 'Vaga de treinamento:';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get turnOnLocation => 'Ativar localização';

  @override
  String get turnOnPreciseLocation => 'Ativar localização precisa';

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
    return 'Desvincular $p1?';
  }

  @override
  String unlinked(Object p1) {
    return '$p1 desvinculado.';
  }

  @override
  String unlockedAtCampusLevel(Object p1) {
    return 'Desbloqueado no nível $p1 do Campus';
  }

  @override
  String get unlockFullGame => 'Desbloquear jogo completo';

  @override
  String get unlocks => 'Desbloqueia';

  @override
  String unlocksAtCampus(Object p1) {
    return 'Desbloqueia no Campus $p1';
  }

  @override
  String upToWithEveryNeedCovered(Object p1) {
    return 'Até +$p1 % com todas as necessidades atendidas';
  }

  @override
  String get update => 'Atualizar';

  @override
  String get updatedTerms => 'Termos atualizados';

  @override
  String get updatesTheCurrentHeatmapImmediately =>
      'Atualiza imediatamente o mapa de calor atual.';

  @override
  String get upgradeFailed => 'Falha na melhoria';

  @override
  String upgradeToLevel(Object level) {
    return 'Melhorar para o nível $level';
  }

  @override
  String get usePreciseLocation => 'Usar localização precisa';

  @override
  String get outputH => 'Produção / h';

  @override
  String get valueH => 'Valor / h';

  @override
  String valuePerHourWithout(Object value) {
    return 'Valor / h: $value sem supervisor';
  }

  @override
  String get view => 'Ver';

  @override
  String get visit => 'Visitar';

  @override
  String get visitDone =>
      'Visita concluída: sua empresa opera a todo vapor nesta semana';

  @override
  String get visitToGetBackTo100 => 'Visite para voltar a 100 %';

  @override
  String get waiting => 'Aguardando';

  @override
  String waitingForInCentralStorage(Object p1) {
    return 'Aguardando $p1 no Armazenamento Central.';
  }

  @override
  String get waitingForLocation => 'Aguardando sua localização…';

  @override
  String waitingReadyIn(Object p1) {
    return 'Aguardando · pronto em $p1';
  }

  @override
  String get warning => 'AVISO';

  @override
  String get weeklyVisit => 'Visita semanal';

  @override
  String get welcomeBackTheDeletionOfYour =>
      'Boas-vindas de volta! A exclusão da sua empresa foi cancelada.';

  @override
  String welcomeName(Object name) {
    return 'Boas-vindas, $name!';
  }

  @override
  String get welcomeToOpenres => 'Boas-vindas ao OpenRes';

  @override
  String get whatTheGameTellsYouAbout => 'O que o jogo informa a você';

  @override
  String get whenTheStatusBarShowsThe =>
      'Quando a barra de status aparece, o mapa fica atrás dela em vez de uma faixa sólida.';

  @override
  String get whyAreYouReportingItA =>
      'Por que você está denunciando esta empresa? Um moderador vai analisar, e a empresa não saberá quem denunciou.';

  @override
  String get workingItTakesItsInputsFrom =>
      'Funcionando: usa insumos do Armazenamento Central e devolve os produtos para lá.';

  @override
  String worth(Object p1) {
    return 'Valor $p1';
  }

  @override
  String get you => 'Você';

  @override
  String get youAreUsingMoreElectricityThan =>
      'Você usa mais eletricidade do que produz';

  @override
  String get youCanLinkItAgainLater =>
      'Você pode vincular novamente depois. A empresa precisa manter outra forma de entrar.';

  @override
  String youCanMoveAgainOn(Object p1) {
    return 'Você poderá se mudar novamente em $p1.';
  }

  @override
  String get youGotToday => 'Recebido hoje';

  @override
  String get youHave => 'Você tem';

  @override
  String youHave2(Object p1, Object p2) {
    return 'Você tem $p1$p2';
  }

  @override
  String get youHaveNoEligibleSupervisorsFor =>
      'Você não tem supervisores elegíveis para esta formação';

  @override
  String get youMissedYesterdayYourStreakIs =>
      'Você perdeu ontem, mas sua sequência continua ativa. Resgate hoje para mantê-la.';

  @override
  String get youWillPay => 'Você pagará:';

  @override
  String get youWillReceive => 'Você receberá:';

  @override
  String yourCampusAllowsUpToM(Object p1) {
    return 'Seu Campus permite até $p1 m: 100 m por nível do Campus (5 km no nível 50).';
  }

  @override
  String get yourCampusHas50LevelsEach =>
      'Seu Campus tem 50 níveis. Cada um custa créditos e materiais do Armazenamento e libera novos recursos e fábricas. Visite-o uma vez por semana a até 200 m: cada semana perdida reduz a produção em 10 %, até o mínimo de 30 %.';

  @override
  String get yourCampusHighest => 'Seu Campus está no nível máximo';

  @override
  String get yourCampusIsYourCompanyS2 =>
      'Seu Campus é a sede da sua empresa: 7 hexágonos que evoluem de um acampamento de barracas para um complexo corporativo. Abra o mapa e coloque-o como um hexágono, a até 100 m de você.';

  @override
  String get yourCampusIsYourHomeOn =>
      'Seu Campus é sua base no mapa. Mova o mapa até a mira ficar no local desejado dentro do círculo ao seu redor, depois deslize aqui para colocá-lo.';

  @override
  String get yourCampusMovesToThese72 =>
      'Seu Campus será transferido para estes 7 hexágonos. A mudança leva 24 horas. As fábricas param até terminar; os hexágonos continuam produzindo e você pode cancelar antes de concluir. A próxima mudança poderá acontecer 30 dias após esta terminar.';

  @override
  String get yourCampusTakesThese7Hexes =>
      'Seu Campus ocupa estes 7 hexágonos. Você pode movê-lo uma vez por mês.';

  @override
  String yourCompanyAndAllItsData(Object p1) {
    return 'Sua empresa e todos os dados (Campus, hexágonos, fábricas, armazenamento) serão excluídos em $p1 dias. Entrar durante esse prazo cancela a exclusão. O nome da empresa ficará disponível novamente.';
  }

  @override
  String get yourCompanyAndAllItsData2 =>
      'Sua empresa e todos os dados (Campus, hexágonos, fábricas, armazenamento) serão excluídos agora. Isso não pode ser desfeito. O nome da empresa ficará disponível novamente.';

  @override
  String get yourCompanyCardWithItsStats =>
      'Cartão da sua empresa com estatísticas';

  @override
  String yourCompanyIsAlreadyScheduledFor(Object p1) {
    return 'A exclusão da sua empresa já está programada para $p1. Entrar novamente cancela a exclusão.';
  }

  @override
  String yourCompanyIsNowCalled(Object p1) {
    return 'Sua empresa agora se chama $p1';
  }

  @override
  String yourCompanyWillBeDeletedOn(Object p1) {
    return 'Sua empresa será excluída em $p1. Entre antes disso para cancelar.';
  }

  @override
  String get yourCreditsAreNotShownOn =>
      'Seus créditos não aparecem na barra superior nem no mapa';

  @override
  String get yourHexesFillCentralStorageAround =>
      'Seus hexágonos enchem o Armazenamento Central o tempo todo. Toque na beterraba açucareira e venda um pouco. O armazenamento tem uma capacidade total compartilhada por todos os itens e a produção para quando ele está cheio, então melhore-o conforme crescer.';

  @override
  String get yourLocation => 'Sua localização';

  @override
  String get yourPassword => 'Sua senha';

  @override
  String get yourPlants => 'Suas fábricas';

  @override
  String get yours => 'seus';

  @override
  String get zoomIn => 'Aproximar';

  @override
  String get zoomOut => 'Diminuir zoom';

  @override
  String nextVisitWithin(String duration) {
    return 'Próxima visita dentro de $duration';
  }

  @override
  String requiredAmount(String amount) {
    return 'Necessário: $amount';
  }

  @override
  String achievementsOf(String name) {
    return '$name: conquistas';
  }

  @override
  String levelsCount(String count) {
    return '$count níveis';
  }

  @override
  String get age => 'Idade';

  @override
  String daysShort(String n) {
    return '$n d';
  }

  @override
  String get overallRank => 'Classificação geral';

  @override
  String get hexesRank => 'Classificação de hexágonos';

  @override
  String qualityShort(String q) {
    return 'Q $q%';
  }

  @override
  String get newUpdateAvailable => 'Nova atualização disponível';

  @override
  String fastestRefreshRate(String hz) {
    return 'Usar a taxa de atualização máxima da tela$hz. Mais suave, mas consome mais bateria.';
  }

  @override
  String newVersionReady(String app) {
    return 'Uma nova versão de $app está disponível no Google Play. Atualize para receber as últimas correções e funções.';
  }

  @override
  String get best => 'melhor';

  @override
  String get thirtyDayBonus => 'Bônus de 30 dias';

  @override
  String unlocksAtCampusLevel(String level) {
    return 'Desbloqueia no nível $level do Campus';
  }

  @override
  String get sevenDayBonus => 'Bônus de 7 dias';

  @override
  String get notifOrderFilled => 'Pedido de compra atendido';

  @override
  String get notifEducationDone => 'Treinamento concluído';

  @override
  String get notifLeasesEnding => 'Arrendamentos terminam em até 3 dias';

  @override
  String get notifCampusMoved => 'Campus transferido';

  @override
  String get notifStorageFilling => 'Armazenamento central ficando cheio';

  @override
  String get notifStorageFull => 'Armazenamento central cheio';

  @override
  String get bestPriceOnly => 'Somente o melhor preço';

  @override
  String upToPercentLess(Object pct) {
    return 'Até $pct % menos';
  }

  @override
  String get googleNotSetUpVersion =>
      'O login com Google ainda não foi configurado para esta versão do aplicativo (erro 10).';

  @override
  String get noConnectionGoogle =>
      'Sem conexão com o Google. Verifique sua internet e tente novamente.';

  @override
  String googleSignInFailedCode(String code) {
    return 'Falha no login com Google ($code). Tente novamente.';
  }

  @override
  String get appleSignInFailed =>
      'Falha ao iniciar sessão com a Apple. Tente novamente.';

  @override
  String get signInFailed => 'Falha no login';

  @override
  String get couldNotReachServer =>
      'Servidor inacessível. Verifique sua conexão.';

  @override
  String serverError(String code) {
    return 'Erro do servidor ($code)';
  }

  @override
  String get couldNotDoThat =>
      'Não foi possível realizar a ação. Tente novamente.';

  @override
  String get downToSystemPrice => 'Até o preço do sistema';

  @override
  String get reportReasonInsults =>
      'Insultos, discurso de ódio, palavrões, zombaria, palavras sexualizadas ou propaganda';

  @override
  String get gameAlerts => 'Alertas do jogo';

  @override
  String get solarFarm => 'Parque solar';

  @override
  String get windFarm => 'Parque eólico';

  @override
  String get reasonOffensiveName => 'Nome de empresa ofensivo';

  @override
  String get reasonCheating => 'Trapaça';

  @override
  String get reasonCheatingDetail =>
      'Localização falsa, bots ou várias empresas';

  @override
  String get reasonSomethingElse => 'Outra coisa';

  @override
  String get reasonSomethingElseDetail =>
      'Outra coisa que um moderador deva verificar';

  @override
  String renewedLeases(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString arrendamentos renovados: 90 dias cada',
      one: '1 arrendamento renovado: 90 dias cada',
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
      other: 'Cancelar $countString arrendamentos',
      one: 'Cancelar 1 arrendamento',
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
      other: '$countString arrendamentos cancelados: $refund devolvidos',
      one: '1 arrendamento cancelado: $refund devolvidos',
    );
    return '$_temp0';
  }

  @override
  String get unknownAuthor => 'Autor desconhecido';

  @override
  String get gpsPrivacyText =>
      'OpenRes é jogado em um mapa real, por isso usa sua localização enquanto o aplicativo está aberto: para mostrar o mapa ao redor e verificar distâncias ao pesquisar, construir ou visitar seu Campus.\n\nSua posição só é enviada ao servidor do jogo nessas ações. Ela nunca é usada para anúncios nem vendida, e não é coletada quando o aplicativo está fechado. Outros jogadores veem apenas os hexágonos e Campi que você coloca, não onde você está.\n\nSaiba mais em Mais › Política de privacidade.';

  @override
  String get noSupervisorBase =>
      'Sem supervisor: este hexágono produz a quantidade base';

  @override
  String get supervisorAppointed => 'Supervisor designado';

  @override
  String get supervisorWentBack => 'O supervisor voltou ao Campus';

  @override
  String get startPlaying => 'Começar a jogar';

  @override
  String get nothingHereYet => 'Nada aqui ainda';

  @override
  String get heatmapClassic => 'Clássico';

  @override
  String get heatmapCold => 'Frio';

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
      'Some o custo de construção e do arrendamento, depois divida por Valor / h: esse é o número de horas para recuperar o investimento. Um arrendamento dura 2.160 horas, portanto tente ficar bem abaixo disso, pois o imposto sobre vendas reduz o lucro.';

  @override
  String get catRawOres => 'Minérios brutos';

  @override
  String get catForestry => 'Silvicultura';

  @override
  String get catAgriculture => 'Agricultura';

  @override
  String get catLivestock => 'Pecuária';

  @override
  String get catFish => 'Peixes';

  @override
  String get catPower => 'Energia';

  @override
  String get groupRawMaterials => 'Matérias-primas';

  @override
  String get groupProducts => 'Produtos';

  @override
  String get groupSpecial => 'Especial';

  @override
  String get achTitleCampus => 'Campus';

  @override
  String get achTitleAge => 'Veterano';

  @override
  String get achTitleBalance => 'Magnata';

  @override
  String get achTitleValue => 'Recorde de pontos';

  @override
  String get achTitleHexes => 'Proprietário de terras';

  @override
  String get achTitlePlants => 'Industrial';

  @override
  String get achTitleMasters => 'Academia';

  @override
  String get achTitleTantalum => 'Caçador de isótopos';

  @override
  String get achTitleDarkMatter => 'Matéria escura';

  @override
  String get achTitleSurveys => 'Topógrafo';

  @override
  String get achTitleTrader => 'Comerciante';

  @override
  String get achTitleStorage => 'Estoquista';

  @override
  String get achTitleStreak => 'Fiel';

  @override
  String get achDescCampus => 'Alcance o nível do Campus';

  @override
  String get achDescAge => 'Idade da conta';

  @override
  String get achDescBalance => 'Saldo da conta';

  @override
  String get achDescValue => 'Valor da empresa';

  @override
  String get achDescHexes => 'Hexágonos arrendados';

  @override
  String get achDescPlants => 'Total de níveis das fábricas';

  @override
  String get achDescMasters => 'Supervisores com mestrado';

  @override
  String get achDescTantalum => 'Tântalo-180m produzido';

  @override
  String get achDescDarkMatter => 'Nível de pesquisa de matéria escura';

  @override
  String get achDescSurveys => 'Pesquisas governamentais';

  @override
  String get achDescTrader => 'Negociações no mercado';

  @override
  String get achDescStorage => 'Nível do Armazém Central';

  @override
  String get achDescStreak => 'Sequência de recompensas diárias';

  @override
  String get achLabelCampus => 'Nível do Campus';

  @override
  String get achLabelAge => 'Dias';

  @override
  String get achLabelBalance => 'Créditos';

  @override
  String get achLabelValue => 'Valor';

  @override
  String get achLabelHexes => 'Hexágonos';

  @override
  String get achLabelPlants => 'Níveis das fábricas';

  @override
  String get achLabelMasters => 'Mestrados';

  @override
  String get achLabelTantalum => 'mg';

  @override
  String get achLabelDarkMatter => 'Nível de pesquisa';

  @override
  String get achLabelSurveys => 'Pesquisas';

  @override
  String get achLabelTrader => 'Negociações';

  @override
  String get achLabelStorage => 'Nível do armazém';

  @override
  String get achLabelStreak => 'Dias consecutivos';

  @override
  String get achTitleQuests => 'Mestre das tarefas';

  @override
  String get achDescQuests => 'Missões diárias concluídas';

  @override
  String get achLabelQuests => 'Missões';

  @override
  String get achTitleDeliveries => 'Entregador';

  @override
  String get achDescDeliveries => 'Entregas realizadas';

  @override
  String get achLabelDeliveries => 'Entregas';

  @override
  String get achTitleSupplies => 'Zelador';

  @override
  String get achDescSupplies => 'Equipe abastecida, a cada barra cheia';

  @override
  String get achLabelSupplies => 'Barras enchidas';

  @override
  String get achTitleMoves => 'Nômade';

  @override
  String get achDescMoves => 'Mudanças do Campus';

  @override
  String get achLabelMoves => 'Mudanças';

  @override
  String get achTitleBeta => 'Testador do beta fechado';

  @override
  String get achDescBeta => 'Participou do teste fechado';

  @override
  String get achTitleCredits => 'Créditos finais';

  @override
  String get achDescCredits => 'Viu os créditos das imagens';

  @override
  String get achTitleLegal => 'Letras miúdas';

  @override
  String get achDescLegal => 'Leu os termos de uso e a política de privacidade';

  @override
  String get achTitlePolyglot => 'Poliglota';

  @override
  String get achDescPolyglot => 'Jogou em todos os idiomas do jogo';

  @override
  String get achHiddenLabel => 'Conquista oculta';

  @override
  String get achBetaThanks =>
      'Obrigado por jogar no teste fechado e por ajudar a construir o OpenRes!';

  @override
  String get highestLevel => ' (máximo)';

  @override
  String get creditGroupFlags => 'Bandeiras e ícones do aplicativo';

  @override
  String get creditGroupMapData => 'Dados do mapa';

  @override
  String get publicDomain => 'Domínio público';

  @override
  String get durExpired => 'expirado';

  @override
  String durDaysHours(String days, String hours) {
    return '$days dias $hours h';
  }

  @override
  String durDays(String days) {
    return '$days dias';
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
  String get leaseRenewed90 => 'Arrendamento renovado: 90 dias';

  @override
  String buyFromSystemAt(String price) {
    return 'Comprar do sistema por $price';
  }

  @override
  String get creditGroupItems => 'Itens';

  @override
  String get creditGroupPlants => 'Fábricas';

  @override
  String get creditGroupOperations => 'Operações';

  @override
  String get creditGroupLand => 'Terrenos';

  @override
  String get todaysQuests => 'MISSÕES DE HOJE';

  @override
  String deliveredOfCount(String done, String total) {
    return '$done de $total entregues';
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
      other: '$countString vagas de treinamento',
      one: '1 vaga de treinamento',
    );
    return '$_temp0';
  }

  @override
  String trainOneFor(String name) {
    return 'Treinar um para $name';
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
      other: '$countString abas fixadas',
      one: '1 aba fixada',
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
      other: '$countString arrendamentos vencem em $days dias',
      one: '1 arrendamento vence em $days dias',
    );
    return '$_temp0';
  }

  @override
  String chosenCount(String count) {
    return '$count selecionados';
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
  String get iDontAgree => 'Não concordo';

  @override
  String streakAmount(String amount) {
    return ' · Sequência: $amount';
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
      other: 'Arrendar $countString hexágonos novos',
      one: 'Arrendar 1 hexágono novo',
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
      other: 'Fazer $countString levantamentos governamentais',
      one: 'Fazer 1 levantamento governamental',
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
      other: 'Construir ou melhorar $countString fábricas',
      one: 'Construir ou melhorar 1 fábrica',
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
      other: 'Enviar $countString supervisores para treinamento',
      one: 'Enviar 1 supervisor para treinamento',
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
      other: 'Fazer $countString negociações no Mercado',
      one: 'Fazer 1 negociação no Mercado',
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
      other: 'Renovar os arrendamentos de $countString hexágonos',
      one: 'Renovar o arrendamento de 1 hexágono',
    );
    return '$_temp0';
  }

  @override
  String get questVisit => 'Visite seu Campus';

  @override
  String questAppoint(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Designar $countString supervisores para hexágonos',
      one: 'Designar 1 supervisor para um hexágono',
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
      other: 'Fazer $countString ordens de compra no Mercado',
      one: 'Fazer uma ordem de compra no Mercado',
    );
    return '$_temp0';
  }

  @override
  String get questExplore =>
      'Faça um levantamento a pelo menos 1 km do seu Campus';

  @override
  String get questPlaceCampus => 'Posicione seu Campus';

  @override
  String surveysDist(String dist) {
    return 'Levantamentos $dist';
  }

  @override
  String campusLevelReached(String level) {
    return 'Campus nível $level alcançado!';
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
      other: ' e $countString livros',
      one: ' e 1 livro',
    );
    return '$_temp0';
  }

  @override
  String perUnitSuffix(String unit) {
    return ' por $unit';
  }

  @override
  String get restartForLanguage =>
      'Reinicie o aplicativo para que a alteração de idioma entre em vigor.';

  @override
  String get legalYourLanguage => 'Your language';

  @override
  String get legalEnglish => 'English';

  @override
  String get legalEnglishNotice =>
      'The English text is the legally binding version. Translations are for convenience only.';
}
