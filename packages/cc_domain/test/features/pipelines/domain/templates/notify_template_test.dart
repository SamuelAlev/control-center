import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/pipeline_events.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show kPipelineRequestedByKey;
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_template_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/templates/builtin_template_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/templates/notify_template.dart';
import 'package:test/test.dart';

class _FakeTemplates implements PipelineTemplateRepository {
  @override
  Future<PipelineDefinition?> getById(String workspaceId, String id) async =>
      null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'registerNotifyBody renders PR fields, forwards requester, and omits hidden spaceId by default',
    () async {
      final bus = DomainEventBus();
      final events = <PipelineNotificationRequested>[];
      final sub = bus.on<PipelineNotificationRequested>().listen(events.add);
      addTearDown(() async {
        await sub.cancel();
        bus.dispose();
      });

      final registry = PipelineBodyRegistry();
      registerNotifyBody(
        registry,
        eventBus: bus,
        templateRepository: _FakeTemplates(),
      );

      final step = PipelineStepDefinition(
        id: 'notify',
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.notify,
        config: const PipelineNodeConfig(
          label: 'Notify review complete',
          extras: {
            'title': 'Review ready for PR #{{pr_number}}',
            'body': '{{pr_title}}',
            'prTab': 'pr.reviewArtifact',
          },
        ),
      );

      final res = await registry.body(BuiltInBodyKeys.notify)(
        PipelineContext(
          pipelineRunId: 'run-1',
          templateId: 'pr_review',
          stepId: 'notify',
          stepRunId: 'sr-1',
          workspaceId: 'ws-1',
          step: step,
          state: {
            'review_space_id': 'sp-hidden',
            'pr_number': 42,
            'pr_title': 'Fix auth token expiry',
            'repo_full_name': 'acme/app',
          },
          triggerPayload: {
            kPipelineRequestedByKey: 'user-7',
          },
        ),
      );

      await Future<void>.delayed(Duration.zero);

      await Future<void>.delayed(Duration.zero);

    expect(res.isFailed, isFalse);
      expect(res.mutatedState?['notified'], isTrue);
      expect(events, hasLength(1));
      final ev = events.single;
      expect(ev.workspaceId, 'ws-1');
      expect(ev.pipelineRunId, 'run-1');
      expect(ev.templateId, 'pr_review');
      expect(ev.stepId, 'notify');
      expect(ev.title, 'Review ready for PR #42');
      expect(ev.body, 'Fix auth token expiry');
      expect(ev.requestedByUserId, 'user-7');
      expect(ev.repoOwner, 'acme');
      expect(ev.repoName, 'app');
      expect(ev.prNumber, 42);
      expect(ev.prTab, 'pr.reviewArtifact');
      expect(ev.spaceId, isNull);
    },
  );

  test('registerNotifyBody skips event on dryRun', () async {
    final bus = DomainEventBus();
    final events = <PipelineNotificationRequested>[];
    final sub = bus.on<PipelineNotificationRequested>().listen(events.add);
    addTearDown(() async {
      await sub.cancel();
      bus.dispose();
    });

    final registry = PipelineBodyRegistry();
    registerNotifyBody(
      registry,
      eventBus: bus,
      templateRepository: _FakeTemplates(),
    );

    final res = await registry.body(BuiltInBodyKeys.notify)(
      const PipelineContext(
        pipelineRunId: 'run-2',
        templateId: 'custom',
        stepId: 'notify',
        stepRunId: 'sr-2',
        workspaceId: 'ws-1',
        dryRun: true,
        state: {},
      ),
    );

    await Future<void>.delayed(Duration.zero);

    expect(res.isFailed, isFalse);
    expect(res.mutatedState?['dry_run'], isTrue);
    expect(res.mutatedState?['notified'], isFalse);
    expect(events, isEmpty);
  });
}
