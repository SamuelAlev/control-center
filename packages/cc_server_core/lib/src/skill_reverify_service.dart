import 'dart:async';

import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_bundle_port.dart';

/// One boot-time re-verification of installed skills (PRD 23 §6).
///
/// Re-scans on disk; updates quarantine state before agents run. Idempotent per boot.
class SkillReVerifyService {
  /// Creates a [SkillReVerifyService].
  SkillReVerifyService({
    required this._workspaces,
    required this._bundles,
    this._onError,
  });

  final WorkspaceRepository _workspaces;
  final SkillBundlePort _bundles;

  final void Function(String message)? _onError;

  /// Runs the boot pass on the next event-loop tick (so construction stays
  /// synchronous). There is deliberately no timer — see the class doc.
  void start() {
    unawaited(Future<void>.microtask(runOnce));
  }

  /// Runs one re-verification pass across every workspace. Returns the total
  /// number of skills re-scanned. Never throws.
  Future<int> runOnce() async {
    var total = 0;
    try {
      final all = await _workspaces.watchAll().first;
      for (final ws in all) {
        try {
          // A verdict this pass flips to quarantine keeps the skill out of
          // every run that starts afterwards (the dispatch link gate reads
          // the lock).
          total += (await _bundles.reVerify(ws.id)).length;
        } catch (e) {
          _onError?.call('skill re-verify for workspace ${ws.id} failed: $e');
        }
      }
    } catch (e) {
      _onError?.call('skill re-verify pass failed: $e');
    }
    return total;
  }
}
