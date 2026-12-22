import 'dart:convert';

import 'package:cc_domain/features/dispatch/domain/prompts/review_mode_prompt.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_agent_nodes.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_trigger_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/downstream_planner.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_agent.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_domain/features/pr_review/domain/prompts/review_briefs.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_domain/features/workspaces/domain/constants/workspace_skill_seeds.dart';
import 'package:test/test.dart';

/// Calls each built-in pipeline seed and asserts the returned
/// [PipelineDefinition] has the expected structural invariants: a leading
/// `trigger` entry node, a trailing `terminal` node and the right step
/// count + trigger wiring for each pipeline. These seeds ship the default
/// pipelines on every workspace, so a structural drift here silently changes
/// what new workspaces get.
void main() {
  const workspaceId = 'ws-1';
  group('builtInPipelineSeeds', () {
    final seeds = builtInPipelineSeeds(workspaceId: workspaceId);

    // The structural invariants below must cover EVERY pipeline a workspace
    // gets, not just the ones in `builtInPipelineSeeds`. The other pipelines
    // are seeded through their own entry points
    // (`WorkspaceSeeder.ensureSkillAnalysisPipeline` /
    // `_ensureIndexCodePipeline`) and so sat outside this loop — which is how
    // `skill_analysis` shipped with no terminal node, leaving every run of it
    // stuck at "Running" forever and its dedup key blocking the next one.
    final allSeeds = <PipelineDefinition>[
      ...seeds,
      skillAnalysisPipeline(workspaceId),
      indexCodePipeline(workspaceId),
      workspaceBackupPipeline(workspaceId),
    ];

    test('returns one seed per known pipeline', () {
      expect(seeds.map((d) => d.pipelineId).toSet(), {
        'pr_review',
        'external_pr_welcome',
        'pr_merged_cleanup',
        'cross_review',
        'ticket_to_pr',
        'pr_triage',
        'pre_merge_gate',
        'release_notes',
        'dep_audit',
        'pr_digest',
        'index_code',
        'meeting_summary',
      });
    });

    test('indexing and backup cap their concurrent workspace work', () {
      final capped = {
        for (final def in allSeeds)
          if (def.maxParallelRuns != null) def.pipelineId: def.maxParallelRuns,
      };
      expect(capped, {'index_code': 1, 'workspace_backup': 1});
    });

    test('every seed is built-in, belongs to the workspace and has a name', () {
      for (final def in seeds) {
        expect(def.workspaceId, workspaceId);
        expect(def.isBuiltIn, isTrue);
        expect(def.name, isNotEmpty);
        expect(def.description, isNotEmpty);
      }
    });

    test('every seed begins with a trigger node', () {
      for (final def in allSeeds) {
        expect(
          def.steps.first.kind,
          StepKind.trigger,
          reason: '${def.pipelineId} must begin with a trigger step',
        );
        expect(def.steps.first.bodyKey, BuiltInBodyKeys.trigger);
        expect(def.steps.first.id, 'trigger');
      }
    });

    test('every seed has exactly one trigger and at least one terminal', () {
      for (final def in allSeeds) {
        final triggers = def.steps
            .where((s) => s.kind == StepKind.trigger)
            .toList();
        expect(triggers, hasLength(1), reason: def.pipelineId);

        // The terminal node is the join sink of the DAG. Without one,
        // `planDownstream` can never report `terminalReached`, so the run
        // never leaves `running` — see `skill_analysis` below.
        final terminals = def.steps
            .where((s) => s.kind == StepKind.terminal)
            .toList();
        expect(terminals, isNotEmpty, reason: def.pipelineId);
      }
    });

    test('every seed passes the author-time validator with no errors', () {
      // The validator already knows "Pipeline has no terminal step, so it can
      // never complete" — but built-in seeds bypass it (the repository only
      // validates user-owned pipelines), so nothing ever asked it about them.
      const validator = PipelineValidator();
      for (final def in allSeeds) {
        final errors = validator
            .validate(def)
            .where((i) => i.isError)
            .map((i) => '${i.stepId ?? '-'}: ${i.message}')
            .toList();
        expect(errors, isEmpty, reason: def.pipelineId);
      }
    });

    test('every seed carries exactly the Agent nodes its steps link', () {
      for (final def in allSeeds) {
        final agentNodes = {
          for (final s in def.steps)
            if (s.kind == StepKind.resource) s.id,
        };
        final linked = {for (final s in def.steps) ...s.config.agentRefs};
        expect(agentNodes, linked, reason: def.pipelineId);
        for (final id in agentNodes) {
          final node = def.step(id)!;
          expect(node.bodyKey, BuiltInBodyKeys.agentDefine);
          expect(node.triggers, isEmpty, reason: '${def.pipelineId}:$id');
          expect(
            node.config.agent,
            BuiltInAgent.byStepId(id)?.spec,
            reason: '${def.pipelineId}:$id',
          );
        }
        // Every step that runs an agent links one: no step falls back to
        // an agent the workspace may not have.
        for (final step in def.steps) {
          if (pipelineStepRunsAgent(step)) {
            expect(
              step.config.agentRefs,
              isNotEmpty,
              reason: '${def.pipelineId}:${step.id} links no Agent node',
            );
          }
        }
      }
    });

    test('every built-in agent skill is a seeded workspace skill', () {
      // A stated list restricts: a slug the workspace never gets would
      // silently leave the agent without that skill.
      for (final agent in BuiltInAgent.values) {
        for (final slug in agent.skills) {
          expect(
            kDefaultWorkspaceSkills,
            contains(slug),
            reason: '${agent.name} offers "$slug"',
          );
        }
      }
    });

    test('every agent step resolves to its Agent node brief', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final security = pr.step('security_review')!;
      final resolved = resolvePipelineStepAgent(security, pr);
      expect(resolved.instructions, BuiltInAgent.security.prompt);
      expect(resolved.skills, BuiltInAgent.security.skills);
      // No built-in names a model: every step runs on the workspace default.
      expect(resolved.settings, isNull);
    });

    test('every seed round-trips through JSON unchanged', () {
      for (final def in allSeeds) {
        // `isBuiltIn` is a column, never part of the JSON.
        final rebuilt = PipelineDefinition.fromJson(
          jsonDecode(jsonEncode(def.toJson())) as Map<String, dynamic>,
        ).copyWith(isBuiltIn: true);
        expect(
          jsonEncode(rebuilt.toJson()),
          jsonEncode(def.toJson()),
          reason: def.pipelineId,
        );
        expect(rebuilt, def, reason: def.pipelineId);
      }
    });

    test('the engine never schedules an Agent node', () {
      final index = seeds.firstWhere((d) => d.pipelineId == 'index_code');
      final first = planDownstream(
        definition: index,
        completed: const {'trigger'},
        skipped: const {},
        existing: const {'trigger'},
        chosenRoutes: const {},
      );
      expect(first.toRun, ['index']);
      expect(
        first.toRun.where((id) => id.startsWith(kBuiltInAgentStepPrefix)),
        isEmpty,
      );
    });

    test('every terminal is reachable from a completable step', () {
      // A terminal with no inbound edge is as unreachable as no terminal at
      // all: `planDownstream` only reports `terminalReached` for a terminal
      // whose trigger names sources that actually completed.
      for (final def in allSeeds) {
        final ids = def.steps.map((s) => s.id).toSet();
        for (final terminal in def.steps.where(
          (s) => s.kind == StepKind.terminal,
        )) {
          expect(
            terminal.triggers,
            isNotEmpty,
            reason: '${def.pipelineId}:${terminal.id} has no inbound edge',
          );
          for (final t in terminal.triggers) {
            expect(
              t.sourceStepIds,
              isNotEmpty,
              reason:
                  '${def.pipelineId}:${terminal.id} trigger names no '
                  'source step',
            );
            for (final src in t.sourceStepIds) {
              expect(
                ids,
                contains(src),
                reason:
                    '${def.pipelineId}:${terminal.id} lists upstream '
                    '"$src" which does not exist',
              );
            }
          }
        }
      }
    });

    test('the original entry node is rewired to fire from the trigger', () {
      // For every seed, exactly one non-terminal step listens on the trigger.
      for (final def in allSeeds) {
        final triggerListeners = def.listenersOf('trigger');
        expect(
          triggerListeners,
          isNotEmpty,
          reason: '${def.pipelineId} has nothing wired off the trigger',
        );
      }
    });

    test('entryStep resolves to the trigger node for every seed', () {
      for (final def in allSeeds) {
        expect(def.entryStep.kind, StepKind.trigger);
      }
    });

    test('every non-trigger step has an inbound edge', () {
      // Sanity: every step that does work must declare at least one trigger
      // (listen on some upstream source), otherwise the engine would never
      // fire it. The trigger node itself is the single root with no triggers,
      // and an Agent node is a definition the engine never schedules.
      for (final def in allSeeds) {
        for (final step in def.steps) {
          if (step.kind == StepKind.trigger || step.kind == StepKind.resource) {
            continue;
          }
          expect(
            step.triggers,
            isNotEmpty,
            reason: '${def.pipelineId}:${step.id} has no inbound edge',
          );
        }
      }
    });

    test('pr_review indexes branch, prepares context, fans out reviewers, '
        'reviews the gaps, verifies, checks dismissals again, then '
        'consolidates', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      expect(pr.listenersOf('setup').map((s) => s.id).toSet(), {
        'index_branch',
      });
      expect(pr.listenersOf('index_branch').map((s) => s.id).toSet(), {
        'prepare_context',
      });
      final reviewers = pr.listenersOf('prepare_context');
      final verify = pr.steps.firstWhere((s) => s.id == 'verify_findings');
      final consolidate = pr.steps.firstWhere((s) => s.id == 'consolidate');
      expect(reviewers.map((s) => s.id).toSet(), {
        'qa_review',
        'architect_review',
        'engineer_review',
        'security_review',
        'perf_review',
      });
      // The findings are listed for the verifier by a step, not by asking
      // it to go and read them: each reviewer files in its own stream and
      // no tool a review-mode agent holds reads across them.
      final collect = pr.steps.firstWhere((s) => s.id == 'collect_findings');
      expect(collect.kind, StepKind.join);
      expect(collect.bodyKey, BuiltInBodyKeys.prReviewCollectFindings);
      // The gap review is filed before the verifier's list is made, so
      // what it finds is verified like everything else.
      expect(collect.waitForStepIds, ['gap_review']);
      final coverage = pr.steps.firstWhere((s) => s.id == 'review_coverage');
      expect(coverage.kind, StepKind.join);
      expect(coverage.bodyKey, BuiltInBodyKeys.prReviewCoverage);
      expect(coverage.waitForStepIds, [
        'qa_review',
        'architect_review',
        'engineer_review',
        'security_review',
        'perf_review',
      ]);
      expect(pr.listenersOf('review_coverage').map((s) => s.id).toSet(), {
        'gap_review',
      });
      expect(verify.kind, StepKind.listen);
      expect(verify.triggers.expand((t) => t.sourceStepIds).toSet(), {
        'collect_findings',
      });
      expect(verify.config.inputKeys, contains('open_findings_ledger'));
      expect(verify.config.prompt, contains('{{open_findings_ledger}}'));
      // Nobody grades their own work: the verifier is not one of the
      // agents a reviewer step runs as.
      final reviewerAgents = {for (final r in reviewers) ...r.config.agentRefs};
      expect(verify.config.agentRefs, isNotEmpty);
      expect(
        reviewerAgents.intersection(verify.config.agentRefs.toSet()),
        isEmpty,
      );
      for (final tool in [
        'confirm_review_node',
        'dismiss_review_node',
        'resolve_review_node',
      ]) {
        expect(verify.config.prompt, contains(tool));
      }
      // A join: the second check before it is skipped on most reviews,
      // and a listener is skipped along with a skipped source.
      expect(consolidate.kind, StepKind.join);
      expect(consolidate.waitForStepIds, ['recheck_dismissed']);
      // A skipped step tells the person reading the run why, in words.
      expect(
        pr.step('recheck_dismissed')!.config.runWhen!.skippedReason,
        kRecheckSkippedReason,
      );
      expect(
        pr.step('gap_review')!.config.runWhen!.skippedReason,
        kGapReviewSkippedReason,
      );
      expect(
        pr.step('qa_review')!.config.runWhen!.skippedReason,
        kReviewerSkippedReason,
      );
      expect(pr.listenersOf('verify_findings').map((s) => s.id).toSet(), {
        'collect_dismissed',
      });
      expect(pr.listenersOf('collect_dismissed').map((s) => s.id).toSet(), {
        'recheck_dismissed',
      });
      expect(consolidate.triggers.expand((t) => t.sourceStepIds).toSet(), {
        'recheck_dismissed',
      });
      // Publishing stays separate from the review DAG; finalize feeds notify,
      // which terminates the workflow.
      expect(pr.step('comment'), isNull);
      expect(pr.step('finalize'), isNotNull);
      final notify = pr.step('notify');
      expect(notify, isNotNull);
      expect(notify!.bodyKey, BuiltInBodyKeys.notify);
      expect(notify.triggers.expand((t) => t.sourceStepIds).toSet(), {
        'finalize',
      });
      final terminal = pr.steps.firstWhere((s) => s.kind == StepKind.terminal);
      expect(terminal.triggers.expand((t) => t.sourceStepIds).toSet(), {
        'notify',
      });
      expect(pr.inputs.map((i) => i.key).toList(), [
        'repo_full_name',
        'pr_number',
        'pr_title',
      ]);
    });

    test('pr_review gates its reviewers by per-specialist level keys', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      List<Object?>? gateOf(String stepId) =>
          pr.step(stepId)?.config.runWhen?.allowed;

      // The engineer reviewer is ungated: a light review is still a review.
      expect(pr.step('engineer_review')?.config.runWhen, isNull);

      expect(gateOf('qa_review'), ['balanced', 'thorough', null]);
      expect(gateOf('architect_review'), ['balanced', 'thorough', null]);
      expect(gateOf('security_review'), ['thorough']);
      expect(gateOf('perf_review'), ['thorough']);
    });

    test('pr_review balanced runs exactly the historical three', () {
      // The default must be byte-identical in behaviour to what every review
      // ran as before levels existed.
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final active = pr
          .listenersOf('prepare_context')
          .where((s) {
            final gate = s.config.runWhen;
            return gate == null || gate.allows('balanced');
          })
          .map((s) => s.id)
          .toSet();
      expect(active, {'qa_review', 'architect_review', 'engineer_review'});
    });

    test('every gated pr_review reviewer declares a skipped output', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      for (final step in pr.listenersOf('prepare_context')) {
        final gate = step.config.runWhen;
        if (gate == null) {
          continue;
        }
        expect(gate.skippedOutput, isNotNull, reason: step.id);
        expect(gate.key, endsWith('_review_level'), reason: step.id);
        expect(step.config.outputKey, isNotNull, reason: step.id);
      }
    });

    test('a failed pr_review specialist does not fail the review', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final consolidate = pr.steps.firstWhere((s) => s.id == 'consolidate');
      for (final id in ['security_review', 'perf_review']) {
        final config = pr.steps.firstWhere((s) => s.id == id).config;
        expect(config.continueOnFail, isTrue, reason: id);
        expect(config.failedOutput, isNotNull, reason: id);
        expect(consolidate.config.prompt, contains(config.failedOutput));
      }
      // The core passes stay strict: a review whose engineer pass died is not
      // a review.
      for (final id in ['engineer_review', 'qa_review', 'architect_review']) {
        final config = pr.steps.firstWhere((s) => s.id == id).config;
        expect(config.continueOnFail, isFalse, reason: id);
      }
    });

    test('the reviewer brief asks for a rationale, not for reasoning', () {
      // How to file is in the review-mode system prompt every agent in a
      // review space runs with; a step only points at it.
      expect(reviewModeSystemPrompt, contains('`rationale`'));
      expect(reviewModeSystemPrompt, isNot(contains('`reasoning`')));
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      for (final step in pr.listenersOf('prepare_context')) {
        expect(
          step.config.prompt,
          isNot(contains('`reasoning`')),
          reason: step.id,
        );
        expect(
          step.config.prompt,
          contains('File EVERY finding with `add_review_node`'),
          reason: step.id,
        );
      }
    });

    test('the system prompt and the reviewer steps share one brief', () {
      // The two used to restate the same rules with different limits.
      for (final brief in [
        reviewUntrustedInputNotice,
        reviewMethodBrief,
        reviewWhatToReportBrief,
        reviewFilingBrief,
      ]) {
        expect(reviewModeSystemPrompt, contains(brief));
      }
      // Recall first: nothing tells a reviewer to hold a real finding back.
      expect(reviewModeSystemPrompt, isNot(contains('Prefer no finding')));
      expect(reviewModeSystemPrompt, isNot(contains('Be conservative')));
    });

    test('every reviewer is shown what the pull request says it does', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final reviewers = [
        ...pr.listenersOf('prepare_context'),
        pr.step('gap_review')!,
      ];
      for (final step in reviewers) {
        final prompt = step.config.prompt!;
        expect(
          prompt,
          contains('{{$kReviewChangeIntentStateKey}}'),
          reason: step.id,
        );
        expect(prompt, contains(reviewUntrustedInputNotice), reason: step.id);
        expect(
          step.config.inputKeys,
          contains(kReviewChangeIntentStateKey),
          reason: step.id,
        );
        // `pr_body` has no writer: a prompt that interpolated it would fail
        // its step on the unresolved placeholder.
        expect(prompt, isNot(contains('{{pr_body}}')), reason: step.id);
      }
    });

    test('each reviewer has the checks of its own role', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      String promptOf(String id) => pr.step(id)!.config.prompt!;
      expect(promptOf('engineer_review'), contains(reviewEngineerChecks));
      expect(promptOf('qa_review'), contains(reviewQaChecks));
      expect(promptOf('architect_review'), contains(reviewArchitectChecks));
      expect(promptOf('security_review'), contains(reviewSecurityChecks));
      expect(promptOf('perf_review'), contains(reviewPerformanceChecks));
      expect(promptOf('gap_review'), contains(reviewGapChecks));
    });

    test('the gap review runs only when the coverage step says so, in a '
        'conversation of its own, and never fails the review', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final gap = pr.step('gap_review')!;
      final gate = gap.config.runWhen!;
      expect(gate.key, kGapReviewLevelStateKey);
      expect(gate.allowed, [kReviewPassRun]);
      expect(gate.allows(kReviewPassSkip), isFalse);
      expect(gate.skippedOutput, isNotNull);
      expect(gap.config.continueOnFail, isTrue);
      expect(gap.config.failedOutput, kReviewerFailedOutput);
      expect(gap.config.outputKey, kGapReviewOutputKey);
      expect(gap.config.prompt, contains('{{$kGapReviewBriefStateKey}}'));
      final titles = {
        for (final s in pr.steps)
          if (s.bodyKey == BuiltInBodyKeys.promptAgent)
            s.config.extras['conversationTitle'],
      };
      // One stream per prompt step: a second look in the first reviewer's
      // conversation hands back the first reviewer's list.
      expect(
        titles.length,
        pr.steps.where((s) => s.bodyKey == BuiltInBodyKeys.promptAgent).length,
      );
    });

    test('dismissed findings get a second check by a different agent', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final verify = pr.step('verify_findings')!;
      final collect = pr.step('collect_dismissed')!;
      final recheck = pr.step('recheck_dismissed')!;
      expect(collect.bodyKey, BuiltInBodyKeys.prReviewCollectDismissed);
      expect(recheck.config.agentRefs, isNotEmpty);
      expect(recheck.config.agentRefs, isNot(verify.config.agentRefs));
      expect(
        recheck.config.extras['conversationTitle'],
        isNot(verify.config.extras['conversationTitle']),
      );
      final gate = recheck.config.runWhen!;
      expect(gate.key, kRecheckReviewLevelStateKey);
      expect(gate.allowed, [kReviewPassRun]);
      expect(gate.skippedOutput, isNotNull);
      // A second check that fails leaves the first check's decisions.
      expect(recheck.config.continueOnFail, isTrue);
      expect(recheck.config.failedOutput, isNotNull);
      expect(
        recheck.config.prompt,
        contains('{{$kDismissedFindingsLedgerStateKey}}'),
      );
      expect(recheck.config.prompt, contains(reviewRecheckRules));
      expect(recheck.config.prompt, contains('confirm_review_node'));
      expect(verify.config.prompt, contains(reviewVerifierRules));
    });

    test('every placeholder a pr_review prompt uses is one of its inputs', () {
      // An unresolved placeholder fails the step, so a prompt may only name
      // state the step declares it reads.
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final placeholder = RegExp(r'\{\{([a-z_]+)\}\}');
      for (final step in pr.steps) {
        final prompt = step.config.prompt;
        if (prompt == null) {
          continue;
        }
        for (final m in placeholder.allMatches(prompt)) {
          final key = m.group(1)!;
          if (key == kReviewLevelBriefStateKey) {
            continue;
          }
          expect(
            step.config.inputKeys,
            contains(key),
            reason: '${step.id} uses {{$key}}',
          );
        }
      }
    });

    test('the lead adds advice on merging and fit, and states no verdict', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final prompt = pr.step('consolidate')!.config.prompt!;
      expect(prompt, contains(reviewLeadAdviceBrief));
      expect(prompt, contains('## Before merging'));
      expect(prompt, contains('## Fit'));
      expect(prompt, contains('do not state one'));
      for (final key in [kGapReviewOutputKey, 'recheck_summary']) {
        expect(prompt, contains('{{$key}}'));
        expect(pr.step('consolidate')!.config.inputKeys, contains(key));
      }
    });

    test('consolidate reads every reviewer output key', () {
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final consolidate = pr.steps.firstWhere((s) => s.id == 'consolidate');
      for (final step in pr.listenersOf('prepare_context')) {
        expect(
          consolidate.config.inputKeys,
          contains(step.config.outputKey),
          reason: step.id,
        );
        expect(
          consolidate.config.prompt,
          contains('{{${step.config.outputKey}}}'),
          reason: step.id,
        );
      }
    });

    test('pr_review names a conversation for every step that runs in the '
        'review space', () {
      // A pipeline-made review space holds exactly the streams the pipeline
      // opened — one per reviewer plus the consolidate one — and no "main"
      // standing conversation. Every prompt step that names the space as its
      // room must therefore also name its stream; one that does not writes
      // into the standing stream and mints it.
      final pr = seeds.firstWhere((d) => d.pipelineId == 'pr_review');
      final inSpace = pr.steps.where(
        (s) =>
            s.bodyKey == BuiltInBodyKeys.promptAgent &&
            s.config.extras['spaceId'] == '{{review_space_id}}',
      );
      expect(inSpace, isNotEmpty);
      for (final step in inSpace) {
        expect(
          step.config.extras['conversationTitle'],
          isNotNull,
          reason: step.id,
        );
      }
      final consolidate = pr.steps.firstWhere((s) => s.id == 'consolidate');
      expect(
        consolidate.config.extras['conversationTitle'],
        BuiltInBodyKeys.reviewConsolidateConversationTitle,
      );
      expect(
        consolidate.config.prompt,
        contains('Do NOT call `add_review_node`'),
      );
      expect(consolidate.config.prompt, contains('merge them into ONE point'));
    });

    test('external_pr_welcome greets through the server comment step', () {
      final welcome = seeds.firstWhere(
        (d) => d.pipelineId == 'external_pr_welcome',
      );
      expect(welcome.isEnabled, isFalse);
      final greet = welcome.step('greet')!;
      // Not a shell step: a pipeline shell token only reads.
      expect(greet.bodyKey, BuiltInBodyKeys.prReviewComment);
      expect(
        greet.config.extras[kPrCommentMessageKey],
        contains('@{{author}}'),
      );
    });

    test('pr_merged_cleanup uses the cleanupRepos body', () {
      final cleanup = seeds.firstWhere(
        (d) => d.pipelineId == 'pr_merged_cleanup',
      );
      expect(cleanup.step('cleanup')?.bodyKey, BuiltInBodyKeys.cleanupRepos);
    });

    test('cross_review has security / perf / a11y branches', () {
      final cross = seeds.firstWhere((d) => d.pipelineId == 'cross_review');
      expect(cross.isEnabled, isFalse);
      // The specialists fan out off the space node, not a clone node: the PR
      // checkout is the room's.
      expect(cross.step('clone'), isNull);
      expect(cross.listenersOf('space').map((s) => s.id).toSet(), {
        'security_review',
        'perf_review',
        'a11y_review',
      });
      final consolidate = cross.step('consolidate')!;
      expect(consolidate.kind, StepKind.join);
      expect(consolidate.waitForStepIds, [
        'security_review',
        'perf_review',
        'a11y_review',
      ]);
    });

    test('ticket_to_pr opens a pull request only when none is open', () {
      final t2p = seeds.firstWhere((d) => d.pipelineId == 'ticket_to_pr');
      // The branch is pushed by the step that commits it, so a re-run that
      // skips `open_pr` still updates the open pull request.
      expect(t2p.step('implement')?.config.prompt, contains('git push'));
      expect(t2p.step('find_pr')?.bodyKey, BuiltInBodyKeys.bashScript);
      expect(t2p.step('find_pr')?.config.outputKey, 'pr_number');
      expect(t2p.step('open_pr')?.triggers.single.routeKey, 'true');
      const done = {
        'trigger',
        'space',
        'setup_branch',
        'implement',
        'find_pr',
        'if_no_pr',
        'self_review',
      };
      // A re-run: the pull request exists, so nothing opens a second one and
      // the self-review is still posted (the join survives the skip).
      final rerun = planDownstream(
        definition: t2p,
        completed: done,
        skipped: const {},
        existing: done,
        chosenRoutes: const {'if_no_pr': 'false'},
      );
      expect(rerun.toSkip, ['open_pr']);
      expect(rerun.toRun, ['comment']);
      final first = planDownstream(
        definition: t2p,
        completed: done,
        skipped: const {},
        existing: done,
        chosenRoutes: const {'if_no_pr': 'true'},
      );
      expect(first.toSkip, isEmpty);
      expect(first.toRun, ['open_pr']);
    });

    test('ticket_to_pr implements then opens a draft PR in parallel', () {
      final t2p = seeds.firstWhere((d) => d.pipelineId == 'ticket_to_pr');
      expect(t2p.isEnabled, isFalse);
      expect(t2p.step('implement')?.config.agentRefs, [
        BuiltInAgent.engineer.stepId,
      ]);
      // The coder pushes through the run gateway and opens the PR with
      // open_pull_request: a shell step's forge token cannot do either.
      final openPr = t2p.step('open_pr')!;
      expect(openPr.kind, StepKind.listen);
      expect(openPr.bodyKey, BuiltInBodyKeys.promptAgent);
      expect(openPr.config.agentRefs, [BuiltInAgent.engineer.stepId]);
      expect(openPr.config.outputKey, 'pr_number');
      expect(openPr.config.prompt, contains('open_pull_request'));
      expect(openPr.config.script, isNull);
      expect(t2p.step('self_review')?.config.agentRefs, [
        BuiltInAgent.engineer.stepId,
      ]);
      // Comment joins open_pr + self_review.
      final comment = t2p.step('comment')!;
      expect(comment.kind, StepKind.join);
      expect(comment.waitForStepIds, ['open_pr', 'self_review']);
      // Declared manual-run inputs.
      expect(
        t2p.inputs.map((i) => i.key),
        containsAll([
          'repo_full_name',
          'ticket_id',
          'ticket_title',
          'ticket_body',
        ]),
      );
    });

    test('pr_triage routes on prClass via a router node', () {
      final triage = seeds.firstWhere((d) => d.pipelineId == 'pr_triage');
      expect(triage.isEnabled, isFalse);
      final route = triage.step('route')!;
      expect(route.kind, StepKind.router);
      expect(route.bodyKey, BuiltInBodyKeys.condition);
      expect(route.config.extras['switchKey'], 'pr_class');
      expect(route.config.extras['cases'], ['docs', 'security', 'standard']);
      // Each branch review listens with its routeKey.
      final docsReview = triage.step('docs_review')!;
      expect(docsReview.triggers.single.routeKey, 'docs');
      final securityReview = triage.step('security_review')!;
      expect(securityReview.triggers.single.routeKey, 'security');
      final standardReview = triage.step('standard_review')!;
      expect(standardReview.triggers.single.routeKey, 'standard');
      // Three comment branches converge at the terminal.
      final terminal = triage.steps.firstWhere(
        (s) => s.kind == StepKind.terminal,
      );
      expect(terminal.triggers.expand((t) => t.sourceStepIds).toSet(), {
        'docs_comment',
        'security_comment',
        'standard_comment',
      });
    });

    test('pre_merge_gate comments the decision and never merges', () {
      final gate = seeds.firstWhere((d) => d.pipelineId == 'pre_merge_gate');
      expect(gate.isEnabled, isFalse);
      expect(gate.step('gate')?.bodyKey, BuiltInBodyKeys.humanGate);
      final route = gate.step('route')!;
      expect(route.kind, StepKind.router);
      expect(route.config.extras['cases'], ['approved', 'rejected']);
      expect(gate.step('merge'), isNull);
      final ready = gate.step('notify_ready')!;
      expect(ready.triggers.single.routeKey, 'approved');
      expect(ready.bodyKey, BuiltInBodyKeys.prReviewComment);
      expect(
        ready.config.extras[kPrCommentMessageKey],
        contains('ready for a maintainer to merge'),
      );
      final changes = gate.step('notify_changes')!;
      expect(changes.triggers.single.routeKey, 'rejected');
      expect(changes.bodyKey, BuiltInBodyKeys.prReviewComment);
    });

    test('no built-in shell step writes to the forge', () {
      // Pipeline shell steps hold a read-only forge token: a script that
      // comments, merges, opens a PR or pushes fails on every install.
      final writes = RegExp(
        r'gh\s+(pr|issue)\s+(comment|merge|review|create|edit|close|ready)'
        r'|gh\s+api\b[^\n]*(-X|--method|-f|-F|--field|--raw-field|--input)\b'
        r'|git\s+push\b',
      );
      for (final pipeline in seeds) {
        for (final step in pipeline.steps) {
          final script = step.config.script;
          if (script == null) {
            continue;
          }
          expect(
            writes.hasMatch(script),
            isFalse,
            reason: '${pipeline.pipelineId}/${step.id}',
          );
        }
      }
    });

    test('release_notes collects commits then drafts', () {
      final release = seeds.firstWhere((d) => d.pipelineId == 'release_notes');
      expect(release.isEnabled, isFalse);
      expect(release.step('collect')?.bodyKey, BuiltInBodyKeys.bashScript);
      expect(release.step('draft')?.config.agentRefs, [
        BuiltInAgent.librarian.stepId,
      ]);
    });

    test('release_notes fails loudly when the pull request is unreadable', () {
      final release = seeds.firstWhere((d) => d.pipelineId == 'release_notes');
      // No fallback line for the drafter to write notes about, and no room
      // before there are commits to write up.
      final script = release.step('collect')!.config.script!;
      expect(script, isNot(contains('|| ')));
      expect(release.listenersOf('trigger').single.id, 'collect');
      expect(release.step('space')?.triggers.single.sourceStepIds, ['collect']);
    });

    test('pr_digest spends no agent and posts nothing on an empty list', () {
      final def = seeds.firstWhere((d) => d.pipelineId == 'pr_digest');
      expect(def.listenersOf('trigger').single.id, 'gather');
      // An unreadable list fails the step; only a real `[]` takes the gate's
      // false branch.
      expect(def.step('gather')?.config.script, isNot(contains('|| ')));
      const done = {'trigger', 'gather', 'if_prs'};
      final nothing = planDownstream(
        definition: def,
        completed: done,
        skipped: const {},
        existing: done,
        chosenRoutes: const {'if_prs': 'false'},
      );
      expect(nothing.toSkip, ['space', 'summarize', 'post']);
      expect(nothing.toRun, isEmpty);
      expect(nothing.terminalReached, isTrue);
      final work = planDownstream(
        definition: def,
        completed: done,
        skipped: const {},
        existing: done,
        chosenRoutes: const {'if_prs': 'true'},
      );
      expect(work.toRun, ['space']);
      expect(work.terminalReached, isFalse);
    });

    test('dep_audit checks each ecosystem manifest before auditing', () {
      final dep = seeds.firstWhere((d) => d.pipelineId == 'dep_audit');
      expect(dep.isEnabled, isFalse);
      // Five check routers fan off the space node — the clone step is gone;
      // they probe the room's copy-on-write checkout instead.
      expect(dep.step('clone'), isNull);
      expect(dep.listenersOf('space').map((s) => s.id).toSet(), {
        'check_dart',
        'check_rust',
        'check_npm',
        'check_pnpm',
        'check_yarn',
      });
      // The consolidate join waits for all five audits.
      final consolidate = dep.step('consolidate')!;
      expect(consolidate.kind, StepKind.join);
      expect(consolidate.waitForStepIds, hasLength(5));
      // Each audit is gated on its router's "true" edge.
      expect(dep.step('audit_dart')?.triggers.single.routeKey, 'true');
      expect(dep.step('audit_rust')?.triggers.single.routeKey, 'true');
    });

    test('pr_digest gathers, summarizes, then posts to a space', () {
      final digest = seeds.firstWhere((d) => d.pipelineId == 'pr_digest');
      expect(digest.isEnabled, isFalse);
      expect(digest.step('post')?.bodyKey, BuiltInBodyKeys.messagingPostSpace);
      expect(digest.inputs.map((i) => i.key), contains('space_id'));
    });

    test('index_code dispatches the librarian', () {
      final index = seeds.firstWhere((d) => d.pipelineId == 'index_code');
      expect(index.step('index')?.bodyKey, BuiltInBodyKeys.indexCode);
      expect(index.step('analyze')?.config.agentRefs, [
        BuiltInAgent.librarian.stepId,
      ]);
      expect(index.step('analyze')?.triggers.single.sourceStepIds, ['space']);
      // The room opens AFTER the indexer, and only on the gate's "true"
      // branch: a run only earns a conversation — and the checkout that comes
      // with it — once there is a graph for the librarian to read and the run
      // asked for the reading.
      final gate = index.step(IndexCodePipeline.analyzeGateStepId)!;
      expect(gate.kind, StepKind.router);
      expect(gate.triggers.single.sourceStepIds, ['index']);
      final space = index.step('space')!;
      expect(space.bodyKey, BuiltInBodyKeys.createSpace);
      expect(space.triggers.single.sourceStepIds, [gate.id]);
      expect(space.triggers.single.routeKey, 'true');
      expect(index.step('index')?.triggers.single.sourceStepIds, ['trigger']);
      // The room checks out only the repo being indexed, not every workspace
      // repo (heavy IO/FS) — repoId is always in the payload (RepoAdded event /
      // required repo input).
      expect(space.config.repoIds, ['{{repo_id}}']);
      expect(indexCodePipeline(workspaceId).toJson(), index.toJson());
      expect(
        index.step('analyze')?.config.extras['spaceId'],
        '{{$kPipelineSpaceStateKey}}',
      );
    });

    test('index_code analyzes only when the run asks for it', () {
      final index = seeds.firstWhere((d) => d.pipelineId == 'index_code');
      const gateId = IndexCodePipeline.analyzeGateStepId;
      // Off unless a run says otherwise: a re-index is seconds, the analysis
      // is minutes of an agent.
      final input = index.inputs.firstWhere(
        (i) => i.key == IndexCodePipeline.analyzeInputKey,
      );
      expect(input.type, PipelineInputType.boolean);
      expect(input.defaultValue, isFalse);

      const done = {'trigger', 'index', gateId};
      // "false": both analysis nodes are skipped and the run still ENDS — a
      // terminal fed by `analyze` alone would never be reached.
      final skipping = planDownstream(
        definition: index,
        completed: done,
        skipped: const {},
        existing: done,
        chosenRoutes: const {gateId: IndexCodePipeline.analyzeGateSkipRoute},
      );
      expect(skipping.toSkip, ['space', 'analyze']);
      expect(skipping.toRun, isEmpty);
      expect(skipping.terminalReached, isTrue);

      // "true": the room opens and the run waits for the analysis.
      final analyzing = planDownstream(
        definition: index,
        completed: done,
        skipped: const {},
        existing: done,
        chosenRoutes: const {gateId: 'true'},
      );
      expect(analyzing.toSkip, isEmpty);
      expect(analyzing.toRun, ['space']);
      expect(analyzing.terminalReached, isFalse);
    });

    test('index_code opens its room already holding the analysis stream', () {
      // The analysis starts minutes after the room does (it waits for the
      // index), and a room with NO conversation mints an untitled standing one
      // the first time anything reads it — the sidebar, the step-detail panel.
      // Opening the librarian's stream up front, under the title the `analyze`
      // step reuses, is what keeps the room at one conversation.
      final index = seeds.firstWhere((d) => d.pipelineId == 'index_code');
      final space = index.step('space')!;
      final analyze = index.step('analyze')!;
      expect(space.config.createsConversation, isTrue);
      expect(
        space.config.conversationTitle,
        analyze.config.conversationTitle,
        reason:
            'the space node and the agent step must name the SAME stream, or '
            'the room ends up holding two',
      );
    });

    test('every agent-bearing seed opens exactly one shared room', () {
      // A step that dispatches an agent WITHOUT naming a room mints its own
      // hidden conversation — invisible in the sidebar, and one checkout of
      // the same repos per step. Every built-in that dispatches must therefore
      // carry a space node and point its agent steps at it.
      const dispatchBodies = {
        BuiltInBodyKeys.promptAgent,
        BuiltInBodyKeys.humanGate,
        BuiltInBodyKeys.forEach,
      };
      for (final def in allSeeds) {
        final dispatchSteps = def.steps
            .where((s) => dispatchBodies.contains(s.bodyKey))
            .toList();
        if (dispatchSteps.isEmpty) {
          continue;
        }
        final spaceNodes = def.steps
            .where((s) => s.bodyKey == BuiltInBodyKeys.createSpace)
            .toList();
        expect(spaceNodes, hasLength(1), reason: def.pipelineId);
        // `pr_review` opens the same node in its pull-request lane, which
        // resolves the PR's OWN room — so its id lands under `review_space_id`
        // rather than the generic run-room key. Every other built-in opens a
        // room of its own under the standard key.
        final roomKey = spaceNodes.single.config.outputKey;
        expect(
          roomKey,
          def.pipelineId == 'pr_review'
              ? 'review_space_id'
              : kPipelineSpaceStateKey,
          reason: def.pipelineId,
        );
        for (final step in dispatchSteps) {
          expect(
            step.config.spaceId,
            '{{$roomKey}}',
            reason: '${def.pipelineId}:${step.id} does not name the run room',
          );
          // Sharing a room means sharing its standing stream unless each step
          // names its own — otherwise a fan-out interleaves every agent's turn
          // into one thread.
          expect(
            step.config.conversationTitle,
            isNotNull,
            reason: '${def.pipelineId}:${step.id} names no stream',
          );
        }
        // A step that reuses a room ignores its own `repoIds`, so declaring
        // one there is a scope nobody applies. The space node owns it.
        for (final step in dispatchSteps) {
          expect(
            step.config.repoIds,
            isEmpty,
            reason: '${def.pipelineId}:${step.id} declares a dead repo scope',
          );
        }
      }
    });

    test('no built-in opens with a full clone of a repository', () {
      // Every checkout a pipeline works in is the room's copy-on-write copy of
      // the linked repo (scrubbed, fetched, switched). A clone step
      // re-downloads the whole repository per run.
      for (final def in allSeeds) {
        for (final step in def.steps) {
          final script = step.config.script ?? '';
          expect(
            script,
            isNot(anyOf(contains('repo clone'), contains('git clone'))),
            reason: '${def.pipelineId}:${step.id} clones a repository',
          );
        }
      }
    });

    test('a step that works in the checkout waits for it', () {
      // Dropping the clone steps moved `repoLocalPath` onto the space node,
      // which only publishes it when it waits for the checkout. A step that
      // ADDRESSES the tree through that key — a script, a file-existence
      // router, a prompt that tells an agent where the code is — would
      // otherwise fall back to whatever the trigger payload carried: on a
      // manual run, the operator's own checkout on its own branch.
      //
      // Declaring the key in `inputKeys` alone is not that: `index_code`'s
      // analyzer lists it because the indexer reads the LINKED checkout, and
      // studies the resulting graph through the code tools.
      for (final def in allSeeds) {
        final readers = def.steps.where(
          (s) =>
              (s.config.script ?? '').contains('{{repo_local_path}}') ||
              (s.config.prompt ?? '').contains('{{repo_local_path}}') ||
              s.config.extras['predicate'].toString().contains(
                'repo_local_path',
              ),
        );
        if (readers.isEmpty) {
          continue;
        }
        final space = def.steps
            .where((s) => s.bodyKey == BuiltInBodyKeys.createSpace)
            .firstOrNull;
        if (space == null) {
          continue;
        }
        expect(
          space.config.extras['awaitReady'],
          isTrue,
          reason:
              '${def.pipelineId} reads repoLocalPath but its space node does '
              'not wait for the checkout that produces it',
        );
      }
    });

    test('skillAnalysisPipeline scans, then terminates off the scan', () {
      final skills = skillAnalysisPipeline(workspaceId);
      expect(skills.pipelineId, SkillAnalysisPipeline.id);
      expect(
        skills.step(SkillAnalysisPipeline.scanStepId)?.bodyKey,
        BuiltInBodyKeys.skillAnalysis,
      );
      // The terminal is what lets the run reach `completed`. It shipped
      // missing once, and every `skill_analysis` run then read "Running"
      // forever while its dedup key blocked the next scan of the same skill.
      final terminal = skills.step(
        '${SkillAnalysisPipeline.scanStepId}\$terminal',
      );
      expect(terminal, isNotNull);
      expect(terminal!.kind, StepKind.terminal);
      expect(terminal.triggers.single.sourceStepIds, [
        SkillAnalysisPipeline.scanStepId,
      ]);
    });

    test('meeting_summary fans out three parallel persists off the summary', () {
      final meeting = seeds.firstWhere(
        (d) => d.pipelineId == 'meeting_summary',
      );
      final summarize = meeting.step('summarize')!;
      expect(summarize.config.outputKey, 'meeting_outcome');
      expect(summarize.config.extras['mode'], 'chat');
      // save_notes / add_action_items / add_decisions all listen to summarize.
      expect(meeting.listenersOf('summarize').map((s) => s.id).toSet(), {
        'save_notes',
        'add_action_items',
        'add_decisions',
      });
      expect(
        meeting.step('save_notes')?.bodyKey,
        BuiltInBodyKeys.meetingSaveNotes,
      );
      expect(
        meeting.step('add_action_items')?.bodyKey,
        BuiltInBodyKeys.meetingAddActionItems,
      );
      expect(
        meeting.step('add_decisions')?.bodyKey,
        BuiltInBodyKeys.meetingAddDecisions,
      );
      // The diarize / identify / transcript-update / playback chain.
      expect(meeting.step('diarize')?.bodyKey, BuiltInBodyKeys.meetingDiarize);
      expect(
        meeting.step('identify_speakers')?.bodyKey,
        BuiltInBodyKeys.meetingIdentifySpeakers,
      );
      expect(meeting.step('summarize')?.triggers.single.sourceStepIds, [
        'identify_speakers',
      ]);
      expect(meeting.step('inspect')?.bodyKey, BuiltInBodyKeys.meetingInspect);
      // The terminal joins all five sources.
      final terminal = meeting.steps.firstWhere(
        (s) => s.kind == StepKind.terminal,
      );
      expect(terminal.triggers.single.sourceStepIds.toSet(), {
        'save_notes',
        'add_action_items',
        'add_decisions',
        'update_transcript',
        'assemble_playback',
      });
    });

    test('meeting_summary skips the speaker chain and still summarizes', () {
      final meeting = seeds.firstWhere(
        (d) => d.pipelineId == 'meeting_summary',
      );
      // Joins, not listeners: a listener is skipped with a skipped source,
      // which would take the summary down with the speaker chain.
      expect(meeting.step('summarize')?.kind, StepKind.join);
      expect(meeting.step('save_notes')?.kind, StepKind.join);

      // A recording that kept no audio: both gates off `inspect` say no.
      const noAudio = {
        'trigger',
        'space',
        'inspect',
        'if_can_diarize',
        'if_has_audio',
      };
      final plan = planDownstream(
        definition: meeting,
        completed: noAudio,
        skipped: const {},
        existing: noAudio,
        chosenRoutes: const {
          'if_can_diarize': 'false',
          'if_has_audio': 'false',
        },
      );
      expect(plan.toSkip.toSet(), {
        'diarize',
        'if_diarized',
        'if_known_voices',
        'identify_speakers',
        'update_transcript',
        'assemble_playback',
      });
      expect(plan.toRun, ['summarize']);

      // Summary done: notes are saved although the transcript update was
      // skipped, and the run ends.
      final summarized = {...noAudio, ...plan.toSkip, 'summarize'};
      final persist = planDownstream(
        definition: meeting,
        completed: {...noAudio, 'summarize'},
        skipped: plan.toSkip.toSet(),
        existing: summarized,
        chosenRoutes: const {
          'if_can_diarize': 'false',
          'if_has_audio': 'false',
        },
      );
      expect(persist.toRun.toSet(), {
        'save_notes',
        'add_action_items',
        'add_decisions',
      });
      final end = planDownstream(
        definition: meeting,
        completed: {...noAudio, 'summarize', ...persist.toRun},
        skipped: plan.toSkip.toSet(),
        existing: {...summarized, ...persist.toRun},
        chosenRoutes: const {
          'if_can_diarize': 'false',
          'if_has_audio': 'false',
        },
      );
      expect(end.terminalReached, isTrue);

      // Speakers found, but no saved voices: only the matching is skipped.
      const diarized = {
        'trigger',
        'space',
        'inspect',
        'if_can_diarize',
        'if_has_audio',
        'diarize',
        'if_diarized',
        'if_known_voices',
      };
      final noVoices = planDownstream(
        definition: meeting,
        completed: diarized,
        skipped: const {},
        existing: diarized,
        chosenRoutes: const {
          'if_can_diarize': 'true',
          'if_has_audio': 'true',
          'if_diarized': 'true',
          'if_known_voices': 'false',
        },
      );
      expect(noVoices.toSkip, ['identify_speakers']);
      expect(noVoices.toRun.toSet(), {
        'update_transcript',
        'assemble_playback',
        'summarize',
      });
    });

    test('backup must complete before this workspace is pruned', () {
      final backup = workspaceBackupPipeline(workspaceId);
      final snapshot = backup.step('backup')!;
      final prune = backup.step('delete_old_backups')!;
      expect(snapshot.bodyKey, BuiltInBodyKeys.backupWorkspace);
      expect(snapshot.triggers.single.sourceStepIds, ['trigger']);
      expect(prune.bodyKey, BuiltInBodyKeys.deleteOldBackups);
      expect(prune.config.extras['retentionDays'], 30);
      expect(prune.triggers.single.sourceStepIds, ['backup']);
      expect(prune.config.continueOnFail, isFalse);
      expect(
        backup
            .step('delete_old_backups_terminal')!
            .triggers
            .single
            .sourceStepIds,
        ['delete_old_backups'],
      );
    });
  });

  group('builtInTriggerSeeds', () {
    final triggerSeeds = builtInTriggerSeeds();

    test('pr_review ships a manual trigger', () {
      final pr = triggerSeeds['pr_review']!;
      expect(pr, hasLength(1));
      expect(pr.single.eventType, 'manual');
      expect(pr.single.enabled, isTrue);
    });

    test('external_pr_welcome ships an ExternalPrDetected event trigger', () {
      final ext = triggerSeeds['external_pr_welcome']!;
      expect(ext.single.eventType, 'ExternalPrDetected');
    });

    test('pr_merged_cleanup ships manual + SpaceDeleted + a daily GC sweep', () {
      final cleanup = triggerSeeds['pr_merged_cleanup']!;
      // Nothing else: PR status changes and finished tickets used to start it
      // too and made it the busiest pipeline on a host. `WorktreeGcListener`
      // releases those in-process. Archiving is not here either — an archived
      // space keeps its worktrees.
      expect(cleanup.map((t) => t.eventType).toSet(), {
        'manual',
        'SpaceDeleted',
        'schedule',
      });
      // Unlike every other scheduled seed this one is ENABLED and DAILY: it is
      // garbage collection, not a convenience. Left opt-in and weekly, orphaned
      // worktree rows accumulate (117 measured on a real host), each costing a
      // watcher, a code-graph partition and a CoW copy on disk. The events above
      // cover the normal path; this catches what they missed while the server
      // was down.
      final schedule = cleanup.firstWhere((t) => t.eventType == 'schedule');
      expect(schedule.enabled, isTrue);
      expect(schedule.cronExpression, 'every:86400');
    });

    test('workspace backup schedule is enabled weekly', () {
      final schedule = triggerSeeds['workspace_backup']!.single;
      expect(schedule.eventType, 'schedule');
      expect(schedule.enabled, isTrue);
      expect(schedule.cronExpression, '0 3 * * 0');
    });

    test('ticket_to_pr ships manual + TicketAssigned', () {
      final t2p = triggerSeeds['ticket_to_pr']!;
      expect(t2p.map((t) => t.eventType).toSet(), {'manual', 'TicketAssigned'});
    });

    test('release_notes ships a PullRequestStatusChanged(merged) filter', () {
      final release = triggerSeeds['release_notes']!;
      final event = release.firstWhere(
        (t) => t.eventType == 'PullRequestStatusChanged',
      );
      expect(event.match['status'], ['merged']);
    });

    test('dep_audit ships manual + a weekly opt-in schedule', () {
      final dep = triggerSeeds['dep_audit']!;
      final schedule = dep.firstWhere((t) => t.eventType == 'schedule');
      expect(schedule.enabled, isFalse);
      expect(schedule.cronExpression, 'every:604800');
    });

    test('index_code ships manual + RepoAdded', () {
      final index = triggerSeeds['index_code']!;
      expect(index.map((t) => t.eventType).toSet(), {'manual', 'RepoAdded'});
    });

    test('meeting_summary ships MeetingRecordingStopped + manual', () {
      final meeting = triggerSeeds['meeting_summary']!;
      expect(meeting.map((t) => t.eventType).toSet(), {
        'MeetingRecordingStopped',
        'manual',
      });
    });

    test('every BuiltInTriggerSeed constructor is covered', () {
      // Exercise all three named constructors directly.
      const manual = BuiltInTriggerSeed.manual();
      expect(manual.eventType, 'manual');
      expect(manual.enabled, isTrue);

      const event = BuiltInTriggerSeed.event('Foo', match: {'a': 'b'});
      expect(event.eventType, 'Foo');
      expect(event.match, {'a': 'b'});
      expect(event.cronExpression, isNull);

      const schedule = BuiltInTriggerSeed.schedule('every:60', enabled: true);
      expect(schedule.eventType, 'schedule');
      expect(schedule.cronExpression, 'every:60');
      expect(schedule.enabled, isTrue);
    });
  });

  group('manualRunnableBuiltInPipelineIds', () {
    test('includes every pipeline with a manual trigger', () {
      final manual = manualRunnableBuiltInPipelineIds;
      expect(
        manual,
        containsAll([
          'pr_review',
          'pr_merged_cleanup',
          'cross_review',
          'ticket_to_pr',
          'pr_triage',
          'pre_merge_gate',
          'release_notes',
          'dep_audit',
          'pr_digest',
          'index_code',
          'meeting_summary',
        ]),
      );
      // external_pr_welcome has no manual trigger, so it is NOT runnable by hand.
      expect(manual, isNot(contains('external_pr_welcome')));
    });
  });

  group('BuiltInBodyKeys', () {
    test('every key is a non-empty stable string', () {
      // Coverage of the const field getters.
      for (final key in [
        BuiltInBodyKeys.trigger,
        BuiltInBodyKeys.bashScript,
        BuiltInBodyKeys.promptAgent,
        BuiltInBodyKeys.prReviewComment,
        BuiltInBodyKeys.messagingPostSpace,
        BuiltInBodyKeys.notify,
        BuiltInBodyKeys.condition,
        BuiltInBodyKeys.agentDefine,
        BuiltInBodyKeys.humanGate,
        BuiltInBodyKeys.cleanupRepos,
        BuiltInBodyKeys.forEach,
        BuiltInBodyKeys.callFlow,
        BuiltInBodyKeys.indexCode,
        BuiltInBodyKeys.meetingSaveNotes,
        BuiltInBodyKeys.meetingAddActionItems,
        BuiltInBodyKeys.meetingAddDecisions,
        BuiltInBodyKeys.meetingInspect,
        BuiltInBodyKeys.meetingDiarize,
        BuiltInBodyKeys.meetingIdentifySpeakers,
        BuiltInBodyKeys.meetingUpdateTranscript,
        BuiltInBodyKeys.meetingAssemblePlayback,
      ]) {
        expect(key, isNotEmpty);
      }
    });
  });
}
