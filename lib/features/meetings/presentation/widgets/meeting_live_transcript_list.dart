import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_domain/features/meetings/domain/value_objects/meeting_live_text.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_controller.dart';
import 'package:control_center/features/meetings/presentation/widgets/meeting_transcript_row.dart';
import 'package:control_center/features/meetings/providers/meeting_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The transcript of the meeting being recorded: its settled turns, then what
/// each side is saying right now.
///
/// The words in progress arrive several times a second and are rewritten as
/// the recognizer hears more, so they are drawn muted under the settled
/// turns and replaced by a real row the moment they settle. Without them the
/// transcript only moved once a speaker paused.
class MeetingLiveTranscriptList extends ConsumerWidget {
  /// Creates a [MeetingLiveTranscriptList].
  const MeetingLiveTranscriptList({
    super.key,
    required this.rows,
    required this.scroll,
    required this.emptyLabel,
  });

  /// The settled turns, oldest first.
  final List<MeetingSegment> rows;

  /// Scrolls the list; kept at the newest words while the reader is there.
  final ScrollController scroll;

  /// Shown while nothing has been said yet.
  final String emptyLabel;

  // How close to the end counts as "reading the newest words".
  static const double _followSlack = 96;

  void _follow() {
    if (!scroll.hasClients) {
      return;
    }
    final position = scroll.position;
    if (position.maxScrollExtent - position.pixels > _followSlack) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scroll.hasClients) {
        scroll.jumpTo(scroll.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ds = context.ds;
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final meetingId = ref.watch(
      meetingRecorderControllerProvider.select((r) => r.meetingId),
    );
    var live = MeetingLiveText.none;
    if (workspaceId != null && meetingId != null) {
      final key = (workspaceId: workspaceId, meetingId: meetingId);
      live =
          ref.watch(meetingLiveTextProvider(key)).asData?.value ??
          MeetingLiveText.none;
      // A longer tentative line grows the list without adding a row.
      ref.listen(meetingLiveTextProvider(key), (_, _) => _follow());
    }

    final tentative = [
      if (live.them.isNotEmpty) (MeetingSpeaker.them, live.them),
      if (live.me.isNotEmpty) (MeetingSpeaker.me, live.me),
    ];
    if (rows.isEmpty && tentative.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Center(
          child: Text(
            emptyLabel,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: ds.muted),
          ),
        ),
      );
    }
    return ListView.separated(
      controller: scroll,
      padding: EdgeInsets.zero,
      itemCount: rows.length + tentative.length,
      separatorBuilder: (_, _) => CcDivider(color: ds.borderSecondary),
      itemBuilder: (context, i) {
        if (i < rows.length) {
          return MeetingTranscriptRow.fromSegment(
            rows[i],
            compact: true,
            timeColumnWidth: 50,
          );
        }
        final (speaker, text) = tentative[i - rows.length];
        return MeetingTranscriptRow(
          // Keyed by side, so a line being rewritten keeps its element.
          key: ValueKey(speaker),
          speaker: speaker,
          startMs: 0,
          text: text,
          compact: true,
          timeColumnWidth: 50,
          tentative: true,
        );
      },
    );
  }
}
