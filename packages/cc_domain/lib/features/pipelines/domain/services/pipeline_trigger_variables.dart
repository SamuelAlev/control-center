import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/event_payload_mapper.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';

const _text = PipelineVariableType.text;
const _number = PipelineVariableType.number;
const _boolean = PipelineVariableType.boolean;

const _repoOwner = PipelineVariableSpec(
  'repo_owner',
  _text,
  'The owner of the repository on the forge.',
);
const _repoName = PipelineVariableSpec(
  'repo_name',
  _text,
  'The name of the repository.',
);
const _repoFullName = PipelineVariableSpec(
  'repo_full_name',
  _text,
  'The repository as owner/name.',
);
const _prNumber = PipelineVariableSpec(
  'pr_number',
  _number,
  'The number of the pull request.',
);
const _prTitle = PipelineVariableSpec(
  'pr_title',
  _text,
  'The title of the pull request.',
);
const _prId = PipelineVariableSpec(
  'pr_id',
  _text,
  'The id Control Center gives the pull request.',
);
const _headSha = PipelineVariableSpec(
  'head_sha',
  _text,
  'The commit the pull request now points at.',
);
const _spaceId = PipelineVariableSpec(
  'space_id',
  _text,
  'The id of the space the event is about.',
);
const _ticketId = PipelineVariableSpec(
  'ticket_id',
  _text,
  'The id of the ticket.',
);
const _environmentId = PipelineVariableSpec(
  'environment_id',
  _text,
  'The id of the environment.',
);

/// The payload keys each trigger kind sends, beyond the ones every run has.
///
/// Mirrors [EventPayloadMapper.toPayload] and the schedule and webhook start
/// paths. A pin test holds it to [EventPayloadMapper.knownEventTypes], so an
/// event that gains a trigger gains its variables here.
const Map<String, List<PipelineVariableSpec>> kPipelineTriggerVariables = {
  PipelineTrigger.manualEventType: [],
  PipelineTrigger.scheduleEventType: [
    PipelineVariableSpec('trigger_id', _text, 'The id of the schedule.'),
    PipelineVariableSpec(
      'planned_at',
      _text,
      'When this run was due, as an ISO 8601 time.',
    ),
  ],
  PipelineTrigger.webhookEventType: [
    PipelineVariableSpec('trigger_id', _text, 'The id of the webhook.'),
    PipelineVariableSpec(
      'raw_body',
      _text,
      'The request body, exactly as it was sent.',
    ),
    PipelineVariableSpec(
      'payload',
      PipelineVariableType.object,
      'The request body decoded, when it is a JSON object.',
      optional: true,
    ),
    PipelineVariableSpec(
      'eventAction',
      _text,
      'The action the sender named, when it names one.',
      optional: true,
    ),
  ],
  'ExternalPrDetected': [
    _repoOwner,
    _repoName,
    _repoFullName,
    _prNumber,
    _prTitle,
    PipelineVariableSpec(
      'author',
      _text,
      'The forge username of the pull request author.',
    ),
  ],
  'PullRequestPublished': [_prId, _repoOwner, _repoName],
  'PrMerged': [
    _prId,
    PipelineVariableSpec('agent_id', _text, 'The agent that merged it.'),
  ],
  'PullRequestStatusChanged': [
    PipelineVariableSpec('status', _text, 'The status it changed to.'),
    PipelineVariableSpec(
      'pr_id',
      _text,
      'The id Control Center gives the pull request.',
      optional: true,
    ),
    PipelineVariableSpec(
      'repo_full_name',
      _text,
      'The repository as owner/name.',
      optional: true,
    ),
    PipelineVariableSpec(
      'pr_number',
      _number,
      'The number of the pull request.',
      optional: true,
    ),
  ],
  'MessageReceived': [
    _spaceId,
    PipelineVariableSpec('message_id', _text, 'The id of the message.'),
    PipelineVariableSpec('sender_name', _text, 'Who sent the message.'),
    PipelineVariableSpec(
      'content_preview',
      _text,
      'The start of the message text.',
    ),
    PipelineVariableSpec(
      'is_agent_message',
      _boolean,
      'Whether an agent sent it.',
    ),
  ],
  'TicketCreated': [_ticketId],
  'TicketCompleted': [_ticketId],
  'TicketCancelled': [_ticketId],
  'TicketStatusChanged': [
    _ticketId,
    PipelineVariableSpec('from', _text, 'The status it left.'),
    PipelineVariableSpec('to', _text, 'The status it moved to.'),
  ],
  'TicketFailed': [
    _ticketId,
    PipelineVariableSpec('error_message', _text, 'Why the ticket failed.'),
  ],
  'BudgetThresholdCrossed': [
    PipelineVariableSpec(
      'scope_type',
      _text,
      'What the budget covers, such as a workspace or an agent.',
    ),
    PipelineVariableSpec('scope_id', _text, 'The id of what it covers.'),
    PipelineVariableSpec(
      'spent_micros',
      _number,
      'What has been spent, in millionths of a dollar.',
    ),
    PipelineVariableSpec(
      'budget_micros',
      _number,
      'The budget, in millionths of a dollar.',
    ),
    PipelineVariableSpec(
      'is_hard_stop',
      _boolean,
      'Whether crossing it stops the work.',
    ),
  ],
  'TicketAssigned': [
    _ticketId,
    PipelineVariableSpec('ticket_title', _text, 'The title of the ticket.'),
    PipelineVariableSpec(
      'ticket_body',
      _text,
      'The description of the ticket.',
      optional: true,
    ),
    PipelineVariableSpec(
      'ticket_url',
      _text,
      'The link to the ticket in its tracker.',
      optional: true,
    ),
  ],
  'RepoAdded': [
    PipelineVariableSpec('repo_id', _text, 'The id of the repository.'),
    PipelineVariableSpec(
      'repo_local_path',
      _text,
      'Where the repository is checked out on the server.',
    ),
    PipelineVariableSpec(
      'repo_name',
      _text,
      'The folder name of the checkout.',
    ),
    PipelineVariableSpec(
      'analyze_architecture',
      _boolean,
      'True for the first index of a repository, which also studies its '
          'architecture.',
    ),
  ],
  'MeetingRecordingStopped': [
    PipelineVariableSpec('meeting_id', _text, 'The id of the meeting.'),
    PipelineVariableSpec('title', _text, 'The title of the meeting.'),
    PipelineVariableSpec(
      'user_notes',
      _text,
      'The notes taken during the meeting.',
    ),
    PipelineVariableSpec('transcript', _text, 'The meeting transcript.'),
    PipelineVariableSpec(
      'summary_instructions',
      _text,
      'How the summary should be written; empty when nothing was asked.',
    ),
  ],
  'SkillUpdated': [
    PipelineVariableSpec('slug', _text, 'The slug of the skill.'),
    PipelineVariableSpec('origin', _text, 'Where the skill came from.'),
    PipelineVariableSpec(
      'computed_hash',
      _text,
      'The hash of the skill content.',
    ),
    PipelineVariableSpec(
      'scan_verdict',
      _text,
      'The verdict of the last scan, when there is one.',
      optional: true,
    ),
  ],
  'SpaceDeleted': [_spaceId],
  'SpaceArchived': [_spaceId],
  'SpaceProvisioningChanged': [
    _spaceId,
    PipelineVariableSpec('status', _text, 'The provisioning status now.'),
  ],
  'PrHeadChanged': [
    _repoOwner,
    _repoName,
    _repoFullName,
    _prNumber,
    _prTitle,
    PipelineVariableSpec(
      'previous_head_sha',
      _text,
      'The commit the pull request pointed at before.',
    ),
    _headSha,
  ],
  'ReviewBecameStale': [
    _spaceId,
    _repoOwner,
    _repoName,
    _repoFullName,
    _prNumber,
    _prTitle,
    PipelineVariableSpec(
      'reviewed_head_sha',
      _text,
      'The commit the last review read.',
    ),
    _headSha,
  ],
  'EnvironmentStatusChanged': [
    _spaceId,
    _environmentId,
    PipelineVariableSpec('status', _text, 'The environment status now.'),
  ],
  'EnvironmentReady': [
    _spaceId,
    _environmentId,
    PipelineVariableSpec(
      'url',
      _text,
      'Where the environment is served, when it has an address.',
      optional: true,
    ),
  ],
  'EnvironmentDestroyed': [_spaceId, _environmentId],
  'EnvironmentProcessExited': [
    _spaceId,
    _environmentId,
    PipelineVariableSpec(
      'component_id',
      _text,
      'The component whose process exited.',
    ),
    PipelineVariableSpec('exit_code', _number, 'The exit code.'),
  ],
};

/// The keys a `repo` input puts in the payload in place of its own key.
const List<PipelineVariableSpec> kRepoInputVariables = [
  PipelineVariableSpec('repo_id', _text, 'The id of the chosen repository.'),
  PipelineVariableSpec(
    'repo_local_path',
    _text,
    'Where the chosen repository is checked out on the server.',
  ),
  PipelineVariableSpec(
    'repo_full_name',
    _text,
    'The chosen repository as owner/name.',
  ),
  PipelineVariableSpec(
    'repo_owner',
    _text,
    'The owner of the chosen repository, when it has a forge remote.',
    optional: true,
  ),
  PipelineVariableSpec(
    'repo_name',
    _text,
    'The name of the chosen repository, when it has a forge remote.',
    optional: true,
  ),
];

/// What every run has whatever started it.
const List<PipelineVariableSpec> kRunVariables = [
  PipelineVariableSpec(
    'workspace_id',
    _text,
    'The id of the workspace the pipeline runs in.',
  ),
  PipelineVariableSpec('pipeline_run_id', _text, 'The id of this run.'),
  PipelineVariableSpec('step_id', _text, 'The id of the step reading it.'),
];

/// Set by the start path when a person started the run.
const PipelineVariableSpec kRequestedByVariable = PipelineVariableSpec(
  'requested_by_user_id',
  _text,
  'The member who started the run. Missing when an event, a schedule or a '
      'webhook started it.',
  optional: true,
);
