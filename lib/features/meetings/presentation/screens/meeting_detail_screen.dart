import 'dart:async';

import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_action_item.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_decision.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_domain/features/meetings/domain/services/meeting_markdown_export.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/features/calendar/presentation/providers/calendar_ui_providers.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_controller.dart';
import 'package:control_center/features/meetings/presentation/utils/meeting_file_export.dart';
import 'package:control_center/features/meetings/presentation/utils/meeting_format.dart';
import 'package:control_center/features/meetings/presentation/utils/meeting_theme.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_action_items_tab.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_decisions_tab.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_edit_dialogs.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_notes_tab.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_playback_bar.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_transcript_tab.dart';
import 'package:control_center/features/meetings/presentation/widgets/link_event_sheet.dart';
import 'package:control_center/features/meetings/presentation/widgets/meeting_common.dart';
import 'package:control_center/features/meetings/providers/meeting_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:control_center/shared/widgets/inline_load_error.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// Which tab the meeting detail is showing.
enum MeetingDetailTab {
  /// Notes split-view.
  notes,

  /// Full transcript.
  transcript,

  /// Extracted action items.
  actionItems,

  /// Extracted decisions.
  decisions,
}

/// Meeting detail: an editorial header, a status banner while the
/// agent is augmenting and four tabs — Notes (split editor + transcript
/// reference), Transcript, Action items and Decisions.
class MeetingDetailScreen extends ConsumerStatefulWidget {
  /// Creates a [MeetingDetailScreen] for [meetingId].
  const MeetingDetailScreen({super.key, required this.meetingId});

  /// The meeting being viewed.
  final String meetingId;

  @override
  ConsumerState<MeetingDetailScreen> createState() =>
      _MeetingDetailScreenState();
}

class _MeetingDetailScreenState extends ConsumerState<MeetingDetailScreen> {
  MeetingDetailTab _tab = MeetingDetailTab.notes;
  MeetingNotesMode _notesMode = MeetingNotesMode.enhanced;
  final _notesController = TextEditingController();
  Timer? _debounce;
  bool _notesInitialized = false;
  bool _saving = false;

  /// The notes edit still debouncing, with the meeting it was typed in: the
  /// router keeps this State when the page moves to another meeting, and a
  /// close or a move must neither drop the edit nor save it to the wrong one.
  ({String workspaceId, String meetingId, String notes})? _pendingNotes;

  /// Held from [initState] so a save flushed from [dispose] needs no `ref`.
  late final MeetingRecorderController _recorder;

  @override
  void initState() {
    super.initState();
    _recorder = ref.read(meetingRecorderControllerProvider.notifier);
  }

  @override
  void didUpdateWidget(MeetingDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.meetingId == widget.meetingId) {
      return;
    }
    // Another meeting in the same page: save the old one's edit, then start
    // over as a fresh visit would.
    _debounce?.cancel();
    unawaited(_flushNotes());
    _notesInitialized = false;
    _saving = false;
    _tab = MeetingDetailTab.notes;
    _notesMode = MeetingNotesMode.enhanced;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    unawaited(_flushNotes());
    _notesController.dispose();
    super.dispose();
  }

  void _onNotesChanged(String workspaceId, String value) {
    setState(() => _saving = true);
    _debounce?.cancel();
    _pendingNotes = (
      workspaceId: workspaceId,
      meetingId: widget.meetingId,
      notes: value,
    );
    _debounce = Timer(const Duration(milliseconds: 600), () async {
      try {
        await _flushNotes();
      } finally {
        if (mounted) {
          setState(() => _saving = false);
        }
      }
    });
  }

  /// Saves the edit still debouncing, if any, to the meeting it was typed in.
  Future<void> _flushNotes() async {
    final pending = _pendingNotes;
    if (pending == null) {
      return;
    }
    _pendingNotes = null;
    // Also runs from dispose, so a refusal is logged, never shown or thrown.
    try {
      await _recorder.updateNotes(
        workspaceId: pending.workspaceId,
        meetingId: pending.meetingId,
        notes: pending.notes,
      );
    } on Object catch (e, st) {
      AppLog.e('Meetings', 'Saving the meeting notes failed', e, st);
    }
  }

  Future<void> _reRun(Meeting meeting, List<MeetingSegment> segments) async {
    final l10n = AppLocalizations.of(context);
    final toaster = CcToastScope.of(context);
    if (segments.isEmpty) {
      toaster.show(l10n.meetingReRunNoTranscript);
      return;
    }
    // Kicks off the summary pipeline (async); the meeting reactively moves
    // processing → done as the agent works, so we only confirm the start.
    toaster.show(l10n.meetingReRunStarted);
    await ref
        .read(meetingRecorderControllerProvider.notifier)
        .resummarize(meeting.id);
  }

  Future<void> _editTitle(Meeting meeting) {
    final l10n = AppLocalizations.of(context);
    return showCcDialog<void>(
      context: context,
      builder: (_) => MeetingTextFieldDialog(
        title: l10n.meetingEditTitle,
        label: l10n.meetingTitleLabel,
        hint: l10n.meetingRecordTitleHint,
        submitLabel: l10n.save,
        initialValue: meeting.title,
        onSubmit: (value) {
          ref
              .read(meetingRecorderControllerProvider.notifier)
              .updateTitle(
                workspaceId: meeting.workspaceId,
                meetingId: meeting.id,
                title: value,
              );
        },
      ),
    );
  }

  Future<void> _export(
    Meeting meeting,
    List<MeetingSegment> segments,
    List<MeetingActionItem> actionItems,
    List<MeetingDecision> decisions,
  ) async {
    final l10n = AppLocalizations.of(context);
    final toaster = CcToastScope.of(context);
    final markdown = buildMeetingMarkdown(
      meeting: meeting,
      segments: segments,
      actionItems: actionItems,
      decisions: decisions,
    );
    if (markdown.trim().isEmpty) {
      toaster.show(l10n.meetingExportNothing);
      return;
    }
    // Offer a Save-as dialog; fall back to the clipboard if the user cancels,
    // so export always does something useful.
    final suggested = '${_safeFileName(meeting.title)}.md';
    final location = await getSaveLocation(
      suggestedName: suggested,
      acceptedTypeGroups: const [
        XTypeGroup(label: 'Markdown', extensions: ['md']),
      ],
    );
    if (location == null) {
      await Clipboard.setData(ClipboardData(text: markdown));
      toaster.show(l10n.meetingExportCopied, variant: CcToastVariant.success);
      return;
    }
    try {
      await writeStringToFile(location.path, markdown);
      toaster.show(l10n.meetingExportSaved, variant: CcToastVariant.success);
    } on Object catch (e) {
      toaster.show(
        l10n.meetingExportFailed('$e'),
        variant: CcToastVariant.danger,
      );
    }
  }

  static String _safeFileName(String title) {
    final cleaned = title
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return cleaned.isEmpty ? 'meeting' : cleaned;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return PageWrapper(
        title: l10n.navMeetings,
        child: Center(child: Text(l10n.meetingsNoWorkspace)),
      );
    }

    final key = (workspaceId: workspaceId, meetingId: widget.meetingId);
    final meetingAsync = ref.watch(meetingDetailProvider(key));
    final segmentsAsync = ref.watch(meetingSegmentsProvider(key));
    final actionsAsync = ref.watch(meetingActionItemsProvider(key));
    final decisionsAsync = ref.watch(meetingDecisionsProvider(key));
    for (final source in [
      meetingAsync,
      segmentsAsync,
      actionsAsync,
      decisionsAsync,
    ]) {
      if (source.hasError) {
        return PageWrapper(child: InlineLoadError(source.error!));
      }
    }
    // Hold the page until the transcript, action items and decisions have all
    // answered. Painting the meeting first and letting the three arrive after
    // it reflows the notes into two columns and bumps every tab count.
    if (!segmentsAsync.hasValue ||
        !actionsAsync.hasValue ||
        !decisionsAsync.hasValue) {
      return const PageWrapper(child: Center(child: CcSpinner()));
    }
    final segments = segmentsAsync.value ?? const <MeetingSegment>[];
    final actionItems = actionsAsync.value ?? const <MeetingActionItem>[];
    final decisions = decisionsAsync.value ?? const <MeetingDecision>[];

    return (meetingAsync.hasValue
            ? AsyncValue<Meeting?>.data(meetingAsync.requireValue)
            : meetingAsync)
        .when(
          loading: () => const PageWrapper(child: Center(child: CcSpinner())),
          error: (e, _) => PageWrapper(child: InlineLoadError(e)),
          data: (meeting) {
            if (meeting == null) {
              return PageWrapper(
                child: CcEmptyState(
                  icon: AppIcons.audioLines,
                  iconSize: 32,
                  message: l10n.meetingsEmpty,
                ),
              );
            }
            if (!_notesInitialized) {
              _notesController.text = meeting.userNotes;
              _notesInitialized = true;
            }
            // The title, the back link and the three meeting-level actions live in
            // the standard page header now, so a meeting detail is framed exactly
            // like a pull request or a pipeline run instead of carrying its own
            // 38px headline and a floating cluster of buttons.
            return PageWrapper(
              overline: _BackLine(l10n: l10n),
              titleWidget: _DetailTitle(
                meeting: meeting,
                onEditTitle: () => _editTitle(meeting),
              ),
              actions: [
                _LinkEventButton(meeting: meeting),
                _HeaderAction(
                  icon: AppIcons.refreshCw,
                  label: l10n.meetingReRunSummary,
                  onPressed: () => _reRun(meeting, segments),
                ),
                _HeaderAction(
                  icon: AppIcons.download,
                  label: l10n.meetingExport,
                  onPressed: () =>
                      _export(meeting, segments, actionItems, decisions),
                ),
              ],
              child: _buildBody(
                context,
                l10n,
                meeting,
                segments,
                actionItems,
                decisions,
              ),
            );
          },
        );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    Meeting meeting,
    List<MeetingSegment> segments,
    List<MeetingActionItem> actionItems,
    List<MeetingDecision> decisions,
  ) {
    final processing =
        meeting.status == MeetingStatus.processing ||
        meeting.status == MeetingStatus.recording;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        0,
        AppSpacing.xl,
        AppSpacing.xxxl,
      ),
      children: [
        // Full width, like the header above it: the Notes tab lays the
        // overview rail into the space a capped column used to leave empty.
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _DetailMeta(meeting: meeting),
            if (processing) ...[
              const SizedBox(height: AppSpacing.lg),
              _StatusBanner(label: l10n.meetingAugmentingBanner),
            ],
            // The per-channel WAVs are still open while recording, so the
            // mixed clip can't be read yet; the bar appears once recording
            // stops (status `processing` onward), when the audio is final.
            if (meeting.audioPath != null &&
                meeting.status != MeetingStatus.recording) ...[
              const SizedBox(height: AppSpacing.lg),
              MeetingPlaybackBar(
                workspaceId: meeting.workspaceId,
                meetingId: meeting.id,
                audioPath: meeting.audioPath,
                status: meeting.status,
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            CcTabView(
              scrollable: true,
              selectedIndex: MeetingDetailTab.values.indexOf(_tab),
              onChanged: (i) =>
                  setState(() => _tab = MeetingDetailTab.values[i]),
              tabs: [
                CcTabViewEntry(
                  label: const _TabLabel(_notesTabKey),
                  content: _TabBody(
                    child: MeetingNotesTab(
                      meeting: meeting,
                      mode: _notesMode,
                      onModeChanged: (m) => setState(() => _notesMode = m),
                      notesController: _notesController,
                      onNotesChanged: (v) =>
                          _onNotesChanged(meeting.workspaceId, v),
                      savingLabel: _saving
                          ? l10n.meetingNotesSaving
                          : l10n.meetingNotesSavedLocally,
                      segments: segments,
                      actionItems: actionItems,
                      decisions: decisions,
                      onViewFullTranscript: () =>
                          setState(() => _tab = MeetingDetailTab.transcript),
                      onViewActionItems: () =>
                          setState(() => _tab = MeetingDetailTab.actionItems),
                      onViewDecisions: () =>
                          setState(() => _tab = MeetingDetailTab.decisions),
                      onGenerateNotes: () => _reRun(meeting, segments),
                    ),
                  ),
                ),
                CcTabViewEntry(
                  label: _TabLabel(_transcriptTabKey, count: segments.length),
                  content: _TabBody(
                    child: MeetingTranscriptTab(
                      segments: segments,
                      workspaceId: meeting.workspaceId,
                      meetingId: meeting.id,
                    ),
                  ),
                ),
                CcTabViewEntry(
                  label: _TabLabel(
                    _actionItemsTabKey,
                    count: actionItems.length,
                  ),
                  content: _TabBody(
                    child: MeetingActionItemsTab(
                      meeting: meeting,
                      actionItems: actionItems,
                    ),
                  ),
                ),
                CcTabViewEntry(
                  label: _TabLabel(_decisionsTabKey, count: decisions.length),
                  content: _TabBody(
                    child: MeetingDecisionsTab(
                      meeting: meeting,
                      decisions: decisions,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// A tab's content, set off from the tab strip.
///
/// Every tab opens on a bordered panel; flush against the strip, the panel's
/// top hairline and the strip's rule read as one doubled border.
class _TabBody extends StatelessWidget {
  const _TabBody({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.lg),
    child: child,
  );
}

// Tab-label resolution is deferred to build (needs l10n + selected styling from
// CcTabView), so the entries carry a stable key the label widget resolves.
const String _notesTabKey = 'notes';
const String _transcriptTabKey = 'transcript';
const String _actionItemsTabKey = 'actionItems';
const String _decisionsTabKey = 'decisions';

/// A tab label: the localized title (styled by [CcTabView] for the selected
/// state) with an optional neutral count chip.
class _TabLabel extends StatelessWidget {
  const _TabLabel(this.tabKey, {this.count});

  final String tabKey;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = switch (tabKey) {
      _transcriptTabKey => l10n.meetingTabTranscript,
      _actionItemsTabKey => l10n.meetingTabActionItems,
      _decisionsTabKey => l10n.meetingTabDecisions,
      _ => l10n.meetingTabNotes,
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label),
        if (count != null) ...[const SizedBox(width: 6), _TabCount(count!)],
      ],
    );
  }
}

class _TabCount extends StatelessWidget {
  const _TabCount(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(color: ds.hoverStrong),
      child: Text(
        '$count',
        style: meetingMeta(context, fontSize: 11, color: ds.muted),
      ),
    );
  }
}

/// A secondary page-header action that keeps its label while there is room for
/// it and falls back to a tooltipped icon button when there is not, so three
/// actions and a title never fight over the same row.
class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    if (meetingCompactActions(context)) {
      return CcIconButton(
        icon: icon,
        variant: CcButtonVariant.secondary,
        size: CcButtonSize.sm,
        tooltip: label,
        onPressed: onPressed,
      );
    }
    return CcButton(
      variant: CcButtonVariant.secondary,
      size: CcButtonSize.sm,
      onPressed: onPressed,
      icon: icon,
      child: Text(label),
    );
  }
}

/// The page overline: a link back to the meetings list. The detail screen used
/// to have no way back at all except the shell breadcrumb.
class _BackLine extends StatelessWidget {
  const _BackLine({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: CcButton(
        variant: CcButtonVariant.ghost,
        size: CcButtonSize.sm,
        onPressed: () => context.go(meetingsRoute(context.currentWorkspaceId!)),
        icon: AppIcons.chevronLeft,
        child: Text(l10n.meetingBackAllMeetings),
      ),
    );
  }
}

/// The meeting title in the page-header slot, editable in place.
///
/// It renders through [PageHeaderText], so it carries exactly the typography
/// every other page title does rather than the bespoke 38px headline this
/// screen used to set for itself.
class _DetailTitle extends StatelessWidget {
  const _DetailTitle({required this.meeting, required this.onEditTitle});

  final Meeting meeting;
  final VoidCallback onEditTitle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: GestureDetector(
            onTap: onEditTitle,
            // The pencil beside it is the named edit action; the title stays
            // read as text, not as a second, unnamed button.
            excludeFromSemantics: true,
            child: PageHeaderText(title: meeting.title),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        CcIconButton(
          icon: AppIcons.pencil,
          size: CcButtonSize.sm,
          tooltip: l10n.meetingEditTitle,
          onPressed: onEditTitle,
        ),
      ],
    );
  }
}

/// The meeting's metadata line: its status (glyph + label, never color alone),
/// when it happened, how long it ran, what it was captured from and the
/// calendar event it belongs to.
class _DetailMeta extends StatelessWidget {
  const _DetailMeta({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final locale = Localizations.localeOf(context).toString();
    final bucket = MeetingFormat.bucketFor(meeting.startedAt, now);
    final whenPrefix = switch (bucket) {
      MeetingDayBucket.today => l10n.meetingsBucketToday,
      MeetingDayBucket.yesterday => l10n.meetingsBucketYesterday,
      MeetingDayBucket.earlierThisWeek ||
      MeetingDayBucket.lastWeek ||
      MeetingDayBucket.older => DateFormat.MMMd(
        locale,
      ).format(meeting.startedAt),
    };
    final when =
        '$whenPrefix · ${DateFormat.Hm(locale).format(meeting.startedAt)}';
    final duration = MeetingFormat.clock(
      MeetingFormat.duration(meeting.startedAt, meeting.endedAt, now),
    );
    final statusLabel = switch (meeting.status) {
      MeetingStatus.done => l10n.meetingStatusDone,
      MeetingStatus.processing => l10n.meetingStatusProcessing,
      MeetingStatus.recording => l10n.meetingStatusRecording,
      MeetingStatus.failed => l10n.meetingStatusFailed,
    };

    Widget sep() => Text('·', style: meetingMeta(context, fontSize: 12));

    // A fixed line height: the calendar chip resolves a beat after the rest
    // and is taller than the text, so without it the line grows under it.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 24),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 10,
        runSpacing: AppSpacing.xs,
        children: [
          MeetingStatusGlyph(status: meeting.status, size: 14),
          Text(statusLabel, style: meetingMeta(context, fontSize: 12)),
          sep(),
          AppTimestamp(
            dateTime: meeting.startedAt,
            child: Text(when, style: meetingMeta(context, fontSize: 12)),
          ),
          sep(),
          Text(duration, style: meetingMeta(context, fontSize: 12)),
          if (meeting.sourceApp != null && meeting.sourceApp!.isNotEmpty) ...[
            sep(),
            _SourceChip(label: meeting.sourceApp!),
          ],
          Consumer(
            builder: (context, ref, _) {
              final event = ref
                  .watch(
                    eventForMeetingProvider((
                      workspaceId: meeting.workspaceId,
                      meetingId: meeting.id,
                    )),
                  )
                  .asData
                  ?.value;
              if (event == null) {
                return const SizedBox.shrink();
              }
              return _FromCalendarChip(
                title: event.title,
                onTap: () => context.go(
                  calendarDetailRoute(context.currentWorkspaceId!, event.id),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: ds.surface,
        border: Border.all(color: ds.borderSecondary),
      ),
      child: Text(
        label,
        style: meetingMeta(context, fontSize: 12, color: ds.fg),
      ),
    );
  }
}

/// A tappable chip shown on a recorded meeting that links back to the calendar
/// event it was recorded for.
class _FromCalendarChip extends StatelessWidget {
  const _FromCalendarChip({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    final l10n = AppLocalizations.of(context);
    return CcTappable(
      onPressed: onTap,
      builder: (context, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        decoration: BoxDecoration(
          color: ds.surface,
          border: Border.all(color: ds.borderSecondary),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.calendar, size: 12, color: ds.accent),
            const SizedBox(width: 4),
            Text(
              '${l10n.calendarFromCalendar} · $title',
              style: meetingMeta(context, fontSize: 12, color: ds.fg),
            ),
          ],
        ),
      ),
    );
  }
}

/// Header action that links the meeting to a calendar event (or changes the
/// existing link). Opens the [LinkEventSheet] picker; the label reflects
/// whether the meeting is already linked.
class _LinkEventButton extends ConsumerWidget {
  const _LinkEventButton({required this.meeting});

  final Meeting meeting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final event = ref
        .watch(
          eventForMeetingProvider((
            workspaceId: meeting.workspaceId,
            meetingId: meeting.id,
          )),
        )
        .asData
        ?.value;
    final linked = event != null;
    return _HeaderAction(
      icon: AppIcons.calendar,
      label: linked ? l10n.meetingChangeEvent : l10n.meetingLinkEvent,
      onPressed: () => showCcDialog<void>(
        context: context,
        builder: (_) => LinkEventSheet(
          workspaceId: meeting.workspaceId,
          meetingId: meeting.id,
          meetingStartedAt: meeting.startedAt,
          currentEventId: event?.id,
        ),
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: context.mAccentSoft,
        border: Border.all(color: ds.borderSecondary),
      ),
      child: Row(
        children: [
          MeetingEqualizerBars(color: context.mAccent, height: 12),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(label, style: TextStyle(fontSize: 13, color: ds.fg)),
          ),
        ],
      ),
    );
  }
}
