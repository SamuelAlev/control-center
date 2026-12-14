import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A GitHub bot is never shown as `name[bot]`: its name renders without the
/// suffix, followed by a "Bot" badge, through one seam (`GitHubLoginLabel`,
/// `githubAccountName`, `githubAccountSemanticsLabel` in
/// `lib/shared/widgets/github_login_label.dart`; `GitHubAccountLabel` on the
/// phone).
///
/// Source-level, like the other ratchets. Two checks:
///
/// 1. No client presentation code spells `[bot]` outside a comment: stripping
///    or testing the suffix by hand is how the raw login leaked before. The
///    domain helpers (`isGitHubBotLogin`, `githubBotDisplayName`,
///    `githubBotLogin`) own the suffix.
/// 2. No `Text(...)` whose text is a `.login` field, except the listed sites,
///    each of which can only name a person or organization (team members,
///    org members, assignees) or sits behind a bot branch.
///
/// Limits: this is a grep, not a type check. A login copied into a local
/// variable or passed through a helper before reaching a [Text] is not seen,
/// nor is a login interpolated into a localized sentence. Review still owns
/// those.
const _roots = [
  'lib/features',
  'lib/shared/widgets',
  'apps/cc_remote/lib/screens',
  'apps/cc_remote/lib/widgets',
];

/// Path → number of `Text(<…>.login…)` sites allowed there, and why.
const _allowedLoginTexts = <String, int>{
  // The `@login` handle line, reached only after the bot branch returned.
  'lib/features/pr_review/presentation/widgets/pr_meta_strip.dart': 2,
  // Members of a GitHub team: people only.
  'lib/features/pr_review/presentation/widgets/pr_team_member_reviews.dart': 1,
  // Organization members picked for assignment: people only.
  'lib/features/pr_review/presentation/widgets/pr_table/pr_bulk_action_bar.dart':
      1,
  // PR assignees: GitHub cannot assign an App.
  'lib/features/pr_review/presentation/widgets/pr_sidebar.dart': 1,
  // A profile page's organizations.
  'lib/features/user_profiles/presentation/screens/user_profile_screen.dart': 1,
  // A person's or organization's profile header (an App profile's login is
  // its bare slug).
  'lib/shared/widgets/github_user_profile_header.dart': 1,
};

final _comment = RegExp(r'^\s*//');
final _loginText = RegExp(r'\bText\(\s*([^,;]*?\.login(?:WithName)?\b)');

Iterable<File> _dartFiles() sync* {
  for (final root in _roots) {
    final dir = Directory(root);
    expect(dir.existsSync(), isTrue, reason: 'Scan root moved: $root');
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is File &&
          entity.path.endsWith('.dart') &&
          !entity.path.endsWith('.g.dart') &&
          !entity.path.contains('/l10n/')) {
        yield entity;
      }
    }
  }
}

bool _isPresentation(String path) =>
    path.contains('/presentation/') ||
    path.startsWith('lib/shared/widgets/') ||
    path.startsWith('apps/cc_remote/');

void main() {
  test('client presentation never spells the `[bot]` suffix', () {
    final offenders = <String>[];
    var scanned = 0;
    for (final file in _dartFiles()) {
      if (!_isPresentation(file.path)) {
        continue;
      }
      scanned++;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (!_comment.hasMatch(lines[i]) && lines[i].contains('[bot]')) {
          offenders.add('${file.path}:${i + 1}: ${lines[i].trim()}');
        }
      }
    }
    expect(scanned, greaterThan(100), reason: 'Scan found too few files.');
    expect(
      offenders,
      isEmpty,
      reason:
          'Render GitHub accounts through GitHubLoginLabel / '
          'githubAccountName (phone: GitHubAccountLabel) and test the suffix '
          'with isGitHubBotLogin:\n${offenders.join('\n')}',
    );
  });

  test('no Text renders a raw `.login` outside the person-only sites', () {
    final counts = <String, int>{};
    final sites = <String, List<String>>{};
    for (final file in _dartFiles()) {
      final source = file.readAsStringSync();
      for (final match in _loginText.allMatches(source)) {
        if (match.group(1)!.contains('githubAccountName(')) {
          continue;
        }
        counts[file.path] = (counts[file.path] ?? 0) + 1;
        sites.putIfAbsent(file.path, () => []).add(match.group(1)!.trim());
      }
    }
    final unexpected = <String>[
      for (final entry in counts.entries)
        if (entry.value > (_allowedLoginTexts[entry.key] ?? 0))
          '${entry.key}: ${sites[entry.key]!.join(' | ')}',
    ];
    expect(
      unexpected,
      isEmpty,
      reason:
          'A login can be a bot. Render it with GitHubLoginLabel (or '
          'githubAccountName for plain text) instead:\n${unexpected.join('\n')}',
    );
    final stale = <String>[
      for (final entry in _allowedLoginTexts.entries)
        if ((counts[entry.key] ?? 0) < entry.value)
          '${entry.key}: allows ${entry.value}, has ${counts[entry.key] ?? 0}',
    ];
    expect(
      stale,
      isEmpty,
      reason: 'Shrink the allowlist to what is left:\n${stale.join('\n')}',
    );
  });
}
