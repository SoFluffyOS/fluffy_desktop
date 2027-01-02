import 'dart:math' as math;

import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:fluffy_l10n/fluffy_l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import '../l10n.dart';

/// [bytes] in B, KB, MB, GB or TB, its number in the language's own form.
String formatSize(int bytes) {
  final locale = FluffyL10n.current.toLanguageTag();
  if (bytes < 1000) return '${NumberFormat('0', locale).format(bytes)} B';
  const units = ['KB', 'MB', 'GB', 'TB'];
  var value = bytes / 1000;
  var unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  final number = NumberFormat(value >= 100 ? '0' : '0.0', locale);
  return '${number.format(value)} ${units[unit]}';
}

/// When [time] was, short: today or yesterday with the time, the day and
/// month this year, and the day, month and year before.
String formatDate(DateTime? time, {DateTime? now}) {
  if (time == null) return '';
  final l10n = filesL10n();
  final locale = FluffyL10n.current.toLanguageTag();
  final today = now ?? DateTime.now();
  final clock = DateFormat.Hm(locale).format(time);
  final day = DateTime(time.year, time.month, time.day);
  final diff = DateTime(
    today.year,
    today.month,
    today.day,
  ).difference(day).inDays;
  if (diff == 0) return l10n.filesToday(clock);
  if (diff == 1) return l10n.filesYesterday(clock);
  return time.year == today.year
      ? DateFormat('d MMM', locale).add_Hm().format(time)
      : DateFormat('d MMM y', locale).format(time);
}

/// When [time] was, with the whole date.
String formatDateInFull(DateTime time) =>
    DateFormat.yMMMMd(FluffyL10n.current.toLanguageTag()).add_Hm().format(time);

/// The sentence for a problem. [name] is the item and [source] the place.
String problemText(FileProblem problem, {String? name, String? source}) {
  final l10n = filesL10n();
  return switch (problem.kind) {
    FileProblemKind.notFound =>
      name == null
          ? l10n.filesProblemNotFoundItem
          : l10n.filesProblemNotFound(name),
    FileProblemKind.exists =>
      name == null
          ? l10n.filesProblemExistsItem
          : l10n.filesProblemExists(name),
    FileProblemKind.denied => l10n.filesProblemDenied,
    FileProblemKind.noSpace =>
      source == null
          ? l10n.filesProblemNoSpace
          : l10n.filesProblemNoSpaceOn(source),
    FileProblemKind.invalidName =>
      name == null
          ? l10n.filesProblemInvalidName
          : l10n.filesProblemInvalidNameNamed(name),
    FileProblemKind.busy =>
      name == null ? l10n.filesProblemBusyItem : l10n.filesProblemBusy(name),
    FileProblemKind.unsupported => l10n.filesProblemUnsupported,
    FileProblemKind.disconnected =>
      source == null
          ? l10n.filesProblemDisconnectedDevice
          : l10n.filesProblemDisconnected(source),
    FileProblemKind.unreadable => l10n.filesProblemUnreadable,
    FileProblemKind.locked => l10n.filesProblemLocked,
    FileProblemKind.wrongPassword => l10n.filesProblemWrongPassword,
    FileProblemKind.cancelled => l10n.filesProblemCancelled,
    FileProblemKind.failed => l10n.filesProblemFailed,
  };
}

/// [base] plus what larger text adds to one line of 13-point type, so bars
/// and rows keep room for their labels.
double grownForText(BuildContext context, double base) {
  final scaled = MediaQuery.textScalerOf(context).scale(13);
  return base + math.max(0, scaled - 13);
}

/// What [entry] is, such as Folder or PDF document.
String kindLabel(FileEntry entry) {
  final l10n = filesL10n();
  if (entry.folder) return l10n.filesKindFolder;
  final ext = entry.extension.toUpperCase();
  return ext.isEmpty
      ? l10n.filesKindFile
      : l10n.filesKindOf(entry.kind.name, ext);
}
