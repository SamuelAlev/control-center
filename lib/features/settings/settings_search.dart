import 'package:cc_ui/fuzzy.dart';
import 'package:control_center/features/settings/settings_nav.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One thing on a settings page that people look for by name: a card, a row,
/// or a name that only shows up in the page's data (a model, a provider).
///
/// The sidebar search matches these as well as page names, so typing the
/// label of a switch finds the page it is on. A feature lists the entries for
/// its own pages in its `settings_contributions.dart`; pages that settings
/// owns are listed in `settings_search_index.dart`.
@immutable
class SettingsSearchEntry {
  /// An entry named by a localized string: a card label or a row title.
  const SettingsSearchEntry({
    required this.pageId,
    required String Function(AppLocalizations) this.title,
    this.sectionId,
    this.detail,
  }) : name = null;

  /// An entry named the same in every language: a product, model or
  /// protocol name ("Parakeet", "SAML").
  const SettingsSearchEntry.named({
    required this.pageId,
    required String this.name,
    this.sectionId,
  }) : title = null,
       detail = null;

  /// The `SettingsNavItem.id` of the page the entry is on.
  final String pageId;

  /// The page's subject the entry is under (`SettingsNavSection.id`), when
  /// the page has several; the result then opens the page there.
  final String? sectionId;

  /// The localized name, for a label.
  final String Function(AppLocalizations)? title;

  /// The fixed name, for a proper noun.
  final String? name;

  /// The sentence the page prints under the label, when it has one. Words
  /// in it find the entry too, so a search for what a switch does reaches
  /// it; the result still shows the label.
  final String Function(AppLocalizations)? detail;

  /// The text shown and matched.
  String text(AppLocalizations l10n) => name ?? title!(l10n);
}

/// Names a settings page shows that only exist in its data: the rig backends
/// this server reports, the agents of the workspace, the feeds a person
/// follows.
///
/// [names] runs inside a provider, so it watches the providers the page
/// itself reads and the search follows them as they load. It returns what is
/// known now (nothing while a list is still loading) and must not throw for a
/// missing workspace or a refused read: the page says that, the search just
/// has nothing to add.
@immutable
class SettingsSearchSource {
  /// Creates a [SettingsSearchSource].
  const SettingsSearchSource({
    required this.pageId,
    required this.names,
    this.sectionId,
  });

  /// The `SettingsNavItem.id` of the page that lists the names.
  final String pageId;

  /// The page's subject they are under, when it has several.
  final String? sectionId;

  /// The names as the page shows them.
  final Iterable<String> Function(Ref ref) names;
}

/// One row of the settings search results.
@immutable
class SettingsSearchResult {
  /// Creates a [SettingsSearchResult].
  const SettingsSearchResult({
    required this.group,
    required this.item,
    this.sectionId,
    this.match,
  });

  /// The scope the page is filed under.
  final SettingsNavGroup group;

  /// The page.
  final SettingsNavItem item;

  /// The subject of the page to open at, or null for its top.
  final String? sectionId;

  /// What matched on the page, or null when the page's own name did.
  final String? match;
}

/// The most results the sidebar lists: past this the query is too vague for
/// a list to help.
const int kSettingsSearchLimit = 12;

/// Ranks the settings pages in [groups] against [query].
///
/// A page matches by its own name, by one of its subjects, or by an [entries]
/// row on it. Every word of the query has to appear in the text, in any
/// order and at any place in a word ("ios simu" finds "iOS Simulator"); a
/// match at the start of the text or of its words ranks first, a page's name
/// wins over a subject and a subject over a row when they score alike, and a
/// row found only through its [SettingsSearchEntry.detail] ranks last. When
/// nothing contains the words, names are matched loosely instead (each query
/// word's letters in order inside one word, so a slip like "parkeet" still
/// lands). Each page appears once per
/// distinct thing that matched, at most [kSettingsSearchLimit]. Only pages
/// [isShown] answers true for are searched, so a result is never a page the
/// sidebar would not list.
List<SettingsSearchResult> searchSettings({
  required String query,
  required AppLocalizations l10n,
  required List<SettingsSearchEntry> entries,
  required bool Function(SettingsNavItem) isShown,
  List<SettingsNavGroup> groups = kSettingsNav,
}) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) {
    return const [];
  }
  final tokens = q.split(_spaces);
  // Each page's rows, in list order: one pass, not one per page per keystroke.
  final entriesByPage = <String, List<SettingsSearchEntry>>{};
  for (final entry in entries) {
    (entriesByPage[entry.pageId] ??= []).add(entry);
  }
  final candidates = <_Candidate>[];
  for (final group in groups) {
    for (final item in group.items) {
      if (!isShown(item)) {
        continue;
      }
      final page = item.label(l10n);
      candidates.add(
        _Candidate(SettingsSearchResult(group: group, item: item), page, 0),
      );
      final seen = <String>{page.toLowerCase()};
      for (final section in item.sections) {
        final text = section.label(l10n);
        seen.add(text.toLowerCase());
        candidates.add(
          _Candidate(
            SettingsSearchResult(
              group: group,
              item: item,
              sectionId: section.id,
              match: text,
            ),
            text,
            1,
          ),
        );
      }
      for (final entry
          in entriesByPage[item.id] ?? const <SettingsSearchEntry>[]) {
        final text = entry.text(l10n).trim();
        // A row named like its page, a subject or another row adds nothing.
        if (text.isEmpty || !seen.add(text.toLowerCase())) {
          continue;
        }
        candidates.add(
          _Candidate(
            SettingsSearchResult(
              group: group,
              item: item,
              sectionId: entry.sectionId,
              match: text,
            ),
            text,
            2,
            detail: entry.detail?.call(l10n),
          ),
        );
      }
    }
  }

  final scored = <(_Candidate candidate, int score, int order)>[];
  for (final (order, candidate) in candidates.indexed) {
    final score =
        _wordScore(q, tokens, candidate.text) ??
        switch (candidate.detail) {
          final detail? when _containsAll(tokens, detail.toLowerCase()) => 100,
          _ => null,
        };
    if (score != null) {
      scored.add((candidate, score, order));
    }
  }
  if (scored.isEmpty) {
    for (final (order, candidate) in candidates.indexed) {
      if (_looseScore(tokens, candidate.text) case final score?) {
        scored.add((candidate, score, order));
      }
    }
  }
  scored.sort((a, b) {
    if (a.$2 != b.$2) {
      return b.$2.compareTo(a.$2);
    }
    if (a.$1.tier != b.$1.tier) {
      return a.$1.tier.compareTo(b.$1.tier);
    }
    return a.$3.compareTo(b.$3);
  });
  return [for (final s in scored.take(kSettingsSearchLimit)) s.$1.result];
}

class _Candidate {
  const _Candidate(this.result, this.text, this.tier, {this.detail});

  final SettingsSearchResult result;
  final String text;

  /// 0 a page, 1 a subject, 2 a row.
  final int tier;
  final String? detail;
}

bool _containsAll(List<String> tokens, String lower) =>
    tokens.every(lower.contains);

/// The fallback for a slip of the keyboard: every query word has its letters,
/// in order, inside one word of [text]. Letters spread over a sentence do
/// not count, or any long label would match anything.
int? _looseScore(List<String> tokens, String text) {
  final words = text.toLowerCase().split(_wordBreak);
  var total = 0;
  for (final token in tokens) {
    int? best;
    for (final word in words) {
      if (fuzzyScore(token, word) case final score?
          when best == null || score > best) {
        best = score;
      }
    }
    if (best == null) {
      return null;
    }
    total += best;
  }
  return total;
}

final _wordBreak = RegExp(r'[^\p{L}\p{N}]+', unicode: true);

final _spaces = RegExp(r'\s+');

/// How well [text] holds the query: null when a word is missing.
int? _wordScore(String query, List<String> tokens, String text) {
  final lower = text.toLowerCase();
  if (!_containsAll(tokens, lower)) {
    return null;
  }
  if (lower == query) {
    return 1000;
  }
  if (lower.startsWith(query)) {
    return 800;
  }
  final words = lower.split(_wordBreak);
  if (tokens.every((token) => words.any((word) => word.startsWith(token)))) {
    return 600;
  }
  return 400;
}
