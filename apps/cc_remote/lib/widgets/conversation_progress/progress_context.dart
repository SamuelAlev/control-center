import 'package:cc_domain/features/dispatch/domain/context/context_inspection.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_token_totals.dart';
import 'package:cc_remote/conversation_progress_model.dart';
import 'package:cc_remote/conversation_progress_providers.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/widgets/conversation_progress/progress_context_segment.dart';
import 'package:cc_remote/widgets/conversation_progress/progress_shared.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

/// The context window of the conversation's agent: what its next turn
/// reads, measured or estimated, and the persistent segments behind it.
class ProgressContext extends ConsumerStatefulWidget {
  const ProgressContext({required this.scope, required this.tokens, super.key});

  final ProgressScope scope;
  final AsyncValue<ConversationTokenTotals> tokens;

  @override
  ConsumerState<ProgressContext> createState() => _ProgressContextState();
}

class _ProgressContextState extends ConsumerState<ProgressContext> {
  ContextSegmentKind? _openedSegment;
  @override
  Widget build(BuildContext context) {
    final scope = widget.scope;
    final tokens = widget.tokens;
    final l = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final args = (scope: scope, includeContent: false);
    final inspection = ref.watch(progressInspectionProvider(args));
    final persistent = inspection.value;
    final title = ref
        .watch(progressConversationProvider(scope))
        .value
        ?.title
        .trim();
    final agentName = title == null || title.isEmpty ? l.agent : title;
    final reading = progressContextReading(tokens.value, persistent);
    final window = reading.windowTokens;
    final used = reading.usedTokens;
    final nf = NumberFormat.decimalPattern(l.localeName);
    String format(int? count) =>
        count == null ? l.progressUnknown : nf.format(count);
    final usedLabel = format(used);
    final windowLabel = window == null || window <= 0
        ? l.progressUnknown
        : nf.format(window);
    final percent = used == null || window == null || window <= 0
        ? null
        : (used / window * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.progressContextReading(usedLabel, windowLabel),
          style: CcTypography.body.copyWith(color: t.textPrimary),
        ),
        Text(
          reading.measured
              ? l.progressMeasured
              : used != null
              ? l.progressEstimated
              : l.progressContextUnknown,
          style: CcTypography.caption.copyWith(color: t.textSecondary),
        ),
        if (percent != null)
          Text(
            l.progressContextPercent(nf.format(percent)),
            style: CcTypography.bodySm.copyWith(color: t.textPrimary),
          ),
        if (tokens.hasError)
          progressError(
            l,
            tokens.error!,
            () => ref.invalidate(progressTokensProvider(scope)),
          )
        else if (tokens.isLoading)
          const CcSpinner(size: 18)
        else
          Text(
            l.progressConversationTokens(format(tokens.value!.tokens)),
            style: CcTypography.bodySm.copyWith(color: t.textSecondary),
          ),
        if (inspection.hasError)
          progressError(
            l,
            inspection.error!,
            () => ref.invalidate(progressInspectionProvider(args)),
          )
        else if (inspection.isLoading)
          const CcSpinner(size: 18)
        else if (persistent != null) ...[
          Text(
            l.progressInspectionFor(
              agentName,
              persistent.modelId ?? l.progressUnknown,
            ),
            style: CcTypography.caption.copyWith(color: t.textSecondary),
          ),
          for (final segment in persistent.segments)
            ProgressContextSegment(
              scope: scope,
              segment: segment,
              formatter: nf,
              open: _openedSegment == segment.kind,
              onToggle: () => setState(
                () => _openedSegment = _openedSegment == segment.kind
                    ? null
                    : segment.kind,
              ),
            ),
        ],
      ],
    );
  }
}
