import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// Import boundaries (which file may depend on which) are not checked here:
// they are rules in .dependency-cruiser.json at the repository root, run by
// scripts/dependency_cruiser.sh. This file keeps the checks that read
// declarations and identifiers rather than imports.
void main() {
  final projectRoot = Directory.current.path;

  group('MCP tool constructors must not receive Ref', () {
    test('no MCP tool receives Ref in constructor', () {
      // The MCP tool surface moved to `packages/cc_mcp` in the backend
      // exodus. This guard kept scanning `lib/features/mcp/application/tools`,
      // which no longer exists — and RETURNED on the missing directory, so it
      // passed vacuously for months. Fail loudly on a missing scan root
      // instead: a guard that cannot find its subject is broken, not satisfied.
      final toolsDir = Directory('$projectRoot/packages/cc_mcp/lib/src/tools');
      expect(
        toolsDir.existsSync(),
        isTrue,
        reason:
            'MCP tool scan root is missing: ${toolsDir.path}. If the tools '
            'moved again, re-aim this guard rather than letting it pass.',
      );

      final violations = <String>[];
      for (final file in toolsDir.listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) {
          continue;
        }
        final content = file.readAsStringSync();
        final lines = content.split('\n');

        // `Ref` as a TYPE, not as a substring. The previous `contains('Ref')`
        // flagged `RefreshFeedsTool` and every `refresh…` parameter, which is
        // the kind of noise that gets a guard disabled rather than obeyed.
        final refType = RegExp(r'(?<![A-Za-z0-9_])Ref[?\s]');

        var inClass = false;
        var className = '';
        var inConstructor = false;

        for (final line in lines) {
          if (line.trimLeft().startsWith('class ') && line.contains('Tool')) {
            inClass = true;
            className = line.trimLeft().split(' ')[1].split('(')[0];
          }

          if (inClass && line.contains(className) && line.contains('{')) {
            inConstructor = true;
          }

          if (inConstructor && refType.hasMatch(line)) {
            violations.add('$className in ${file.path} has Ref parameter');
            inConstructor = false;
          }

          if (inConstructor &&
              (line.trim() == ')' ||
                  line.trim().startsWith(')') ||
                  line.contains(');'))) {
            inConstructor = false;
          }
        }
      }

      expect(violations, isEmpty, reason: violations.join('\n'));
    });
  });

  group('Domain entities must override == and hashCode', () {
    test('all domain entity classes override == and hashCode', () {
      // Entities live in the SHARED KERNEL now, not under `lib/`. This guard
      // kept scanning `lib/core/domain/entities` + `lib/features/*/domain/
      // entities`, both emptied by the backend exodus, and passed on an empty
      // list — so `packages/cc_domain`'s entities were unpoliced entirely.
      final entityDirs = _domainDirs(projectRoot, 'entities');
      expect(
        entityDirs,
        isNotEmpty,
        reason:
            'No domain entity directories found under packages/cc_domain — '
            're-aim this guard rather than letting it pass vacuously.',
      );

      final allow = _readAllowlist(
        projectRoot,
        'test/core/migration_allowlists/domain_entities_without_equality.txt',
      );
      final stale = <String>{...allow};
      final violations = <String>[];
      for (final entitiesDir in entityDirs) {
        for (final file in entitiesDir.listSync().whereType<File>()) {
          if (!file.path.endsWith('.dart')) {
            continue;
          }
          if (file.path.contains('.g.dart')) {
            continue;
          }

          final content = file.readAsStringSync();

          final hasClass = RegExp(
            r'^(?:abstract\s+)?(?:sealed\s+)?class (\w+)',
            multiLine: true,
          ).hasMatch(content);
          if (!hasClass) {
            continue;
          }

          final hasEqualsOverride = content.contains('bool operator ==(');
          final hasHashCodeOverride = content.contains('int get hashCode');
          if (hasEqualsOverride && hasHashCodeOverride) {
            continue;
          }
          final rel = file.path
              .substring(projectRoot.length + 1)
              .replaceAll(r'\', '/');
          stale.remove(rel);
          if (allow.contains(rel)) {
            continue;
          }
          if (!hasEqualsOverride && !hasHashCodeOverride) {
            violations.add('$rel: no == or hashCode override');
          } else if (!hasEqualsOverride) {
            violations.add('$rel: missing == override');
          } else {
            violations.add('$rel: missing hashCode override');
          }
        }
      }

      expect(violations..sort(), isEmpty, reason: violations.join('\n'));
      expect(
        stale.toList()..sort(),
        isEmpty,
        reason:
            'Stale entries in domain_entities_without_equality.txt (these now '
            'override both, or no longer exist) — prune them:\n'
            '${(stale.toList()..sort()).join('\n')}',
      );
    });
  });

  group('Domain value objects must override == and hashCode', () {
    test('all value object classes with fields override == and hashCode', () {
      // Same exodus, same fix as the entity guard above.
      final valueObjectDirs = _domainDirs(projectRoot, 'value_objects');
      expect(
        valueObjectDirs,
        isNotEmpty,
        reason:
            'No domain value-object directories found under '
            'packages/cc_domain — re-aim this guard rather than letting it '
            'pass vacuously.',
      );

      final allow = _readAllowlist(
        projectRoot,
        'test/core/migration_allowlists/'
        'domain_value_objects_without_equality.txt',
      );
      final stale = <String>{...allow};
      final rigActionBase = File(
        '$projectRoot/packages/cc_domain/lib/features/rigs/domain/'
        'value_objects/rig_action.dart',
      ).readAsStringSync();
      final rigActionHasValueSemantics =
          rigActionBase.contains('bool operator ==(') &&
          rigActionBase.contains('int get hashCode');
      expect(
        rigActionHasValueSemantics,
        isTrue,
        reason: 'RigAction subclasses rely on value semantics from their base.',
      );
      final violations = <String>[];
      for (final voDir in valueObjectDirs) {
        for (final file in voDir.listSync().whereType<File>()) {
          if (!file.path.endsWith('.dart')) {
            continue;
          }
          if (file.path.contains('.g.dart')) {
            continue;
          }

          final content = file.readAsStringSync();

          final hasNonEnumClass = RegExp(
            r'^class \w+',
            multiLine: true,
          ).hasMatch(content);
          if (!hasNonEnumClass) {
            continue;
          }

          final hasInstanceFields = RegExp(
            r'^\s+final \S+ \w+[;=]',
            multiLine: true,
          ).hasMatch(content);
          if (!hasInstanceFields) {
            continue;
          }

          final hasEqualsOverride = content.contains('bool operator ==(');
          final hasHashCodeOverride = content.contains('int get hashCode');
          final inheritsRigActionValueSemantics =
              rigActionHasValueSemantics &&
              RegExp(r'extends RigAction\b').hasMatch(content);
          if ((hasEqualsOverride && hasHashCodeOverride) ||
              inheritsRigActionValueSemantics) {
            continue;
          }
          final rel = file.path
              .substring(projectRoot.length + 1)
              .replaceAll(r'\', '/');
          stale.remove(rel);
          if (allow.contains(rel)) {
            continue;
          }
          if (!hasEqualsOverride && !hasHashCodeOverride) {
            violations.add('$rel: no == or hashCode override');
          } else if (!hasEqualsOverride) {
            violations.add('$rel: missing == override');
          } else {
            violations.add('$rel: missing hashCode override');
          }
        }
      }

      expect(violations..sort(), isEmpty, reason: violations.join('\n'));
      expect(
        stale.toList()..sort(),
        isEmpty,
        reason:
            'Stale entries in domain_value_objects_without_equality.txt '
            '(these now override both, or no longer exist) — prune them:\n'
            '${(stale.toList()..sort()).join('\n')}',
      );
    });
  });

  group('Repository interfaces must have implementations', () {
    test('every repository interface has at least one implementation', () {
      final violations = <String>[];

      // Interfaces live in the shared kernel; implementations live in the
      // adapter packages (`cc_persistence` DAO-backed, `cc_data` RPC-backed,
      // `cc_infra` VM adapters) — NOT under `lib/**/data`, which is where this
      // guard was still looking. Both halves had moved, so it scanned nothing
      // and asserted nothing.
      final implSources = <String>[
        for (final pkg in const [
          'cc_persistence',
          'cc_data',
          'cc_infra',
          'cc_server_core',
        ])
          ...(Directory('$projectRoot/packages/$pkg/lib').existsSync()
              ? _dartFilesRelative(projectRoot, 'packages/$pkg/lib')
              : const <String>[]),
        // A handful of ports are implemented client-side (UI-only adapters).
        ..._dartFilesRelative(projectRoot, 'lib'),
      ];
      expect(
        implSources,
        isNotEmpty,
        reason: 'No implementation sources found — re-aim this guard.',
      );
      final implBlob = StringBuffer();
      for (final rel in implSources) {
        implBlob.writeln(File('$projectRoot/$rel').readAsStringSync());
      }
      // One space for every run of whitespace: the formatter puts each name
      // of a three-interface `implements` clause on its own line, and the
      // checks below look for `, Name`.
      final allImpls = implBlob.toString().replaceAll(RegExp(r'\s+'), ' ');

      final allow = _readAllowlist(
        projectRoot,
        'test/core/migration_allowlists/'
        'domain_repositories_without_implementations.txt',
      );
      final stale = <String>{...allow};

      void checkRepoDir(Directory repoDir) {
        for (final file in repoDir.listSync().whereType<File>()) {
          if (!file.path.endsWith('.dart')) {
            continue;
          }
          final content = file.readAsStringSync();
          // EVERY interface in the file, not just the first — a file
          // declaring three ports used to be judged by one of them.
          final names = RegExp(
            r'abstract\s+(?:interface\s+)?class (\w+)',
          ).allMatches(content).map((m) => m.group(1)!).toList();
          if (names.isEmpty) {
            continue;
          }
          final rel = file.path
              .substring(projectRoot.length + 1)
              .replaceAll(r'\', '/');
          for (final name in names) {
            final implemented =
                allImpls.contains('implements $name') ||
                allImpls.contains('extends $name') ||
                allImpls.contains(', $name') ||
                allImpls.contains('implements $name,');
            if (implemented) {
              continue;
            }
            stale.remove(rel);
            if (allow.contains(rel)) {
              continue;
            }
            violations.add('$name in $rel has no implementation');
          }
        }
      }

      final repoDirs = _domainDirs(projectRoot, 'repositories');
      expect(
        repoDirs,
        isNotEmpty,
        reason:
            'No domain repository directories found under packages/cc_domain '
            '— re-aim this guard rather than letting it pass vacuously.',
      );
      for (final dir in repoDirs) {
        checkRepoDir(dir);
      }

      expect(violations..sort(), isEmpty, reason: violations.join('\n'));
      expect(
        stale.toList()..sort(),
        isEmpty,
        reason:
            'Stale entries in domain_repositories_without_implementations.txt '
            '(these now have an implementation, or no longer exist) — prune '
            'them:\n${(stale.toList()..sort()).join('\n')}',
      );
    });
  });

  group('Vendor isolation — ticketing', () {
    test('Linear transport stays inside cc_infra', () {
      // The client lives at packages/cc_infra/lib/src/tickets/linear/. A scan
      // of emptied lib/features/ticketing/data would pass vacuously. Forbid the
      // GraphQL client and its src import outside cc_infra itself.
      final forbidden = <RegExp>[
        RegExp(r'\bLinearGraphQlClient\b'),
        RegExp(r'\bLinearIssueDto\b'),
        RegExp(r'package:cc_infra/src/tickets/linear'),
      ];

      final violations = <String>[];
      var filesScanned = 0;

      void scan(String relRoot) {
        final dir = Directory('$projectRoot/$relRoot');
        if (!dir.existsSync()) {
          return;
        }
        for (final rel in _dartFilesRelative(projectRoot, relRoot)) {
          final normalized = rel.replaceAll(r'\', '/');
          if (normalized.startsWith('packages/cc_infra/')) {
            continue;
          }
          filesScanned++;
          final content = File('$projectRoot/$rel').readAsStringSync();
          for (final pattern in forbidden) {
            if (pattern.hasMatch(content)) {
              violations.add('$rel matches ${pattern.pattern}');
            }
          }
        }
      }

      scan('lib');
      scan('packages');

      expect(
        filesScanned,
        greaterThan(0),
        reason:
            'Linear isolation scan found no files outside cc_infra. '
            'Re-aim this guard rather than letting it pass vacuously.',
      );
      expect(violations, isEmpty, reason: violations.join('\n'));
    });
  });

  // ===== UI vendor isolation: purist de-Material ratchet =====
  // The app is migrating its visual layer onto the in-repo cc_ui design-system
  // package (packages/cc_ui). The import side is the `no-material-ui`,
  // `no-cupertino-ui` and `no-legacy-flutter-material` rules in
  // .dependency-cruiser.json.
  //
  // That import ratchet is deliberately coarse: a file that legitimately
  // still imports material.dart (usually only for `Theme.of(context)`) could
  // quietly grow a NEW Material widget without tripping it — which is exactly
  // how a raw `TextButton` reached the failed-run "Retry" affordance while the
  // rest of that bubble was already on cc_ui. This guard closes that hole by
  // banning the Material COMPONENTS that have a cc_ui counterpart, everywhere
  // under lib/, independent of what a file imports. Use the `Cc*` widget
  // instead (see the mapping in the failure message).
  group('UI vendor isolation — Material components', () {
    test('no Material component widgets outside the allowlist', () {
      _assertNoMaterialComponents(projectRoot: projectRoot, scanDir: 'lib');
    });
  });

  // ===== Localizations load through the loader =====
  // l10n.yaml defers every locale so the web bundle stays under Cloudflare's
  // per-asset cap. The generated delegate and lookup are then asynchronous: a
  // MaterialApp on them renders a blank first frame and lookups need a Future.
  group('Localizations load through localizations_loader.dart', () {
    test('no generated AppLocalizations delegate or lookup outside l10n', () {
      final generated = RegExp(
        r'\bAppLocalizations\.(?:delegate|localizationsDelegates)\b|'
        r'\blookupAppLocalizations\b',
      );
      final offenders = <String>[];
      for (final dir in const ['lib', 'test']) {
        for (final rel in _dartFilesRelative(projectRoot, dir)) {
          if (rel.startsWith('lib/l10n/')) {
            continue;
          }
          final content = _stripDartComments(
            File('$projectRoot/$rel').readAsStringSync(),
          );
          if (content.contains(generated)) {
            offenders.add(rel);
          }
        }
      }
      offenders.sort();
      expect(
        offenders,
        isEmpty,
        reason:
            'Use appLocalizationsDelegate(s) and '
            'AppLocalizationsLoader.lookupLoaded from '
            'lib/l10n/localizations_loader.dart:\n${offenders.join('\n')}',
      );
    });
  });

  group('cc_natives FFI package purity', () {
    test('cc_natives stays a plain Dart package (never an ffiPlugin)', () {
      // Deliberate design: the natives are FETCHED + built by scripts/natives/*.sh
      // and loaded at runtime with graceful degradation. Converting this package
      // to a Flutter ffiPlugin would move native compilation into `flutter build`
      // (no continue-on-error there), make cargo/meson mandatory for every build,
      // collapse tree-sitter to one build-time dylib (killing runtime grammar
      // download) and break the install-to-app-support dev loop. Keep it plain.
      // See plans/could-all-these-scripts-synthetic-volcano.md.
      final pubspec = File(
        '$projectRoot/packages/cc_natives/pubspec.yaml',
      ).readAsStringSync();
      // Ignore comment lines so the rationale above (which names ffiPlugin in
      // prose) doesn't trip the check.
      final active = pubspec
          .split('\n')
          .where((l) => !l.trimLeft().startsWith('#'))
          .join('\n');
      expect(
        active.contains('ffiPlugin'),
        isFalse,
        reason: 'cc_natives must not declare an ffiPlugin.',
      );
      expect(
        RegExp(r'^\s*plugin:', multiLine: true).hasMatch(active),
        isFalse,
        reason: 'cc_natives must not declare a flutter plugin section.',
      );
    });
  });

  group('cc_harness kernel package purity (PRD 26)', () {
    test('the cc_harness barrel dartdoc names only topics that exist', () {
      // The barrel used to advertise a `refinement.dart` topic (HarnessSession /
      // StrategyRunner / Verifier) that did not exist in code. An agent
      // grepping for it found the promise and built against a void, which is a
      // documentation lie with teeth. Every topic named in the library dartdoc
      // must be a real file.
      final barrel = File(
        '$projectRoot/packages/cc_harness/lib/cc_harness.dart',
      );
      final doc = barrel
          .readAsLinesSync()
          .takeWhile((l) => !l.startsWith('library'))
          .join(' ');
      final topics = RegExp(
        r'`([a-z_]+\.dart)`',
      ).allMatches(doc).map((m) => m.group(1)!).toSet();
      expect(topics, isNotEmpty, reason: 'the dartdoc names no topics');
      final missing = [
        for (final t in topics)
          if (!File('$projectRoot/packages/cc_harness/lib/$t').existsSync()) t,
      ];
      expect(
        missing,
        isEmpty,
        reason:
            'cc_harness.dart advertises topics that do not exist: '
            '${missing.join(', ')}',
      );
    });

    test('the kernel facade stays curated (every export shows ≤45 symbols)', () {
      // lib/cc_harness.dart is a curated facade, not a dump: every export must
      // carry an explicit `show` list and the total stays small. The long tail
      // belongs in the topic entrypoints.
      final src = File(
        '$projectRoot/packages/cc_harness/lib/cc_harness.dart',
      ).readAsStringSync();
      // Strip comments, then collect export directives.
      final code = src.replaceAll(RegExp(r'///.*|//.*'), '');
      final exports = RegExp(
        r"export\s+'[^']+'\s*(show\s+([^;]+))?;",
      ).allMatches(code);
      expect(exports, isNotEmpty, reason: 'facade should export something');
      var symbols = 0;
      for (final m in exports) {
        expect(
          m.group(1),
          isNotNull,
          reason: 'facade export without a show list: ${m.group(0)}',
        );
        symbols += m.group(2)!.split(',').length;
      }
      expect(
        symbols,
        lessThanOrEqualTo(45),
        reason:
            'the facade grew to $symbols symbols — move the long tail to '
            'a topic entrypoint instead',
      );
    });
  });

  group('file search runs on the server, never in a client', () {
    test('no library under lib/ constructs a cc_natives file searcher', () {
      // `cc_server` owns the repo checkouts, so it owns the search: the client
      // calls `repos.searchFiles` / `worktree.searchFiles` and renders the hits
      // (cc_domain's web-safe `FileSearchHit`). A client-side `FffFileSearch`
      // regressed this once — the composer's `@`-mention source searched
      // in-process, so every keystroke logged `FffUnavailable: libfff_c could
      // not be loaded` on a desktop whose app-support dylib was missing, while
      // the IDE Explorer (already server-backed) worked fine. A native the
      // client has no business loading must not be on the client's path at all.
      final offenders = <String>[];
      final searcher = RegExp(r'\b(Fff|Dart)FileSearch\b');
      for (final rel in _dartFilesRelative(projectRoot, 'lib')) {
        if (searcher.hasMatch(File('$projectRoot/$rel').readAsStringSync())) {
          offenders.add(rel);
        }
      }
      offenders.sort();
      expect(
        offenders,
        isEmpty,
        reason:
            'These client libraries reach a cc_natives file searcher. File '
            'search belongs to cc_server — call `repos.searchFiles` (see '
            'lib/features/messaging/providers/repo_file_search_provider.dart) '
            'instead:\n${offenders.join('\n')}',
      );
    });
  });

  group('enclosures (rigs) run on the server, never in a client', () {
    test('no library under lib/ imports the rig infrastructure', () {
      // A rig is a hypervisor process, a QMP socket and a per-session disk
      // overlay — all of it `dart:io` work that belongs to `cc_server`. The
      // client drives rigs through the `rig.*` RPC ops and watches frames over
      // `/rig/stream/<id>`; it must never construct a backend, a QMP client or
      // an ADB client itself. A hit here means the enclosure stack has crept
      // into the Flutter app, where it would fail on web outright and would
      // put a VM on the user's machine that no server knows about.
      // DERIVED from the source, not hand-listed. The hand-written regex named
      // nine symbols and `packages/cc_infra/lib/src/rigs/` exports far more:
      // `SmolvmEnclosureBackend`, `CdpClient`, `RigPortService`, `RigMachine`,
      // `HostFfmpeg` and `buildSmolvmCreateArgs` all passed the ratchet
      // untouched. A ban list that has to be updated by the same person adding
      // the thing it should ban is a ban list that drifts, so the set is read
      // off disk: every public top-level name in that directory is banned in
      // `lib/`, and a new file is covered the moment it exists.
      final banned = _publicTopLevelNames(
        Directory('$projectRoot/packages/cc_infra/lib/src/rigs'),
      );
      expect(
        banned,
        contains('QemuEnclosureBackend'),
        reason: 'the scan itself must be finding names',
      );
      final rigInfra = RegExp('\\b(${banned.join('|')})\\b');
      final offenders = <String>[];
      for (final rel in _dartFilesRelative(projectRoot, 'lib')) {
        // Comments are stripped first. A doc comment that NAMES a rig type to
        // explain why the client does not use it is exactly the sort of
        // helpful sentence this check should not punish, and punishing it
        // teaches people to stop writing them.
        final source = _withoutCommentLines(
          File('$projectRoot/$rel').readAsStringSync(),
        );
        final hit = rigInfra.firstMatch(source);
        if (hit != null) {
          offenders.add('$rel (${hit.group(1)})');
        }
      }
      offenders.sort();
      expect(
        offenders,
        isEmpty,
        reason:
            'These client libraries reach rig infrastructure. Enclosures '
            'belong to cc_server — use the `rig.*` RPC ops through '
            'RemoteRigRepository instead:\n${offenders.join('\n')}',
      );
    });
  });

  // CLAUDE.md: client state is reached through `ref.read/watch`, never by
  // pulling a container out of the widget tree.
  group('Riverpod access stays on Ref', () {
    test('no client library calls ProviderScope.containerOf()', () {
      final violations = <String>[];
      var filesScanned = 0;
      for (final dir in const ['lib', 'apps/cc_remote/lib']) {
        for (final rel in _dartFilesRelative(projectRoot, dir)) {
          filesScanned++;
          final content = File('$projectRoot/$rel').readAsStringSync();
          if (content.contains('ProviderScope.containerOf(')) {
            violations.add(rel);
          }
        }
      }
      _expectScanned(filesScanned, 'lib and apps/cc_remote/lib');
      expect(
        violations,
        isEmpty,
        reason:
            'Read providers through ref.read/watch (a Consumer, a '
            'ConsumerWidget or a Notifier), not ProviderScope.containerOf():\n'
            '${violations.join('\n')}',
      );
    });
  });
}

/// Reads a migration allowlist file into a set of normalized relative paths.
/// Blank lines and `#` comments are ignored.
Set<String> _readAllowlist(String projectRoot, String relPath) {
  final file = File('$projectRoot/$relPath');
  if (!file.existsSync()) {
    return <String>{};
  }
  return file
      .readAsLinesSync()
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty && !line.startsWith('#'))
      .toSet();
}

/// All first-party `.dart` files under `dirPath` (recursive), excluding
/// generated files, as paths relative to `projectRoot` using forward slashes.
///
/// A manual walk, NOT `listSync(recursive: true)`: the recursive form follows
/// symlinks and the tree contains cyclic/huge link farms that made this test
/// consume tens of GB of RAM — agent skill symlinks and repo worktrees under
/// `apps/cc_server/data/` (live server data), plugin `.symlinks` under
/// `ephemeral/` and pub/tool state under dot-directories. Those are pruned:
/// none of them are first-party sources this suite should ratchet.
/// [source] with whole-line `//` comments and `/* … */` blocks removed.
///
/// Deliberately only WHOLE-LINE comments: stripping a trailing `//` would also
/// cut everything after the `//` in a URL string literal, which could hide a
/// real hit on that line. A pure comment line has no code to lose.
String _withoutCommentLines(String source) {
  final withoutBlocks = source.replaceAll(
    RegExp(r'/\*.*?\*/', dotAll: true),
    ' ',
  );
  return [
    for (final line in withoutBlocks.split('\n'))
      if (!line.trimLeft().startsWith('//')) line,
  ].join('\n');
}

/// Every PUBLIC top-level declaration in the `.dart` files directly under
/// [dir], as a sorted, de-duplicated name list.
///
/// Deliberately source-level regex rather than the analyzer: this runs in the
/// app's own test suite, where pulling in `package:analyzer` to read a
/// neighbouring package would be a heavier dependency than the check.
/// Over-matching is safe here (an extra banned name can only make the ratchet
/// stricter); under-matching is what the hand-written list already did.
List<String> _publicTopLevelNames(Directory dir) {
  if (!dir.existsSync()) {
    return const [];
  }
  final declaration = RegExp(
    r'^(?:abstract\s+|final\s+|base\s+|interface\s+|sealed\s+|mixin\s+)*'
    r'(?:class|enum|extension|mixin|typedef)\s+([A-Z]\w*)',
    multiLine: true,
  );
  // Top-level functions and constants: a return type / `const` / `final` at
  // column zero followed by an identifier and `(` or `=`.
  final topLevelValue = RegExp(
    r'^(?:const|final|[A-Za-z_][\w<>,\s?]*?)\s+([a-z]\w*)\s*(?:\(|=)',
    multiLine: true,
  );
  final names = <String>{};
  for (final file in dir.listSync().whereType<File>()) {
    if (!file.path.endsWith('.dart')) {
      continue;
    }
    final source = file.readAsStringSync();
    for (final match in declaration.allMatches(source)) {
      names.add(match.group(1)!);
    }
    for (final match in topLevelValue.allMatches(source)) {
      final name = match.group(1)!;
      // Skip Dart keywords that can start a line-anchored match.
      if (const {
        'return',
        'if',
        'for',
        'while',
        'switch',
        'await',
        'yield',
      }.contains(name)) {
        continue;
      }
      names.add(name);
    }
  }
  final sorted = names.where((n) => !n.startsWith('_')).toList()..sort();
  return sorted;
}

/// Fails a scan that found nothing: a guard whose subject moved away passes
/// vacuously, which is worse than no guard.
void _expectScanned(int filesScanned, String scope) {
  expect(
    filesScanned,
    greaterThan(0),
    reason:
        'This guard scanned no Dart files under $scope. If they moved, re-aim '
        'the guard rather than letting it pass vacuously.',
  );
}

Iterable<String> _dartFilesRelative(String projectRoot, String dirPath) sync* {
  final root = Directory('$projectRoot/$dirPath');
  if (!root.existsSync()) {
    return;
  }
  String relOf(String path) =>
      path.substring(projectRoot.length + 1).replaceAll(r'\', '/');
  final pending = <Directory>[root];
  while (pending.isNotEmpty) {
    final dir = pending.removeLast();
    // followLinks: false — symlinks come back as Link entities (skipped), so
    // a link cycle can never recurse.
    for (final entity in dir.listSync(followLinks: false)) {
      final name = entity.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      if (entity is Directory) {
        // Never source: hidden dirs (.git/.dart_tool/.agents/…), build
        // output, Flutter's ephemeral plugin scaffolding and the server's
        // runtime data root (agent homes, worktrees, skill links).
        if (name.startsWith('.') || name == 'build' || name == 'ephemeral') {
          continue;
        }
        if (relOf(entity.path) == 'apps/cc_server/data') {
          continue;
        }
        pending.add(entity);
      } else if (entity is File) {
        final path = entity.path;
        if (!path.endsWith('.dart') ||
            path.endsWith('.g.dart') ||
            path.endsWith('.mocks.dart')) {
          continue;
        }
        yield relOf(path);
      }
    }
  }
}

/// Every `packages/cc_domain` directory named `leaf` under a domain layer:
/// `core/domain/<leaf>` plus `features/*/domain/<leaf>`.
///
/// The shared kernel is where entities, value objects and repository
/// interfaces actually live since the backend exodus; the guards that still
/// pointed at `lib/` were scanning directories that no longer exist.
List<Directory> _domainDirs(String projectRoot, String leaf) {
  final dirs = <Directory>[];
  final core = Directory(
    '$projectRoot/packages/cc_domain/lib/core/domain/$leaf',
  );
  if (core.existsSync()) {
    dirs.add(core);
  }
  final features = Directory('$projectRoot/packages/cc_domain/lib/features');
  if (features.existsSync()) {
    for (final feature in features.listSync().whereType<Directory>()) {
      final dir = Directory('${feature.path}/domain/$leaf');
      if (dir.existsSync()) {
        dirs.add(dir);
      }
    }
  }
  return dirs;
}

/// Material component widgets that have a cc_ui counterpart, mapped to the
/// replacement named in the failure message. Keys are matched as whole Dart
/// identifiers followed by `(` or `.`, so `CcDivider(`, `_SkillsListTile(` and
/// `TextButtonThemeData` never trip — but `TextButton(`, `Divider(` and
/// `CircularProgressIndicator.adaptive(` all do.
const _materialComponentReplacements = <String, String>{
  'TextButton': 'CcButton(variant: CcButtonVariant.ghost)',
  'ElevatedButton': 'CcButton',
  'OutlinedButton': 'CcButton(variant: CcButtonVariant.secondary)',
  'FilledButton': 'CcButton',
  'IconButton': 'CcIconButton',
  'Card': 'CcCard',
  'Chip': 'CcChip',
  'InputChip': 'CcChip(selected:, onPressed:)',
  'ActionChip': 'CcChip(onPressed:)',
  'FilterChip': 'CcChip(selected:)',
  'ChoiceChip': 'CcChip(selected:)',
  'Divider': 'CcDivider',
  'VerticalDivider': 'CcDivider(axis: Axis.vertical)',
  'ListTile': 'CcTile',
  'CircularProgressIndicator': 'CcSpinner',
  'LinearProgressIndicator': 'CcProgressBar',
  'Switch': 'CcSwitch',
  'Checkbox': 'CcCheckbox',
  'Radio': 'CcRadio',
  'Tooltip': 'CcTooltip',
  'AlertDialog': 'showCcDialog / CcDialog',
  'SimpleDialog': 'showCcDialog / CcDialog',
  'PopupMenuButton': 'CcMenu',
  'DropdownButton': 'CcSelect',
  'SegmentedButton': 'CcSegmentedToggle',
  'ExpansionTile': 'CcTile + a disclosure row',
  'DataTable': 'Table (flutter/widgets.dart) with token-styled cells',
  'ToggleButtons': 'CcSegmentedToggle',
  'TextField': 'CcTextField (pass chromeless: true for an undecorated input)',
  'TextFormField': 'CcTextFormField',
  'InputDecoration': 'CcTextField hintText/label/prefix/suffix + chromeless',
  'Slider': 'CcSlider',
  'RangeSlider': 'two CcSliders, or extend CcSlider',
};

/// Bans Material component widgets under [scanDir], allowing only the files
/// listed in `material_components.txt` (each with a documented reason).
void _assertNoMaterialComponents({
  required String projectRoot,
  required String scanDir,
}) {
  const allowlistPath =
      'test/core/migration_allowlists/material_components.txt';
  final allow = _readAllowlist(projectRoot, allowlistPath);
  final patterns = <String, RegExp>{
    for (final name in _materialComponentReplacements.keys)
      name: RegExp('(?<![A-Za-z0-9_\$])$name(?![A-Za-z0-9_])\\s*[(.]'),
  };
  final stale = <String>{...allow};
  final offenders = <String>[];
  for (final rel in _dartFilesRelative(projectRoot, scanDir)) {
    // Generated localizations are not hand-authored UI.
    if (rel.startsWith('lib/l10n/')) {
      continue;
    }
    final source = File('$projectRoot/$rel').readAsStringSync();
    // Strip line comments and string literals so prose and copy never trip.
    final body = source
        .replaceAll(RegExp('//[^\n]*'), '')
        .replaceAll(RegExp(r"'(?:[^'\\\n]|\\.)*'"), "''")
        .replaceAll(RegExp(r'"(?:[^"\\\n]|\\.)*"'), '""');
    final found = <String>[];
    patterns.forEach((name, pattern) {
      if (pattern.hasMatch(body)) {
        found.add(name);
      }
    });
    if (found.isEmpty) {
      continue;
    }
    stale.remove(rel);
    if (!allow.contains(rel)) {
      found.sort();
      offenders.add(
        '$rel\n'
        '${found.map((n) => '    $n -> use ${_materialComponentReplacements[n]}').join('\n')}',
      );
    }
  }
  final staleList = stale.toList()..sort();
  expect(
    offenders,
    isEmpty,
    reason:
        'Material components must come from cc_ui. Replace these with their '
        'design-system counterpart (or, if cc_ui genuinely has no equivalent, '
        'add the file to $allowlistPath with a reason):\n'
        '${offenders.join('\n')}',
  );
  expect(
    staleList,
    isEmpty,
    reason:
        'Stale $allowlistPath entries (no longer use a banned Material '
        'component — remove them so the list stays honest):\n'
        '${staleList.join('\n')}',
  );
}

/// Strips `//` line comments and `/* */` block comments so directive prose in
/// doc comments cannot be mistaken for real imports.
String _stripDartComments(String src) {
  final noBlock = src.replaceAll(RegExp(r'/\*.*?\*/', dotAll: true), '');
  return noBlock.replaceAll(RegExp(r'//[^\n]*'), '');
}
