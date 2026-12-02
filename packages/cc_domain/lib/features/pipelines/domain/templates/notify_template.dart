import 'package:cc_domain/core/domain/entities/repo.dart'
    show splitRepoFullName;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/pipeline_events.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show kPipelineRequestedByKey;
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_template_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';
import 'package:cc_domain/features/pipelines/domain/templates/builtin_template_seeds.dart'
    show BuiltInBodyKeys;

/// Registers the `pipeline.notify` body.
///
/// Emits [PipelineNotificationRequested] with rendered title/body templates and
/// optional pull-request or space routing metadata so pipeline authors can place
/// an explicit completion notification node at the end of a workflow.
void registerNotifyBody(
  PipelineBodyRegistry registry, {
  required DomainEventBus eventBus,
  required PipelineTemplateRepository templateRepository,
}) {
  const renderer = TemplateRenderer();

  registry.registerBody(BuiltInBodyKeys.notify, (ctx) async {
    final config =
        await ctx.pinnedStepConfig(templateRepository) ??
        PipelineNodeConfig.empty;

    final rawTitle = _nonEmpty(config.extras['title']) ?? config.label ?? 'Pipeline complete';
    final rawBody = _nonEmpty(config.extras['body']) ?? _nonEmpty(config.prompt) ?? '';

    final renderState = ctx.renderState;
    final title = renderer
        .render(rawTitle, state: renderState, trigger: ctx.triggerPayload)
        .text
        .trim();
    final body = rawBody.isEmpty
        ? ''
        : renderer
              .render(rawBody, state: renderState, trigger: ctx.triggerPayload)
              .text
              .trim();

    final resolvedTitle = title.isEmpty ? 'Pipeline complete' : title;
    final requestedBy = _nonEmpty(ctx.triggerPayload?[kPipelineRequestedByKey]);

    var repoOwner = _nonEmpty(ctx.state['repo_owner'] ?? ctx.triggerPayload?['repo_owner']);
    var repoName = _nonEmpty(ctx.state['repo_name'] ?? ctx.triggerPayload?['repo_name']);
    if (repoOwner == null || repoName == null) {
      final fullName = _nonEmpty(
        ctx.state['repo_full_name'] ?? ctx.triggerPayload?['repo_full_name'],
      );
      if (fullName != null) {
        final split = splitRepoFullName(fullName);
        if (split != null) {
          repoOwner ??= split.owner;
          repoName ??= split.name;
        }
      }
    }

    final prNumber = _positiveInt(
      ctx.state['pr_number'] ?? ctx.triggerPayload?['pr_number'],
    );
    final prTab = _nonEmpty(config.extras['prTab']);
    final includeSpaceId = config.extras['includeSpaceId'] == true;
    final spaceId = includeSpaceId
        ? _nonEmpty(ctx.state['review_space_id'] ?? ctx.state['space_id'])
        : null;

    if (ctx.dryRun) {
      return StepResult.ok(
        mutatedState: {
          'notified': false,
          'dry_run': true,
          'title': resolvedTitle,
          'body': body,
        },
      );
    }

    eventBus.publish(
      PipelineNotificationRequested(
        workspaceId: ctx.workspaceId,
        pipelineRunId: ctx.pipelineRunId,
        templateId: ctx.templateId,
        stepId: ctx.stepId,
        title: resolvedTitle,
        body: body,
        requestedByUserId: requestedBy,
        repoOwner: repoOwner,
        repoName: repoName,
        prNumber: prNumber,
        prTab: prTab,
        spaceId: spaceId,
        occurredAt: DateTime.now().toUtc(),
      ),
    );

    return StepResult.ok(
      mutatedState: {
        'notified': true,
        'title': resolvedTitle,
        'body': body,
      },
    );
  });
}

String? _nonEmpty(Object? raw) =>
    raw is String && raw.trim().isNotEmpty ? raw.trim() : null;

int? _positiveInt(Object? raw) {
  if (raw is int && raw > 0) {
    return raw;
  }
  if (raw is num && raw.toInt() > 0) {
    return raw.toInt();
  }
  if (raw is String) {
    final parsed = int.tryParse(raw.trim());
    if (parsed != null && parsed > 0) {
      return parsed;
    }
  }
  return null;
}
