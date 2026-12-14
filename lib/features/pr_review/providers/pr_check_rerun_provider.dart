import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show AppException, ValidationException;
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart'
    show ForgeCapability;
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/auth/providers/oauth_providers.dart'
    show kNeedsSignInKind;
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart'
    show repoRefusalOf;
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether [PrRef]'s pull request offers re-running a failed check at all:
/// its forge can ([ForgeCapability.ciRerun], GitHub only), the viewer can
/// write to the repository on the forge, and this is not a demo server.
///
/// A check also has to be [CheckRun.canRerun]; the two together decide
/// whether a retry affordance is shown.
final prCheckRerunAvailableProvider = Provider.autoDispose.family<bool, PrRef>((
  ref,
  pr,
) {
  if (ref.watch(isDemoServerProvider)) {
    return false;
  }
  return ref.watch(prSupportsProvider((pr, ForgeCapability.ciRerun))) &&
      ref.watch(prRepoWriteAccessProvider(pr));
});

/// The job ids ([CheckRun.jobId]) of [PrRef]'s checks being re-run, and the
/// [PrCheckRerunNotifier.rerun] action. Watch it to keep the state alive.
final prCheckRerunProvider = NotifierProvider.family
    .autoDispose<PrCheckRerunNotifier, Set<int>, PrRef>(
      PrCheckRerunNotifier.new,
    );

/// Re-runs failed CI checks of one pull request and tracks which are on
/// their way back.
///
/// A job id is held from [rerun] until the checks stream no longer shows
/// that job finished (the forge started the new attempt), the call fails,
/// or [settleTimeout] passes.
class PrCheckRerunNotifier extends Notifier<Set<int>> {
  /// Creates a [PrCheckRerunNotifier] for [pr].
  PrCheckRerunNotifier(this.pr);

  /// The pull request whose checks this re-runs.
  final PrRef pr;

  /// The longest a job stays "re-running" without the checks stream showing
  /// the new attempt.
  static const Duration settleTimeout = Duration(seconds: 90);

  final Map<int, Timer> _timeouts = {};

  @override
  Set<int> build() {
    ref.onDispose(() {
      for (final timer in _timeouts.values) {
        timer.cancel();
      }
      _timeouts.clear();
    });
    ref.listen(prCheckRunsProvider(pr), (_, next) {
      final checks = next.value;
      if (checks == null || checks.isEmpty || state.isEmpty) {
        return;
      }
      final stillFinished = {
        for (final c in checks)
          if (c.jobId != null && c.isComplete) c.jobId!,
      };
      final pending = {
        for (final id in _timeouts.keys)
          if (!stillFinished.contains(id)) id,
      };
      for (final id in pending) {
        _release(id);
      }
    });
    return const {};
  }

  /// Whether [check] is being re-run.
  bool isRerunning(CheckRun check) {
    final jobId = check.jobId;
    return jobId != null && state.contains(jobId);
  }

  /// Asks the server to re-run [check] as the signed-in person.
  ///
  /// Completes once the forge accepted the re-run; throws on any refusal or
  /// failure (word it with [prCheckRerunRefusalMessage]). A check that is not
  /// [CheckRun.canRerun] is refused here, coded [checkNotRerunnableKind],
  /// before any request. A check already being re-run is left alone.
  Future<void> rerun(CheckRun check) async {
    final jobId = check.jobId;
    final repository = ref.read(prRepositoryProvider(pr));
    if (jobId == null || !check.canRerun || repository == null) {
      throw const ValidationException(
        'This check cannot be re-run.',
        code: checkNotRerunnableKind,
      );
    }
    if (state.contains(jobId)) {
      return;
    }
    state = {...state, jobId};
    try {
      await repository.rerunCheck(prNumber: pr.number, jobId: jobId);
    } catch (_) {
      if (ref.mounted) {
        state = {...state}..remove(jobId);
      }
      rethrow;
    }
    if (!ref.mounted) {
      return;
    }
    _timeouts[jobId] = Timer(settleTimeout, () => _release(jobId));
    ref.invalidate(prCheckRunsProvider(pr));
  }

  void _release(int jobId) {
    _timeouts.remove(jobId)?.cancel();
    if (ref.mounted && state.contains(jobId)) {
      state = {...state}..remove(jobId);
    }
  }
}

/// A refused re-run in words, or null for an error this does not recognize
/// (the caller's own failure copy) and for `needs_sign_in`, which a surface
/// offers as a sign-in (`needsSignIn` in `oauth_providers.dart`).
///
/// Read by kind, never by message: a job that is not re-runnable (also a
/// forge without re-runs), the forge's refusal, and the repository refusals
/// every repository write can meet (no write grant, a forge account that
/// cannot read it, a replaced repository, a storage refusal).
String? prCheckRerunRefusalMessage(AppLocalizations l10n, Object error) {
  String? kind;
  if (error is AppException) {
    kind = error.code;
  } else if (error is RemoteRpcException) {
    final data = error.data;
    if (data is Map) {
      if (data['unsupported_capability'] == ForgeCapability.ciRerun.name) {
        return l10n.prCheckRerunNotRerunnable;
      }
      kind = data['kind'] as String?;
    }
  }
  return switch (kind) {
    checkNotRerunnableKind => l10n.prCheckRerunNotRerunnable,
    checkRerunForbiddenKind => l10n.prCheckRerunForbidden,
    kNeedsSignInKind => null,
    _ => repoRefusalOf(l10n, error),
  };
}
