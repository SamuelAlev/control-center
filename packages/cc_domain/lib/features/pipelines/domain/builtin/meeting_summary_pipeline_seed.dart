part of 'builtin_pipeline_seeds.dart';

/// State keys `meeting.inspect` writes and the gates of `meeting_summary`
/// route on. Named once: the body and the pipeline must agree on them.
const String kMeetingHasAudioStateKey = 'meeting_has_audio';

/// Audio was kept AND the speaker models are installed.
const String kMeetingCanDiarizeStateKey = 'meeting_can_diarize';

/// How many voice profiles the workspace has saved.
const String kMeetingVoiceProfilesStateKey = 'meeting_voice_profiles';

/// Written by `meeting.diarize`: whether it told any speakers apart.
const String kMeetingDiarizedStateKey = 'meeting_diarized';

// Meeting summarization — augment-my-notes

/// Augments a meeting's notes from its transcript, then persists
/// deterministically: agent returns one structured payload
/// (`{summary, enhancedNotes, actionItems[], decisions[]}`); three persist
/// steps write each part. Triggered on `MeetingRecordingStopped` and manual
/// re-run; transcript + notes arrive in the trigger payload as `{{...}}`.
/// Flow: `inspect` → gated speaker chain (`diarize`, `identify_speakers`,
/// `update_transcript`) and gated `assemble_playback` → `summarize` → parallel `save_notes` / `add_action_items` /
/// `add_decisions` → join. None marks the meeting `done` —
/// `MeetingSummaryReconciler` does on run terminal (success or failure).
/// Agent uses `submit_output` only (no meeting MCP tools); engine harvests
/// `meetingOutcome`.
PipelineDefinition _meetingSummarySeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const inspectId = 'inspect';
  const canDiarizeGateId = 'if_can_diarize';
  const hasAudioGateId = 'if_has_audio';
  const diarizedGateId = 'if_diarized';
  const profilesGateId = 'if_known_voices';
  const diarizeId = 'diarize';
  const identifySpeakersId = 'identify_speakers';
  const updateTranscriptId = 'update_transcript';
  const assemblePlaybackId = 'assemble_playback';
  const summarizeId = 'summarize';
  const saveNotesId = 'save_notes';
  const actionItemsId = 'add_action_items';
  const decisionsId = 'add_decisions';
  final steps = <PipelineStepDefinition>[
    // No repo: summarizing a meeting reads a transcript and the user's notes,
    // nothing on disk. Its conversation used to be minted with no repo scope at
    // all, which meant checking out EVERY repo in the workspace to write notes.
    // `chat` mirrors the summarize step's own mode override — the room a step
    // runs in must not silently change the permissions it runs with.
    _spaceStep(
      label: 'Create space for {{title}} summary',
      // Placeholder LAST: a meeting with no title renders it empty, and
      // `renderStepLabel` drops a trailing separator but not a leading one — so
      // this degrades to "Meeting summary", never to "· meeting summary".
      spaceName: 'Meeting summary · {{title}}',
      agentIds: [agentIds.ceo],
      mode: 'chat',
      x: 0,
      y: 120,
    ),
    // What the recording left behind, read ONCE and written to state, so
    // every optional stage below is a gate in the graph instead of a step
    // that starts, finds nothing to do and reports success. A meeting
    // recorded without the speaker models keeps no audio; its run shows the
    // whole speaker chain as skipped and goes straight to the summary.
    _afterSpace(
      PipelineStepDefinition(
        id: inspectId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.meetingInspect,
        config: const PipelineNodeConfig(
          label: 'Check recording',
          inputKeys: ['meeting_id'],
        ),
        x: 280,
        y: 120,
      ),
    ),
    _ifStep(
      id: canDiarizeGateId,
      label: 'If speakers can be told apart',
      predicate: _when(kMeetingCanDiarizeStateKey, 'equals', 'true'),
      after: const [inspectId],
      inputKeys: const [kMeetingCanDiarizeStateKey],
      x: 560,
      y: 120,
    ),
    // Offline speaker diarization. Relabels the transcript's "them" (or
    // in-person mic) segments into individual speakers and rewrites the
    // `transcript` state the summarize step reads.
    PipelineStepDefinition(
      id: diarizeId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingDiarize,
      triggers: const [
        StepTrigger(sourceStepIds: [canDiarizeGateId], routeKey: 'true'),
      ],
      config: const PipelineNodeConfig(
        label: 'Identify speakers',
        inputKeys: ['meeting_id', 'transcript'],
      ),
      x: 840,
      y: 120,
    ),
    // Diarization can still come back with nobody (a silent channel, no
    // segment under a span): everything that reads its speakers waits on this.
    _ifStep(
      id: diarizedGateId,
      label: 'If speakers were found',
      predicate: _when(kMeetingDiarizedStateKey, 'equals', 'true'),
      after: const [diarizeId],
      inputKeys: const [kMeetingDiarizedStateKey],
      x: 1120,
      y: 60,
    ),
    // Cross-meeting recognition needs speakers AND saved voices to match
    // them against.
    _ifStep(
      id: profilesGateId,
      label: 'If voice profiles are saved',
      predicate: _when(kMeetingVoiceProfilesStateKey, 'gt', 0),
      after: const [diarizedGateId],
      afterRouteKey: 'true',
      inputKeys: const [kMeetingVoiceProfilesStateKey],
      x: 1400,
      y: 120,
    ),
    // Matches each diarized speaker against the workspace's saved voice
    // profiles and auto-applies a confident match's name, so the recognized
    // names flow into the summary transcript.
    PipelineStepDefinition(
      id: identifySpeakersId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingIdentifySpeakers,
      triggers: const [
        StepTrigger(sourceStepIds: [profilesGateId], routeKey: 'true'),
      ],
      config: const PipelineNodeConfig(
        label: 'Match known speakers',
        inputKeys: ['meeting_id', 'transcript'],
      ),
      x: 1680,
      y: 120,
    ),
    // Runs in PARALLEL with summarize: re-separates the transcript into clean
    // per-speaker turns from the diarization spans and persists it, so the
    // cleaned transcript lands as soon as it's ready instead of waiting on
    // the (slow) summarizer agent.
    PipelineStepDefinition(
      id: updateTranscriptId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingUpdateTranscript,
      triggers: const [
        StepTrigger(sourceStepIds: [diarizedGateId], routeKey: 'true'),
      ],
      config: const PipelineNodeConfig(
        label: 'Update transcript',
        inputKeys: ['meeting_id', 'diarization_spans'],
      ),
      x: 1400,
      y: 0,
    ),
    _ifStep(
      id: hasAudioGateId,
      label: 'If audio was kept',
      predicate: _when(kMeetingHasAudioStateKey, 'equals', 'true'),
      after: const [inspectId],
      inputKeys: const [kMeetingHasAudioStateKey],
      x: 560,
      y: -120,
    ),
    // Folds the retained per-channel WAVs into mixed.wav for playback.
    // Independent of the agent, so playback is ready as soon as the recording
    // is processed.
    PipelineStepDefinition(
      id: assemblePlaybackId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingAssemblePlayback,
      triggers: const [
        StepTrigger(sourceStepIds: [hasAudioGateId], routeKey: 'true'),
      ],
      config: const PipelineNodeConfig(
        label: 'Assemble playback audio',
        inputKeys: ['meeting_id'],
      ),
      x: 840,
      y: -120,
    ),
    PipelineStepDefinition(
      id: summarizeId,
      // A JOIN on the speaker chain, not a listener: a listener is skipped
      // along with a skipped source, and the summary is the one step every
      // run needs. It waits for identify_speakers to settle — run, so the
      // names it applied are in the transcript, or skipped by any gate above.
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [identifySpeakersId]),
      ],
      waitForStepIds: const [identifySpeakersId],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        label: 'Summarize meeting',
        inputKeys: const [
          'meeting_id',
          'title',
          'user_notes',
          'transcript',
          'workspace_id',
        ],
        outputKey: 'meeting_outcome',
        outputSchema: MeetingOutcome.schema,
        timeoutMs: 1800000,
        // Run as a plain task agent (`chat`), not the promptAgent default of
        // `review`. Review/plan modes map to Claude's `--permission-mode plan`,
        // which is read-only — wrong for a content-generation step. The agent
        // returns its structured result via `submit_output`; there is no
        // ticket. NOTE: the resolver reads `extras['mode']` (see
        // `_resolveMode`), so the key MUST be `mode`, not
        // `conversationMode`, or the override is silently ignored.
        extras: {'mode': 'chat', ..._inRunSpace('Meeting summary')},
        prompt:
            'You are augmenting meeting notes for the meeting titled '
            '"{{title}}".\n\n'
            'Below is the speaker-tagged transcript and the user\'s own rough '
            'live notes. ME = the user running this app. The other participants '
            'appear either as THEM or, when speaker diarization has run, as '
            'distinct labels like "Person 1" / "Person 2" (or names the user '
            'assigned) — treat each distinct label as a different person. Read '
            'both, then produce a faithful, well-structured result. '
            'Expand the user\'s rough notes using the transcript, KEEP every '
            'point the user wrote (never drop their notes) and do NOT '
            'invent facts unsupported by the transcript or the notes.\n\n'
            'Return your result as the `output` argument to the '
            '`submit_output` tool — a single JSON object with these keys '
            '(do NOT wrap it in a "result" key and do NOT call any '
            'other tool):\n'
            '  - "title": a string — a concise 3-7 word title derived from the '
            'content (e.g. "Q3 roadmap planning"). Omit if the transcript is '
            'too thin to title confidently.\n'
            '  - "summary": a string — a 1-3 sentence executive summary. Keep '
            'it clean: do NOT list decisions or action items here.\n'
            '  - "enhancedNotes": a string of clean meeting notes in markdown, '
            'the narrative only — again, no decisions / action-items section.\n'
            '  - "actionItems": an array of objects, one per concrete follow-up '
            'task, each {"text": "<the action>", "owner": "<who owns it, or '
            'omit>"}. Use [] if there are none.\n'
            '  - "decisions": an array of strings, one per decision the group '
            'reached. Use [] if there are none.\n'
            '  - "speakerNames": an object mapping a speaker label that appears '
            'in the transcript (e.g. "Person 1") to that person\'s real name — '
            'but ONLY when the transcript explicitly reveals it (someone says '
            '"Hi, I\'m Dana", "this is Dana", or another speaker addresses them '
            'by name). Never guess from role or context. Omit any speaker whose '
            'name is not explicitly stated and use {} when none are. Do not map '
            '"ME" — that is the user.\n'
            '  - "transcriptCorrections": an optional array of '
            '{"find": "<verbatim ASR phrase>", "replace": "<corrected term>"} '
            'objects fixing ONLY clear speech-recognition errors on technical '
            'terms, acronyms, product/tool names, or proper nouns (e.g. '
            '"Cold Rabbit" -> "CodeRabbit", "M C P" -> "MCP", "Depend about" -> '
            '"Dependabot"). For ambiguous common words (e.g. "Cloud" meant as '
            '"Claude"), include 2-4 surrounding words in "find" so only that '
            'specific phrase changes. Never paraphrase or rewrite grammar. '
            'Use [] when no corrections are needed.\n\n'
            'If template instructions are provided below, follow them for the '
            'structure, emphasis and tone of the notes:\n'
            r'<instructions>{{$trigger.summary_instructions}}</instructions>'
            '\n\n'
            '<user_notes>\n{{user_notes}}\n</user_notes>\n\n'
            '<transcript>\n{{transcript}}\n</transcript>',
      ),
      x: 1960,
      y: 120,
    ),
    PipelineStepDefinition(
      id: saveNotesId,
      // A join for the same reason as `summarize`: the transcript update it
      // must not race is skipped when nobody was diarized.
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.meetingSaveNotes,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId, updateTranscriptId]),
      ],
      waitForStepIds: const [summarizeId, updateTranscriptId],
      config: const PipelineNodeConfig(
        label: 'Save notes',
        inputKeys: ['meeting_id', 'meeting_outcome'],
      ),
      x: 2240,
      y: 0,
    ),
    PipelineStepDefinition(
      id: actionItemsId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingAddActionItems,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Add action items',
        inputKeys: ['meeting_id', 'meeting_outcome'],
      ),
      x: 2240,
      y: 120,
    ),
    PipelineStepDefinition(
      id: decisionsId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingAddDecisions,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Add decisions',
        inputKeys: ['meeting_id', 'meeting_outcome'],
      ),
      x: 2240,
      y: 240,
    ),
    // Joins the three parallel persist steps AND the parallel transcript-update
    // step: the run completes only once every source has finished (downstream
    // planner requires every sourceStepId to be terminal). The meeting is
    // finalized to `done` by MeetingSummaryReconciler.
    PipelineStepDefinition(
      id: 'meeting\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_meeting',
      triggers: const [
        StepTrigger(
          sourceStepIds: [
            saveNotesId,
            actionItemsId,
            decisionsId,
            updateTranscriptId,
            assemblePlaybackId,
          ],
        ),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'meeting_summary',
    workspaceId: workspaceId,
    name: 'Meeting summarization',
    description:
        'Augments your live meeting notes from the transcript and persists a '
        'clean summary, the enhanced notes and structured action items + '
        'decisions to their own records. Runs automatically when a recording '
        'stops, or on demand via "Re-run summary".',
    isBuiltIn: true,
    inputs: [
      PipelineInput(key: 'meeting_id', label: 'Meeting ID', required: true),
      PipelineInput(key: 'title', label: 'Meeting title'),
      PipelineInput(
        key: 'user_notes',
        label: 'Your notes',
        type: PipelineInputType.multiline,
      ),
      PipelineInput(
        key: 'transcript',
        label: 'Transcript',
        type: PipelineInputType.multiline,
      ),
    ],
    steps: List.unmodifiable(steps),
  );
}
