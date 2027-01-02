// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'files_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class FilesLocalizationsTh extends FilesLocalizations {
  FilesLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String withKeys(String name, String keys) {
    return '$name ($keys)';
  }

  @override
  String get filesTitle => 'ไฟล์';

  @override
  String get filesNewTab => 'แท็บใหม่';

  @override
  String get filesCloseTab => 'ปิดแท็บ';

  @override
  String get filesReopenTab => 'เปิดแท็บที่ปิดไปอีกครั้ง';

  @override
  String get filesNextTab => 'แท็บถัดไป';

  @override
  String get filesPreviousTab => 'แท็บก่อนหน้า';

  @override
  String get filesOpenFolderInNewTab => 'เปิดโฟลเดอร์ในแท็บใหม่';

  @override
  String get filesOpenItsFolder => 'เปิดโฟลเดอร์ที่เก็บ';

  @override
  String get filesFilterFolder => 'ค้นหาในโฟลเดอร์นี้';

  @override
  String get filesTypeLocation => 'พิมพ์ตำแหน่ง';

  @override
  String get filesBack => 'ย้อนกลับ';

  @override
  String get filesForward => 'ไปข้างหน้า';

  @override
  String get filesUpOneLevel => 'ขึ้นไปหนึ่งระดับ';

  @override
  String get filesOpen => 'เปิด';

  @override
  String get filesOpenWith => 'เปิดด้วย';

  @override
  String filesOpenInNewTab(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เปิดในแท็บใหม่',
      one: 'เปิดในแท็บใหม่',
    );
    return '$_temp0';
  }

  @override
  String get filesPreview => 'แสดงตัวอย่าง';

  @override
  String get filesShare => 'แชร์…';

  @override
  String get filesSetAsWallpaper => 'ตั้งเป็นวอลเปเปอร์';

  @override
  String get filesCut => 'ตัด';

  @override
  String get filesCopy => 'คัดลอก';

  @override
  String get filesPaste => 'วาง';

  @override
  String filesPasteNamed(String name) {
    return 'วาง “$name”';
  }

  @override
  String filesPasteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วาง $count รายการ',
      one: 'วาง 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesPasteIntoFolder => 'วางลงในโฟลเดอร์';

  @override
  String get filesRename => 'เปลี่ยนชื่อ';

  @override
  String get filesExtract => 'แตกไฟล์';

  @override
  String get filesCompress => 'บีบอัดเป็นไฟล์ ZIP';

  @override
  String get filesArchiveName => 'ไฟล์บีบอัด';

  @override
  String get filesMoveToTrash => 'ย้ายไปถังขยะ';

  @override
  String get filesMoveToRecycleBin => 'ย้ายไปถังรีไซเคิล';

  @override
  String get filesDeletePermanently => 'ลบอย่างถาวร';

  @override
  String get filesDelete => 'ลบ';

  @override
  String get filesPinToSidebar => 'ปักหมุดไว้ที่แถบด้านข้าง';

  @override
  String get filesUnpinFromSidebar => 'เลิกปักหมุดจากแถบด้านข้าง';

  @override
  String get filesCopyPath => 'คัดลอกพาธ';

  @override
  String get filesProperties => 'คุณสมบัติ';

  @override
  String get filesContains => 'ภายใน';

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
      other: '$filesString ไฟล์',
      one: '1 ไฟล์',
    );
    String _temp1 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$foldersString โฟลเดอร์',
      one: '1 โฟลเดอร์',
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
      other: '$size ($bytesString ไบต์)',
      one: '$size (1 ไบต์)',
    );
    return '$_temp0';
  }

  @override
  String get filesUnreadInside => 'อ่านบางโฟลเดอร์ไม่ได้ จึงอาจมีมากกว่านี้';

  @override
  String get filesRestore => 'กู้คืน';

  @override
  String get filesEmptyTrash => 'ล้างถังขยะ';

  @override
  String get filesRefresh => 'รีเฟรช';

  @override
  String get filesNewFolder => 'โฟลเดอร์ใหม่';

  @override
  String get filesNewFolderName => 'โฟลเดอร์ใหม่';

  @override
  String filesNewFolderNumbered(int number) {
    return 'โฟลเดอร์ใหม่ ($number)';
  }

  @override
  String get filesUndo => 'เลิกทำ';

  @override
  String get filesUndoNewFolder => 'เลิกทำการสร้างโฟลเดอร์';

  @override
  String get filesUndoRename => 'เลิกทำการเปลี่ยนชื่อ';

  @override
  String get filesUndoTrash => 'เลิกทำการย้ายไปถังขยะ';

  @override
  String get filesUndoMove => 'เลิกทำการย้าย';

  @override
  String get filesUndoCopy => 'เลิกทำการคัดลอก';

  @override
  String get filesUndoExtract => 'เลิกทำการแตกไฟล์';

  @override
  String get filesUndoCompress => 'เลิกทำการบีบอัด';

  @override
  String filesUndoFailed(String problem) {
    return 'เลิกทำการเปลี่ยนแปลงนี้ไม่ได้แล้ว $problem';
  }

  @override
  String get filesSelectAll => 'เลือกทั้งหมด';

  @override
  String get filesViewList => 'รายการ';

  @override
  String get filesViewGrid => 'ตาราง';

  @override
  String get filesViewDetails => 'รายละเอียด';

  @override
  String get filesSortByName => 'เรียงตามชื่อ';

  @override
  String get filesSortByModified => 'เรียงตามวันที่แก้ไข';

  @override
  String get filesSortBySize => 'เรียงตามขนาด';

  @override
  String get filesSortByType => 'เรียงตามชนิด';

  @override
  String get filesShowHidden => 'แสดงไฟล์ที่ซ่อนอยู่';

  @override
  String get filesHideHidden => 'ซ่อนไฟล์ที่ซ่อนอยู่';

  @override
  String get filesMoreActions => 'การทำงานเพิ่มเติม';

  @override
  String get filesActions => 'การทำงาน';

  @override
  String get filesSort => 'เรียง';

  @override
  String get filesView => 'มุมมอง';

  @override
  String filesMenuValue(String menu, String value) {
    return '$menu: $value';
  }

  @override
  String get filesName => 'ชื่อ';

  @override
  String get filesDateModified => 'วันที่แก้ไข';

  @override
  String get filesSize => 'ขนาด';

  @override
  String get filesType => 'ชนิด';

  @override
  String get filesClearSelection => 'ล้างการเลือก';

  @override
  String filesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือก $count รายการ',
      one: 'เลือก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesAllowAccess => 'อนุญาตการเข้าถึง';

  @override
  String get filesReconnect => 'เชื่อมต่ออีกครั้ง';

  @override
  String filesRecycleOneTitle(String name) {
    return 'ย้าย “$name” ไปถังรีไซเคิลไหม';
  }

  @override
  String filesRecycleManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังรีไซเคิลไหม',
      one: 'ย้าย 1 รายการไปถังรีไซเคิลไหม',
    );
    return '$_temp0';
  }

  @override
  String get filesRecycleBody =>
      'คุณกู้คืนได้จากถังรีไซเคิล แต่ใช้เลิกทำไม่ได้';

  @override
  String filesDeleteOneTitle(String name) {
    return 'ลบ “$name” อย่างถาวรไหม';
  }

  @override
  String filesDeleteManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการอย่างถาวรไหม',
      one: 'ลบ 1 รายการอย่างถาวรไหม',
    );
    return '$_temp0';
  }

  @override
  String get filesCantUndo => 'การดำเนินการนี้เลิกทำไม่ได้';

  @override
  String get filesDeleteForeverBody =>
      'รายการเหล่านี้จะไม่ไปที่ถังขยะ และเลิกทำไม่ได้';

  @override
  String filesEmptyTrashTitle(String place) {
    return 'ล้างถังขยะของ $place ไหม';
  }

  @override
  String filesEmptyTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการจะถูกลบอย่างถาวร การดำเนินการนี้เลิกทำไม่ได้',
      one: '1 รายการจะถูกลบอย่างถาวร การดำเนินการนี้เลิกทำไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String filesTooLargeForWallpaper(String name) {
    return '$name ใหญ่เกินไปสำหรับวอลเปเปอร์';
  }

  @override
  String filesNotAWallpaper(String name) {
    return 'ใช้ $name เป็นวอลเปเปอร์ไม่ได้';
  }

  @override
  String filesNotFound(String location) {
    return 'ไม่พบ $location';
  }

  @override
  String get filesNoSources => 'ไม่มีไฟล์ให้แสดง';

  @override
  String get filesNoSourcesBody => 'เดสก์ท็อปนี้ไม่มีแหล่งไฟล์';

  @override
  String filesToday(String time) {
    return 'วันนี้ $time';
  }

  @override
  String filesYesterday(String time) {
    return 'เมื่อวาน $time';
  }

  @override
  String filesProblemNotFound(String name) {
    return '“$name” ไม่มีอยู่แล้ว';
  }

  @override
  String get filesProblemNotFoundItem => 'รายการนี้ไม่มีอยู่แล้ว';

  @override
  String filesProblemExists(String name) {
    return 'มีรายการชื่อ “$name” อยู่ที่นี่แล้ว';
  }

  @override
  String get filesProblemExistsItem => 'มีรายการชื่อเดียวกันอยู่ที่นี่แล้ว';

  @override
  String get filesProblemDenied => 'คุณไม่มีสิทธิ์ทำสิ่งนั้นที่นี่';

  @override
  String get filesProblemNoSpace => 'พื้นที่ไม่พอ';

  @override
  String filesProblemNoSpaceOn(String place) {
    return 'พื้นที่บน $place ไม่พอ';
  }

  @override
  String get filesProblemInvalidName => 'ใช้ชื่อนั้นไม่ได้';

  @override
  String filesProblemInvalidNameNamed(String name) {
    return 'ใช้ “$name” เป็นชื่อไม่ได้ หลีกเลี่ยง \\ / : * ? \" < > | และจุดหรือช่องว่างที่ท้ายชื่อ';
  }

  @override
  String filesProblemBusy(String name) {
    return '“$name” กำลังใช้งานอยู่ ปิดแล้วลองอีกครั้ง';
  }

  @override
  String get filesProblemBusyItem =>
      'รายการนี้กำลังใช้งานอยู่ ปิดแล้วลองอีกครั้ง';

  @override
  String get filesProblemUnsupported => 'ตำแหน่งนี้ไม่รองรับการทำงานนั้น';

  @override
  String get filesProblemUnreadable =>
      'ไฟล์นี้เสียหาย หรือถูกบีบอัดในแบบที่เปิดที่นี่ไม่ได้';

  @override
  String get filesProblemLocked => 'ไฟล์บีบอัดนี้มีรหัสผ่าน';

  @override
  String get filesProblemWrongPassword => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String filesPasswordTitle(String name) {
    return 'รหัสผ่านของ \"$name\"';
  }

  @override
  String get filesPassword => 'รหัสผ่าน';

  @override
  String get filesPasswordShow => 'แสดงรหัสผ่าน';

  @override
  String get filesPasswordHide => 'ซ่อนรหัสผ่าน';

  @override
  String filesProblemDisconnected(String place) {
    return '$place ไม่ได้เชื่อมต่อ';
  }

  @override
  String get filesProblemDisconnectedDevice => 'อุปกรณ์ไม่ได้เชื่อมต่อ';

  @override
  String get filesProblemCancelled => 'หยุดแล้ว';

  @override
  String get filesProblemFailed => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get ok => 'ตกลง';

  @override
  String filesFailedOne(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'คัดลอก “$name” ไม่ได้',
      'move': 'ย้าย “$name” ไม่ได้',
      'trash': 'ย้าย “$name” ไปถังขยะไม่ได้',
      'delete': 'ลบ “$name” ไม่ได้',
      'restore': 'กู้คืน “$name” ไม่ได้',
      'extract': 'แตกไฟล์ “$name” ไม่ได้',
      'compress': 'บีบอัด “$name” ไม่ได้',
      'other': 'ดำเนินการกับ “$name” ไม่สำเร็จ',
    });
    return '$_temp0';
  }

  @override
  String filesFailedAll(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'copy': 'คัดลอกรายการไม่ได้',
      'move': 'ย้ายรายการไม่ได้',
      'trash': 'ย้ายรายการไปถังขยะไม่ได้',
      'delete': 'ลบรายการไม่ได้',
      'restore': 'กู้คืนรายการไม่ได้',
      'extract': 'แตกไฟล์รายการไม่ได้',
      'compress': 'บีบอัดรายการไม่ได้',
      'other': 'ดำเนินการกับรายการไม่สำเร็จ',
    });
    return '$_temp0';
  }

  @override
  String filesFailedSome(String kind, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอก $count รายการไม่ได้',
      one: 'คัดลอก 1 รายการไม่ได้',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไม่ได้',
      one: 'ย้าย 1 รายการไม่ได้',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังขยะไม่ได้',
      one: 'ย้าย 1 รายการไปถังขยะไม่ได้',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการไม่ได้',
      one: 'ลบ 1 รายการไม่ได้',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กู้คืน $count รายการไม่ได้',
      one: 'กู้คืน 1 รายการไม่ได้',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แตกไฟล์ $count รายการไม่ได้',
      one: 'แตกไฟล์ 1 รายการไม่ได้',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บีบอัด $count รายการไม่ได้',
      one: 'บีบอัด 1 รายการไม่ได้',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ล้มเหลว $count รายการ',
      one: 'ล้มเหลว 1 รายการ',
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
    return 'มีโฟลเดอร์ชื่อ “$name” อยู่ที่นี่แล้ว';
  }

  @override
  String filesConflictItem(String name) {
    return 'มีรายการชื่อ “$name” อยู่ที่นี่แล้ว';
  }

  @override
  String get filesConflictForAll => 'ทำแบบนี้กับทุกรายการที่ชนกัน';

  @override
  String get filesSkip => 'ข้าม';

  @override
  String get filesKeepBoth => 'เก็บไว้ทั้งคู่';

  @override
  String get filesMerge => 'รวม';

  @override
  String get filesReplace => 'แทนที่';

  @override
  String get filesMergeHint =>
      'การรวมจะนำรายการของทั้งสองโฟลเดอร์มาไว้ด้วยกัน ไฟล์ที่ชื่อซ้ำกันจะถามทีละไฟล์';

  @override
  String get filesReplaceHint =>
      'การแทนที่จะย้ายรายการที่อยู่ตรงนั้นไปถังขยะเมื่อทำได้';

  @override
  String get filesIncoming => 'รายการที่เข้ามา';

  @override
  String get filesIncomingNewer => 'รายการที่เข้ามา · ใหม่กว่า';

  @override
  String get filesAlreadyHere => 'รายการที่มีอยู่';

  @override
  String get filesAlreadyHereNewer => 'รายการที่มีอยู่ · ใหม่กว่า';

  @override
  String filesOperationOne(String step, String name) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'กำลังคัดลอก “$name”',
      'copied': 'คัดลอก “$name” แล้ว',
      'moving': 'กำลังย้าย “$name”',
      'moved': 'ย้าย “$name” แล้ว',
      'trashing': 'กำลังย้าย “$name” ไปถังขยะ',
      'trashed': 'ย้าย “$name” ไปถังขยะแล้ว',
      'deleting': 'กำลังลบ “$name”',
      'deleted': 'ลบ “$name” แล้ว',
      'restoring': 'กำลังกู้คืน “$name”',
      'restored': 'กู้คืน “$name” แล้ว',
      'extracting': 'กำลังแตกไฟล์ “$name”',
      'extracted': 'แตกไฟล์ “$name” แล้ว',
      'compressing': 'กำลังบีบอัด “$name”',
      'compressed': 'บีบอัด “$name” แล้ว',
      'other': '“$name”',
    });
    return '$_temp0';
  }

  @override
  String filesOperationOneTo(String step, String name, String target) {
    String _temp0 = intl.Intl.selectLogic(step, {
      'copying': 'กำลังคัดลอก “$name” ไปที่ $target',
      'copied': 'คัดลอก “$name” ไปที่ $target แล้ว',
      'moving': 'กำลังย้าย “$name” ไปที่ $target',
      'moved': 'ย้าย “$name” ไปที่ $target แล้ว',
      'other': '“$name” → $target',
    });
    return '$_temp0';
  }

  @override
  String filesOperationMany(String step, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังคัดลอก $count รายการ',
      one: 'กำลังคัดลอก 1 รายการ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอก $count รายการแล้ว',
      one: 'คัดลอก 1 รายการแล้ว',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังย้าย $count รายการ',
      one: 'กำลังย้าย 1 รายการ',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการแล้ว',
      one: 'ย้าย 1 รายการแล้ว',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังย้าย $count รายการไปถังขยะ',
      one: 'กำลังย้าย 1 รายการไปถังขยะ',
    );
    String _temp5 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังขยะแล้ว',
      one: 'ย้าย 1 รายการไปถังขยะแล้ว',
    );
    String _temp6 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังลบ $count รายการ',
      one: 'กำลังลบ 1 รายการ',
    );
    String _temp7 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการแล้ว',
      one: 'ลบ 1 รายการแล้ว',
    );
    String _temp8 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังกู้คืน $count รายการ',
      one: 'กำลังกู้คืน 1 รายการ',
    );
    String _temp9 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กู้คืน $count รายการแล้ว',
      one: 'กู้คืน 1 รายการแล้ว',
    );
    String _temp10 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังแตกไฟล์ $count รายการ',
      one: 'กำลังแตกไฟล์ 1 รายการ',
    );
    String _temp11 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แตกไฟล์ $count รายการแล้ว',
      one: 'แตกไฟล์ 1 รายการแล้ว',
    );
    String _temp12 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังบีบอัด $count รายการ',
      one: 'กำลังบีบอัด 1 รายการ',
    );
    String _temp13 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บีบอัด $count รายการแล้ว',
      one: 'บีบอัด 1 รายการแล้ว',
    );
    String _temp14 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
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
      other: 'กำลังคัดลอก $count รายการไปที่ $target',
      one: 'กำลังคัดลอก 1 รายการไปที่ $target',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คัดลอก $count รายการไปที่ $target แล้ว',
      one: 'คัดลอก 1 รายการไปที่ $target แล้ว',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังย้าย $count รายการไปที่ $target',
      one: 'กำลังย้าย 1 รายการไปที่ $target',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปที่ $target แล้ว',
      one: 'ย้าย 1 รายการไปที่ $target แล้ว',
    );
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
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
      other: 'เลือก $selected จาก $count รายการ',
      one: 'เลือก $selected จาก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String filesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String filesHiddenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ซ่อนอยู่ $count รายการ',
      one: 'ซ่อนอยู่ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesFiltered => 'กรองแล้ว';

  @override
  String get filesSearching => 'กำลังค้นหาในโฟลเดอร์ย่อย…';

  @override
  String get filesSearchingStill => 'กำลังค้นหาในโฟลเดอร์ย่อย…';

  @override
  String get filesFoundMore => 'แสดงเฉพาะรายการแรก ๆ ที่พบ';

  @override
  String get filesReadOnly => 'อ่านอย่างเดียว';

  @override
  String get filesSomeFailed => 'บางรายการล้มเหลว';

  @override
  String get filesOperationsDone => 'เสร็จสิ้น';

  @override
  String filesOperationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การดำเนินการ',
      one: '1 การดำเนินการ',
    );
    return '$_temp0';
  }

  @override
  String filesOperationsStatus(String status) {
    return 'การดำเนินการกับไฟล์: $status';
  }

  @override
  String get filesOperations => 'การดำเนินการกับไฟล์';

  @override
  String get filesOperationsHeading => 'การดำเนินการ';

  @override
  String get filesClearFinished => 'ล้างรายการที่เสร็จแล้ว';

  @override
  String filesProgressItems(int done, int total) {
    return '$done จาก $total';
  }

  @override
  String filesProgressBytes(String done, String total) {
    return '$done จาก $total';
  }

  @override
  String filesStoppedAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'หยุดหลังจาก $count รายการ',
      one: 'หยุดหลังจาก 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get filesFinished => 'เสร็จสิ้น';

  @override
  String get filesStop => 'หยุด';

  @override
  String get filesShowDetails => 'รายละเอียด';

  @override
  String get filesKindFolder => 'โฟลเดอร์';

  @override
  String get filesKindFile => 'ไฟล์';

  @override
  String filesKindOf(String kind, String ext) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'text': 'ข้อความ $ext',
      'code': 'ไฟล์ซอร์ส $ext',
      'image': 'รูปภาพ $ext',
      'audio': 'เสียง $ext',
      'video': 'วิดีโอ $ext',
      'archive': 'ไฟล์บีบอัด $ext',
      'document': 'เอกสาร $ext',
      'other': 'ไฟล์ $ext',
    });
    return '$_temp0';
  }

  @override
  String get filesItemActions => 'การทำงานกับรายการ';

  @override
  String get filesFolderActions => 'การทำงานกับโฟลเดอร์';

  @override
  String filesNeedsPermission(String place) {
    return '$place ต้องได้รับอนุญาตจากคุณ';
  }

  @override
  String filesNotConnected(String place) {
    return '$place ไม่ได้เชื่อมต่อ';
  }

  @override
  String get filesAllowAccessHint =>
      'อนุญาตการเข้าถึงเพื่อให้ ไฟล์ แสดงและเปลี่ยนแปลงไฟล์ที่นี่ได้';

  @override
  String get filesReconnectHint =>
      'เชื่อมต่ออีกครั้งเพื่อดูไฟล์ของอุปกรณ์นี้อีกครั้ง';

  @override
  String get filesFix => 'แก้ไข';

  @override
  String get filesTryAgain => 'ลองอีกครั้ง';

  @override
  String get filesNoPermissionFolder => 'คุณไม่มีสิทธิ์เปิดโฟลเดอร์นี้';

  @override
  String get filesFolderGone => 'โฟลเดอร์นี้ไม่มีอยู่แล้ว';

  @override
  String get filesFolderGoneHint => 'อาจถูกย้าย เปลี่ยนชื่อ หรือลบไปแล้ว';

  @override
  String get filesCantBrowse => 'เรียกดูตำแหน่งนี้ไม่ได้';

  @override
  String get filesCantOpenFolder => 'เปิดโฟลเดอร์นี้ไม่ได้';

  @override
  String get filesCantOpenFolderHint =>
      'ตรวจสอบว่ายังใช้งานได้อยู่ แล้วลองอีกครั้ง';

  @override
  String get filesGoBack => 'ย้อนกลับ';

  @override
  String filesGoTo(String place) {
    return 'ไปที่ $place';
  }

  @override
  String get filesTrashEmpty => 'ถังขยะว่างเปล่า';

  @override
  String get filesTrashEmptyHint =>
      'รายการที่คุณย้ายไปถังขยะจะอยู่ที่นี่จนกว่าคุณจะล้างถังขยะ';

  @override
  String filesNoMatches(String filter) {
    return 'ไม่มีรายการที่ตรงกับ “$filter”';
  }

  @override
  String get filesFolderEmpty => 'โฟลเดอร์นี้ว่างเปล่า';

  @override
  String filesHiddenNotShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไม่ได้แสดงรายการที่ซ่อนอยู่ $count รายการ',
      one: 'ไม่ได้แสดงรายการที่ซ่อนอยู่ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String filesSortedAscending(String column) {
    return '$column เรียงจากน้อยไปมาก';
  }

  @override
  String filesSortedDescending(String column) {
    return '$column เรียงจากมากไปน้อย';
  }

  @override
  String get filesColumnFrom => 'ตำแหน่งเดิม';

  @override
  String get filesColumnDeleted => 'วันที่ลบ';

  @override
  String get filesItemCut => 'ตัดแล้ว';

  @override
  String filesTrashedFrom(String name, String place) {
    return '$name ลบจาก $place';
  }

  @override
  String get filesTrash => 'ถังขยะ';

  @override
  String filesFilterNamed(String folder) {
    return 'ค้นหาใน $folder';
  }

  @override
  String get filesCloseFilter => 'ปิดการค้นหา';

  @override
  String get filesHideSidebar => 'ซ่อนแถบด้านข้าง';

  @override
  String get filesShowSidebar => 'แสดงแถบด้านข้าง';

  @override
  String get filesLocation => 'ตำแหน่ง';

  @override
  String get filesEditLocation => 'แก้ไขตำแหน่ง';

  @override
  String filesFoldersIn(String folder) {
    return 'โฟลเดอร์ใน $folder';
  }

  @override
  String get filesCantList => 'แสดงรายการในโฟลเดอร์นี้ไม่ได้';

  @override
  String get filesNoFoldersInside => 'ไม่มีโฟลเดอร์ข้างใน';

  @override
  String get filesNoMatchingFolders => 'ไม่มีโฟลเดอร์ที่ตรงกัน';

  @override
  String get filesFilterFolders => 'กรองโฟลเดอร์';

  @override
  String filesTabIn(String title, String parent) {
    return '$title — $parent';
  }

  @override
  String get filesCloseOtherTabs => 'ปิดแท็บอื่น';

  @override
  String get filesCloseTabsRight => 'ปิดแท็บทางขวา';

  @override
  String get filesCloseAllTabs => 'ปิดทั้งหมด';

  @override
  String get filesCloseThisTab => 'ปิดแท็บนี้';

  @override
  String get filesTab => 'แท็บ';

  @override
  String get filesTabs => 'แท็บ';

  @override
  String filesTabCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แท็บ',
      one: '1 แท็บ',
    );
    return '$_temp0';
  }

  @override
  String filesTabPosition(String title, int number, int total) {
    return '$title แท็บ $number จาก $total';
  }

  @override
  String get filesPlaces => 'ตำแหน่ง';

  @override
  String filesPreviewOf(String name) {
    return 'ตัวอย่างของ $name';
  }

  @override
  String get filesClosePreview => 'ปิดตัวอย่าง';

  @override
  String filesModifiedAt(String date) {
    return 'แก้ไขเมื่อ $date';
  }

  @override
  String filesShowingFirst(String size) {
    return 'แสดงเฉพาะ $size แรก';
  }

  @override
  String get filesEditCopy => 'แก้ไขสำเนา';

  @override
  String get filesCantPreview => 'แสดงตัวอย่างไฟล์นี้ไม่ได้';

  @override
  String get filesCantShowImage => 'แสดงรูปภาพนี้ไม่ได้';

  @override
  String get filesPlaceHome => 'โฮม';

  @override
  String get filesPlaceDesktop => 'เดสก์ท็อป';

  @override
  String get filesPlaceDocuments => 'เอกสาร';

  @override
  String get filesPlaceDownloads => 'ดาวน์โหลด';

  @override
  String get filesPlacePictures => 'รูปภาพ';

  @override
  String get filesPlaceMusic => 'เพลง';

  @override
  String get filesPlaceVideos => 'วิดีโอ';

  @override
  String get filesPlace => 'ตำแหน่ง';

  @override
  String get filesMoveUp => 'เลื่อนขึ้น';

  @override
  String filesSectionCollapsed(String title) {
    return '$title ยุบอยู่';
  }

  @override
  String filesSectionExpanded(String title) {
    return '$title ขยายอยู่';
  }

  @override
  String get filesClosePlaces => 'ปิดรายการตำแหน่ง';

  @override
  String get filesPinned => 'ปักหมุดไว้';

  @override
  String filesNeedsPermissionLong(String place) {
    return '$place ต้องได้รับอนุญาตจากคุณก่อน ไฟล์ จึงจะแสดงได้';
  }

  @override
  String get filesAllFiles => 'ไฟล์ทั้งหมด';

  @override
  String get filesCantOpenRetry => 'เปิดโฟลเดอร์นี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get filesCantOpenShort => 'เปิดไม่ได้';

  @override
  String get filesDriveLocal => 'ดิสก์ในเครื่อง';

  @override
  String get filesDriveUsb => 'ไดรฟ์ USB';

  @override
  String get filesDriveNetwork => 'ไดรฟ์เครือข่าย';

  @override
  String get filesDriveDisc => 'ไดรฟ์ดิสก์';

  @override
  String filesDriveLetter(String name, String letter) {
    return '$name ($letter:)';
  }
}
