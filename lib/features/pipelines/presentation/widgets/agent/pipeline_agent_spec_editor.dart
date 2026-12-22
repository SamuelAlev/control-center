import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/agent/agent_skill_checklist.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/features/settings/presentation/widgets/run_settings_field.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The fields of a [PipelineAgentSpec]: name, prompt, model and effort, and
/// the skills offered.
///
/// Used by the Agent node's inspector and by the "Define here" block of a
/// node that runs an agent. The prompt is literal text (no `{{key}}`
/// rendering), so it is a plain field, not a variable field. Key it by the
/// step so the text controllers re-seed when the selection changes.
class PipelineAgentSpecEditor extends StatefulWidget {
  /// Creates a [PipelineAgentSpecEditor].
  const PipelineAgentSpecEditor({
    super.key,
    required this.workspaceId,
    required this.spec,
    required this.onChanged,
    required this.modelUnsetLabel,
    this.showName = true,
  });

  /// The workspace whose models and skills are offered.
  final String workspaceId;

  /// The spec being edited; null reads as an empty spec.
  final PipelineAgentSpec? spec;

  /// Called with every edit.
  final ValueChanged<PipelineAgentSpec> onChanged;

  /// What an unset model means here.
  final String modelUnsetLabel;

  /// Whether the name field shows. An Agent node has a name; an agent a node
  /// defines for itself has none of its own.
  final bool showName;

  @override
  State<PipelineAgentSpecEditor> createState() =>
      _PipelineAgentSpecEditorState();
}

class _PipelineAgentSpecEditorState extends State<PipelineAgentSpecEditor> {
  late final TextEditingController _label = TextEditingController(
    text: widget.spec?.label ?? '',
  );
  late final TextEditingController _prompt = TextEditingController(
    text: widget.spec?.prompt ?? '',
  );

  @override
  void dispose() {
    _label.dispose();
    _prompt.dispose();
    super.dispose();
  }

  PipelineAgentSpec get _spec => widget.spec ?? const PipelineAgentSpec();

  void _onLabel(String text) => widget.onChanged(
    text.trim().isEmpty
        ? _spec.copyWith(clearLabel: true)
        : _spec.copyWith(label: text.trim()),
  );

  void _onPrompt(String text) => widget.onChanged(
    text.isEmpty
        ? _spec.copyWith(clearPrompt: true)
        : _spec.copyWith(prompt: text),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final spec = _spec;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.md,
      children: [
        if (widget.showName)
          NodeFieldLabel(
            label: l10n.pipelineAgentName,
            child: CcTextField(
              key: const ValueKey('pipeline-agent-name'),
              controller: _label,
              hintText: l10n.pipelineAgentNameHint,
              onChanged: _onLabel,
            ),
          ),
        NodeFieldLabel(
          label: l10n.pipelineAgentPrompt,
          description: l10n.pipelineAgentPromptHelp,
          child: CcTextArea(
            key: const ValueKey('pipeline-agent-prompt'),
            controller: _prompt,
            minLines: 4,
            maxLines: 16,
            hintText: l10n.pipelineAgentPromptHint,
            onChanged: _onPrompt,
          ),
        ),
        NodeFieldLabel(
          label: l10n.pipelineAgentModel,
          child: RunSettingsField(
            workspaceId: widget.workspaceId,
            value: spec.settings,
            unsetLabel: widget.modelUnsetLabel,
            semanticLabel: l10n.pipelineAgentModel,
            onChanged: (settings) => widget.onChanged(
              settings == null
                  ? spec.copyWith(clearSettings: true)
                  : spec.copyWith(
                      adapterId: settings.adapterId,
                      modelId: settings.modelId,
                      effort: settings.effort,
                      clearEffort: settings.effort == null,
                    ),
            ),
          ),
        ),
        NodeFieldLabel(
          label: l10n.pipelineAgentSkills,
          child: AgentSkillChecklist(
            workspaceId: widget.workspaceId,
            value: spec.skills,
            onChanged: (skills) => widget.onChanged(
              skills == null
                  ? spec.copyWith(clearSkills: true)
                  : spec.copyWith(skills: List.unmodifiable(skills)),
            ),
          ),
        ),
      ],
    );
  }
}
