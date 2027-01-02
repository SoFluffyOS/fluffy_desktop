// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class FilesLocalizationsVi extends FilesLocalizations {
  FilesLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'Tệp';

  @override
  String get filesNewTab => 'Thẻ mới';

  @override
  String get filesCloseTab => 'Đóng thẻ';

  @override
  String get filesReopenTab => 'Mở lại thẻ đã đóng';

  @override
  String get filesNextTab => 'Thẻ tiếp theo';

  @override
  String get filesPreviousTab => 'Thẻ trước';

  @override
  String get filesOpenFolderInNewTab => 'Mở thư mục trong thẻ mới';

  @override
  String get filesOpenItsFolder => 'Mở thư mục chứa nó';

  @override
  String get filesFilterFolder => 'Tìm trong thư mục này';

  @override
  String get filesTypeLocation => 'Nhập vị trí';

  @override
  String get filesBack => 'Quay lại';

  @override
  String get filesForward => 'Tiến tới';

  @override
  String get filesUpOneLevel => 'Lên một cấp';

  @override
  String get filesOpen => 'Mở';

  @override
  String get filesOpenWith => 'Mở bằng';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mở trong thẻ mới',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'Xem trước';

  @override
  String get filesShare => 'Chia sẻ…';

  @override
  String get filesSetAsWallpaper => 'Đặt làm hình nền';

  @override
  String get filesCut => 'Cắt';

  @override
  String get filesCopy => 'Sao chép';

  @override
  String get filesPaste => 'Dán';

  @override
  String filesPasteNamed(String name) {
    return 'Dán \"$name\"';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dán $count mục',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'Dán vào thư mục';

  @override
  String get filesRename => 'Đổi tên';

  @override
  String get filesExtract => 'Giải nén';

  @override
  String get filesCompress => 'Nén thành tệp ZIP';

  @override
  String get filesArchiveName => 'Tệp nén';

  @override
  String get filesMoveToTrash => 'Chuyển vào thùng rác';

  @override
  String get filesMoveToRecycleBin => 'Chuyển vào Thùng rác';

  @override
  String get filesDeletePermanently => 'Xóa vĩnh viễn';

  @override
  String get filesDelete => 'Xóa';

  @override
  String get filesPinToSidebar => 'Ghim vào thanh bên';

  @override
  String get filesUnpinFromSidebar => 'Bỏ ghim khỏi thanh bên';

  @override
  String get filesCopyPath => 'Sao chép đường dẫn';

  @override
  String get filesProperties => 'Thuộc tính';

  @override
  String get filesContains => 'Bên trong';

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
      other: '$filesString tệp',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString thư mục',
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
      other: '$size ($bytesString byte)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside =>
      'Có thư mục không đọc được, nên thực tế có thể nhiều hơn.';

  @override
  String get filesRestore => 'Khôi phục';

  @override
  String get filesEmptyTrash => 'Dọn sạch thùng rác';

  @override
  String get filesRefresh => 'Làm mới';

  @override
  String get filesNewFolder => 'Thư mục mới';

  @override
  String get filesNewFolderName => 'Thư mục mới';

  @override
  String filesNewFolderNumbered(int number) {
    return 'Thư mục mới ($number)';
  }

  @override
  String get filesUndo => 'Hoàn tác';

  @override
  String get filesUndoNewFolder => 'Hoàn tác tạo thư mục';

  @override
  String get filesUndoRename => 'Hoàn tác đổi tên';

  @override
  String get filesUndoTrash => 'Hoàn tác chuyển vào thùng rác';

  @override
  String get filesUndoMove => 'Hoàn tác di chuyển';

  @override
  String get filesUndoCopy => 'Hoàn tác sao chép';

  @override
  String get filesUndoExtract => 'Hoàn tác giải nén';

  @override
  String get filesUndoCompress => 'Hoàn tác nén';

  @override
  String filesUndoFailed(String problem) {
    return 'Không thể hoàn tác thay đổi đó nữa. $problem';
  }

  @override
  String get filesSelectAll => 'Chọn tất cả';

  @override
  String get filesViewList => 'Danh sách';

  @override
  String get filesViewGrid => 'Lưới';

  @override
  String get filesViewDetails => 'Chi tiết';

  @override
  String get filesSortByName => 'Sắp xếp theo tên';

  @override
  String get filesSortByModified => 'Sắp xếp theo ngày sửa đổi';

  @override
  String get filesSortBySize => 'Sắp xếp theo kích thước';

  @override
  String get filesSortByType => 'Sắp xếp theo loại';

  @override
  String get filesShowHidden => 'Hiện tệp ẩn';

  @override
  String get filesHideHidden => 'Ẩn tệp ẩn';

  @override
  String get filesMoreActions => 'Thao tác khác';

  @override
  String get filesActions => 'Thao tác';

  @override
  String get filesSort => 'Sắp xếp';

  @override
  String get filesView => 'Xem';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'Tên';

  @override
  String get filesDateModified => 'Ngày sửa đổi';

  @override
  String get filesSize => 'Kích thước';

  @override
  String get filesType => 'Loại';

  @override
  String get filesClearSelection => 'Bỏ chọn';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'Cho phép truy cập';

  @override
  String get filesReconnect => 'Kết nối lại';

  @override
  String filesRecycleOneTitle(String name) {
    return 'Chuyển \"$name\" vào Thùng rác?';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuyển $count mục vào Thùng rác?',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'Bạn có thể khôi phục từ Thùng rác, nhưng không thể dùng Hoàn tác.';

  @override
  String filesDeleteOneTitle(String name) {
    return 'Xóa vĩnh viễn \"$name\"?';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xóa vĩnh viễn $count mục?',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'Bạn không thể hoàn tác việc này.';

  @override
  String get filesDeleteForeverBody =>
      'Các mục sẽ không vào thùng rác, và bạn không thể hoàn tác việc này.';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'Dọn sạch thùng rác của $place?';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục sẽ bị xóa vĩnh viễn. Bạn không thể hoàn tác việc này.',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name quá lớn để làm hình nền.';
  }

  @override
  String filesNotAWallpaper(String name) {
    return 'Không dùng được $name làm hình nền.';
  }

  @override
  String filesNotFound(String location) {
    return 'Không tìm thấy $location';
  }

  @override
  String get filesNoSources => 'Không có tệp nào để hiện';

  @override
  String get filesNoSourcesBody => 'Màn hình nền này không có nguồn tệp nào.';

  @override
  String filesToday(String time) {
    return 'Hôm nay $time';
  }

  @override
  String filesYesterday(String time) {
    return 'Hôm qua $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '\"$name\" không còn tồn tại.';
  }

  @override
  String get filesProblemNotFoundItem => 'Mục này không còn tồn tại.';

  @override
  String filesProblemExists(String name) {
    return 'Ở đây đã có một mục tên \"$name\".';
  }

  @override
  String get filesProblemExistsItem => 'Ở đây đã có một mục trùng tên.';

  @override
  String get filesProblemDenied => 'Bạn không có quyền làm việc này ở đây.';

  @override
  String get filesProblemNoSpace => 'Không đủ dung lượng.';

  @override
  String filesProblemNoSpaceOn(String place) {
    return '$place không đủ dung lượng.';
  }

  @override
  String get filesProblemInvalidName => 'Không dùng được tên này.';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return 'Không dùng được \"$name\" làm tên. Tránh \\ / : * ? \" < > | và dấu chấm hoặc dấu cách ở cuối.';
  }

  @override
  String filesProblemBusy(String name) {
    return '\"$name\" đang được dùng. Hãy đóng nó rồi thử lại.';
  }

  @override
  String get filesProblemBusyItem =>
      'Mục này đang được dùng. Hãy đóng nó rồi thử lại.';

  @override
  String get filesProblemUnsupported => 'Nơi này không hỗ trợ việc đó.';

  @override
  String get filesProblemUnreadable =>
      'Tệp này bị hỏng, hoặc được nén theo kiểu chưa mở được ở đây.';

  @override
  String get filesProblemLocked => 'Tệp nén này có mật khẩu.';

  @override
  String get filesProblemWrongPassword => 'Mật khẩu chưa đúng.';

  @override
  String filesPasswordTitle(String name) {
    return 'Mật khẩu của \"$name\"';
  }

  @override
  String get filesPassword => 'Mật khẩu';

  @override
  String get filesPasswordShow => 'Hiện mật khẩu';

  @override
  String get filesPasswordHide => 'Ẩn mật khẩu';

  @override
  String filesProblemDisconnected(String place) {
    return '$place chưa kết nối.';
  }

  @override
  String get filesProblemDisconnectedDevice => 'Thiết bị chưa kết nối.';

  @override
  String get filesProblemCancelled => 'Đã dừng.';

  @override
  String get filesProblemFailed => 'Đã xảy ra lỗi. Hãy thử lại.';

  @override
  String get cancel => 'Hủy';

  @override
  String get ok => 'OK';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Không sao chép được \"$name\"',
      'move': 'Không di chuyển được \"$name\"',
      'trash': 'Không chuyển được \"$name\" vào thùng rác',
      'delete': 'Không xóa được \"$name\"',
      'restore': 'Không khôi phục được \"$name\"',
      'extract': 'Không giải nén được \"$name\"',
      'compress': 'Không nén được \"$name\"',
      'other': 'Không xử lý được \"$name\"',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'Không sao chép được các mục',
      'move': 'Không di chuyển được các mục',
      'trash': 'Không chuyển được các mục vào thùng rác',
      'delete': 'Không xóa được các mục',
      'restore': 'Không khôi phục được các mục',
      'extract': 'Không giải nén được các mục',
      'compress': 'Không nén được các mục',
      'other': 'Không xử lý được các mục',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không sao chép được $count mục',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không di chuyển được $count mục',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không chuyển được $count mục vào thùng rác',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không xóa được $count mục',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không khôi phục được $count mục',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không giải nén được $count mục',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Không nén được $count mục',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục bị lỗi',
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
    return 'Ở đây đã có thư mục tên \"$name\"';
  }

  @override
  String filesConflictItem(String name) {
    return 'Ở đây đã có mục tên \"$name\"';
  }

  @override
  String get filesConflictForAll => 'Làm vậy với mọi mục trùng tên';

  @override
  String get filesSkip => 'Bỏ qua';

  @override
  String get filesKeepBoth => 'Giữ cả hai';

  @override
  String get filesMerge => 'Gộp';

  @override
  String get filesReplace => 'Thay thế';

  @override
  String get filesMergeHint =>
      'Gộp sẽ đặt các mục của cả hai thư mục vào chung. Các tệp trùng tên sẽ được hỏi từng tệp một.';

  @override
  String get filesReplaceHint =>
      'Thay thế sẽ chuyển mục đang có ở đây vào thùng rác nếu được.';

  @override
  String get filesIncoming => 'Mục chuyển đến';

  @override
  String get filesIncomingNewer => 'Mục chuyển đến · mới hơn';

  @override
  String get filesAlreadyHere => 'Mục đang có';

  @override
  String get filesAlreadyHereNewer => 'Mục đang có · mới hơn';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Đang sao chép \"$name\"',
      'copied': 'Đã sao chép \"$name\"',
      'moving': 'Đang di chuyển \"$name\"',
      'moved': 'Đã di chuyển \"$name\"',
      'trashing': 'Đang chuyển \"$name\" vào thùng rác',
      'trashed': 'Đã chuyển \"$name\" vào thùng rác',
      'deleting': 'Đang xóa \"$name\"',
      'deleted': 'Đã xóa \"$name\"',
      'restoring': 'Đang khôi phục \"$name\"',
      'restored': 'Đã khôi phục \"$name\"',
      'extracting': 'Đang giải nén \"$name\"',
      'extracted': 'Đã giải nén \"$name\"',
      'compressing': 'Đang nén \"$name\"',
      'compressed': 'Đã nén \"$name\"',
      'other': '\"$name\"',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'Đang sao chép \"$name\" đến $target',
      'copied': 'Đã sao chép \"$name\" đến $target',
      'moving': 'Đang di chuyển \"$name\" đến $target',
      'moved': 'Đã di chuyển \"$name\" đến $target',
      'other': '\"$name\" → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang sao chép $count mục',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã sao chép $count mục',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang di chuyển $count mục',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã di chuyển $count mục',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang chuyển $count mục vào thùng rác',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chuyển $count mục vào thùng rác',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang xóa $count mục',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xóa $count mục',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang khôi phục $count mục',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã khôi phục $count mục',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang giải nén $count mục',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã giải nén $count mục',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang nén $count mục',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nén $count mục',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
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
      other: 'Đang sao chép $count mục đến $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã sao chép $count mục đến $target',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang di chuyển $count mục đến $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã di chuyển $count mục đến $target',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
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
      other: 'Đã chọn $selected/$count mục',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục ẩn',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'đã lọc';

  @override
  String get filesSearching => 'Đang tìm trong các thư mục con…';

  @override
  String get filesSearchingStill => 'đang tìm trong các thư mục con…';

  @override
  String get filesFoundMore => 'chỉ hiện những mục tìm thấy đầu tiên';

  @override
  String get filesReadOnly => 'Chỉ đọc';

  @override
  String get filesSomeFailed => 'Một số mục bị lỗi';

  @override
  String get filesOperationsDone => 'Xong';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thao tác',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'Thao tác với tệp: $status';
  }

  @override
  String get filesOperations => 'Thao tác với tệp';

  @override
  String get filesOperationsHeading => 'Thao tác';

  @override
  String get filesClearFinished => 'Xóa mục đã xong';

  @override
  String filesProgressItems(int done, int total) {
    return '$done/$total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done/$total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã dừng sau $count mục',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'Đã xong';

  @override
  String get filesStop => 'Dừng';

  @override
  String get filesShowDetails => 'Chi tiết';

  @override
  String get filesKindFolder => 'Thư mục';

  @override
  String get filesKindFile => 'Tệp';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'Văn bản $ext',
      'code': 'Tệp mã nguồn $ext',
      'image': 'Hình ảnh $ext',
      'audio': 'Âm thanh $ext',
      'video': 'Video $ext',
      'archive': 'Tệp nén $ext',
      'document': 'Tài liệu $ext',
      'other': 'Tệp $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'Thao tác với mục';

  @override
  String get filesFolderActions => 'Thao tác với thư mục';

  @override
  String filesNeedsPermission(String place) {
    return '$place cần bạn cấp quyền';
  }

  @override
  String filesNotConnected(String place) {
    return '$place chưa kết nối';
  }

  @override
  String get filesAllowAccessHint =>
      'Hãy cho phép truy cập để Tệp có thể hiện và thay đổi các tệp ở đây.';

  @override
  String get filesReconnectHint => 'Hãy kết nối lại để xem các tệp.';

  @override
  String get filesFix => 'Sửa';

  @override
  String get filesTryAgain => 'Thử lại';

  @override
  String get filesNoPermissionFolder => 'Bạn không có quyền mở thư mục này';

  @override
  String get filesFolderGone => 'Thư mục này không còn tồn tại';

  @override
  String get filesFolderGoneHint =>
      'Có thể nó đã bị di chuyển, đổi tên hoặc xóa.';

  @override
  String get filesCantBrowse => 'Không thể duyệt nơi này';

  @override
  String get filesCantOpenFolder => 'Không mở được thư mục này';

  @override
  String get filesCantOpenFolderHint =>
      'Hãy kiểm tra xem nó còn dùng được không, rồi thử lại.';

  @override
  String get filesGoBack => 'Quay lại';

  @override
  String filesGoTo(String place) {
    return 'Đến $place';
  }

  @override
  String get filesTrashEmpty => 'Thùng rác trống';

  @override
  String get filesTrashEmptyHint =>
      'Các mục bạn chuyển vào thùng rác sẽ ở đây cho đến khi bạn dọn sạch.';

  @override
  String filesNoMatches(String filter) {
    return 'Không có mục nào khớp với \"$filter\"';
  }

  @override
  String get filesFolderEmpty => 'Thư mục này trống';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục ẩn không được hiện.',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column, sắp xếp tăng dần';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column, sắp xếp giảm dần';
  }

  @override
  String get filesColumnFrom => 'Vị trí gốc';

  @override
  String get filesColumnDeleted => 'Ngày xóa';

  @override
  String get filesItemCut => 'đã cắt';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name, đã xóa từ $place';
  }

  @override
  String get filesTrash => 'Thùng rác';

  @override
  String filesFilterNamed(String folder) {
    return 'Tìm trong $folder';
  }

  @override
  String get filesCloseFilter => 'Đóng tìm kiếm';

  @override
  String get filesHideSidebar => 'Ẩn thanh bên';

  @override
  String get filesShowSidebar => 'Hiện thanh bên';

  @override
  String get filesLocation => 'Vị trí';

  @override
  String get filesEditLocation => 'Sửa vị trí';

  @override
  String filesFoldersIn(String folder) {
    return 'Các thư mục trong $folder';
  }

  @override
  String get filesCantList => 'Không đọc được thư mục này';

  @override
  String get filesNoFoldersInside => 'Không có thư mục con';

  @override
  String get filesNoMatchingFolders => 'Không có thư mục phù hợp';

  @override
  String get filesFilterFolders => 'Lọc thư mục';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'Đóng các thẻ khác';

  @override
  String get filesCloseTabsRight => 'Đóng các thẻ bên phải';

  @override
  String get filesCloseAllTabs => 'Đóng tất cả';

  @override
  String get filesCloseThisTab => 'Đóng thẻ này';

  @override
  String get filesTab => 'Thẻ';

  @override
  String get filesTabs => 'Thẻ';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thẻ',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title, thẻ $number/$total';
  }

  @override
  String get filesPlaces => 'Vị trí';

  @override
  String filesPreviewOf(String name) {
    return 'Xem trước $name';
  }

  @override
  String get filesClosePreview => 'Đóng xem trước';

  @override
  String filesModifiedAt(String date) {
    return 'Sửa đổi $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'Đang hiện $size đầu tiên.';
  }

  @override
  String get filesEditCopy => 'Sửa bản sao';

  @override
  String get filesCantPreview => 'Không xem trước được tệp này';

  @override
  String get filesCantShowImage => 'Không hiện được hình ảnh này';

  @override
  String get filesPlaceHome => 'Thư mục chính';

  @override
  String get filesPlaceDesktop => 'Màn hình nền';

  @override
  String get filesPlaceDocuments => 'Tài liệu';

  @override
  String get filesPlaceDownloads => 'Tải xuống';

  @override
  String get filesPlacePictures => 'Ảnh';

  @override
  String get filesPlaceMusic => 'Nhạc';

  @override
  String get filesPlaceVideos => 'Video';

  @override
  String get filesPlace => 'Vị trí';

  @override
  String get filesMoveUp => 'Chuyển lên';

  @override
  String filesSectionCollapsed(String title) {
    return '$title, đã thu gọn';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title, đã mở rộng';
  }

  @override
  String get filesClosePlaces => 'Đóng danh sách vị trí';

  @override
  String get filesPinned => 'Đã ghim';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place cần bạn cấp quyền thì Tệp mới hiện được.';
  }

  @override
  String get filesAllFiles => 'Tất cả tệp';

  @override
  String get filesCantOpenRetry => 'Không mở được thư mục này. Thử lại';

  @override
  String get filesCantOpenShort => 'Không mở được';

  @override
  String get filesDriveLocal => 'Ổ đĩa cục bộ';

  @override
  String get filesDriveUsb => 'Ổ USB';

  @override
  String get filesDriveNetwork => 'Ổ mạng';

  @override
  String get filesDriveDisc => 'Ổ đĩa quang';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
