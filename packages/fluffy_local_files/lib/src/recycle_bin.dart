import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

// SHFILEOPSTRUCTW with natural alignment, as declared for 64-bit Windows.
final class _FileOp extends Struct {
  external Pointer<Void> hwnd;
  @Uint32()
  external int wFunc;
  external Pointer<Utf16> pFrom;
  external Pointer<Utf16> pTo;
  @Uint16()
  external int fFlags;
  @Int32()
  external int fAnyOperationsAborted;
  external Pointer<Void> hNameMappings;
  external Pointer<Utf16> lpszProgressTitle;
}

typedef _ShFileOperationNative = Int32 Function(Pointer<_FileOp>);
typedef _ShFileOperation = int Function(Pointer<_FileOp>);

const _foDelete = 3;
const _fofSilent = 0x0004;
const _fofNoConfirmation = 0x0010;
const _fofAllowUndo = 0x0040;
const _fofNoErrorUi = 0x0400;

_ShFileOperation? _operation;

/// Moves [path] to the Recycle Bin without any system dialog. Returns false
/// when Windows refused or the user's settings delete instead.
Future<bool> recycle(String path) async {
  if (!Platform.isWindows) return false;
  final operation = _operation ??= DynamicLibrary.open('shell32.dll')
      .lookupFunction<_ShFileOperationNative, _ShFileOperation>(
        'SHFileOperationW',
      );
  return using((arena) {
    // pFrom is a list of paths ending with an extra null character.
    final units = [...path.replaceAll('/', r'\').codeUnits, 0, 0];
    final from = arena<Uint16>(units.length);
    from.asTypedList(units.length).setAll(0, units);
    final op = arena<_FileOp>();
    op.ref
      ..hwnd = nullptr
      ..wFunc = _foDelete
      ..pFrom = from.cast()
      ..pTo = nullptr
      ..fFlags = _fofAllowUndo | _fofNoConfirmation | _fofSilent | _fofNoErrorUi
      ..fAnyOperationsAborted = 0
      ..hNameMappings = nullptr
      ..lpszProgressTitle = nullptr;
    final result = operation(op);
    return result == 0 && op.ref.fAnyOperationsAborted == 0;
  });
}
