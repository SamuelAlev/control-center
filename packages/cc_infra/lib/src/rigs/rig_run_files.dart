import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_file_transfer.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart';
import 'package:path/path.dart' as p;

/// The working directory of the run calling a rig tool, or null when the
/// server knows no live run for it. The composition root answers it from the
/// live dispatch (the same directory the run's Read tool resolves against),
/// never from an argument.
typedef RigRunWorkdir =
    String? Function({
      required String workspaceId,
      required String spaceId,
      required String conversationId,
      required RunRole runRole,
    });

/// The folder under a run's working directory that files pulled out of a rig
/// land in.
const String kRigPulledFilesFolder = 'rig-files';

/// The largest file `rig_files` carries either way. A transfer is held whole
/// in memory on both sides; a bigger one belongs in the worktree a terminal
/// rig syncs in.
const int kRigRunFileMaxBytes = 32 * 1024 * 1024;

/// What reading a run's file for a rig, or saving one pulled out of it, came
/// to: the value, or the refusal a model reads.
typedef RigRunFileOutcome<T> = ({T? value, String? refusal});

/// Host-side file handling for `rig_files`: a run's own files go in, and a
/// guest's files come out into the run's working directory.
///
/// Both directions are confined to the run's working directory with
/// symlinks resolved: a link in the worktree that points at the server's
/// data directory is refused like the path it points to.
class RigRunFiles {
  /// Creates a [RigRunFiles].
  const RigRunFiles();

  /// Reads [path] (relative to [workdir], or absolute inside it) for a push.
  Future<RigRunFileOutcome<RigFilePayload>> readForPush({
    required String workdir,
    required String path,
  }) async {
    final resolved = resolveInsideWorkspace(workdir, path);
    if (resolved == null) {
      return (
        value: null,
        refusal:
            'Refusing to push a file outside the run\'s working directory: '
            '$path.',
      );
    }
    final file = File(resolved);
    if (!file.existsSync()) {
      return (value: null, refusal: 'No file at $path.');
    }
    final String canonical;
    try {
      canonical = file.resolveSymbolicLinksSync();
    } on FileSystemException catch (e) {
      return (value: null, refusal: 'Could not read $path: ${e.message}.');
    }
    if (!resolvesInsideRoots(canonical, [workdir]) ||
        FileSystemEntity.typeSync(canonical) != FileSystemEntityType.file) {
      return (
        value: null,
        refusal:
            '$path is not a regular file inside the run\'s working directory.',
      );
    }
    final size = File(canonical).lengthSync();
    if (size > kRigRunFileMaxBytes) {
      return (
        value: null,
        refusal:
            '$path is $size bytes, over the limit of $kRigRunFileMaxBytes. '
            'A terminal rig opened with rig_open carries the working '
            'directory in when it starts.',
      );
    }
    final bytes = await File(canonical).readAsBytes();
    return (
      value: RigFilePayload(name: p.basename(canonical), bytes: bytes),
      refusal: null,
    );
  }

  /// Saves [bytes] pulled out of a rig under [workdir]/[kRigPulledFilesFolder]
  /// as [name] (sanitized, never overwriting), and returns its path relative
  /// to [workdir].
  Future<RigRunFileOutcome<String>> savePulled({
    required String workdir,
    required String name,
    required Uint8List bytes,
  }) async {
    if (bytes.length > kRigRunFileMaxBytes) {
      return (
        value: null,
        refusal:
            'The file is ${bytes.length} bytes, over the limit of '
            '$kRigRunFileMaxBytes.',
      );
    }
    final folder = Directory(p.join(workdir, kRigPulledFilesFolder));
    // The folder itself may be a link a checkout planted: the canonical path
    // has to stay under the working directory.
    await folder.create(recursive: true);
    final canonicalFolder = folder.resolveSymbolicLinksSync();
    if (!resolvesInsideRoots(canonicalFolder, [workdir])) {
      return (
        value: null,
        refusal:
            '$kRigPulledFilesFolder in the working directory points outside '
            'it, so nothing was saved.',
      );
    }
    final safe = _safeName(name);
    final dot = safe.lastIndexOf('.');
    final stem = dot > 0 ? safe.substring(0, dot) : safe;
    final ext = dot > 0 ? safe.substring(dot) : '';
    for (var i = 0; i < 1000; i++) {
      final candidate = i == 0 ? safe : '$stem-$i$ext';
      final target = File(p.join(canonicalFolder, candidate));
      try {
        // Exclusive: a taken name (a file the run wrote, an earlier pull, a
        // link) fails here, so nothing is ever overwritten or followed.
        await target.create(exclusive: true);
      } on FileSystemException catch (e) {
        if (FileSystemEntity.typeSync(target.path, followLinks: false) !=
            FileSystemEntityType.notFound) {
          continue;
        }
        return (value: null, refusal: 'Could not save the file: ${e.message}.');
      }
      await target.writeAsBytes(bytes, flush: true);
      return (value: p.join(kRigPulledFilesFolder, candidate), refusal: null);
    }
    return (
      value: null,
      refusal: 'Too many files named $safe were already pulled.',
    );
  }

  static String _safeName(String name) {
    final base = p.basename(name.replaceAll('\\', '/'));
    final cleaned = base.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    if (cleaned.isEmpty || cleaned == '.' || cleaned == '..') {
      return 'file';
    }
    return cleaned.length > 120
        ? cleaned.substring(cleaned.length - 120)
        : cleaned;
  }
}
