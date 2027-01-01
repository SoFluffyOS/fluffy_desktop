import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/foundation.dart';

/// An item together with the source it belongs to.
@immutable
class FileRef {
  const FileRef(this.source, this.entry, {this.folder});

  final FileSource source;
  final FileEntry entry;

  /// The folder it's in, where that isn't the one on screen: a search found
  /// it further inside.
  final ResourceId? folder;

  ResourceId get id => entry.id;

  @override
  bool operator ==(Object other) =>
      other is FileRef && other.source.id == source.id && other.id == id;

  @override
  int get hashCode => Object.hash(source.id, id);
}

/// A folder the user pinned to the sidebar.
@immutable
class FilePin {
  const FilePin(this.source, this.id, this.label);

  final SourceId source;
  final ResourceId id;
  final String label;

  Map<String, String> toJson() => {
    'source': source.value,
    'id': id.value,
    'label': label,
  };

  @override
  bool operator ==(Object other) =>
      other is FilePin && other.source == source && other.id == id;

  @override
  int get hashCode => Object.hash(source, id);
}
