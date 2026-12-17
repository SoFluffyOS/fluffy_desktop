import 'dart:io';

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';

/// Maps an operating system error to a problem the UI can explain.
FileProblem problemFrom(Object error, [ResourceId? id]) {
  if (error is FileProblem) return error;
  if (error is! FileSystemException) return FileProblem.from(error, id);
  final code = error.osError?.errorCode;
  final kind = Platform.isWindows ? _windows(code) : _posix(code);
  return FileProblem(kind, id);
}

FileProblemKind _windows(int? code) => switch (code) {
  2 || 3 || 15 || 161 => FileProblemKind.notFound,
  5 || 19 || 1314 => FileProblemKind.denied,
  80 || 183 => FileProblemKind.exists,
  39 || 112 => FileProblemKind.noSpace,
  123 || 206 => FileProblemKind.invalidName,
  32 || 33 || 145 => FileProblemKind.busy,
  21 || 55 || 64 || 1167 => FileProblemKind.disconnected,
  _ => FileProblemKind.failed,
};

FileProblemKind _posix(int? code) => switch (code) {
  2 || 20 => FileProblemKind.notFound,
  1 || 13 || 30 => FileProblemKind.denied,
  17 || 39 || 66 => FileProblemKind.exists,
  28 || 122 => FileProblemKind.noSpace,
  22 || 36 || 63 => FileProblemKind.invalidName,
  16 || 26 => FileProblemKind.busy,
  5 || 6 || 19 || 107 || 112 => FileProblemKind.disconnected,
  _ => FileProblemKind.failed,
};

/// True for a rename that failed only because it crosses volumes.
bool crossesVolumes(FileSystemException error) {
  final code = error.osError?.errorCode;
  return Platform.isWindows ? code == 17 : code == 18;
}
