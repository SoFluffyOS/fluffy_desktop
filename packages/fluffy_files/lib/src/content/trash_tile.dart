import 'package:fluffy_design/fluffy_design.dart';
import 'package:fluffy_desktop_core/fluffy_desktop_core.dart';
import 'package:flutter/widgets.dart';

import '../common/formatting.dart';
import '../common/item_icon.dart';
import 'details_cell.dart';

/// A deleted item: its name, where it was and when it was deleted.
class TrashTile extends StatelessWidget {
  const TrashTile({
    super.key,
    required this.ticket,
    required this.from,
    required this.selected,
  });

  final TrashTicket ticket;

  /// The path it was deleted from.
  final String from;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final entry = FileEntry(
      id: ResourceId(ticket.token),
      name: ticket.name,
      folder: ticket.folder,
      size: ticket.size,
    );
    final secondary = TextStyle(fontSize: 12, color: palette.secondaryText);
    return Container(
      margin: const EdgeInsets.all(1),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: roundedDecoration(
        BorderRadius.circular(6),
        color: selected ? palette.selected : null,
      ),
      child: Row(
        children: [
          ItemIcon(entry: entry, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              ticket.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13),
            ),
          ),
          SizedBox(
            width: 225,
            child: DetailsCell(
              from,
              style: secondary,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            width: 155,
            child: DetailsCell(formatDate(ticket.trashed), style: secondary),
          ),
        ],
      ),
    );
  }
}
