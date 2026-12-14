import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show AppException, RpcErrorCodes;
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/features/pr_review/providers/pr_check_rerun_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations_en.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const PrRef _pr = (
  workspaceId: 'ws1',
  repoFullName: 'acme/widgets',
  number: 7,
  forge: null,
);

CheckRun _check(
  int? jobId, {
  CheckRunStatus status = CheckRunStatus.completed,
  CheckRunConclusion? conclusion = CheckRunConclusion.failure,
}) => CheckRun(
  name: 'Unit test',
  status: status,
  conclusion: conclusion,
  jobId: jobId,
);

void main() {
  late _Repo repo;
  late StreamController<List<CheckRun>> checks;
  late ProviderContainer container;

  setUp(() {
    repo = _Repo();
    checks = StreamController<List<CheckRun>>.broadcast();
    container = ProviderContainer(
      overrides: [
        prRepositoryProvider.overrideWith((ref, key) => repo),
        prCheckRunsProvider.overrideWith((ref, key) => checks.stream),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await checks.close();
    });
  });

  test('canRerun: a finished failed or cancelled job only', () {
    expect(_check(1).canRerun, isTrue);
    expect(_check(1, conclusion: CheckRunConclusion.timedOut).canRerun, isTrue);
    expect(
      _check(1, conclusion: CheckRunConclusion.cancelled).canRerun,
      isTrue,
    );
    expect(_check(1, conclusion: CheckRunConclusion.success).canRerun, isFalse);
    expect(
      _check(1, status: CheckRunStatus.inProgress, conclusion: null).canRerun,
      isFalse,
    );
    // A third-party check has no job to re-run.
    expect(_check(null).canRerun, isFalse);
  });

  test('holds the job while the request is out and until the checks stream '
      'shows the new attempt', () async {
    final sub = container.listen(prCheckRerunProvider(_pr), (_, _) {});
    addTearDown(sub.close);
    final notifier = container.read(prCheckRerunProvider(_pr).notifier);
    checks.add([_check(101)]);
    await pumpEventQueue();

    final pending = Completer<void>();
    repo.next = pending.future;
    final call = notifier.rerun(_check(101));
    expect(container.read(prCheckRerunProvider(_pr)), {101});
    expect(notifier.isRerunning(_check(101)), isTrue);
    pending.complete();
    await call;
    expect(repo.calls, ['#7 job 101']);

    // The old failure is still on screen: still re-running.
    checks.add([_check(101)]);
    await pumpEventQueue();
    expect(container.read(prCheckRerunProvider(_pr)), {101});

    // GitHub minted the new attempt.
    checks.add([_check(103, status: CheckRunStatus.queued, conclusion: null)]);
    await pumpEventQueue();
    expect(container.read(prCheckRerunProvider(_pr)), isEmpty);
  });

  test('a refusal clears the job and is rethrown', () async {
    final sub = container.listen(prCheckRerunProvider(_pr), (_, _) {});
    addTearDown(sub.close);
    final notifier = container.read(prCheckRerunProvider(_pr).notifier);
    repo.next = Future.error(
      RemoteRpcException(
        RpcErrorCodes.unauthorized,
        'Resource not accessible by integration',
        const {'kind': checkRerunForbiddenKind},
      ),
    );
    await expectLater(
      notifier.rerun(_check(101)),
      throwsA(isA<RemoteRpcException>()),
    );
    expect(container.read(prCheckRerunProvider(_pr)), isEmpty);
  });

  test('a check that cannot be re-run is refused before any request', () async {
    final sub = container.listen(prCheckRerunProvider(_pr), (_, _) {});
    addTearDown(sub.close);
    final notifier = container.read(prCheckRerunProvider(_pr).notifier);
    for (final check in [
      _check(null),
      _check(101, conclusion: CheckRunConclusion.success),
    ]) {
      await expectLater(
        notifier.rerun(check),
        throwsA(
          isA<AppException>().having(
            (e) => e.code,
            'code',
            checkNotRerunnableKind,
          ),
        ),
      );
    }
    expect(repo.calls, isEmpty);
  });

  test('refusals are worded by kind', () {
    final l10n = AppLocalizationsEn();
    RemoteRpcException rpc(Map<String, Object?> data) =>
        RemoteRpcException(RpcErrorCodes.validation, 'refused', data);
    expect(
      prCheckRerunRefusalMessage(l10n, rpc({'kind': checkNotRerunnableKind})),
      l10n.prCheckRerunNotRerunnable,
    );
    expect(
      prCheckRerunRefusalMessage(l10n, rpc({'kind': checkRerunForbiddenKind})),
      l10n.prCheckRerunForbidden,
    );
    expect(
      prCheckRerunRefusalMessage(
        l10n,
        rpc({'unsupported_capability': 'ciRerun', 'forge': 'gitlab'}),
      ),
      l10n.prCheckRerunNotRerunnable,
    );
    expect(
      prCheckRerunRefusalMessage(l10n, rpc({'kind': 'needs_sign_in'})),
      isNull,
    );
    expect(
      prCheckRerunRefusalMessage(
        l10n,
        RemoteRpcException(RpcErrorCodes.unauthorized, 'no grant', const {
          'kind': 'repo_grant_required',
          'level': 'write',
        }),
      ),
      l10n.repoCodeNoWriteGrant,
    );
  });
}

class _Repo extends EmptyPrReviewRepository {
  final calls = <String>[];
  Future<void>? next;

  @override
  Future<void> rerunCheck({required int prNumber, required int jobId}) async {
    calls.add('#$prNumber job $jobId');
    final pending = next;
    next = null;
    if (pending != null) {
      await pending;
    }
  }
}
