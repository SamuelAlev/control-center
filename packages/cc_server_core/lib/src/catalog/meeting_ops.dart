import 'dart:convert';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/dictation/domain/dictation_control_port.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_item_locator.dart';
import 'package:cc_domain/features/meetings/domain/repositories/meeting_repository.dart';
import 'package:cc_domain/features/meetings/domain/value_objects/meeting_live_text.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show
        DictationService,
        MeetingAudioRequest,
        MeetingRecordingService,
        loadMeetingAudioClip;

import 'package:cc_server_core/src/catalog/meeting_wire.dart';
import 'package:cc_server_core/src/demo/demo_meeting_service.dart';

Future<void> _requireMeeting(
  RebacEngine rebac,
  RepoOpContext ctx,
  String meetingId,
  String permission,
) async {
  final allowed = await rebac.check(
    ctx.workspaceId!,
    RebacSubject.user(ctx.userId),
    RebacObject.meeting(meetingId),
    permission,
  );
  if (!allowed) {
    throw AuthException(
      'Permission denied ($permission) on meeting $meetingId.',
    );
  }
}

/// [_requireMeeting] for an operation addressed by a segment, action item or
/// decision id: the item's meeting decides. An unknown id is refused like a
/// meeting the caller cannot open, so the answer does not tell them apart.
Future<void> _requireMeetingOf(
  RebacEngine rebac,
  RepoOpContext ctx,
  Future<String?> Function(MeetingItemLocator locator) find,
  MeetingRepository repository,
  String permission,
) async {
  final Object locator = repository;
  final meetingId = locator is MeetingItemLocator ? await find(locator) : null;
  if (meetingId == null) {
    throw AuthException('Permission denied ($permission) on this meeting.');
  }
  await _requireMeeting(rebac, ctx, meetingId, permission);
}

/// Builds the `meeting.*` + `dictation.*` repo-ops that the catalog spreads.
///
/// Workspace-scoped at the [meetingRepository]. Handlers that reference the
/// recording / dictation services are guarded by null — absent when the host
/// has no voice model installed.
List<RepoOp> buildMeetingOps({
  required MeetingRepository meetingRepository,
  MeetingRecordingService? meetingRecording,
  DemoMeetingService? demoMeeting,
  DictationService? dictationService,
  required RebacEngine rebac,
  required RebacRepository rebacRepository,
}) => [
  RepoOp(
    name: 'meeting.getByWorkspace',
    kind: RepoOpKind.read,
    handler: (ctx) async {
      final meetings = await meetingRepository.getByWorkspace(ctx.workspaceId!);
      if (meetings.isEmpty) {
        return const {'meetings': <Map<String, dynamic>>[]};
      }
      final allowed = await rebac.listAccessibleIds(
        ctx.workspaceId!,
        RebacSubject.user(ctx.userId),
        'meeting',
        'view',
        candidateIds: [for (final m in meetings) m.id],
      );
      return {
        'meetings': [
          for (final m in meetings)
            if (allowed.contains(m.id)) meetingToWire(m),
        ],
      };
    },
  ),
  RepoOp(
    name: 'meeting.getById',
    kind: RepoOpKind.read,
    requiredArgs: ['meeting_id'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      final meeting = await meetingRepository.getById(ctx.workspaceId!, id);
      if (meeting == null) {
        return const {'meeting': null};
      }
      if (!await rebac.check(
        ctx.workspaceId!,
        RebacSubject.user(ctx.userId),
        RebacObject.meeting(id),
        'view',
      )) {
        return const {'meeting': null};
      }
      return {'meeting': meetingToWire(meeting)};
    },
  ),
  RepoOp(
    name: 'meeting.getSegments',
    kind: RepoOpKind.read,
    requiredArgs: ['meeting_id'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'view');
      final segments = await meetingRepository.getSegments(
        ctx.workspaceId!,
        id,
      );
      return {'segments': segments.map(meetingSegmentToWire).toList()};
    },
  ),
  RepoOp(
    name: 'meeting.getSpeakers',
    kind: RepoOpKind.read,
    requiredArgs: ['meeting_id'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'view');
      final speakers = await meetingRepository.getSpeakers(
        ctx.workspaceId!,
        id,
      );
      return {'speakers': speakers.map(meetingSpeakerLabelToWire).toList()};
    },
  ),
  RepoOp(
    name: 'meeting.audioClip',
    kind: RepoOpKind.read,
    requiredArgs: ['meeting_id'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'view');
      final meeting = await meetingRepository.getById(ctx.workspaceId!, id);
      final dir = meeting?.audioPath;
      if (meeting == null || dir == null || dir.isEmpty) {
        return {'available': false};
      }
      final clip = await loadMeetingAudioClip(
        MeetingAudioRequest(audioDirPath: dir),
      );
      if (clip == null) {
        return {'available': false};
      }
      return {
        'available': true,
        'waveform': clip.waveform,
        'duration_ms': clip.durationMs,
      };
    },
  ),
  RepoOp(
    name: 'meeting.delete',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'delete');
      await meetingRepository.delete(ctx.workspaceId!, id);
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.updateTitle',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id', 'title'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'edit');
      await meetingRepository.updateTitle(
        workspaceId: ctx.workspaceId!,
        meetingId: id,
        title: ctx.args['title'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.updateNotes',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id', 'notes'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'edit');
      await meetingRepository.updateNotes(
        workspaceId: ctx.workspaceId!,
        meetingId: id,
        notes: ctx.args['notes'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.setSegmentSpeakerName',
    kind: RepoOpKind.mutate,
    requiredArgs: ['segment_id'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) => l.meetingOfSegment(
          ctx.workspaceId!,
          ctx.args['segment_id'] as String,
        ),
        meetingRepository,
        'edit',
      );
      await meetingRepository.setSegmentSpeakerName(
        ctx.workspaceId!,
        ctx.args['segment_id'] as String,
        ctx.args['name'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.renameSpeakerByLabel',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id', 'channel', 'label'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'edit');
      await meetingRepository.renameSpeakerByLabel(
        workspaceId: ctx.workspaceId!,
        meetingId: id,
        channel: MeetingSpeaker.fromStorage(ctx.args['channel'] as String?),
        label: ctx.args['label'] as String,
        displayName: ctx.args['display_name'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.clearSpeakerNameOverridesForLabel',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id', 'channel', 'label'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'edit');
      await meetingRepository.clearSpeakerNameOverridesForLabel(
        workspaceId: ctx.workspaceId!,
        meetingId: id,
        channel: MeetingSpeaker.fromStorage(ctx.args['channel'] as String?),
        label: ctx.args['label'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.setSpeakerEnrolledProfile',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id', 'channel', 'label'],
    handler: (ctx) async {
      final id = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, id, 'edit');
      await meetingRepository.setSpeakerEnrolledProfile(
        workspaceId: ctx.workspaceId!,
        meetingId: id,
        channel: MeetingSpeaker.fromStorage(ctx.args['channel'] as String?),
        label: ctx.args['label'] as String,
        profileName: ctx.args['profile_name'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.addActionItem',
    kind: RepoOpKind.mutate,
    requiredArgs: ['item'],
    handler: (ctx) async {
      final item = meetingActionItemFromWire(
        (ctx.args['item'] as Map).cast<String, dynamic>(),
      );
      if (item.workspaceId != ctx.workspaceId) {
        throw const WorkspaceMismatchException(
          'Meeting action item belongs to a different workspace',
        );
      }
      await _requireMeeting(rebac, ctx, item.meetingId, 'edit');
      await meetingRepository.addActionItem(item);
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.updateActionItem',
    kind: RepoOpKind.mutate,
    requiredArgs: ['id', 'content'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) =>
            l.meetingOfActionItem(ctx.workspaceId!, ctx.args['id'] as String),
        meetingRepository,
        'edit',
      );
      await meetingRepository.updateActionItem(
        workspaceId: ctx.workspaceId!,
        id: ctx.args['id'] as String,
        content: ctx.args['content'] as String,
        owner: ctx.args['owner'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.deleteActionItem',
    kind: RepoOpKind.mutate,
    requiredArgs: ['id'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) =>
            l.meetingOfActionItem(ctx.workspaceId!, ctx.args['id'] as String),
        meetingRepository,
        'edit',
      );
      await meetingRepository.deleteActionItem(
        ctx.workspaceId!,
        ctx.args['id'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.setActionItemDone',
    kind: RepoOpKind.mutate,
    requiredArgs: ['id', 'done'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) =>
            l.meetingOfActionItem(ctx.workspaceId!, ctx.args['id'] as String),
        meetingRepository,
        'edit',
      );
      await meetingRepository.setActionItemDone(
        workspaceId: ctx.workspaceId!,
        id: ctx.args['id'] as String,
        done: ctx.args['done'] as bool,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.setActionItemTicket',
    kind: RepoOpKind.mutate,
    requiredArgs: ['id', 'ticket_id'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) =>
            l.meetingOfActionItem(ctx.workspaceId!, ctx.args['id'] as String),
        meetingRepository,
        'edit',
      );
      await meetingRepository.setActionItemTicket(
        workspaceId: ctx.workspaceId!,
        id: ctx.args['id'] as String,
        ticketId: ctx.args['ticket_id'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.addDecision',
    kind: RepoOpKind.mutate,
    requiredArgs: ['decision'],
    handler: (ctx) async {
      final decision = meetingDecisionFromWire(
        (ctx.args['decision'] as Map).cast<String, dynamic>(),
      );
      if (decision.workspaceId != ctx.workspaceId) {
        throw const WorkspaceMismatchException(
          'Meeting decision belongs to a different workspace',
        );
      }
      await _requireMeeting(rebac, ctx, decision.meetingId, 'edit');
      await meetingRepository.addDecision(decision);
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.updateDecision',
    kind: RepoOpKind.mutate,
    requiredArgs: ['id', 'content'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) => l.meetingOfDecision(ctx.workspaceId!, ctx.args['id'] as String),
        meetingRepository,
        'edit',
      );
      await meetingRepository.updateDecision(
        workspaceId: ctx.workspaceId!,
        id: ctx.args['id'] as String,
        content: ctx.args['content'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'meeting.deleteDecision',
    kind: RepoOpKind.mutate,
    requiredArgs: ['id'],
    handler: (ctx) async {
      await _requireMeetingOf(
        rebac,
        ctx,
        (l) => l.meetingOfDecision(ctx.workspaceId!, ctx.args['id'] as String),
        meetingRepository,
        'edit',
      );
      await meetingRepository.deleteDecision(
        ctx.workspaceId!,
        ctx.args['id'] as String,
      );
      return {'ok': true};
    },
  ),
  if (demoMeeting != null) ...[
    RepoOp(
      name: 'meeting.demoStart',
      kind: RepoOpKind.mutate,
      handler: (ctx) async {
        final id = await demoMeeting.start(
          workspaceId: ctx.workspaceId!,
          userId: ctx.userId,
        );
        return {'meeting_id': id};
      },
    ),
    RepoOp(
      name: 'meeting.demoPause',
      kind: RepoOpKind.mutate,
      requiredArgs: ['meeting_id'],
      handler: (ctx) async {
        await demoMeeting.pause(
          workspaceId: ctx.workspaceId!,
          userId: ctx.userId,
          meetingId: ctx.args['meeting_id'] as String,
        );
        return {'ok': true};
      },
    ),
    RepoOp(
      name: 'meeting.demoResume',
      kind: RepoOpKind.mutate,
      requiredArgs: ['meeting_id'],
      handler: (ctx) async {
        await demoMeeting.resume(
          workspaceId: ctx.workspaceId!,
          userId: ctx.userId,
          meetingId: ctx.args['meeting_id'] as String,
        );
        return {'ok': true};
      },
    ),
    RepoOp(
      name: 'meeting.demoStop',
      kind: RepoOpKind.mutate,
      requiredArgs: ['meeting_id'],
      handler: (ctx) async {
        await demoMeeting.stop(
          workspaceId: ctx.workspaceId!,
          userId: ctx.userId,
          meetingId: ctx.args['meeting_id'] as String,
        );
        return {'ok': true};
      },
    ),
  ],
  if (meetingRecording != null) ...[
    RepoOp(
      name: 'meeting.startRecording',
      kind: RepoOpKind.mutate,
      requiredArgs: ['title', 'mode', 'noise_suppression'],
      handler: (ctx) async {
        final meetingId = await meetingRecording.start(
          workspaceId: ctx.workspaceId!,
          title: ctx.args['title'] as String,
          mode: ctx.args['mode'] as String,
          noiseSuppression: ctx.args['noise_suppression'] as bool,
        );
        // Whoever records a meeting owns it: they can share and delete it.
        await rebacRepository.writeTuple(
          RebacTuple(
            workspaceId: ctx.workspaceId!,
            object: RebacObject.meeting(meetingId),
            relation: 'owner',
            subject: RebacSubject.user(ctx.userId),
            grantedBy: ctx.userId,
            createdAt: DateTime.now().toUtc(),
          ),
        );
        return {'ok': true, 'meeting_id': meetingId};
      },
    ),
    RepoOp(
      name: 'meeting.ingestAudio',
      kind: RepoOpKind.mutate,
      // High-frequency PCM audio chunks (~8/s); startRecording/stopRecording
      // carry the accountability record. Refusals are still audited by the
      // dispatcher.
      audited: false,
      requiredArgs: ['meeting_id', 'channel', 'seq', 'pcm'],
      handler: (ctx) async {
        await _requireMeeting(
          rebac,
          ctx,
          ctx.args['meeting_id'] as String,
          'edit',
        );
        await meetingRecording.ingest(
          workspaceId: ctx.workspaceId!,
          meetingId: ctx.args['meeting_id'] as String,
          channel: ctx.args['channel'] as String,
          seq: (ctx.args['seq'] as num).toInt(),
          pcm: base64Decode(ctx.args['pcm'] as String),
        );
        return {'ok': true};
      },
    ),
    RepoOp(
      name: 'meeting.stopRecording',
      kind: RepoOpKind.mutate,
      requiredArgs: ['meeting_id'],
      handler: (ctx) async {
        await _requireMeeting(
          rebac,
          ctx,
          ctx.args['meeting_id'] as String,
          'edit',
        );
        await meetingRecording.stop(
          workspaceId: ctx.workspaceId!,
          meetingId: ctx.args['meeting_id'] as String,
          summaryInstructions: ctx.args['summary_instructions'] as String?,
        );
        return {'ok': true};
      },
    ),
  ],
  if (dictationService != null) ...[
    RepoOp(
      name: 'dictation.start',
      kind: RepoOpKind.mutate,
      requiredArgs: ['noise_suppression'],
      handler: (ctx) async {
        final id = dictationService.start(
          ctx.workspaceId!,
          noiseSuppression: ctx.args['noise_suppression'] as bool,
        );
        return {'ok': true, 'dictation_id': id};
      },
    ),
    RepoOp(
      name: 'dictation.ingestAudio',
      kind: RepoOpKind.mutate,
      // High-frequency PCM audio chunks (~4/s); dictation.start/stop carry the
      // accountability record. Refusals are still audited by the dispatcher.
      audited: false,
      requiredArgs: ['dictation_id', 'seq', 'pcm'],
      handler: (ctx) async {
        dictationService.ingest(
          ctx.args['dictation_id'] as String,
          (ctx.args['seq'] as num).toInt(),
          base64Decode(ctx.args['pcm'] as String),
        );
        return {'ok': true};
      },
    ),
    RepoOp(
      name: 'dictation.stop',
      kind: RepoOpKind.mutate,
      requiredArgs: ['dictation_id'],
      handler: (ctx) async {
        await dictationService.stop(ctx.args['dictation_id'] as String);
        return {'ok': true};
      },
    ),
  ],
];

/// The wire form of one `dictation.watchPartials` update.
Map<String, dynamic> dictationPartialToWire(DictationPartial partial) => {
  'text': partial.text,
  'is_interim': partial.isInterim,
  'is_final': partial.isFinal,
};

/// `dictation.watchPartials`: the text of one dictation as it is heard. A
/// host without dictation has no such watch.
List<WatchQuery> buildDictationWatches(DictationService? dictationService) => [
  if (dictationService != null)
    WatchQuery(
      name: 'dictation.watchPartials',
      // Each partial is its own event. As snapshots, the last window and the
      // terminal partial that follows it within a millisecond were merged
      // into one: a dictation stopped right after its last word came back
      // empty.
      isEventStream: true,
      handler: (ctx) {
        final id = ctx.args['dictation_id'] as String?;
        if (id == null) {
          throw const NotFoundException('Missing dictation_id');
        }
        // The session id is server-minted and workspace-prefixed; a client
        // watching a foreign id gets an empty stream (unknown session).
        return dictationService.watch(id).map(dictationPartialToWire);
      },
    ),
];

/// `meeting.watchLiveText`: what each side of an open recording is saying
/// right now, before it settles into a segment. Nothing here is stored; the
/// stream ends with the recording, and a meeting that is not being recorded
/// (or a host that records none, such as a demo) has a single empty frame, so
/// the recording screen can always subscribe.
///
/// [watchMeeting] is the catalog's gate for one meeting's live rows: it
/// checks that the person may view the meeting when the watch opens and
/// again whenever a grant moves.
List<WatchQuery> buildMeetingLiveWatches(
  MeetingRecordingService? meetingRecording,
  Stream<Map<String, dynamic>> Function(
    WatchQueryContext ctx,
    Stream<Map<String, dynamic>> Function(String meetingId) rows,
  )
  watchMeeting,
) => [
  WatchQuery(
    name: 'meeting.watchLiveText',
    handler: (ctx) => watchMeeting(
      ctx,
      (meetingId) =>
          (meetingRecording?.watchLiveText(ctx.workspaceId!, meetingId) ??
                  Stream.value(MeetingLiveText.none))
              .map((live) => {'me': live.me, 'them': live.them}),
    ),
  ),
];
