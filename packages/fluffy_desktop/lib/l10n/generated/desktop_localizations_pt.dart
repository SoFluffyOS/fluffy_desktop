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
  String get windowMoveTo => 'Mover para';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesTitle => 'Arquivos';

  @override
  String get filesNewTab => 'Nova guia';

  @override
  String get filesCloseTab => 'Fechar guia';

  @override
  String get filesReopenTab => 'Reabrir guia fechada';

  @override
  String get filesNextTab => 'Próxima guia';

  @override
  String get filesPreviousTab => 'Guia anterior';

  @override
  String get filesOpenFolderInNewTab => 'Abrir pasta em nova guia';

  @override
  String get filesFilterFolder => 'Filtrar esta pasta';

  @override
  String get filesTypeLocation => 'Digitar um local';

  @override
  String get filesBack => 'Voltar';

  @override
  String get filesForward => 'Avançar';

  @override
  String get filesUpOneLevel => 'Subir um nível';

  @override
  String get filesOpen => 'Abrir';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abrir em novas guias',
      one: 'Abrir em nova guia',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Visualizar';

  @override
  String get filesSetAsWallpaper => 'Definir como papel de parede';

  @override
  String get filesCut => 'Recortar';

  @override
  String get filesCopy => 'Copiar';

  @override
  String get filesPaste => 'Colar';

  @override
  String filesPasteNamed(String name) {
    return 'Colar “$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Colar $count itens',
      one: 'Colar 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Colar na pasta';

  @override
  String get filesRename => 'Renomear';

  @override
  String get filesMoveToTrash => 'Mover para a lixeira';

  @override
  String get filesMoveToRecycleBin => 'Mover para a Lixeira';

  @override
  String get filesDeletePermanently => 'Excluir permanentemente';

  @override
  String get filesDelete => 'Excluir';

  @override
  String get filesPinToSidebar => 'Fixar na barra lateral';

  @override
  String get filesUnpinFromSidebar => 'Desafixar da barra lateral';

  @override
  String get filesCopyPath => 'Copiar caminho';

  @override
  String get filesRestore => 'Restaurar';

  @override
  String get filesEmptyTrash => 'Esvaziar lixeira';

  @override
  String get filesRefresh => 'Atualizar';

  @override
  String get filesNewFolder => 'Nova pasta';

  @override
  String get filesNewFolderName => 'Nova pasta';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Nova pasta ($number)';
  }

  @override
  String get filesUndo => 'Desfazer';

  @override
  String get filesUndoNewFolder => 'Desfazer nova pasta';

  @override
  String get filesUndoRename => 'Desfazer renomeação';

  @override
  String get filesUndoTrash => 'Desfazer mover para a lixeira';

  @override
  String get filesUndoMove => 'Desfazer mover';

  @override
  String get filesUndoCopy => 'Desfazer cópia';

  @override
  String filesUndoFailed(String problem) {
    return 'Essa alteração não pode mais ser desfeita. $problem';
  }

  @override
  String get filesSelectAll => 'Selecionar tudo';

  @override
  String get filesViewList => 'Lista';

  @override
  String get filesViewGrid => 'Grade';

  @override
  String get filesViewDetails => 'Detalhes';

  @override
  String get filesSortByName => 'Ordenar por nome';

  @override
  String get filesSortByModified => 'Ordenar por data de modificação';

  @override
  String get filesSortBySize => 'Ordenar por tamanho';

  @override
  String get filesSortByType => 'Ordenar por tipo';

  @override
  String get filesShowHidden => 'Mostrar arquivos ocultos';

  @override
  String get filesHideHidden => 'Ocultar arquivos ocultos';

  @override
  String get filesMoreActions => 'Mais ações';

  @override
  String get filesActions => 'Ações';

  @override
  String get filesSort => 'Ordenar';

  @override
  String get filesView => 'Exibição';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Nome';

  @override
  String get filesDateModified => 'Data de modificação';

  @override
  String get filesSize => 'Tamanho';

  @override
  String get filesType => 'Tipo';

  @override
  String get filesClearSelection => 'Limpar seleção';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selecionados',
      one: '1 selecionado',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Permitir acesso';

  @override
  String get filesReconnect => 'Reconectar';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Mover “$name” para a Lixeira?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mover $count itens para a Lixeira?',
      one: 'Mover 1 item para a Lixeira?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Você pode restaurá-los pela Lixeira, mas não com Desfazer.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Excluir “$name” permanentemente?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count itens permanentemente?',
      one: 'Excluir 1 item permanentemente?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Isso não pode ser desfeito.';

  @override
  String get filesDeleteForeverBody =>
      'Eles não irão para a lixeira, e isso não pode ser desfeito.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Esvaziar a lixeira de $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count itens serão excluídos permanentemente. Isso não pode ser desfeito.',
      one: '1 item será excluído permanentemente. Isso não pode ser desfeito.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name é grande demais para ser papel de parede.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return '$name não pode ser usado como papel de parede.';
  }

  @override
  String filesNotFound(String location) {
    return 'Não foi possível encontrar $location';
  }

  @override
  String get filesNoSources => 'Nenhum arquivo para mostrar';

  @override
  String get filesNoSourcesBody =>
      'Esta área de trabalho não tem fontes de arquivos.';

  @override
  String filesToday(String time) {
    return 'Hoje $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Ontem $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” não existe mais.';
  }

  @override
  String get filesProblemNotFoundItem => 'Este item não existe mais.';

  @override
  String filesProblemExists(String name) {
    return 'Já existe um item chamado “$name” aqui.';
  }

  @override
  String get filesProblemExistsItem => 'Já existe um item com esse nome aqui.';

  @override
  String get filesProblemDenied =>
      'Você não tem permissão para fazer isso aqui.';

  @override
  String get filesProblemNoSpace => 'Não há espaço suficiente.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'Não há espaço suficiente em $place.';
  }

  @override
  String get filesProblemInvalidName => 'Esse nome não pode ser usado.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return '“$name” não pode ser usado como nome. Evite \\ / : * ? \" < > | e um ponto ou espaço no final.';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” está em uso. Feche-o e tente novamente.';
  }

  @override
  String get filesProblemBusyItem =>
      'Este item está em uso. Feche-o e tente novamente.';

  @override
  String get filesProblemUnsupported => 'Este local não permite isso.';

  @override
  String filesProblemDisconnected(String place) {
    return '$place não está conectado.';
  }

  @override
  String get filesProblemDisconnectedDevice =>
      'O dispositivo não está conectado.';

  @override
  String get filesProblemCancelled => 'Interrompido.';

  @override
  String get filesProblemFailed => 'Algo deu errado. Tente novamente.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Não foi possível copiar “$name”',
      'move': 'Não foi possível mover “$name”',
      'trash': 'Não foi possível mover “$name” para a lixeira',
      'delete': 'Não foi possível excluir “$name”',
      'restore': 'Não foi possível restaurar “$name”',
      'other': 'Não foi possível concluir “$name”',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Não foi possível copiar os itens',
      'move': 'Não foi possível mover os itens',
      'trash': 'Não foi possível mover os itens para a lixeira',
      'delete': 'Não foi possível excluir os itens',
      'restore': 'Não foi possível restaurar os itens',
      'other': 'Não foi possível concluir os itens',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível copiar $count itens',
      one: 'Não foi possível copiar 1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível mover $count itens',
      one: 'Não foi possível mover 1 item',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível mover $count itens para a lixeira',
      one: 'Não foi possível mover 1 item para a lixeira',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível excluir $count itens',
      one: 'Não foi possível excluir 1 item',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível restaurar $count itens',
      one: 'Não foi possível restaurar 1 item',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens falharam',
      one: '1 item falhou',
    );
    String _temp6 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'other': '$_temp5',
    });
    return '$_temp6';
  }

  @override
  String filesConflictFolder(String name) {
    return 'Já existe uma pasta chamada “$name” aqui';
  }

  @override
  String filesConflictItem(String name) {
    return 'Já existe um item chamado “$name” aqui';
  }

  @override
  String get filesConflictForAll => 'Fazer isso para todos os conflitos';

  @override
  String get filesSkip => 'Pular';

  @override
  String get filesKeepBoth => 'Manter ambos';

  @override
  String get filesMerge => 'Mesclar';

  @override
  String get filesReplace => 'Substituir';

  @override
  String get filesMergeHint =>
      'Mesclar junta os itens das duas pastas. Para arquivos com o mesmo nome, a pergunta é feita um a um.';

  @override
  String get filesReplaceHint =>
      'Substituir move para a lixeira o item que está aqui agora, quando possível.';

  @override
  String get filesIncoming => 'Recebido';

  @override
  String get filesIncomingNewer => 'Recebido · mais recente';

  @override
  String get filesAlreadyHere => 'Já está aqui';

  @override
  String get filesAlreadyHereNewer => 'Já está aqui · mais recente';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copiando “$name”',
      'copied': '“$name” copiado',
      'moving': 'Movendo “$name”',
      'moved': '“$name” movido',
      'trashing': 'Movendo “$name” para a lixeira',
      'trashed': '“$name” movido para a lixeira',
      'deleting': 'Excluindo “$name”',
      'deleted': '“$name” excluído',
      'restoring': 'Restaurando “$name”',
      'restored': '“$name” restaurado',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Copiando “$name” para $target',
      'copied': '“$name” copiado para $target',
      'moving': 'Movendo “$name” para $target',
      'moved': '“$name” movido para $target',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiando $count itens',
      one: 'Copiando 1 item',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens copiados',
      one: '1 item copiado',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Movendo $count itens',
      one: 'Movendo 1 item',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens movidos',
      one: '1 item movido',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Movendo $count itens para a lixeira',
      one: 'Movendo 1 item para a lixeira',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens movidos para a lixeira',
      one: '1 item movido para a lixeira',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluindo $count itens',
      one: 'Excluindo 1 item',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens excluídos',
      one: '1 item excluído',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restaurando $count itens',
      one: 'Restaurando 1 item',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens restaurados',
      one: '1 item restaurado',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    String _temp11 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'trashing': '$_temp4',
      'trashed': '$_temp5',
      'deleting': '$_temp6',
      'deleted': '$_temp7',
      'restoring': '$_temp8',
      'restored': '$_temp9',
      'other': '$_temp10',
    });
    return '$_temp11';
  }

  @override
  String filesOperationManyTo(String step, int count, String target) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiando $count itens para $target',
      one: 'Copiando 1 item para $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens copiados para $target',
      one: '1 item copiado para $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Movendo $count itens para $target',
      one: 'Movendo 1 item para $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens movidos para $target',
      one: '1 item movido para $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    String _temp5 = intl.Intl.selectLogic(step, {
      'copying': '$_temp0',
      'copied': '$_temp1',
      'moving': '$_temp2',
      'moved': '$_temp3',
      'other': '$_temp4',
    });
    return '$_temp5';
  }

  @override
  String filesSelectedOf(int count, int selected) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$selected de $count itens selecionados',
      one: '$selected de 1 item selecionado',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ocultos',
      one: '1 oculto',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'filtrado';

  @override
  String get filesReadOnly => 'Somente leitura';

  @override
  String get filesSomeFailed => 'Alguns itens falharam';

  @override
  String get filesOperationsDone => 'Concluído';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count operações',
      one: '1 operação',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Operações de arquivos: $status';
  }

  @override
  String get filesOperations => 'Operações de arquivos';

  @override
  String get filesOperationsHeading => 'Operações';

  @override
  String get filesClearFinished => 'Limpar concluídas';

  @override
  String filesProgressItems(int done, int total) {
    return '$done de $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done de $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Interrompido após $count itens',
      one: 'Interrompido após 1 item',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Concluído';

  @override
  String get filesStop => 'Parar';

  @override
  String get filesShowDetails => 'Detalhes';

  @override
  String get filesKindFolder => 'Pasta';

  @override
  String get filesKindFile => 'Arquivo';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Texto $ext',
      'code': 'Código-fonte $ext',
      'image': 'Imagem $ext',
      'audio': 'Áudio $ext',
      'video': 'Vídeo $ext',
      'archive': 'Arquivo compactado $ext',
      'document': 'Documento $ext',
      'other': 'Arquivo $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Ações do item';

  @override
  String get filesFolderActions => 'Ações da pasta';

  @override
  String filesNeedsPermission(String place) {
    return '$place precisa da sua permissão';
  }

  @override
  String filesNotConnected(String place) {
    return '$place não está conectado';
  }

  @override
  String get filesAllowAccessHint =>
      'Permita o acesso para que o Arquivos possa mostrar e alterar os arquivos aqui.';

  @override
  String get filesReconnectHint => 'Reconecte para ver os arquivos de novo.';

  @override
  String get filesFix => 'Corrigir';

  @override
  String get filesTryAgain => 'Tentar novamente';

  @override
  String get filesNoPermissionFolder =>
      'Você não tem permissão para abrir esta pasta';

  @override
  String get filesFolderGone => 'Esta pasta não existe mais';

  @override
  String get filesFolderGoneHint =>
      'Ela pode ter sido movida, renomeada ou excluída.';

  @override
  String get filesCantBrowse => 'Não é possível navegar neste local';

  @override
  String get filesCantOpenFolder => 'Não foi possível abrir esta pasta';

  @override
  String get filesCantOpenFolderHint =>
      'Verifique se ela ainda está disponível e tente novamente.';

  @override
  String get filesGoBack => 'Voltar';

  @override
  String filesGoTo(String place) {
    return 'Ir para $place';
  }

  @override
  String get filesTrashEmpty => 'A lixeira está vazia';

  @override
  String get filesTrashEmptyHint =>
      'Os itens que você move para a lixeira ficam aqui até você esvaziá-la.';

  @override
  String filesNoMatches(String filter) {
    return 'Nada corresponde a “$filter”';
  }

  @override
  String get filesFolderEmpty => 'Esta pasta está vazia';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens ocultos não exibidos.',
      one: '1 item oculto não exibido.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, ordem crescente';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, ordem decrescente';
  }

  @override
  String get filesColumnFrom => 'Local original';

  @override
  String get filesColumnDeleted => 'Excluído em';

  @override
  String get filesItemCut => 'recortado';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, excluído de $place';
  }

  @override
  String get filesTrash => 'Lixeira';

  @override
  String filesFilterNamed(String folder) {
    return 'Filtrar $folder';
  }

  @override
  String get filesCloseFilter => 'Fechar filtro';

  @override
  String get filesHideSidebar => 'Ocultar barra lateral';

  @override
  String get filesShowSidebar => 'Mostrar barra lateral';

  @override
  String get filesLocation => 'Local';

  @override
  String get filesEditLocation => 'Editar local';

  @override
  String filesFoldersIn(String folder) {
    return 'Pastas em $folder';
  }

  @override
  String get filesCantList => 'Não foi possível listar esta pasta';

  @override
  String get filesNoFoldersInside => 'Nenhuma pasta dentro';

  @override
  String get filesNoMatchingFolders => 'Nenhuma pasta encontrada';

  @override
  String get filesFilterFolders => 'Filtrar pastas';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Fechar as outras';

  @override
  String get filesCloseTabsRight => 'Fechar guias à direita';

  @override
  String get filesCloseAllTabs => 'Fechar todas';

  @override
  String get filesCloseThisTab => 'Fechar esta guia';

  @override
  String get filesTab => 'Guia';

  @override
  String get filesTabs => 'Guias';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guias',
      one: '1 guia',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, guia $number de $total';
  }

  @override
  String get filesPlaces => 'Locais';

  @override
  String filesPreviewOf(String name) {
    return 'Visualização de $name';
  }

  @override
  String get filesClosePreview => 'Fechar visualização';

  @override
  String filesModifiedAt(String date) {
    return 'Modificado $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Mostrando os primeiros $size.';
  }

  @override
  String get filesEditCopy => 'Editar uma cópia';

  @override
  String get filesCantPreview => 'Não é possível visualizar este arquivo';

  @override
  String get filesCantShowImage => 'Não é possível mostrar esta imagem';

  @override
  String get filesPlaceHome => 'Pasta pessoal';

  @override
  String get filesPlaceDesktop => 'Área de trabalho';

  @override
  String get filesPlaceDocuments => 'Documentos';

  @override
  String get filesPlaceDownloads => 'Downloads';

  @override
  String get filesPlacePictures => 'Imagens';

  @override
  String get filesPlaceMusic => 'Músicas';

  @override
  String get filesPlaceVideos => 'Vídeos';

  @override
  String get filesPlace => 'Local';

  @override
  String get filesMoveUp => 'Mover para cima';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, recolhido';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, expandido';
  }

  @override
  String get filesClosePlaces => 'Fechar locais';

  @override
  String get filesPinned => 'Fixadas';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place precisa da sua permissão para que o Arquivos possa mostrá-lo.';
  }

  @override
  String get filesAllFiles => 'Todos os arquivos';

  @override
  String get filesCantOpenRetry =>
      'Não foi possível abrir esta pasta. Tentar novamente';

  @override
  String get filesCantOpenShort => 'Não foi possível abrir';

  @override
  String get editorQuickNote => 'Nota rápida';

  @override
  String get editorUndo => 'Desfazer';

  @override
  String get editorRedo => 'Refazer';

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

  @override
  String get filesDriveLocal => 'Disco local';

  @override
  String get filesDriveUsb => 'Unidade USB';

  @override
  String get filesDriveNetwork => 'Unidade de rede';

  @override
  String get filesDriveDisc => 'Unidade de disco óptico';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
