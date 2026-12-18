import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, ValidationException;
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_host/cc_host.dart' show RepoOpContext;
import 'package:cc_server_core/src/catalog/pipeline_shell_guard.dart';
import 'package:test/test.dart';

/// The server-side rules every `pipeline_trigger.insert` / `.update` and
/// `pipeline.upsert` goes through (audit H4, H5, H6 and the schedule
/// / pipeline-existence validation).
void main() {
  RepoOpContext ctx(WorkspaceRole role) => RepoOpContext(
    args: const {},
    workspaceId: 'ws-1',
    deviceId: 'device-1',
    userId: 'user-1',
    role: role,
  );
  final member = ctx(WorkspaceRole.member);
  final admin = ctx(WorkspaceRole.admin);

  PipelineDefinition pipeline(String id, List<String> bodies) =>
      PipelineDefinition(
        pipelineId: id,
        workspaceId: 'ws-1',
        name: id,
        steps: [
          PipelineStepDefinition(
            id: 'trigger',
            kind: StepKind.trigger,
            bodyKey: BuiltInBodyKeys.trigger,
          ),
          for (final (i, body) in bodies.indexed)
            PipelineStepDefinition(
              id: 's$i',
              kind: StepKind.listen,
              bodyKey: body,
            ),
        ],
      );

  late _Pipelines pipelines;
  late _Triggers triggers;
  setUp(() {
    pipelines = _Pipelines({
      'inert': pipeline('inert', [BuiltInBodyKeys.humanGate]),
      'agent': pipeline('agent', [BuiltInBodyKeys.promptAgent]),
      'shell': pipeline('shell', [BuiltInBodyKeys.bashScript]),
    });
    triggers = _Triggers();
  });

  PipelineTrigger trigger({
    String id = 't1',
    String pipelineId = 'inert',
    String eventType = 'TicketAssigned',
    bool enabled = true,
    String? cron,
    String? timezone,
    String? token,
    String workspaceId = 'ws-1',
  }) => PipelineTrigger(
    id: id,
    eventType: eventType,
    pipelineId: pipelineId,
    workspaceId: workspaceId,
    enabled: enabled,
    cronExpression: cron,
    timezone: timezone,
    webhookToken: token,
  );

  Future<PipelineTrigger> write(
    RepoOpContext c,
    PipelineTrigger incoming, {
    PipelineTrigger? previous,
  }) => preparePipelineTriggerWrite(
    c,
    pipelines: pipelines,
    incoming: incoming,
    previous: previous,
    mintToken: () => 'minted',
    isKnownTimezone: (tz) => tz == 'Europe/Berlin',
  );

  group('webhook tokens are server-minted (H4)', () {
    test('a client token is ignored on insert', () async {
      final out = await write(
        member,
        trigger(eventType: PipelineTrigger.webhookEventType, token: 'victim'),
      );
      expect(out.webhookToken, 'minted');
    });

    test('an update keeps the stored token, not the client one', () async {
      final stored = trigger(
        eventType: PipelineTrigger.webhookEventType,
        token: 'stored',
      );
      final out = await write(
        member,
        trigger(eventType: PipelineTrigger.webhookEventType, token: 'victim'),
        previous: stored,
      );
      expect(out.webhookToken, 'stored');
    });

    test('a non-webhook trigger gets no token', () async {
      final out = await write(member, trigger(token: 'x'));
      expect(out.webhookToken, isNull);
    });

    test('the workspace comes from the bound context', () async {
      final out = await write(member, trigger(workspaceId: 'ws-2'));
      expect(out.workspaceId, 'ws-1');
    });
  });

  group('arming is admin-gated for privileged pipelines (H5)', () {
    test('a member may arm a trigger on an inert pipeline', () async {
      final out = await write(member, trigger());
      expect(out.enabled, isTrue);
    });

    test('a member may not arm one that dispatches an agent', () async {
      await expectLater(
        write(member, trigger(pipelineId: 'agent')),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        write(
          member,
          trigger(
            pipelineId: 'agent',
            eventType: PipelineTrigger.scheduleEventType,
            cron: 'every:60',
          ),
        ),
        throwsA(isA<AuthException>()),
      );
    });

    test('a member may add it disarmed, or as a manual trigger', () async {
      await write(member, trigger(pipelineId: 'agent', enabled: false));
      await write(
        member,
        trigger(
          pipelineId: 'agent',
          eventType: PipelineTrigger.manualEventType,
        ),
      );
    });

    test('a member may disarm an armed trigger', () async {
      final stored = trigger(pipelineId: 'agent');
      final out = await write(
        member,
        trigger(pipelineId: 'agent', enabled: false),
        previous: stored,
      );
      expect(out.enabled, isFalse);
    });

    test('an admin may arm it', () async {
      await write(admin, trigger(pipelineId: 'agent'));
    });

    test('whoever leaves a trigger armed is recorded as arming it, never '
        'the client\'s value', () async {
      final armed = await write(
        admin,
        trigger(pipelineId: 'agent').copyWith(armedByUserIds: {'mallory'}),
      );
      expect(armed.armedByUserIds, {'user-1'});

      final disarmed = await write(
        member,
        trigger(pipelineId: 'agent', enabled: false),
        previous: armed,
      );
      expect(disarmed.armedByUserIds, isEmpty);

      // A manual trigger fires only when someone starts it: nobody armed it.
      final manual = await write(
        admin,
        trigger(eventType: PipelineTrigger.manualEventType),
      );
      expect(manual.armedByUserIds, isEmpty);
    });

    test('every admin who armed it stays recorded while it stays armed; '
        'disarming forgets them all', () async {
      const otherAdmin = RepoOpContext(
        args: {},
        workspaceId: 'ws-1',
        deviceId: 'device-2',
        userId: 'user-2',
        role: WorkspaceRole.admin,
      );
      final first = await write(admin, trigger(pipelineId: 'agent'));
      final second = await write(
        otherAdmin,
        trigger(pipelineId: 'agent'),
        previous: first,
      );
      expect(second.armedByUserIds, {'user-1', 'user-2'});

      final disarmed = await write(
        admin,
        trigger(pipelineId: 'agent', enabled: false),
        previous: second,
      );
      final rearmed = await write(
        otherAdmin,
        trigger(pipelineId: 'agent'),
        previous: disarmed,
      );
      expect(rearmed.armedByUserIds, {'user-2'});
    });

    test('any trigger on a shell pipeline is admin-only', () async {
      await expectLater(
        write(member, trigger(pipelineId: 'shell', enabled: false)),
        throwsA(isA<AuthException>()),
      );
      await write(admin, trigger(pipelineId: 'shell'));
    });
  });

  group('validation', () {
    test('the pipeline must exist in the workspace', () async {
      await expectLater(
        write(admin, trigger(pipelineId: 'missing')),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('a schedule must parse', () async {
      for (final cron in ['every:0', 'every:-1', 'nope', '']) {
        await expectLater(
          write(
            admin,
            trigger(eventType: PipelineTrigger.scheduleEventType, cron: cron),
          ),
          throwsA(isA<ValidationException>()),
          reason: cron,
        );
      }
    });

    test('a schedule timezone must be a known zone', () async {
      await expectLater(
        write(
          admin,
          trigger(
            eventType: PipelineTrigger.scheduleEventType,
            cron: '0 9 * * *',
            timezone: 'Mars/Base',
          ),
        ),
        throwsA(isA<ValidationException>()),
      );
      final ok = await write(
        admin,
        trigger(
          eventType: PipelineTrigger.scheduleEventType,
          cron: '0 9 * * *',
          timezone: 'Europe/Berlin',
        ),
      );
      expect(ok.timezone, 'Europe/Berlin');
    });

    test('an update cannot change event type or pipeline', () async {
      final stored = trigger();
      await expectLater(
        write(admin, trigger(pipelineId: 'agent'), previous: stored),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        write(admin, trigger(eventType: 'PrMerged'), previous: stored),
        throwsA(isA<ValidationException>()),
      );
    });

    test('a schedule edit clears nextRunAt so it is recomputed', () async {
      final stored = trigger(
        eventType: PipelineTrigger.scheduleEventType,
        cron: '0 9 * * *',
      ).copyWith(nextRunAt: DateTime.utc(2026, 7, 1, 9));
      final same = await write(
        admin,
        trigger(
          eventType: PipelineTrigger.scheduleEventType,
          cron: '0 9 * * *',
        ),
        previous: stored,
      );
      expect(same.nextRunAt, stored.nextRunAt);
      final changed = await write(
        admin,
        trigger(
          eventType: PipelineTrigger.scheduleEventType,
          cron: '0 10 * * *',
        ),
        previous: stored,
      );
      expect(changed.nextRunAt, isNull);
    });
  });

  group('pipeline writes', () {
    Future<PipelineDefinition> upsert(
      RepoOpContext c,
      PipelineDefinition incoming,
    ) => preparePipelineWrite(
      c,
      pipelines: pipelines,
      triggers: triggers,
      incoming: incoming,
    );

    test('a client save adds no orchestration step, an admin included; the '
        "server's own steps may stay as generated", () async {
      for (final body in [
        BuiltInBodyKeys.orchestrationPersistDeliverable,
        BuiltInBodyKeys.orchestrationMarkPhase,
        BuiltInBodyKeys.orchestrationAwaitApproval,
      ]) {
        for (final who in [member, admin]) {
          await expectLater(
            upsert(who, pipeline('mine', [BuiltInBodyKeys.humanGate, body])),
            throwsA(isA<ValidationException>()),
            reason: body,
          );
        }
      }
      expect(pipelines.rows.containsKey('mine'), isFalse);
      // A pipeline the approval generated: a toggle or a rename keeps its
      // steps, and a new orchestration step is still refused.
      final generated = pipeline('orchestration_o-1', [
        BuiltInBodyKeys.promptAgent,
        BuiltInBodyKeys.orchestrationPersistDeliverable,
      ]);
      pipelines.rows['orchestration_o-1'] = generated;
      final renamed = await upsert(admin, generated.copyWith(name: 'renamed'));
      expect(renamed.name, 'renamed');
      await expectLater(
        upsert(
          admin,
          generated.copyWith(
            steps: [
              ...generated.steps,
              PipelineStepDefinition(
                id: 'again',
                kind: StepKind.listen,
                bodyKey: BuiltInBodyKeys.orchestrationMarkPhase,
              ),
            ],
          ),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('a client cannot mark a pipeline built-in (H6)', () async {
      final out = await upsert(
        member,
        pipeline('new', [BuiltInBodyKeys.humanGate]).copyWith(isBuiltIn: true),
      );
      expect(out.isBuiltIn, isFalse);
    });

    test('a built-in is read-only: a save may only switch it on or off, an '
        "admin's included", () async {
      final builtIn = pipeline('inert', [
        BuiltInBodyKeys.humanGate,
      ]).copyWith(isBuiltIn: true);
      pipelines.rows['inert'] = builtIn;

      // The client's copy of the flag does not matter either way.
      for (final sent in [builtIn, builtIn.copyWith(isBuiltIn: false)]) {
        final toggled = await upsert(member, sent.copyWith(isEnabled: false));
        expect(toggled, builtIn.copyWith(isEnabled: false));
        expect(toggled.isBuiltIn, isTrue);
      }

      for (final who in [member, admin]) {
        await expectLater(
          upsert(who, builtIn.copyWith(name: 'Mine')),
          throwsA(isA<ValidationException>()),
        );
        await expectLater(
          upsert(who, builtIn.copyWith(steps: const [], isBuiltIn: false)),
          throwsA(isA<ValidationException>()),
        );
      }
    });

    test('an always-on built-in cannot be switched off, by anyone', () async {
      final review = pipeline('pr_review', [
        BuiltInBodyKeys.humanGate,
      ]).copyWith(isBuiltIn: true);
      pipelines.rows['pr_review'] = review;
      for (final who in [member, admin]) {
        await expectLater(
          upsert(who, review.copyWith(isEnabled: false)),
          throwsA(isA<ValidationException>()),
        );
      }
      // Its name alone does not lock a member's own pipeline.
      pipelines.rows['pr_review'] = review.copyWith(isBuiltIn: false);
      final mine = await upsert(
        admin,
        review.copyWith(isBuiltIn: false, isEnabled: false),
      );
      expect(mine.isEnabled, isFalse);
    });

    test('no client save creates a pipeline under a built-in id', () async {
      await expectLater(
        upsert(admin, pipeline('pr_review', [BuiltInBodyKeys.humanGate])),
        throwsA(isA<ValidationException>()),
      );
    });

    test('a member cannot add or edit a shell step', () async {
      await expectLater(
        upsert(member, pipeline('new', [BuiltInBodyKeys.bashScript])),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        upsert(member, pipelines.rows['shell']!.copyWith(name: 'x')),
        throwsA(isA<AuthException>()),
      );
      await upsert(admin, pipeline('new', [BuiltInBodyKeys.bashScript]));
    });

    test(
      'a member cannot slip a privileged step behind an armed trigger',
      () async {
        triggers.rows.add(trigger());
        await expectLater(
          upsert(member, pipeline('inert', [BuiltInBodyKeys.promptAgent])),
          throwsA(isA<AuthException>()),
        );
        triggers.rows
          ..clear()
          ..add(trigger(enabled: false));
        await upsert(member, pipeline('inert', [BuiltInBodyKeys.promptAgent]));
      },
    );

    test('saving a pipeline records its editor on every trigger armed on '
        'it, and on no other', () async {
      triggers.rows
        ..add(trigger(id: 'armed').copyWith(armedByUserIds: {'admin-a'}))
        ..add(trigger(id: 'off', enabled: false))
        ..add(trigger(id: 'elsewhere', pipelineId: 'agent'));
      await saveGuardedPipeline(
        member,
        pipelines: pipelines,
        triggers: triggers,
        incoming: pipeline('inert', [BuiltInBodyKeys.humanGate]),
      );
      expect(pipelines.rows['inert']!.name, 'inert');
      final byId = {for (final t in triggers.rows) t.id: t};
      expect(byId['armed']!.armedByUserIds, {'admin-a', 'user-1'});
      expect(byId['off']!.armedByUserIds, isEmpty);
      expect(byId['elsewhere']!.armedByUserIds, isEmpty);
    });

    test('a refused save records nobody', () async {
      triggers.rows.add(trigger(id: 'armed', pipelineId: 'shell'));
      await expectLater(
        saveGuardedPipeline(
          member,
          pipelines: pipelines,
          triggers: triggers,
          incoming: pipelines.rows['shell']!.copyWith(name: 'x'),
        ),
        throwsA(isA<AuthException>()),
      );
      expect(triggers.rows.single.armedByUserIds, isEmpty);
    });
  });
}

class _Pipelines implements PipelineRepository {
  _Pipelines(this.rows);
  final Map<String, PipelineDefinition> rows;

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async => workspaceId == 'ws-1' ? rows[pipelineId] : null;

  @override
  Future<void> upsert(PipelineDefinition definition) async =>
      rows[definition.pipelineId] = definition;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Triggers implements PipelineTriggerConfigRepository {
  final List<PipelineTrigger> rows = [];

  @override
  Future<List<PipelineTrigger>> forWorkspace(String workspaceId) async =>
      rows.where((t) => t.workspaceId == workspaceId).toList();

  @override
  Future<void> update(PipelineTrigger trigger) async {
    rows[rows.indexWhere((t) => t.id == trigger.id)] = trigger;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
