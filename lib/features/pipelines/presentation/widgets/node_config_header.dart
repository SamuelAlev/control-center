import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The top of the node settings panel: the node type and what it does, the
/// step's id, and the one action on the whole node.
class NodeConfigHeader extends StatefulWidget {
  /// Creates the header of the step [stepId].
  const NodeConfigHeader({
    super.key,
    required this.title,
    required this.stepId,
    required this.description,
    required this.onDelete,
  });

  /// The node type's name.
  final String title;

  /// The step's id, shown as an identifier.
  final String stepId;

  /// What the node type does, if it says.
  final String? description;

  /// Deletes the node.
  final VoidCallback onDelete;

  @override
  State<NodeConfigHeader> createState() => _NodeConfigHeaderState();
}

class _NodeConfigHeaderState extends State<NodeConfigHeader> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final description = widget.description;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: CcTypography.body.copyWith(
                      color: ds.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  // RTL carve-out: a technical identifier.
                  Text(
                    widget.stepId,
                    textDirection: TextDirection.ltr,
                    style: CcFonts.code(
                      textStyle: CcTypography.caption.copyWith(
                        color: ds.textTertiary,
                      ),
                    ),
                  ),
                  if (description != null && description.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    // Some types explain themselves at length. Three lines
                    // say what the node is; a press shows the rest, so the
                    // settings stay near the top of the panel.
                    CcTappable(
                      onPressed: () => setState(() => _open = !_open),
                      semanticLabel: description,
                      semanticExpanded: _open,
                      builder: (context, _) => Text(
                        description,
                        maxLines: _open ? null : 3,
                        overflow: _open
                            ? TextOverflow.clip
                            : TextOverflow.ellipsis,
                        style: CcTypography.caption.copyWith(
                          color: ds.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          CcIconButton(
            // Quiet until wanted: deleting is rare, and a filled red square
            // in the corner outweighed everything the panel is for.
            variant: CcButtonVariant.ghost,
            icon: AppIcons.trash2,
            tooltip: l10n.delete,
            onPressed: widget.onDelete,
          ),
        ],
      ),
    );
  }
}

/// Which room a dispatching node works in. The value was always in the
/// node's config (`extras['spaceId']`, pre-filled by the library); shown so
/// an author can see it, repair it, or point the node at an existing space.
class NodeRoomField extends StatelessWidget {
  /// Creates the field over [value].
  const NodeRoomField({
    super.key,
    required this.steps,
    required this.spaces,
    required this.value,
    required this.onChanged,
  });

  /// The pipeline's steps: the ones that open a room offer it.
  final List<PipelineStepDefinition> steps;

  /// The workspace's existing spaces.
  final List<Space> spaces;

  /// The placeholder of a room a step opens, or a space id. Null when unset.
  final String? value;

  /// Called with the room picked.
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = <CcSelectOption<String>>[
      // Rooms this pipeline opens for the run, by the key they publish.
      for (final s in steps)
        if (s.bodyKey == BuiltInBodyKeys.createSpace)
          if (s.config.outputKey case final String key)
            CcSelectOption(
              value: '{{$key}}',
              label: l10n.nodeConfigRoomFromNode(s.config.label ?? s.id),
            ),
      for (final space in spaces)
        CcSelectOption(value: space.id, label: space.name),
    ];
    final current = value;
    // A value nothing offers (a key no node publishes, a deleted space) stays
    // selectable as itself, so the panel never shows an empty field over a
    // set value.
    if (current != null && options.every((o) => o.value != current)) {
      options.add(CcSelectOption(value: current, label: current));
    }
    return NodeFieldLabel(
      label: l10n.spaceLabel,
      description: l10n.nodeConfigRoomHelp,
      child: CcSelect<String>(
        options: options,
        value: current,
        hintText: l10n.nodeConfigRoomHint,
        errorText: current == null ? l10n.nodeConfigRoomMissing : null,
        onChanged: onChanged,
      ),
    );
  }
}
