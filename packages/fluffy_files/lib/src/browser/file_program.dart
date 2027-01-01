import '../workspace/file_ref.dart';

/// A program of the host that can open a file, one line of **Open with**.
class FileProgram {
  const FileProgram({required this.label, required this.open});

  /// The program's name, in the language on screen.
  final String label;

  /// Opens the file with it. Completes with null, or with why it couldn't
  /// in the language on screen, which Files shows.
  final Future<String?> Function() open;
}

/// Hands [files] to something else on the device, such as a phone's share
/// sheet. Completes with null, or with why it couldn't in the language on
/// screen, which Files shows.
typedef FileSharer = Future<String?> Function(List<FileRef> files);

/// The programs that can open [file], the best first. Files asks each time
/// it shows a selected file's actions, so it has to be quick.
typedef FilePrograms = List<FileProgram> Function(FileRef file);
