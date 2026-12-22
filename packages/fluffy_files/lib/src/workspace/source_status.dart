import 'package:flutter/foundation.dart';

import '../l10n.dart';

enum SourceState { ready, needsAccess, disconnected }

/// Why a source cannot be browsed right now, and what fixes it.
@immutable
class SourceStatus {
  const SourceStatus.ready()
    : state = SourceState.ready,
      fix = null,
      _fixLabel = null;

  /// [fixLabel] names the button that runs [fix]; Allow access by default.
  const SourceStatus.needsAccess({this.fix, this._fixLabel})
    : state = SourceState.needsAccess;

  /// [fixLabel] names the button that runs [fix]; Reconnect by default.
  const SourceStatus.disconnected({this.fix, this._fixLabel})
    : state = SourceState.disconnected;

  final SourceState state;
  final VoidCallback? fix;
  final String? _fixLabel;

  /// The host's name for [fix], or the desktop's own in the language on
  /// screen. Null while the source is ready.
  String? get fixLabel => switch (state) {
    SourceState.ready => null,
    SourceState.needsAccess => _fixLabel ?? filesL10n().filesAllowAccess,
    SourceState.disconnected => _fixLabel ?? filesL10n().filesReconnect,
  };

  bool get ready => state == SourceState.ready;
}
