import '../browser/browser_tab.dart';
import '../l10n.dart';

/// Titles for tabs, with the parent folder added where names repeat.
List<String> tabTitles(List<BrowserTab> tabs) {
  final titles = [for (final tab in tabs) tab.title];
  final counts = <String, int>{};
  for (final title in titles) {
    counts[title] = (counts[title] ?? 0) + 1;
  }
  return [
    for (var i = 0; i < tabs.length; i++)
      if ((counts[titles[i]] ?? 0) > 1 && tabs[i].trail.length > 1)
        filesL10n().filesTabIn(
          titles[i],
          tabs[i].trail[tabs[i].trail.length - 2].name,
        )
      else if ((counts[titles[i]] ?? 0) > 1 && tabs[i].place.trash)
        filesL10n().filesTabIn(titles[i], tabs[i].source.label)
      else
        titles[i],
  ];
}
