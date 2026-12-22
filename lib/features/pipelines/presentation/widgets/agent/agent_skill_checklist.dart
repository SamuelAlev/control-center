import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/agent_skill_catalog.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The skills an agent is offered, over [agentSkillCatalogProvider].
///
/// [value] null offers every skill (the switch is on); a list, even an empty
/// one, offers exactly those refs, picked from a checklist grouped
/// "Workspace" and one group per repository.
class AgentSkillChecklist extends ConsumerWidget {
  /// Creates an [AgentSkillChecklist].
  const AgentSkillChecklist({
    super.key,
    required this.workspaceId,
    required this.value,
    required this.onChanged,
  });

  /// The workspace whose skills are listed.
  final String workspaceId;

  /// The offered refs, or null for every skill.
  final List<String>? value;

  /// Called with the new selection.
  final ValueChanged<List<String>?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    return ref
        .watch(agentSkillCatalogProvider(workspaceId))
        .when(
          loading: () => const Padding(
            padding: EdgeInsetsDirectional.all(AppSpacing.sm),
            child: CcSpinner(size: 16),
          ),
          error: (e, _) => Text(
            failureMessage(l10n, e),
            style: CcTypography.caption.copyWith(
              color: tokens.textErrorPrimary,
            ),
          ),
          data: (groups) => AgentSkillChecklistView(
            groups: groups,
            value: value,
            onChanged: onChanged,
          ),
        );
  }
}

/// [AgentSkillChecklist] over a catalog already loaded.
class AgentSkillChecklistView extends StatefulWidget {
  /// Creates an [AgentSkillChecklistView].
  const AgentSkillChecklistView({
    super.key,
    required this.groups,
    required this.value,
    required this.onChanged,
  });

  /// The skills to pick from, by scope.
  final List<AgentSkillGroup> groups;

  /// The offered refs, or null for every skill.
  final List<String>? value;

  /// Called with the new selection.
  final ValueChanged<List<String>?> onChanged;

  @override
  State<AgentSkillChecklistView> createState() =>
      _AgentSkillChecklistViewState();
}

class _AgentSkillChecklistViewState extends State<AgentSkillChecklistView> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<AgentSkillOption> get _all => [
    for (final group in widget.groups) ...group.options,
  ];

  bool _matches(AgentSkillOption option) {
    final q = _search.text.trim().toLowerCase();
    return q.isEmpty ||
        option.name.toLowerCase().contains(q) ||
        option.description.toLowerCase().contains(q) ||
        option.ref.toLowerCase().contains(q);
  }

  void _set(Iterable<String> refs) {
    final known = {for (final option in _all) option.ref};
    final picked = refs.toSet();
    // Listed refs keep catalog order; refs the catalog no longer lists stay
    // at the end until they are unchecked.
    widget.onChanged([
      for (final option in _all)
        if (picked.contains(option.ref)) option.ref,
      for (final ref in refs)
        if (!known.contains(ref)) ref,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.ds;
    final selected = widget.value;
    final rows = <Widget>[
      Row(
        children: [
          CcSwitch(
            value: selected == null,
            semanticLabel: l10n.pipelineAgentSkillsAll,
            onChanged: (all) =>
                widget.onChanged(all ? null : [for (final o in _all) o.ref]),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              l10n.pipelineAgentSkillsAll,
              style: CcTypography.bodySm.copyWith(color: tokens.textPrimary),
            ),
          ),
        ],
      ),
    ];
    if (selected == null) {
      rows.add(_caption(l10n.pipelineAgentSkillsAllHelp, tokens));
      return _column(rows);
    }
    final picked = selected.toSet();
    final known = {for (final option in _all) option.ref};
    final missing = [
      for (final ref in selected)
        if (!known.contains(ref)) AgentSkillOption(ref: ref, name: ref),
    ];
    final visible = [
      for (final option in [..._all, ...missing])
        if (_matches(option)) option.ref,
    ];
    rows
      ..add(
        CcTextField(
          controller: _search,
          size: CcTextFieldSize.sm,
          hintText: l10n.pipelineAgentSkillsSearch,
          onChanged: (_) => setState(() {}),
        ),
      )
      ..add(
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.pipelineAgentSkillsCount(picked.length, _all.length),
                style: CcFonts.numeric(
                  textStyle: CcTypography.caption.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ),
            CcButton(
              size: CcButtonSize.sm,
              variant: CcButtonVariant.ghost,
              onPressed: () => _set({...selected, ...visible}),
              child: Text(l10n.pipelineAgentSkillsSelectAll),
            ),
            CcButton(
              size: CcButtonSize.sm,
              variant: CcButtonVariant.ghost,
              onPressed: () => _set([
                for (final ref in selected)
                  if (!visible.contains(ref)) ref,
              ]),
              child: Text(l10n.pipelineAgentSkillsSelectNone),
            ),
          ],
        ),
      );
    for (final group in widget.groups) {
      rows.addAll(
        _group(
          group.repoName ?? l10n.pipelineAgentSkillsWorkspaceGroup,
          group.options,
          picked,
          emptyText: group.repoName == null
              ? l10n.pipelineAgentSkillsWorkspaceEmpty
              : null,
        ),
      );
    }
    if (missing.isNotEmpty) {
      rows.addAll(
        _group(l10n.pipelineAgentSkillsMissingGroup, missing, picked),
      );
    }
    return _column(rows);
  }

  List<Widget> _group(
    String title,
    List<AgentSkillOption> options,
    Set<String> picked, {
    String? emptyText,
  }) {
    final tokens = context.ds;
    final shown = options.where(_matches).toList();
    if (shown.isEmpty && emptyText == null) {
      return const [];
    }
    return [
      Padding(
        padding: const EdgeInsetsDirectional.only(top: AppSpacing.xs),
        child: Text(
          title,
          style: CcTypography.label.copyWith(color: tokens.textSecondary),
        ),
      ),
      if (shown.isEmpty) _caption(emptyText!, tokens),
      for (final option in shown)
        CcCheckbox(
          key: ValueKey('agent-skill-${option.ref}'),
          value: picked.contains(option.ref),
          semanticLabel: option.name,
          onChanged: (on) => _set(
            on
                ? [...widget.value!, option.ref]
                : [
                    for (final ref in widget.value!)
                      if (ref != option.ref) ref,
                  ],
          ),
          label: _SkillLabel(option: option),
        ),
    ];
  }

  Widget _caption(String text, DesignSystemTokens tokens) => Text(
    text,
    style: CcTypography.caption.copyWith(color: tokens.textTertiary),
  );

  Widget _column(List<Widget> rows) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.xs,
    children: rows,
  );
}

class _SkillLabel extends StatelessWidget {
  const _SkillLabel({required this.option});

  final AgentSkillOption option;

  @override
  Widget build(BuildContext context) {
    final tokens = context.ds;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          option.name,
          style: CcTypography.bodySm.copyWith(color: tokens.textPrimary),
        ),
        if (option.description.isNotEmpty)
          Text(
            option.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: CcTypography.caption.copyWith(color: tokens.textTertiary),
          ),
      ],
    );
  }
}
