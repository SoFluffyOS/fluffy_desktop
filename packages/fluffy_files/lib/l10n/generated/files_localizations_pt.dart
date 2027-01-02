// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class FilesLocalizationsPt extends FilesLocalizations {
  FilesLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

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
  String get filesOpenItsFolder => 'Abrir a pasta dele';

  @override
  String get filesFilterFolder => 'Pesquisar nesta pasta';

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
  String get filesOpenWith => 'Abrir com';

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
  String get filesShare => 'Compartilhar…';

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
  String get filesExtract => 'Extrair';

  @override
  String get filesCompress => 'Compactar em arquivo ZIP';

  @override
  String get filesArchiveName => 'Arquivo compactado';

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
  String get filesProperties => 'Propriedades';

  @override
  String get filesContains => 'Contém';

  @override
  String filesInside(int files, int folders) {
    final intl.NumberFormat filesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String filesString = filesNumberFormat.format(files);
    final intl.NumberFormat foldersNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String foldersString = foldersNumberFormat.format(folders);

    String _temp0 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$filesString arquivos',
      one: '1 arquivo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString pastas',
      one: '1 pasta',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String filesSizeInFull(String size, int bytes) {
    final intl.NumberFormat bytesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String bytesString = bytesNumberFormat.format(bytes);

    String _temp0 = intl.Intl.pluralLogic(
      bytes,
      locale: localeName,
      other: '$size ($bytesString bytes)',
      one: '$size (1 byte)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Algumas pastas não puderam ser lidas, então pode haver mais.';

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
  String get filesUndoExtract => 'Desfazer extração';

  @override
  String get filesUndoCompress => 'Desfazer compactação';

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
  String get filesProblemUnreadable =>
      'Este arquivo está danificado ou compactado de um jeito que não pode ser aberto aqui.';

  @override
  String get filesProblemLocked => 'Este arquivo compactado tem senha.';

  @override
  String get filesProblemWrongPassword => 'A senha está incorreta.';

  @override
  String filesPasswordTitle(String name) {
    return 'Senha de \"$name\"';
  }

  @override
  String get filesPassword => 'Senha';

  @override
  String get filesPasswordShow => 'Mostrar senha';

  @override
  String get filesPasswordHide => 'Ocultar senha';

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
      'extract': 'Não foi possível extrair “$name”',
      'compress': 'Não foi possível compactar “$name”',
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
      'extract': 'Não foi possível extrair os itens',
      'compress': 'Não foi possível compactar os itens',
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
      other: 'Não foi possível extrair $count itens',
      one: 'Não foi possível extrair 1 item',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Não foi possível compactar $count itens',
      one: 'Não foi possível compactar 1 item',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens falharam',
      one: '1 item falhou',
    );
    String _temp8 = intl.Intl.selectLogic(kind, {
      'copy': '$_temp0',
      'move': '$_temp1',
      'trash': '$_temp2',
      'delete': '$_temp3',
      'restore': '$_temp4',
      'extract': '$_temp5',
      'compress': '$_temp6',
      'other': '$_temp7',
    });
    return '$_temp8';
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
      'extracting': 'Extraindo “$name”',
      'extracted': '“$name” extraído',
      'compressing': 'Compactando “$name”',
      'compressed': '“$name” compactado',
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
      other: 'Extraindo $count itens',
      one: 'Extraindo 1 item',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens extraídos',
      one: '1 item extraído',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compactando $count itens',
      one: 'Compactando 1 item',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens compactados',
      one: '1 item compactado',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
    );
    String _temp15 = intl.Intl.selectLogic(step, {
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
      'extracting': '$_temp10',
      'extracted': '$_temp11',
      'compressing': '$_temp12',
      'compressed': '$_temp13',
      'other': '$_temp14',
    });
    return '$_temp15';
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
  String get filesSearching => 'Pesquisando nas subpastas…';

  @override
  String get filesSearchingStill => 'pesquisando nas subpastas…';

  @override
  String get filesFoundMore => 'só os primeiros resultados são mostrados';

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
    return 'Pesquisar em $folder';
  }

  @override
  String get filesCloseFilter => 'Fechar pesquisa';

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
