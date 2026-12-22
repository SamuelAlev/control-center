import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One run's recorded NDJSON events, read from the server (the file lives in
/// the server's data directory, never opened from the client), and whether
/// the server trimmed older lines.
final runRawLogProvider = FutureProvider.autoDispose
    .family<({List<Map<String, dynamic>> events, bool truncated}), RunKey>((
      ref,
      key,
    ) async {
      final read = await ref
          .read(remoteAgentRunLogOpsProvider)
          .readEvents(key.workspaceId, key.runId);
      return (events: read.events, truncated: read.truncated);
    });

/// A run's raw log, one event per line: time, type, content and exit code,
/// errors in the error color. Code-like text, so it stays left to right.
class RunRawLog extends ConsumerWidget {
  /// Creates the log of [runId].
  const RunRawLog({super.key, required this.workspaceId, required this.runId});

  /// The workspace the run belongs to (scopes the read).
  final String workspaceId;

  /// The run whose log to read.
  final String runId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final log = ref.watch(
      runRawLogProvider((workspaceId: workspaceId, runId: runId)),
    );
    final base = CcFonts.code(
      textStyle: CcTypography.caption.copyWith(color: t.textPrimary),
    );
    return log.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Center(child: CcSpinner()),
      ),
      error: (e, _) => Text(
        '${l10n.runDetailLogFailed}: ${failureMessage(l10n, e)}',
        style: CcTypography.bodySm.copyWith(color: t.textErrorPrimary),
      ),
      data: (read) => Directionality(
        // RTL carve-out: a raw log reads left to right.
        textDirection: TextDirection.ltr,
        child: SelectableRegion(
          selectionControls: emptyTextSelectionControls,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (read.truncated)
                Text(
                  l10n.runDetailLogTrimmed,
                  style: CcTypography.caption.copyWith(color: t.textTertiary),
                ),
              for (final e in read.events) _line(e, base, t),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(Map<String, dynamic> e, TextStyle base, DesignSystemTokens t) {
    final type = (e['type'] as String?) ?? 'raw';
    final ts = e['ts'] as String?;
    final content =
        (e['content'] as String?) ?? e['eventType']?.toString() ?? '';
    final color = type == 'end'
        ? t.success
        : type == 'event' && e['eventType'] == 'error'
        ? t.textErrorPrimary
        : t.textPrimary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Text.rich(
        TextSpan(
          style: base,
          children: [
            if (ts != null && ts.length >= 19)
              TextSpan(
                text: '${ts.substring(11, 19)}  ',
                style: TextStyle(color: t.textTertiary),
              ),
            TextSpan(
              text: '$type ',
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
            if (type == 'event')
              TextSpan(
                text: '${e['eventType']} ',
                style: TextStyle(color: t.textTertiary),
              ),
            TextSpan(text: content),
            if (e['exitCode'] != null)
              TextSpan(
                text: ' exit=${e['exitCode']}',
                style: TextStyle(color: color),
              ),
          ],
        ),
      ),
    );
  }
}
