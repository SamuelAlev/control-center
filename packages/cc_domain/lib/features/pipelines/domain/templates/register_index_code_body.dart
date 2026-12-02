import 'dart:convert';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/repo_repository.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/code_graph/domain/services/code_indexer.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';
import 'package:cc_domain/features/pipelines/domain/templates/builtin_template_seeds.dart';

/// Registers the `code.index` step body — background tree-sitter indexing that
/// builds the code graph (symbols + edges) for code search.
///
/// By default (no `extras['spaceId']`), reads `repo_id` from the trigger
/// payload and indexes the linked checkout as [servedRepos] serves it. When
/// `extras['spaceId']` resolves to a non-empty space id and
/// [isolatedRepoRepository] is wired, indexes the isolated worktree for that
/// space under its `checkoutId` partition so branch code searches see PR-head
/// symbols without overwriting the base partition.
///
/// When `extras['bestEffort'] == true`, missing worktrees or indexing errors
/// downgrade cleanly into an informative skipped summary rather than failing the
/// pipeline.
void registerIndexCodeBody(
  PipelineBodyRegistry registry, {
  required CodeIndexer codeIndexer,
  required RepoRepository servedRepos,
  required PipelineRunRepository runRepository,
  required StepProcessRegistry stepProcessRegistry,
  IsolatedRepoRepository? isolatedRepoRepository,
}) {
  registry.registerBody(BuiltInBodyKeys.indexCode, (ctx) async {
    final bestEffort = ctx.step?.config.extras['bestEffort'] == true;
    final repoIdHint = ctx.optional<String>('repo_id');
    final spaceId = _resolveSpaceId(ctx);

    final String targetRepoId;
    final String targetRepoPath;
    String? targetCheckoutId;

    if (spaceId != null) {
      if (ctx.dryRun) {
        return StepResult.ok(
          mutatedState: {'index_summary': '[dry-run] would index space $spaceId'},
        );
      }
      final worktree = await _resolveSpaceWorktree(
        isolatedRepoRepository: isolatedRepoRepository,
        workspaceId: ctx.workspaceId,
        spaceId: spaceId,
        repoIdHint: repoIdHint,
      );
      if (worktree == null || worktree.path.isEmpty) {
        const reason = 'no isolated worktree found for space';
        if (bestEffort) {
          CcDomainLog.info('index_code (bestEffort): $reason ($spaceId)');
          return StepResult.ok(
            mutatedState: {
              'index_summary': {'skipped': true, 'reason': '$reason ($spaceId)'},
            },
          );
        }
        return StepResult.failed('index_code: $reason ($spaceId)');
      }
      targetRepoId = worktree.repoId;
      targetRepoPath = worktree.path;
      targetCheckoutId = worktree.id;
    } else {
      final repoId = repoIdHint;
      if (repoId == null || repoId.isEmpty) {
        return StepResult.failed(
          'index_code: missing repo_id in trigger payload',
        );
      }
      try {
        final repo = await servedRepos.getById(ctx.workspaceId, repoId);
        if (repo == null) {
          if (bestEffort) {
            return StepResult.ok(
              mutatedState: {
                'index_summary': {
                  'skipped': true,
                  'reason': 'repo $repoId is not linked',
                },
              },
            );
          }
          return StepResult.failed('index_code: repo $repoId is not linked');
        }
        targetRepoId = repoId;
        targetRepoPath = repo.path;
      } on Object catch (e) {
        if (bestEffort) {
          CcDomainLog.warning('index_code (bestEffort): $e');
          return StepResult.ok(
            mutatedState: {
              'index_summary': {'skipped': true, 'reason': '$e'},
            },
          );
        }
        return StepResult.failed('index_code: $e');
      }

      if (ctx.dryRun) {
        return StepResult.ok(
          mutatedState: {
            'index_summary': '[dry-run] would index $targetRepoPath',
          },
        );
      }
    }

    var cancelled = false;
    stepProcessRegistry.register(ctx.stepRunId, () => cancelled = true);

    Future<void> snapshot(CodeIndexProgress p) async {
      try {
        await runRepository.updateStepRun(
          ctx.workspaceId,
          ctx.stepRunId,
          outputJson: jsonEncode({'stepId': ctx.stepId, ...p.toJson()}),
        );
      } on Object catch (e, st) {
        CcDomainLog.error('index_code: progress snapshot failed', e, st);
      }
    }

    try {
      final result = await codeIndexer.indexRepo(
        workspaceId: ctx.workspaceId,
        repoId: targetRepoId,
        repoPath: targetRepoPath,
        checkoutId: targetCheckoutId,
        onProgress: snapshot,
        isCancelled: () => cancelled,
      );
      CcDomainLog.info(
        'index_code: indexed $targetRepoPath '
        '(checkout=${targetCheckoutId ?? 'base'}): ${result.toJson()}',
      );
      return StepResult.ok(
        mutatedState: {
          'index_summary': {
            ...result.toJson(),
            'checkoutId': ?targetCheckoutId,
          },
        },
      );
    } on Object catch (e, st) {
      CcDomainLog.error(
        'index_code: indexing failed for $targetRepoPath',
        e,
        st,
      );
      if (bestEffort) {
        return StepResult.ok(
          mutatedState: {
            'index_summary': {'skipped': true, 'reason': '$e'},
          },
        );
      }
      return StepResult.failed('index_code: $e');
    } finally {
      stepProcessRegistry.unregister(ctx.stepRunId);
    }
  });
}

String? _resolveSpaceId(PipelineContext ctx) {
  final raw = ctx.step?.config.extras['spaceId'];
  if (raw is! String || raw.trim().isEmpty) {
    return null;
  }
  final rendered = const TemplateRenderer().render(
    raw,
    state: ctx.renderState,
    trigger: ctx.triggerPayload,
  );
  if (rendered.unresolved.isNotEmpty) {
    return null;
  }
  final trimmed = rendered.text.trim();
  return trimmed.isEmpty ? null : trimmed;
}

Future<IsolatedRepo?> _resolveSpaceWorktree({
  required IsolatedRepoRepository? isolatedRepoRepository,
  required String workspaceId,
  required String spaceId,
  String? repoIdHint,
}) async {
  if (isolatedRepoRepository == null) {
    return null;
  }
  try {
    final worktrees = await isolatedRepoRepository.forSpace(workspaceId, spaceId);
    if (worktrees.isEmpty) {
      return null;
    }
    if (repoIdHint != null && repoIdHint.isNotEmpty) {
      for (final w in worktrees) {
        if (w.repoId == repoIdHint && w.path.isNotEmpty) {
          return w;
        }
      }
    }
    for (final w in worktrees) {
      if (w.path.isNotEmpty) {
        return w;
      }
    }
  } on Object catch (e) {
    CcDomainLog.warning(
      'index_code: worktree lookup failed for $spaceId: $e',
    );
  }
  return null;
}
