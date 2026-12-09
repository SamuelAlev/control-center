import 'dart:io';
import 'dart:isolate';

import 'package:cc_harness/tools.dart';
import 'package:cc_harness_runtime/src/tools/workspace_paths.dart';
import 'package:path/path.dart' as p;

/// Finds files matching a glob pattern, returned newest-first.
///
/// Supports `*` (any run within a path segment), `**` (any depth) and `?`.
/// Skips VCS / build directories.
class FindTool extends HarnessTool {
  /// Creates a [FindTool].
  FindTool({this.maxResults = 200});

  /// Cap on the number of paths returned.
  final int maxResults;

  @override
  String get name => 'find';

  @override
  String get resultNote =>
      '{files: string[] (newest first), total: number, truncated: '
      'boolean}.';

  @override
  String get description =>
      "Find files matching a glob pattern (e.g. '**/*.dart'). Returns paths "
      'sorted by modification time, newest first.';

  @override
  ToolApprovalTier get approvalTier => ToolApprovalTier.read;

  /// Audited safe for speculative (early) execution: a read-only glob walk
  /// inside the workspace boundary, capped by [maxResults]. It writes nothing
  /// and prompts nothing, so an early start can only cost the walk.
  @override
  bool get speculativeReadSafe => true;

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'pattern': {
        'type': 'string',
        'description': "Glob pattern (e.g. '**/*.dart').",
      },
      'path': {
        'type': 'string',
        'description': 'Base directory (default: workspace root).',
      },
    },
    'required': ['pattern'],
  };

  @override
  Map<String, dynamic> get outputSchema => const {
    'type': 'object',
    'properties': {
      'files': {
        'type': 'array',
        'items': {'type': 'string'},
        'description':
            'Matching paths relative to the base directory, newest first.',
      },
      'total': {
        'type': 'integer',
        'description': 'How many files matched, shown or not.',
      },
      'truncated': {
        'type': 'boolean',
        'description': 'Whether more files matched than `files` lists.',
      },
    },
    'required': ['files', 'total', 'truncated'],
  };

  @override
  Future<HarnessToolResult> execute(
    Map<String, dynamic> args,
    HarnessToolContext context,
  ) async {
    final pattern = args['pattern'];
    if (pattern is! String || pattern.isEmpty) {
      return HarnessToolResult.error('Missing or invalid argument: pattern');
    }
    final wrongType = wrongArgumentType(args, const {'path': ArgShape.string});
    if (wrongType != null) {
      return HarnessToolResult.error('Missing or invalid argument: $wrongType');
    }
    final rawPath = args['path'] as String? ?? '.';
    final base = resolveInsideWorkspace(
      context.workingDirectory,
      rawPath,
      sharedRoots: context.sharedRoots,
    );
    if (base == null) {
      return HarnessToolResult.error(
        outsideWorkspaceMessage(
          'search',
          rawPath,
          workspaceRoot: context.workingDirectory,
          sharedRoots: context.sharedRoots,
        ),
      );
    }
    final dir = Directory(base);
    if (!dir.existsSync()) {
      return HarnessToolResult.error('Directory not found: $rawPath');
    }
    // The recursive walk plus a `statSync` per match is seconds of blocked
    // event loop on a monorepo workspace, and this tool is embedded in
    // cc_server. Do all of it on a worker isolate.
    final workspaceRoot = context.workingDirectory;
    final sharedRoots = context.sharedRoots.toList(growable: false);
    final (matches, listError) = await Isolate.run(
      () => _walk(base, workspaceRoot, sharedRoots, pattern),
    );
    if (listError != null) {
      return HarnessToolResult.error('Failed to list $rawPath: $listError');
    }
    if (matches.isEmpty) {
      return HarnessToolResult.success(
        'No files match $pattern.',
        structured: const {'files': <String>[], 'total': 0, 'truncated': false},
      );
    }
    matches.sort((a, b) => b.$2.compareTo(a.$2));
    final shown = matches.take(maxResults).map((m) => m.$1).toList();
    final buffer = StringBuffer(shown.join('\n'));
    if (matches.length > maxResults) {
      buffer.write('\n\n(${matches.length} total; showing first $maxResults)');
    }
    return HarnessToolResult.success(
      buffer.toString(),
      structured: {
        'files': shown,
        'total': matches.length,
        'truncated': matches.length > maxResults,
      },
    );
  }

  /// The walk + glob match + mtime stat, run inside a worker isolate.
  static (List<(String, DateTime)>, String?) _walk(
    String base,
    String workspaceRoot,
    List<String> sharedRoots,
    String pattern,
  ) {
    final regex = _globToRegExp(pattern);
    final matches = <(String, DateTime)>[];
    final List<FileSystemEntity> entities;
    try {
      entities = listWorkspaceTree(
        base,
        workspaceRoot: workspaceRoot,
        skipDirNames: ignoredWorkspaceDirNames,
        sharedRoots: sharedRoots,
      );
    } on FileSystemException catch (e) {
      return (const [], e.message);
    }
    for (final entity in entities) {
      if (entity is! File) {
        continue;
      }
      final rel = p.relative(entity.path, from: base);
      if (_isIgnored(rel)) {
        continue;
      }
      if (regex.hasMatch(rel)) {
        try {
          matches.add((rel, entity.statSync().modified));
        } on FileSystemException {
          continue; // deleted or unreadable since the listing
        }
      }
    }
    return (matches, null);
  }

  static bool _isIgnored(String relativePath) =>
      p.split(relativePath).any(ignoredWorkspaceDirNames.contains);

  /// Translates a glob to a regex, with `**` matching across path separators
  /// and `*`/`?` matching within a segment.
  static RegExp _globToRegExp(String glob) {
    final buffer = StringBuffer('^');
    for (var i = 0; i < glob.length; i++) {
      final char = glob[i];
      if (char == '*') {
        if (i + 1 < glob.length && glob[i + 1] == '*') {
          // `**/` matches zero or more leading path segments (including none),
          // so `**/*.dart` matches both top-level and nested files.
          if (i + 2 < glob.length && glob[i + 2] == '/') {
            buffer.write('(?:.*/)?');
            i += 2;
          } else {
            buffer.write('.*');
            i++;
          }
        } else {
          buffer.write('[^/]*');
        }
      } else if (char == '?') {
        buffer.write('[^/]');
      } else if ('.()[]{}\$^+|\\'.contains(char)) {
        buffer
          ..write(r'\')
          ..write(char);
      } else {
        buffer.write(char);
      }
    }
    buffer.write(r'$');
    return RegExp(buffer.toString());
  }
}
