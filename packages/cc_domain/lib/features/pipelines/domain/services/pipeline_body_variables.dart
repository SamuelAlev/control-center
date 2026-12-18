import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';

const _text = PipelineVariableType.text;
const _number = PipelineVariableType.number;
const _boolean = PipelineVariableType.boolean;
const _list = PipelineVariableType.list;
const _object = PipelineVariableType.object;
const _any = PipelineVariableType.any;

/// What a body puts under its step's output key: the shape and the meaning.
///
/// Null for a body that ignores the output key, which is as much a fact as
/// the others: an output key typed on such a node provides nothing.
({PipelineVariableType type, String description})? pipelineBodyOutput(
  PipelineStepDefinition step,
) {
  final hasObjectSchema = step.config.outputSchema?['type'] == 'object';
  return switch (step.bodyKey) {
    BuiltInBodyKeys.bashScript => (
      type: _text,
      description: 'What the script printed, trimmed.',
    ),
    BuiltInBodyKeys.promptAgent || BuiltInBodyKeys.forEach => (
      type: hasObjectSchema ? _object : _any,
      description: 'What the agent submitted as its result.',
    ),
    BuiltInBodyKeys.teamDispatch => (
      type: step.config.dispatchMode == 'manager' ? _any : _list,
      description: step.config.dispatchMode == 'manager'
          ? 'What the team lead submitted as the result.'
          : 'What each member of the team submitted, as a list.',
    ),
    BuiltInBodyKeys.humanGate => (
      type: _object,
      description:
          'The decision: {decision: approved or rejected, reason}, unless '
          'the node sets its own output schema.',
    ),
    kGoalPursueBodyKey => (
      type: _object,
      description: 'How the goal ended: {summary, verdict}.',
    ),
    BuiltInBodyKeys.callFlow => (
      type: _object,
      description: 'Everything the sub-pipeline had written when it ended.',
    ),
    BuiltInBodyKeys.createSpace => (
      type: _text,
      description: 'The id of the space this node opened.',
    ),
    BuiltInBodyKeys.cleanupRepos => (
      type: _text,
      description: 'A summary of what was removed.',
    ),
    BuiltInBodyKeys.backupWorkspace => (
      type: _text,
      description: 'Where the backup was written on the server.',
    ),
    BuiltInBodyKeys.deleteOldBackups => (
      type: _number,
      description: 'How many backups were deleted.',
    ),
    _ => null,
  };
}

/// The key a step's output lands under, or null when it writes none.
///
/// A space node without an output key still writes one: the run's room.
String? pipelineStepOutputKey(PipelineStepDefinition step) {
  final key = step.config.outputKey?.trim() ?? '';
  if (key.isNotEmpty) {
    return key;
  }
  return step.bodyKey == BuiltInBodyKeys.createSpace
      ? kPipelineSpaceStateKey
      : null;
}

/// The keys [step]'s body writes under names of its own, whatever its output
/// key says.
List<PipelineVariableSpec> pipelineBodyFixedWrites(
  PipelineStepDefinition step,
) {
  final extras = step.config.extras;
  return switch (step.bodyKey) {
    BuiltInBodyKeys.bashScript => [
      PipelineVariableSpec(
        '${step.id}_runDir',
        _text,
        'The folder the script ran in.',
      ),
    ],
    BuiltInBodyKeys.meetingInspect => const [
      PipelineVariableSpec(
        kMeetingHasAudioStateKey,
        _boolean,
        'Whether the recording of the meeting was kept.',
      ),
      PipelineVariableSpec(
        kMeetingCanDiarizeStateKey,
        _boolean,
        'Whether speakers can be told apart: the recording was kept and '
        'the speaker models are installed.',
      ),
      PipelineVariableSpec(
        kMeetingVoiceProfilesStateKey,
        _number,
        'How many voice profiles the workspace has saved.',
      ),
    ],
    BuiltInBodyKeys.meetingDiarize => const [
      PipelineVariableSpec(
        kMeetingDiarizedStateKey,
        _boolean,
        'Whether any speakers were told apart.',
      ),
      PipelineVariableSpec(
        'transcript',
        _text,
        'The transcript with a speaker on each turn.',
        optional: true,
      ),
      PipelineVariableSpec(
        'meeting_speaker_count',
        _number,
        'How many speakers were told apart.',
        optional: true,
      ),
      PipelineVariableSpec(
        'diarization_spans',
        _text,
        'Who spoke when, as JSON, for the step that rewrites the transcript.',
        optional: true,
      ),
    ],
    BuiltInBodyKeys.meetingIdentifySpeakers => const [
      PipelineVariableSpec(
        'meeting_speakers_recognized',
        _number,
        'How many speakers matched a saved voice profile.',
      ),
      PipelineVariableSpec(
        'transcript',
        _text,
        'The transcript with the recognized names.',
        optional: true,
      ),
    ],
    BuiltInBodyKeys.meetingUpdateTranscript => const [
      PipelineVariableSpec(
        'meeting_transcript_updated',
        _boolean,
        'Whether the saved transcript was rewritten per speaker.',
      ),
      PipelineVariableSpec(
        'meeting_transcript_turns',
        _number,
        'How many turns the rewritten transcript has.',
        optional: true,
      ),
    ],
    BuiltInBodyKeys.meetingAssemblePlayback => const [
      PipelineVariableSpec(
        'playback_assembled',
        _boolean,
        'Whether the playback of the meeting was put together.',
      ),
    ],
    BuiltInBodyKeys.meetingSaveNotes => const [
      PipelineVariableSpec(
        'meeting_notes_saved',
        _boolean,
        'Whether the notes were saved.',
      ),
    ],
    BuiltInBodyKeys.meetingAddActionItems => const [
      PipelineVariableSpec(
        'meeting_action_item_count',
        _number,
        'How many action items were added.',
        optional: true,
      ),
    ],
    BuiltInBodyKeys.meetingAddDecisions => const [
      PipelineVariableSpec(
        'meeting_decision_count',
        _number,
        'How many decisions were added.',
        optional: true,
      ),
    ],
    BuiltInBodyKeys.condition => [
      PipelineVariableSpec(
        '${step.id}_route',
        _text,
        'The branch this condition picked.',
      ),
    ],
    BuiltInBodyKeys.createSpace => [
      const PipelineVariableSpec(
        'pipeline_space_mode',
        _text,
        'The mode the conversations of the space work under.',
      ),
      if (extras['createConversation'] == true)
        const PipelineVariableSpec(
          'pipeline_conversation_id',
          _text,
          'The id of the conversation this node opened in the space.',
        ),
      if (extras['awaitReady'] == true) ...[
        const PipelineVariableSpec(
          'space_repo_paths',
          _object,
          'Where each repository of the space is checked out, by repository '
              'id.',
          optional: true,
        ),
        PipelineVariableSpec(
          _nonEmpty(extras['pathOutputKey']) ?? 'repo_local_path',
          _text,
          'Where the repository is checked out, when the space has exactly '
          'one.',
          optional: true,
        ),
      ],
      if (extras['pr'] == true) ...const [
        PipelineVariableSpec(
          'pr_external_id',
          _text,
          'The id of the pull request on the forge.',
        ),
        PipelineVariableSpec(
          'review_level',
          _text,
          'How deep the review of this pull request goes.',
        ),
        PipelineVariableSpec(
          'review_level_reporting_brief',
          _text,
          'What the reviewers are told to report at this review level.',
        ),
      ],
    ],
    BuiltInBodyKeys.messagingPostSpace => const [
      PipelineVariableSpec(
        'posted_space_id',
        _text,
        'The space the message was posted in.',
      ),
      PipelineVariableSpec(
        'posted_at',
        _text,
        'When it was posted, as an ISO 8601 time.',
      ),
    ],
    BuiltInBodyKeys.notify => const [
      PipelineVariableSpec(
        'notified',
        _boolean,
        'Whether the notification was sent.',
      ),
      PipelineVariableSpec('title', _text, 'The notification title, rendered.'),
      PipelineVariableSpec('body', _text, 'The notification text, rendered.'),
    ],
    BuiltInBodyKeys.indexCode => const [
      PipelineVariableSpec(
        'index_summary',
        _object,
        'What the code index did: counts, timings and the checkout it read.',
      ),
    ],
    BuiltInBodyKeys.skillAnalysis => const [
      PipelineVariableSpec(
        'skill_scan_summary',
        _object,
        'The skills scanned and how many passed, warned or were quarantined.',
      ),
    ],
    BuiltInBodyKeys.prReviewPrepareContext => const [
      PipelineVariableSpec(
        'review_scope_brief',
        _text,
        'What this review covers.',
      ),
      PipelineVariableSpec(
        'review_context_pack',
        _text,
        'The context gathered for the reviewers.',
      ),
      PipelineVariableSpec(
        'review_change_intent',
        _text,
        'What the change sets out to do.',
      ),
      PipelineVariableSpec(
        'review_changed_files',
        _list,
        'The files the pull request changes.',
      ),
      PipelineVariableSpec(
        'review_finding_replies',
        _text,
        'Replies to earlier findings.',
      ),
      PipelineVariableSpec(
        'review_pass_started_at',
        _text,
        'When this review pass started.',
      ),
      PipelineVariableSpec(
        'qa_review_level',
        _text,
        'Whether the QA review runs.',
      ),
      PipelineVariableSpec(
        'architect_review_level',
        _text,
        'Whether the architecture review runs.',
      ),
      PipelineVariableSpec(
        'security_review_level',
        _text,
        'Whether the security review runs.',
      ),
      PipelineVariableSpec(
        'perf_review_level',
        _text,
        'Whether the performance review runs.',
      ),
    ],
    BuiltInBodyKeys.prReviewCoverage => const [
      PipelineVariableSpec(
        'review_gap_brief',
        _text,
        'What the reviewers did not read.',
      ),
      PipelineVariableSpec(
        'gap_review_level',
        _text,
        'Whether the gap review runs.',
      ),
      PipelineVariableSpec('gap_review_reason', _text, 'Why it runs or not.'),
      PipelineVariableSpec(
        'review_coverage',
        _object,
        'Which changed files each reviewer read.',
        optional: true,
      ),
    ],
    BuiltInBodyKeys.prReviewCollectDismissed => const [
      PipelineVariableSpec(
        'dismissed_findings_ledger',
        _text,
        'The findings the lead dismissed.',
      ),
      PipelineVariableSpec(
        'recheck_review_level',
        _text,
        'Whether the second check runs.',
      ),
    ],
    BuiltInBodyKeys.prReviewCollectFindings => const [
      PipelineVariableSpec(
        'open_findings_ledger',
        _text,
        'The findings still open.',
      ),
    ],
    BuiltInBodyKeys.prReviewFinalize => const [
      PipelineVariableSpec(
        'review_verdict',
        _object,
        'The verdict of the review.',
      ),
    ],
    _ => const [],
  };
}

String? _nonEmpty(Object? value) =>
    value is String && value.trim().isNotEmpty ? value.trim() : null;
