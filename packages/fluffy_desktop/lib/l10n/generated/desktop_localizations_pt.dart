// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'desktop_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class DesktopLocalizationsPt extends DesktopLocalizations {
  DesktopLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appOpen => 'Abrir';

  @override
  String get appOpenNewWindow => 'Abrir nova janela';

  @override
  String windowNumberedLong(String app, int number) {
    return '$app · Janela $number';
  }

  @override
  String windowTitled(String app, String title) {
    return '$app — $title';
  }

  @override
  String get windowMaximize => 'Maximizar';

  @override
  String get windowClose => 'Fechar';

  @override
  String get windowMenu => 'Menu da janela';

  @override
  String get windowSnapLeft => 'Ajustar à esquerda';

  @override
  String get windowSnapRight => 'Ajustar à direita';

  @override
  String windowOpening(String app) {
    return 'Abrindo $app';
  }

  @override
  String get windowAccessDenied => 'Acesso negado';

  @override
  String get windowDisconnected => 'Desconectado';

  @override
  String get windowLaunchFailed => 'Não foi possível abrir o app';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get snapLeftHalf => 'Metade esquerda';

  @override
  String get snapRightHalf => 'Metade direita';

  @override
  String get snapTopLeft => 'Superior esquerdo';

  @override
  String get snapTopRight => 'Superior direito';

  @override
  String get snapBottomLeft => 'Inferior esquerdo';

  @override
  String get snapBottomRight => 'Inferior direito';

  @override
  String get snapLeftThird => 'Terço esquerdo';

  @override
  String get snapMiddleThird => 'Terço central';

  @override
  String get snapRightThird => 'Terço direito';

  @override
  String get dockShow => 'Mostrar o Dock';

  @override
  String get dockPin => 'Fixar no Dock';

  @override
  String get dockUnpin => 'Desafixar do Dock';

  @override
  String get launcherShow => 'Mostrar o inicializador';

  @override
  String get launcherClose => 'Fechar o inicializador';

  @override
  String get desktop => 'Área de trabalho';

  @override
  String get desktopMenu => 'Menu da área de trabalho';

  @override
  String get desktopSettings => 'Configurações';

  @override
  String get desktopLightTheme => 'Usar tema claro';

  @override
  String get desktopDarkTheme => 'Usar tema escuro';

  @override
  String get desktopSideBySide => 'Organizar lado a lado';

  @override
  String get desktopMinimizeAll => 'Minimizar tudo';

  @override
  String desktopNumber(int number) {
    return 'Área de trabalho $number';
  }

  @override
  String get desktopIconAdd => 'Adicionar à área de trabalho';

  @override
  String get desktopIconRemove => 'Remover da área de trabalho';

  @override
  String get desktopIconsSmall => 'Ícones pequenos';

  @override
  String get desktopIconsMedium => 'Ícones médios';

  @override
  String get desktopIconsLarge => 'Ícones grandes';

  @override
  String get desktopRefresh => 'Atualizar';

  @override
  String get desktopView => 'Exibir';

  @override
  String get desktopArrange => 'Organizar';

  @override
  String get desktops => 'Áreas de trabalho';

  @override
  String desktopPosition(int number, int total) {
    return 'Área de trabalho $number de $total';
  }

  @override
  String get desktopNew => 'Nova área de trabalho';

  @override
  String desktopClose(int number) {
    return 'Fechar área de trabalho $number';
  }

  @override
  String get windowMoveToNewDesktop => 'Mover para uma nova área de trabalho';

  @override
  String get windowSnap => 'Ajustar';

  @override
  String get windowKeepOnTop => 'Manter na frente';

  @override
  String get windowMoveTo => 'Mover para';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String pixels(int value) {
    return '$value px';
  }

  @override
  String get shortcutsProfileStandard => 'Padrão';

  @override
  String get shortcutsProfileNavigation => 'Navegação';

  @override
  String get shortcutsShowLauncher => 'Mostrar o inicializador';

  @override
  String get shortcutsShowNotifications => 'Mostrar notificações';

  @override
  String get clipboardHistory => 'Histórico da área de transferência';

  @override
  String get clipboardEmpty => 'Nada copiado ainda';

  @override
  String get clipboardRemove => 'Remover um texto';

  @override
  String get clipboardClear => 'Limpar histórico';

  @override
  String get shortcutsScreenshot => 'Capturar a tela';

  @override
  String get shortcutsNextWindow => 'Próxima janela';

  @override
  String get shortcutsPreviousWindow => 'Janela anterior';

  @override
  String get shortcutsCloseWindow => 'Fechar janela';

  @override
  String get shortcutsMinimizeWindow => 'Minimizar janela';

  @override
  String get shortcutsToggleMaximize => 'Maximizar ou restaurar';

  @override
  String get shortcutsRestoreWindow => 'Restaurar janela';

  @override
  String get shortcutsSnapLeft => 'Ajustar à esquerda';

  @override
  String get shortcutsSnapRight => 'Ajustar à direita';

  @override
  String get shortcutsSnapTopLeft => 'Ajustar no canto superior esquerdo';

  @override
  String get shortcutsSnapTopRight => 'Ajustar no canto superior direito';

  @override
  String get shortcutsSnapBottomLeft => 'Ajustar no canto inferior esquerdo';

  @override
  String get shortcutsSnapBottomRight => 'Ajustar no canto inferior direito';

  @override
  String get shortcutsOpenSettings => 'Abrir Configurações';

  @override
  String get shortcutsPreviousDesktop => 'Área de trabalho anterior';

  @override
  String get shortcutsNextDesktop => 'Próxima área de trabalho';

  @override
  String get shortcutsMoveToPreviousDesktop =>
      'Mover janela para a área de trabalho anterior';

  @override
  String get shortcutsMoveToNextDesktop =>
      'Mover janela para a próxima área de trabalho';

  @override
  String get shortcutsUnassigned => 'Não atribuído';

  @override
  String get shortcutsReserved => 'Atalho reservado. Escolha outra combinação.';

  @override
  String shortcutsTakenBy(String command) {
    return 'Já usado por $command';
  }

  @override
  String shortcutsAppCommand(String app, String command) {
    return '$app: $command';
  }

  @override
  String get prefsDockShrink => 'Encolher até a borda';

  @override
  String get prefsDockHide => 'Ocultar até o ponteiro chegar à borda';

  @override
  String get prefsDockOverlap => 'Deixar as janelas passarem por cima';

  @override
  String get prefsDockDocked => 'Mantê-lo encaixado';

  @override
  String get prefsEdgeBottom => 'Embaixo';

  @override
  String get prefsEdgeLeft => 'Esquerda';

  @override
  String get prefsEdgeRight => 'Direita';

  @override
  String get prefsDockedFit => 'Ajustar aos ícones';

  @override
  String get prefsDockedFull => 'Toda a borda';

  @override
  String get prefsWallpaperFill => 'Preencher';

  @override
  String get prefsWallpaperFit => 'Ajustar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get editorQuickNote => 'Nota rápida';

  @override
  String get editorUndo => 'Desfazer';

  @override
  String get editorRedo => 'Refazer';

  @override
  String get editorFind => 'Localizar';

  @override
  String get editorFindNext => 'Próxima ocorrência';

  @override
  String get editorFindPrevious => 'Ocorrência anterior';

  @override
  String editorFindCount(int index, int total) {
    final intl.NumberFormat indexNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String indexString = indexNumberFormat.format(index);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$indexString de $totalString';
  }

  @override
  String get editorFindNone => 'Nenhum resultado';

  @override
  String get editorFindClose => 'Fechar pesquisa';

  @override
  String get editorFindReplace => 'Localizar e substituir';

  @override
  String get editorReplaceWith => 'Substituir por';

  @override
  String get editorReplace => 'Substituir';

  @override
  String get editorReplaceAll => 'Substituir tudo';

  @override
  String editorReplaced(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString substituídos',
      one: '1 substituído',
    );
    return '$_temp0';
  }

  @override
  String get editorTextSize => 'Tamanho do texto';

  @override
  String get editorSizeSmall => 'Pequeno';

  @override
  String get editorSizeDefault => 'Padrão';

  @override
  String get editorSizeLarge => 'Grande';

  @override
  String get editorSizeExtraLarge => 'Muito grande';

  @override
  String get editorNewNote => 'Nova nota';

  @override
  String editorWords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palavras',
      one: '1 palavra',
    );
    return '$_temp0';
  }

  @override
  String editorCharacters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caracteres',
      one: '1 caractere',
    );
    return '$_temp0';
  }

  @override
  String get editorInMemory => 'Na memória';

  @override
  String get editorInMemoryHint => 'Fechar esta janela apaga o rascunho.';

  @override
  String get editorHint => 'Comece a escrever…';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsDockWindows => 'Dock e janelas';

  @override
  String get settingsShortcuts => 'Atalhos';

  @override
  String get settingsLanguageKeywords => 'traduzir tradução';

  @override
  String get settingsModifiedKeyword => 'modificado';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeKeywords =>
      'escuro claro modo cor aparência automático sistema';

  @override
  String get prefsThemeAutomatic => 'Automático';

  @override
  String get prefsThemeLight => 'Claro';

  @override
  String get prefsThemeDark => 'Escuro';

  @override
  String get settingsAccentColor => 'Cor de destaque';

  @override
  String get settingsAccentColorKeywords => 'realce';

  @override
  String get settingsWallpaper => 'Papel de parede';

  @override
  String get settingsWallpaperKeywords =>
      'fundo imagem foto personalizado preencher ajustar';

  @override
  String get settingsTransparency => 'Transparência';

  @override
  String get settingsTransparencyKeywords => 'desfoque vidro fosco';

  @override
  String get settingsGlassWindows => 'Janelas de vidro';

  @override
  String get settingsGlassWindowsKeywords =>
      'vidro líquido transparente barra de título desfoque';

  @override
  String get settingsIslands => 'Ilhas';

  @override
  String get settingsIslandsKeywords =>
      'arredondado painéis cartões espaços layout';

  @override
  String get settingsCornerRadius => 'Raio dos cantos';

  @override
  String get settingsCornerRadiusKeywords => 'cantos arredondados janelas';

  @override
  String get settingsSpacing => 'Espaçamento';

  @override
  String get settingsSpacingKeywords => 'espaço entre ilhas margem';

  @override
  String get settingsReduceMotion => 'Reduzir movimento';

  @override
  String get settingsReduceMotionKeywords =>
      'desativar animações acessibilidade';

  @override
  String get shortcutsSectionDesktop => 'Área de trabalho';

  @override
  String get shortcutsSectionWindows => 'Janelas';

  @override
  String get shortcutsSectionSnap => 'Encaixe';

  @override
  String get shortcutsSectionDesktops => 'Áreas de trabalho virtuais';

  @override
  String get shortcutsShowOverview => 'Mostrar visão de tarefas';

  @override
  String get overview => 'Visão de tarefas';

  @override
  String get overviewClose => 'Fechar visão de tarefas';

  @override
  String get overviewEmpty => 'Nenhuma janela nesta área de trabalho';

  @override
  String get settingsTouchMode => 'Modo de toque';

  @override
  String get settingsTouchModeKeywords =>
      'tela sensível ao toque dedo tablet botões maiores barra de título';

  @override
  String get settingsShowClock => 'Mostrar relógio';

  @override
  String get settingsShowClockKeywords => 'data hora';

  @override
  String get settingsDesktopBadge =>
      'Mostrar o nome da área de trabalho ao trocar';

  @override
  String get settingsDesktopBadgeKeywords =>
      'áreas de trabalho virtuais indicador';

  @override
  String get settingsDesktopIcons => 'Mostrar ícones da área de trabalho';

  @override
  String get settingsDesktopIconsKeywords => 'apps atalhos';

  @override
  String get desktopWidgets => 'Widgets';

  @override
  String get widgetMediaControls => 'Controles de mídia';

  @override
  String get widgetClock => 'Relógio';

  @override
  String get widgetCalendar => 'Calendário';

  @override
  String get widgetBattery => 'Bateria';

  @override
  String get widgetNothingPlaying => 'Nada tocando';

  @override
  String get widgetRemove => 'Remover widget';

  @override
  String get settingsMediaWidget => 'Mostrar controles de mídia';

  @override
  String get settingsMediaWidgetKeywords => 'música faixa player tocando';

  @override
  String get settingsDesktopIconSize =>
      'Tamanho dos ícones da área de trabalho';

  @override
  String get settingsDesktopIconSizeKeywords => 'maior menor';

  @override
  String get settingsDockBehavior => 'Quando as janelas cobrem o Dock';

  @override
  String get settingsDockBehaviorKeywords =>
      'ocultar automaticamente barra de tarefas';

  @override
  String get settingsDockActiveOnly => 'Só para a janela ativa';

  @override
  String get settingsDockActiveOnlyKeywords => 'dock cobrir em foco';

  @override
  String get settingsDockEdge => 'Borda do Dock';

  @override
  String get settingsDockEdgeKeywords => 'posição';

  @override
  String get settingsDockSize => 'Tamanho do Dock';

  @override
  String get settingsDockSizeKeywords => 'ícones maiores menores';

  @override
  String get settingsIndicator => 'Marca de app aberto';

  @override
  String get settingsIndicatorKeywords =>
      'indicador ponto barra em execução ativo app largura comprimento';

  @override
  String get settingsIndicatorDot => 'Ponto';

  @override
  String get settingsDockedSize => 'Tamanho dos ícones encaixado';

  @override
  String get settingsDockedSizeKeywords => 'faixa pequeno';

  @override
  String get settingsDockedStyle => 'Estilo encaixado';

  @override
  String get settingsDockedStyleKeywords => 'faixa comprimento';

  @override
  String get settingsMagnify => 'Ampliar ao passar o ponteiro';

  @override
  String get settingsMagnifyKeywords => 'dock zoom ampliar ícones';

  @override
  String get settingsSingleClick => 'Abrir arquivos com um clique';

  @override
  String get settingsSingleClickKeywords =>
      'clique único clique duplo explorador pastas toque';

  @override
  String get settingsExpandOnGo =>
      'Expandir pastas na barra lateral ao navegar';

  @override
  String get settingsExpandOnGoKeywords =>
      'expandir árvore barra lateral pastas clique navegar';

  @override
  String get settingsEdgeSnap => 'Ajustar nas bordas da tela';

  @override
  String get settingsEdgeSnapKeywords => 'lado a lado arrastar cantos';

  @override
  String get settingsLayout => 'Layout';

  @override
  String get settingsLayoutKeywords => 'salvar restaurar posições das janelas';

  @override
  String get settingsRestoreOnStart => 'Abrir o layout salvo ao iniciar';

  @override
  String get settingsRestoreOnStartKeywords => 'restaurar ao iniciar retomar';

  @override
  String get settingsPinnedApps => 'Apps fixados';

  @override
  String get settingsPinnedAppsKeywords => 'fixar desafixar barra de tarefas';

  @override
  String get settingsChooseSection => 'Escolher seção';

  @override
  String get settingsSearch => 'Buscar nas configurações';

  @override
  String get settingsNoMatches => 'Nenhuma configuração encontrada';

  @override
  String settingsResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultados',
      one: '1 resultado',
    );
    return '$_temp0';
  }

  @override
  String get settingsModifiedTooltip => 'Modificado · Selecione para redefinir';

  @override
  String settingsResetToDefault(String setting) {
    return 'Redefinir $setting para o padrão';
  }

  @override
  String get settingsReset => 'Redefinir';

  @override
  String settingsResetPage(String page) {
    return 'Redefinir $page';
  }

  @override
  String settingsResetPageTitle(String page) {
    return 'Redefinir $page?';
  }

  @override
  String settingsResetPageOne(String setting) {
    return 'Volta $setting ao padrão.';
  }

  @override
  String settingsResetPageMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Volta ao padrão as $count configurações que você alterou nesta página.',
      one: 'Volta ao padrão a configuração que você alterou nesta página.',
    );
    return '$_temp0';
  }

  @override
  String get settingsLayoutSaved => 'Layout salvo';

  @override
  String get settingsLayoutNotSaved => 'Não foi possível salvar o layout';

  @override
  String get settingsLayoutRestored => 'Layout restaurado';

  @override
  String get settingsLayoutNotRestored => 'Não foi possível restaurar o layout';

  @override
  String get settingsLayoutUnreadable =>
      'Não foi possível ler o layout. Selecione Restaurar layout para tentar de novo.';

  @override
  String get settingsWindowLayout => 'Layout das janelas';

  @override
  String get settingsLayoutHint =>
      'Salva os apps abertos e as posições das janelas. Os rascunhos ficam na memória.';

  @override
  String get settingsSaveLayout => 'Salvar layout';

  @override
  String get settingsRestoreLayout => 'Restaurar layout';

  @override
  String get settingsPictureUnusable => 'Essa imagem não pode ser usada.';

  @override
  String get settingsChooseAnother => 'Escolher outra';

  @override
  String get settingsRemovePicture => 'Remover imagem';

  @override
  String get settingsPictureHint =>
      'Para usar uma imagem, abra-a no Arquivos e escolha Definir como papel de parede.';

  @override
  String get settingsChoosePicture => 'Escolher uma imagem';

  @override
  String get settingsPicture => 'Imagem';

  @override
  String get settingsPictureMore => 'Imagem…';

  @override
  String get shortcutsConflicts => 'Conflitos';

  @override
  String get shortcutsConflictsKeywords =>
      'atalhos teclado mapa de teclas conflito conflitos';

  @override
  String get shortcutsKeyboard => 'Teclado';

  @override
  String get shortcutsKeyboardKeywords =>
      'mapa de teclas perfil padrão navegação predefinição';

  @override
  String get shortcutsCommandKeywords => 'teclado mapa de teclas';

  @override
  String get shortcutsCustomKeyword => 'personalizado';

  @override
  String get shortcutsReset => 'Redefinir atalhos';

  @override
  String get shortcutsResetKeywords => 'teclado mapa de teclas padrões';

  @override
  String get shortcutsProfile => 'Perfil de atalhos';

  @override
  String get shortcutsStandardHint =>
      'Use letras e números. Selecione qualquer comando para editá-lo.';

  @override
  String get shortcutsNavigationHint =>
      'Use as setas para ajustar e Page Up ou Page Down para trocar.';

  @override
  String get shortcutsPromptDesktop =>
      'Pressione um atalho com Ctrl ou Alt, ou uma tecla de função, ou escolha um abaixo.';

  @override
  String get shortcutsPromptApp => 'Pressione um atalho ou escolha um abaixo.';

  @override
  String get shortcutsPromptMany =>
      'Pressione um atalho. Aplicar o torna o único, Adicionar mantém os outros.';

  @override
  String get shortcutsEditCustom => 'Editar atalho personalizado';

  @override
  String get shortcutsEdit => 'Editar atalho';

  @override
  String get shortcutsResetTitle => 'Redefinir atalhos?';

  @override
  String shortcutsResetBody(String profile) {
    return 'Remove suas alterações no perfil $profile e nos atalhos dos apps. Os outros perfis mantêm seus atalhos.';
  }

  @override
  String get shortcutsAdd => 'Adicionar';

  @override
  String get shortcutsApply => 'Aplicar';

  @override
  String get shortcutsMoveHere => 'Mover para cá';

  @override
  String get shortcutsChoose => 'Escolher atalho';

  @override
  String get shortcutsUnassign => 'Remover atribuição';

  @override
  String get shortcutsUseDefault => 'Usar padrão';

  @override
  String shortcutsRemove(String keys) {
    return 'Remover $keys';
  }

  @override
  String shortcutsConflictsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atalhos executam mais de um comando',
      one: 'Um atalho executa dois comandos',
    );
    return '$_temp0';
  }

  @override
  String shortcutsConflictLine(String keys, String commands) {
    return '$keys: $commands';
  }

  @override
  String get shortcutsChange => 'Alterar';
}
