import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/conversation_wake_strip.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether [conversationId] has any waiting wakes or held steering messages
/// in the active workspace. Returns `false` without watching wake providers
/// when no workspace is active.
bool hasConversationWaitingWakes(
  WidgetRef ref, {
  required String spaceId,
  required String conversationId,
}) {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return false;
  }
  final hasWakes = ref.watch(
    conversationWakesProvider((
      workspaceId: workspaceId,
      conversationId: conversationId,
    )).select((async) => async.asData?.value.isNotEmpty ?? false),
  );
  if (hasWakes) {
    return true;
  }
  return ref.watch(
    heldSteeringProvider((
      spaceId: spaceId,
      conversationId: conversationId,
    )).select((cards) => cards.isNotEmpty),
  );
}

/// Compact header chip summarizing waiting wakes and held steering messages
/// for the open conversation, with a flyout popover for quick actions.
class WakeStatusChip extends ConsumerStatefulWidget {
  /// Creates a [WakeStatusChip].
  const WakeStatusChip({
    super.key,
    required this.spaceId,
    required this.conversationId,
  });

  /// The space [conversationId] belongs to.
  final String spaceId;

  /// The open conversation.
  final String conversationId;

  @override
  ConsumerState<WakeStatusChip> createState() => _WakeStatusChipState();
}

class _WakeStatusChipState extends ConsumerState<WakeStatusChip> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onOverlayToggled);
  }

  void _onOverlayToggled() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onOverlayToggled);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return const SizedBox.shrink();
    }
    final wakes =
        ref
            .watch(
              conversationWakesProvider((
                workspaceId: workspaceId,
                conversationId: widget.conversationId,
              )),
            )
            .asData
            ?.value ??
        const <WakeView>[];
    final held = ref.watch(
      heldSteeringProvider((
        spaceId: widget.spaceId,
        conversationId: widget.conversationId,
      )),
    );
    if (wakes.isEmpty && held.isEmpty) {
      return const SizedBox.shrink();
    }

    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final hasHeld =
        held.isNotEmpty || wakes.any((w) => w.state == WakeState.held);
    final label = wakes.isNotEmpty
        ? l10n.wakeHeaderChip(wakes.length)
        : l10n.wakeHeaderChipHeld(held.length);

    return CcPopover(
      controller: _controller,
      toggleOnTargetTap: false,
      followerAnchor: AlignmentDirectional.topEnd,
      targetAnchor: AlignmentDirectional.bottomEnd,
      offset: const Offset(0, 6),
      semanticLabel: label,
      overlayBuilder: (context, _) => _WakeFlyout(
        spaceId: widget.spaceId,
        conversationId: widget.conversationId,
        title: l10n.generalSectionWakes,
        count: wakes.length + held.length,
        controller: _controller,
      ),
      target: CcTappable(
        onPressed: _controller.toggle,
        semanticLabel: label,
        semanticExpanded: _controller.isOpen,
        builder: (context, states) {
          final lit =
              states.contains(WidgetState.hovered) || _controller.isOpen;
          final fgColor = hasHeld
              ? tokens.fgWarningPrimary
              : lit
              ? tokens.textSecondary
              : tokens.textTertiary;
          return Center(
            child: AnimatedContainer(
              duration: CcMotion.resolve(context, CcMotion.fast),
              curve: CcMotion.standard,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: lit
                    ? tokens.bgSecondaryHover
                    : tokens.bgSecondaryHover.withValues(alpha: 0),
                border: Border.all(
                  color: hasHeld
                      ? tokens.fgWarningPrimary.withValues(alpha: 0.35)
                      : tokens.borderSecondary,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    hasHeld ? AppIcons.pause : AppIcons.clock,
                    size: 13,
                    color: fgColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: CcTypography.caption.copyWith(
                      color: fgColor,
                      fontFeatures: CcTypography.numeralFeatures,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WakeFlyout extends StatelessWidget {
  const _WakeFlyout({
    required this.spaceId,
    required this.conversationId,
    required this.title,
    required this.count,
    required this.controller,
  });

  final String spaceId;
  final String conversationId;
  final String title;
  final int count;
  final CcOverlayController controller;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return DefaultTextStyle(
      style: TextStyle(
        color: tokens.textPrimary,
        fontSize: 13,
        decoration: TextDecoration.none,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 420),
        child: SizedBox(
          width: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Icon(AppIcons.clock, size: 14, color: tokens.textTertiary),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              style: CcTypography.body.copyWith(
                                fontWeight: FontWeight.w600,
                                color: tokens.textPrimary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          CcBadge(label: '$count'),
                        ],
                      ),
                    ),
                    CcIconButton(
                      icon: AppIcons.x,
                      size: CcButtonSize.sm,
                      semanticLabel: l10n.close,
                      onPressed: controller.hide,
                    ),
                  ],
                ),
              ),
              const CcDivider(),
              Flexible(
                child: ColoredBox(
                  color: tokens.bgSecondary,
                  child: SingleChildScrollView(
                    child: ConversationWakeStrip(
                      spaceId: spaceId,
                      conversationId: conversationId,
                      showHeader: false,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
