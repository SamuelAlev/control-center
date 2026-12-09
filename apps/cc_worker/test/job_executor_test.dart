import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/fleet/domain/value_objects/lease_protocol.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_worker/cc_worker.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// The worker half of the fleet lease protocol.
///
/// The server side is tested (`fleet_scheduler_service_test.dart`,
/// `fleet_rpc_ops_test.dart`) but the protocol AS THE WORKER IMPLEMENTS IT was
/// not, so a drift between the two halves — an op renamed, an argument key
/// changed, a sequence number that skips — would first appear at runtime, on
/// somebody's fleet, as jobs that silently never report.
///
/// So these drive a real [JobExecutor] against a fake transport and assert on
/// the FRAMES it puts on the wire: op names, argument keys, and that every
/// frame survives the `WorkerEventFrame.fromJson` the server performs on
/// receipt. Nothing here mocks [FleetClient] — the point is to exercise the
/// encoding, which is where drift lives.
void main() {
  late _FakeChannel space;
  late RemoteRpcClient rpc;
  late FleetClient client;
  late Directory cacheDir;

  setUp(() {
    space = _FakeChannel();
    rpc = RemoteRpcClient(space)..start();
    client = FleetClient(rpc);
    cacheDir = Directory.systemTemp.createTempSync('cc_worker_job');
  });

  tearDown(() async {
    await space.close();
    cacheDir.deleteSync(recursive: true);
  });

  LeaseOffer leaseFor({
    Map<String, String> env = const {},
    String prompt = 'say something',
  }) => LeaseOffer(
    jobId: 'job-1',
    workspaceId: 'ws-1',
    kind: 'agentRun',
    specJson: jsonEncode({'agentId': 'agent-1', 'prompt': prompt}),
    leaseExpiresAtIso: DateTime.utc(2026).toIso8601String(),
    env: env,
  );

  Future<void> runJob(LeaseOffer lease) async {
    final executor = JobExecutor(
      lease: lease,
      client: client,
      cacheDir: cacheDir.path,
    )..start();
    await executor.done;
  }

  for (final kind in ['evalBatch', 'benchmark']) {
    test('$kind fails without materializing or claiming a result', () async {
      await runJob(LeaseOffer(
        jobId: 'job-unsupported',
        workspaceId: 'ws-1',
        kind: kind,
        specJson: '{}',
        repoRemote: '${cacheDir.path}/unmaterialized-source',
        leaseExpiresAtIso: DateTime.utc(2026).toIso8601String(),
      ));

      final report = space.completionReport!;
      expect(report.success, isFalse);
      expect(report.resultJson, isNull);
      expect(cacheDir.listSync(), isEmpty,
          reason: 'Unsupported evaluations must not create a worktree');
      expect(WorkerEventFrame.fromJson(space.eventFrames.last).event,
          isA<DoneEvent>());
    });
  }

  test('speaks the op names and argument keys the server declares', () async {
    await runJob(leaseFor());

    // `fleet.workerEvents` takes `frames`; `fleet.workerComplete` takes
    // `report`. Those are the server's `requiredArgs`, verbatim — a rename on
    // either side breaks here rather than in production.
    expect(
      space.opsCalled.toSet(),
      containsAll(<String>{'fleet.workerEvents', 'fleet.workerComplete'}),
    );
    for (final call in space.callsTo('fleet.workerEvents')) {
      expect(call, contains('frames'));
    }
    for (final call in space.callsTo('fleet.workerComplete')) {
      expect(call, contains('report'));
    }
  });

  test('every frame decodes with the parser the server uses', () async {
    await runJob(leaseFor());

    final frames = space.eventFrames;
    expect(frames, isNotEmpty);
    for (final raw in frames) {
      final decoded = WorkerEventFrame.fromJson(raw);
      expect(decoded.jobId, 'job-1');
      expect(decoded.seq, greaterThan(0));
    }
  });

  test('sequence numbers are 1..n with no gaps and no repeats', () async {
    await runJob(leaseFor());

    final seqs = space.eventFrames
        .map((f) => (f['seq'] as num).toInt())
        .toList();
    expect(seqs, isNotEmpty);
    expect(
      seqs,
      List<int>.generate(seqs.length, (i) => i + 1),
      reason:
          'the server acks a high-water mark and renews the lease from it, so '
          'a gap or a repeat silently strands the job',
    );
  });

  test('the last event is Done and the report agrees with it', () async {
    await runJob(leaseFor());

    final frames = space.eventFrames;
    expect(WorkerEventFrame.fromJson(frames.last).event, isA<DoneEvent>());

    final report = space.completionReport!;
    expect(report.jobId, 'job-1');
    expect(report.success, isTrue);
    expect(report.eventsLost, 0);
    expect(
      report.lastSeq,
      (frames.last['seq'] as num).toInt(),
      reason: 'lastSeq must name the final frame actually emitted',
    );
  });

  test('a failed send is counted as lost, never silently dropped', () async {
    space.failOp('fleet.workerEvents');
    await runJob(leaseFor());

    final report = space.completionReport!;
    expect(
      report.eventsLost,
      greaterThan(0),
      reason:
          'PRD 20 §8: the completion report stays honest about what never '
          'reached the server',
    );
    expect(report.lastSeq, greaterThan(0));
  });

  test(
    'batches a long output stream instead of one call per line',
    () async {
      // 40 lines is past the 32-event flush threshold, so this also proves the
      // threshold path runs at all — the 250ms timer alone would hide it.
      await runJob(
        leaseFor(
          env: {'CC_JOB_COMMAND': r'for i in $(seq 1 40); do echo line$i; done'},
        ),
      );

      final calls = space.callsTo('fleet.workerEvents');
      final frames = space.eventFrames;
      expect(frames.length, greaterThan(40));
      expect(
        calls.length,
        lessThan(frames.length),
        reason: 'events must be batched, not sent one RPC per line',
      );
      expect(space.completionReport!.success, isTrue);
    },
    // `for … in $(seq …)` is a POSIX shell construct; the Windows runner's
    // shell is cmd.
    testOn: '!windows',
  );

  test(
    'a non-zero exit is reported as a failure with the code',
    () async {
      await runJob(leaseFor(env: {'CC_JOB_COMMAND': 'exit 3'}));

      final report = space.completionReport!;
      expect(report.success, isFalse);
      expect(
        report.error,
        contains('code 3'),
        reason:
            'the exit code must reach the report — this used to be 127 for '
            'every command with an argument, because the whole command line '
            'was passed as the program name',
      );
    },
    testOn: '!windows',
  );

  test(
    'cancel kills the child and WAITS for it before reporting',
    () async {
      final executor = JobExecutor(
        lease: leaseFor(env: {'CC_JOB_COMMAND': 'sleep 30'}),
        client: client,
        cacheDir: cacheDir.path,
      )..start();

      // Let the subprocess actually start before cancelling it.
      await Future<void>.delayed(const Duration(milliseconds: 300));
      await executor.cancel();
      await executor.done.timeout(const Duration(seconds: 10));

      final report = space.completionReport!;
      expect(report.success, isFalse);
      expect(report.error, contains('cancelled'));
    },
    testOn: '!windows',
  );

  test(
    'a flush still in flight at the end does not strand the last events',
    () async {
      // The 32-event threshold starts a flush the slow link holds open while
      // the job ends; the final flush must wait for it, not skip.
      space.delayOp('fleet.workerEvents', const Duration(milliseconds: 200));
      await runJob(
        leaseFor(
          env: {'CC_JOB_COMMAND': r'for i in $(seq 1 40); do echo line$i; done'},
        ),
      );

      final frames = space.eventFrames;
      final seqs = frames.map((f) => (f['seq'] as num).toInt()).toList();
      expect(seqs, List<int>.generate(seqs.length, (i) => i + 1));
      expect(WorkerEventFrame.fromJson(frames.last).event, isA<DoneEvent>());
      expect(space.completionReport!.lastSeq, seqs.last);
    },
    testOn: '!windows',
  );

  group('repository cache', () {
    late Directory source;

    Future<void> git(List<String> args, String cwd) async {
      final result = await Process.run('git', [
        '-c',
        'user.name=test',
        '-c',
        'user.email=test@example.com',
        '-c',
        'commit.gpgsign=false',
        ...args,
      ], workingDirectory: cwd);
      expect(result.exitCode, 0, reason: '${result.stderr}');
    }

    setUp(() async {
      source = Directory.systemTemp.createTempSync('cc_worker_source');
      await git(['init', '-q'], source.path);
      File(p.join(source.path, 'a.txt')).writeAsStringSync('a');
      await git(['add', 'a.txt'], source.path);
      await git(['commit', '-q', '-m', 'init'], source.path);
    });
    tearDown(() => source.deleteSync(recursive: true));

    LeaseOffer probe(String remote) => LeaseOffer(
      jobId: 'job-probe',
      workspaceId: 'ws-1',
      kind: 'pipelineStep',
      specJson: '{}',
      repoRemote: remote,
      leaseExpiresAtIso: DateTime.utc(2026).toIso8601String(),
    );

    test('a clone that fails leaves no cache directory behind', () async {
      await runJob(probe(p.join(cacheDir.path, 'no-such-remote')));
      expect(cacheDir.listSync(), isEmpty);
    });

    test('a cache directory that lost its repository is cloned again',
        () async {
      await runJob(probe(source.path));
      expect(space.completionReport!.success, isTrue);
      final cached = cacheDir.listSync().whereType<Directory>().single;
      Directory(p.join(cached.path, '.git')).deleteSync(recursive: true);

      await runJob(probe(source.path));
      expect(space.completionReport!.success, isTrue);
    });

    test(
      'two jobs cloning the same repository at once both keep their checkout',
      () async {
        // Ordered by files, never by sleeps. A post-checkout hook holds the
        // first job's clone open until the test writes `release`. The
        // second job's command keeps running until the test writes
        // `finished`, then checks the checkout it started in is intact.
        // Every wait in the hook and the command is bounded, so an aborted
        // test leaves no git or shell process behind for long.
        final hold = Directory.systemTemp.createTempSync('cc_worker_hold');
        final hooks = Directory(p.join(hold.path, 'hooks'))..createSync();
        String at(String name) => p.join(hold.path, name);
        void signal(String name) => File(at(name)).createSync();
        Future<void> until(String name) async {
          final deadline = DateTime.now().add(const Duration(seconds: 20));
          while (!File(at(name)).existsSync()) {
            if (DateTime.now().isAfter(deadline)) {
              fail('timed out waiting for $name');
            }
            await Future<void>.delayed(const Duration(milliseconds: 10));
          }
        }

        String waitFor(String name) =>
            'i=0; while [ ! -f "${at(name)}" ] && [ \$i -lt 200 ]; '
            'do sleep 0.1; i=\$((i + 1)); done';
        final hook = File(p.join(hooks.path, 'post-checkout'))
          ..writeAsStringSync(
            '#!/bin/sh\ntouch "${at('inside')}"\n${waitFor('release')}\n',
          );
        expect((await Process.run('chmod', ['+x', hook.path])).exitCode, 0);

        LeaseOffer lease(String jobId, Map<String, String> env) => LeaseOffer(
          jobId: jobId,
          workspaceId: 'ws-1',
          kind: 'agentRun',
          specJson: jsonEncode({'agentId': 'agent-1', 'prompt': 'p'}),
          repoRemote: source.path,
          leaseExpiresAtIso: DateTime.utc(2026).toIso8601String(),
          env: env,
        );

        final executors = <JobExecutor>[];
        addTearDown(() async {
          // Unblock anything still waiting before the directories go.
          for (final name in ['release', 'finished']) {
            if (!File(at(name)).existsSync()) {
              signal(name);
            }
          }
          await Future.wait([
            for (final e in executors) e.done,
          ]).timeout(const Duration(seconds: 20));
          hold.deleteSync(recursive: true);
        });

        final first = JobExecutor(
          lease: lease('job-first', {
            'GIT_CONFIG_COUNT': '1',
            'GIT_CONFIG_KEY_0': 'core.hooksPath',
            'GIT_CONFIG_VALUE_0': hooks.path,
            'CC_JOB_COMMAND': 'true',
          }),
          client: client,
          cacheDir: cacheDir.path,
        )..start();
        executors.add(first);
        await until('inside');

        final second = JobExecutor(
          lease: lease('job-second', {
            'CC_JOB_COMMAND':
                'touch marker && touch "${at('running')}" && '
                '${waitFor('finished')}; test -f marker',
          }),
          client: client,
          cacheDir: cacheDir.path,
        )..start();
        executors.add(second);

        // A job that starts a clone of its own creates its staging directory
        // before start() returns; one that waits for the clone under way
        // creates none. When the second job races (the bug), hold the first
        // clone until the second job is running in its checkout, so the
        // first one finishes while the second still needs it.
        final staging = cacheDir
            .listSync()
            .where((e) => p.basename(e.path).startsWith('.'))
            .length;
        if (staging > 1) {
          await until('running');
        }
        signal('release');
        await first.done;
        signal('finished');
        await second.done;

        final reports = <String, JobCompletionReport>{
          for (final call in space.callsTo('fleet.workerComplete'))
            if (JobCompletionReport.fromJson(
                  (call['report'] as Map).cast<String, dynamic>(),
                )
                case final report)
              report.jobId: report,
        };
        expect(reports['job-first']!.success, isTrue);
        expect(
          reports['job-second']!.success,
          isTrue,
          reason: 'its checkout must not be replaced while it runs',
        );
      },
      // The hold is a POSIX shell hook; cmd cannot run it.
      testOn: '!windows',
    );
  });

  test('never puts the lease env on the wire', () async {
    await runJob(
      leaseFor(env: {'CC_SECRET_TOKEN': 'super-secret-value-do-not-log'}),
    );

    final wire = jsonEncode(space.frames);
    expect(
      wire,
      isNot(contains('super-secret-value-do-not-log')),
      reason: 'lease env carries credentials; it is never echoed into events',
    );
  });
}

/// A [RemoteRpcChannelPort] that answers `repo/call` locally and records what
/// was asked.
///
/// Deliberately a real transport fake rather than a stubbed [FleetClient]: the
/// encoding between the two is exactly what this file exists to pin.
class _FakeChannel implements RemoteRpcChannelPort {
  final _incoming = StreamController<Map<String, dynamic>>.broadcast();
  final _state = StreamController<RemoteChannelState>.broadcast();
  final List<Map<String, dynamic>> frames = <Map<String, dynamic>>[];
  final Set<String> _failing = <String>{};
  final Map<String, Duration> _delays = <String, Duration>{};
  bool _closed = false;

  /// Makes [op] answer with a JSON-RPC error, so callers see a send failure.
  void failOp(String op) => _failing.add(op);

  /// Makes [op] answer only after [delay], like a slow link.
  void delayOp(String op, Duration delay) => _delays[op] = delay;

  /// Op names seen, in order.
  List<String> get opsCalled => [
    for (final f in frames)
      if (f['method'] == 'repo/call')
        ((f['params'] as Map)['op'] as String? ?? ''),
  ];

  /// The `args` maps of every call to [op].
  List<Map<String, dynamic>> callsTo(String op) => [
    for (final f in frames)
      if (f['method'] == 'repo/call' && (f['params'] as Map)['op'] == op)
        ((f['params'] as Map)['args'] as Map).cast<String, dynamic>(),
  ];

  /// Every event frame the worker sent, flattened across batches.
  List<Map<String, dynamic>> get eventFrames => [
    for (final args in callsTo('fleet.workerEvents'))
      for (final raw in (args['frames'] as List))
        (raw as Map).cast<String, dynamic>(),
  ];

  /// The terminal report, or null if the worker never sent one.
  JobCompletionReport? get completionReport {
    final calls = callsTo('fleet.workerComplete');
    if (calls.isEmpty) {
      return null;
    }
    return JobCompletionReport.fromJson(
      (calls.last['report'] as Map).cast<String, dynamic>(),
    );
  }

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming.stream;

  @override
  Stream<RemoteChannelState> get state => _state.stream;

  @override
  bool get isOpen => !_closed;

  @override
  Future<void> send(Map<String, dynamic> frame) async {
    frames.add(frame);
    final id = frame['id'];
    if (id == null) {
      return; // A notification; nothing to answer.
    }
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    final op = params['op'] as String? ?? '';
    if (_failing.contains(op)) {
      _incoming.add({
        'jsonrpc': '2.0',
        'id': id,
        'error': {'code': -32000, 'message': 'injected failure for $op'},
      });
      return;
    }
    final answer = <String, dynamic>{
      'jsonrpc': '2.0',
      'id': id,
      'result': {
        'op': op,
        'data': switch (op) {
          'fleet.workerEvents' => {'ackedSeq': _highWater(params)},
          _ => <String, dynamic>{'ok': true},
        },
      },
    };
    final delay = _delays[op];
    if (delay == null) {
      _incoming.add(answer);
    } else {
      unawaited(
        Future<void>.delayed(delay, () {
          if (!_incoming.isClosed) {
            _incoming.add(answer);
          }
        }),
      );
    }
  }

  int _highWater(Map<String, dynamic> params) {
    final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
    final list = (args['frames'] as List?) ?? const [];
    var high = 0;
    for (final raw in list) {
      final seq = ((raw as Map)['seq'] as num?)?.toInt() ?? 0;
      if (seq > high) {
        high = seq;
      }
    }
    return high;
  }

  @override
  Future<void> close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    _state.add(RemoteChannelState.closed);
    await _incoming.close();
    await _state.close();
  }
}
