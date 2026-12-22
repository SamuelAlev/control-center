import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/ports/run_transcript_relay_port.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/code_mode/presentation/widgets/code_execution_record_link.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/transcript_flow.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/server_stale_alert.dart';
import 'package:control_center/shared/widgets/transcript/widgets/script_record_link.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The timeline of one agent run inside `PipelineStepActivityView`, or the
/// reason there is none to show.
class PipelineStepActivityTimeline extends ConsumerWidget {
  /// Creates a [PipelineStepActivityTimeline].
  const PipelineStepActivityTimeline({
    super.key,
    required this.workspaceId,
    required this.log,
    required this.tokens,
    required this.transcript,
  });

  /// Owning workspace id for run-scoped transcript queries.
  final String workspaceId;

  /// The run whose activity is shown.
  final AgentRunLog log;

  /// Active design tokens.
  final DesignSystemTokens tokens;

  /// The run's transcript as the card last read it.
  final AsyncValue<List<TranscriptSegment>> transcript;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final segments = transcript.asData?.value ?? const <TranscriptSegment>[];
    // Dispatched by hand rather than through `when`: a stream that errors
    // before its first value reports AsyncLoading WITH the error attached and
    // `when` would send that to `loading` — a spinner that never resolves.
    if (transcript.hasError) {
      if (transcript.error is RunActivityUnsupportedException) {
        // Not "this run recorded nothing": the server has no such op, which
        // in practice means the app is talking to a stale server binary.
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _note(l10n.agentActivityUnsupported),
            _note(staleServerHint(l10n, ref)),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _note(l10n.agentActivityLoadFailed),
          const SizedBox(height: AppSpacing.xs),
          CcButton(
            size: CcButtonSize.sm,
            onPressed: () => ref.invalidate(
              runTranscriptProvider((workspaceId: workspaceId, runId: log.id)),
            ),
            child: Text(l10n.retry),
          ),
        ],
      );
    }
    if (!transcript.hasValue) {
      return const CcSpinner(size: 14, strokeWidth: 2);
    }
    if (segments.isEmpty) {
      // A terminal run with nothing recorded IS "not recorded".
      return _note(
        log.isActive
            ? l10n.agentActivityWaiting
            : l10n.agentActivityNotRecorded,
      );
    }
    return ScriptRecordLinkScope(
      builder: codeExecutionRecordLinkBuilder(
        workspaceId: workspaceId,
        runId: log.id,
      ),
      // `live: null` is the supported persisted path: rows render from
      // `segments` directly instead of re-reading a delta registry.
      child: TranscriptFlow(
        segments: segments,
        codeFont: ref.watch(codeFontFamilyProvider),
        isLive: log.isActive,
      ),
    );
  }

  Widget _note(String text) => Text(
    text,
    style: TextStyle(color: tokens.textTertiary, fontSize: 12, height: 1.4),
  );
}
