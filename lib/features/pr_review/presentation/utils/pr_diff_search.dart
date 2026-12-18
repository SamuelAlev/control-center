import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/services/diff_parser.dart';
import 'package:control_center/features/messaging/presentation/ide/search_line_preview.dart';
import 'package:control_center/features/messaging/providers/repo_content_search_provider.dart';

/// One line of a diff that matches a search: its number on the side it lives
/// on (the old file's for a `removed` line, the new file's otherwise).
typedef PrDiffSearchLine = ({int line, String text, bool removed});

/// A file's matching diff lines, in the order the diff shows them.
typedef PrDiffSearchFile = ({String path, List<PrDiffSearchLine> lines});

/// Matching lines kept per file, and across the whole search: the limits the
/// server's content search answers with, so both scopes list alike.
const _kMaxPerFile = 50;
const _kMaxTotal = 2000;

/// Searches the lines the pull request's diff shows: added, removed and
/// context lines of every file in [files], from their patches.
///
/// It reads what the client already holds, so it needs no worktree and
/// answers at once. A file whose patch did not come (binary, or too large for
/// the forge to send) has no lines to search. [options]' include and exclude
/// globs filter by path the way a git pathspec does.
List<PrDiffSearchFile> searchPrDiff(
  List<PrFile> files,
  String query,
  ContentSearchOptions options,
) {
  final pattern = contentSearchPattern(query, options);
  if (pattern == null) {
    return const [];
  }
  final include = _globs(options.include);
  final exclude = _globs(options.exclude);
  final out = <PrDiffSearchFile>[];
  var total = 0;
  for (final file in files) {
    if (total >= _kMaxTotal) {
      break;
    }
    final path = file.filename;
    if (file.patch.isEmpty ||
        (include.isNotEmpty && !include.any((glob) => glob(path))) ||
        exclude.any((glob) => glob(path))) {
      continue;
    }
    final lines = <PrDiffSearchLine>[];
    for (final line in parseUnifiedDiff(file.patch)) {
      final removed = line.kind == DiffLineKind.deletion;
      final number = switch (line.kind) {
        DiffLineKind.context || DiffLineKind.addition => line.newLine,
        DiffLineKind.deletion => line.oldLine,
        DiffLineKind.hunkHeader || DiffLineKind.expandGap => null,
      };
      if (number == null || !_matches(pattern, line.content)) {
        continue;
      }
      lines.add((line: number, text: line.content, removed: removed));
      total++;
      if (lines.length >= _kMaxPerFile || total >= _kMaxTotal) {
        break;
      }
    }
    if (lines.isNotEmpty) {
      out.add((path: path, lines: lines));
    }
  }
  return out;
}

/// Whether [pattern] finds something in [text]. An empty match (`a*` on a
/// line without an `a`) is not a hit: it would list every line.
bool _matches(RegExp pattern, String text) {
  for (final match in pattern.allMatches(text)) {
    if (match.end > match.start) {
      return true;
    }
  }
  return false;
}

/// The comma- or space-separated globs of [raw] as path tests.
///
/// Git's default pathspec: `*` matches across `/`, `?` is one character, and
/// a pattern also names everything under the folder it spells. Case is
/// ignored, as the server's filter does.
List<bool Function(String path)> _globs(String raw) {
  return [
    for (final glob in raw.split(RegExp(r'[,\s]+')))
      if (glob.isNotEmpty) _glob(glob),
  ];
}

bool Function(String path) _glob(String glob) {
  final buffer = StringBuffer('^');
  for (var i = 0; i < glob.length; i++) {
    final c = glob[i];
    buffer.write(switch (c) {
      '*' => '.*',
      '?' => '.',
      _ => RegExp.escape(c),
    });
  }
  final spelled = glob.endsWith('/') ? '.*' : '(?:/.*)?';
  final expression = RegExp('$buffer$spelled\$', caseSensitive: false);
  return expression.hasMatch;
}
