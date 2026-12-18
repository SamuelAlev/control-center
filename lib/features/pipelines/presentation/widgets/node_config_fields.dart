import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_section.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_repo_scope_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_field.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

// The fields of the node settings panel's sections that hold no state of
// their own: each takes the panel's controllers and reports changes back.

/// The room a `createSpace` node opens: its name, the checkouts it gets,
/// and whether it starts with a conversation. Names are `{{placeholder}}`
/// templates rendered against run state, so a run can name its room after
/// the repo or PR it is working on.
List<Widget> nodeSpaceFields(
  AppLocalizations l10n, {
  required String stepId,
  required TemplateTextController name,
  required TemplateTextController conversationTitle,
  required List<String> configuredRepos,
  required List<Repo> workspaceRepos,
  required ValueChanged<List<String>> onRepos,
  required bool createsConversation,
  required ValueChanged<bool> onCreatesConversation,
}) => [
  NodeFieldLabel(
    label: l10n.nodeConfigSpaceName,
    description: l10n.nodeConfigSpaceNameHelp,
    child: VariableField(
      controller: name,
      hintText: l10n.nodeConfigSpaceNameHint,
    ),
  ),
  // Repo scope belongs to the node that OPENS the conversation, because a
  // conversation is a checkout; a scope on a node that joins a room would be
  // read by nothing.
  NodeFieldLabel(
    label: l10n.nodeConfigRepos,
    description: l10n.nodeConfigReposHelp,
    child: NodeRepoScopeField(
      // Re-seeded when the selected node changes, so a scope typed on one
      // node cannot follow the panel to the next.
      key: ValueKey('repos-$stepId'),
      configured: configuredRepos,
      workspaceRepos: workspaceRepos,
      onChanged: onRepos,
    ),
  ),
  NodeCheckRow(
    label: l10n.nodeConfigCreateConversation,
    description: l10n.nodeConfigCreateConversationHelp,
    value: createsConversation,
    onChanged: onCreatesConversation,
  ),
  if (createsConversation)
    NodeFieldLabel(
      label: l10n.nodeConfigConversationTitle,
      description: l10n.nodeConfigConversationTitleHelp,
      child: VariableField(
        controller: conversationTitle,
        hintText: l10n.nodeConfigConversationTitleHint,
      ),
    ),
];

/// A loop node's own fields, over the extras-backed [controllers]
/// (`iterableKey`, `itemKey`).
List<Widget> nodeLoopFields(
  AppLocalizations l10n,
  Map<String, TemplateTextController> controllers,
) => [
  NodeFieldLabel(
    label: l10n.nodeConfigLoopList,
    description: l10n.nodeConfigLoopListHelp,
    child: VariableField(
      controller: controllers['iterableKey']!,
      hintText: '{{items}}',
    ),
  ),
  NodeFieldLabel(
    label: l10n.nodeConfigLoopItem,
    description: l10n.nodeConfigLoopItemHelp,
    child: CcTextField(controller: controllers['itemKey'], hintText: 'item'),
  ),
];

/// A notification node's own fields, over the extras-backed [controllers]
/// (`title`, `body`).
List<Widget> nodeNotificationFields(
  AppLocalizations l10n,
  Map<String, TemplateTextController> controllers,
) => [
  NodeFieldLabel(
    label: l10n.nodeConfigNotifyTitle,
    child: VariableField(
      controller: controllers['title']!,
      hintText: l10n.nodeConfigNotifyTitleHint,
    ),
  ),
  NodeFieldLabel(
    label: l10n.nodeConfigNotifyMessage,
    description: l10n.nodeConfigPromptHelp,
    child: VariableField.area(
      controller: controllers['body']!,
      minLines: 3,
      maxLines: 10,
    ),
  ),
];

/// When the node starts: on any incoming step or on all of them ([kind],
/// null for a node that has no such choice), and the key each router edge
/// in [routes] (source step id to its label and current key) must pick.
List<Widget> nodeFlowFields(
  AppLocalizations l10n, {
  required String stepId,
  required StepKind? kind,
  required ValueChanged<StepKind> onKind,
  required Map<String, (String label, String key)> routes,
  required void Function(String sourceId, String key) onRoute,
}) => [
  if (kind != null)
    NodeFieldLabel(
      label: l10n.nodeConfigStartWhen,
      child: CcSelect<StepKind>(
        options: [
          CcSelectOption(
            value: StepKind.listen,
            label: l10n.nodeConfigStartWhenAny,
          ),
          CcSelectOption(
            value: StepKind.join,
            label: l10n.nodeConfigStartWhenAll,
          ),
        ],
        value: kind,
        onChanged: onKind,
      ),
    ),
  // An edge from a router fires only when the router picks this exact key
  // (`true` from an "if file exists" node).
  for (final MapEntry(key: src, value: (label, key)) in routes.entries)
    NodeFieldLabel(
      label: l10n.nodeConfigRouteKeyFrom(label),
      child: CcTextFormField(
        key: ValueKey('routeKey_${stepId}_$src'),
        initialValue: key,
        onChanged: (v) => onRoute(src, v),
        hintText: 'true',
      ),
    ),
];

/// What happens when the node is slow or fails.
List<Widget> nodeFailureFields(
  AppLocalizations l10n, {
  required TextEditingController timeout,
  required TextEditingController retry,
  required bool continueOnFail,
  required ValueChanged<bool> onContinueOnFail,
}) => [
  NodeFieldLabel(
    label: l10n.nodeConfigTimeoutMs,
    child: CcTextField(
      controller: timeout,
      hintText: '900000',
      keyboardType: TextInputType.number,
    ),
  ),
  NodeFieldLabel(
    label: l10n.nodeConfigRetryAttempts,
    child: CcTextField(
      controller: retry,
      hintText: '3',
      keyboardType: TextInputType.number,
    ),
  ),
  NodeCheckRow(
    label: l10n.nodeConfigContinueOnFail,
    value: continueOnFail,
    onChanged: onContinueOnFail,
  ),
];

/// How the node's output merges into run state and what shape it must have.
List<Widget> nodeOutputRuleFields(
  AppLocalizations l10n, {
  required String? reducer,
  required ValueChanged<String?> onReducer,
  required TextEditingController schema,
}) => [
  NodeFieldLabel(
    label: l10n.nodeConfigReducer,
    description: l10n.nodeConfigReducerHelp,
    child: CcSelect<String>(
      options: const [
        CcSelectOption(value: 'override', label: 'override'),
        CcSelectOption(value: 'append', label: 'append'),
        CcSelectOption(value: 'mergeLists', label: 'mergeLists'),
        CcSelectOption(value: 'mergeMaps', label: 'mergeMaps'),
        CcSelectOption(value: 'sum', label: 'sum'),
      ],
      value: reducer,
      onChanged: onReducer,
    ),
  ),
  NodeFieldLabel(
    label: l10n.nodeConfigOutputSchema,
    description: l10n.nodeConfigOutputSchemaHelp,
    child: CcTextArea(controller: schema, minLines: 2, maxLines: 8),
  ),
];

/// What the node reads and writes: the keys it declares as inputs and,
/// unless [output] is null (a router writes none), the key its result is
/// stored under. What is available to read is offered where it is typed, by
/// the field's own suggestions.
List<Widget> nodeDataFields(
  AppLocalizations l10n,
  TemplateTextController inputs,
  TextEditingController? output,
) => [
  NodeFieldLabel(
    label: l10n.nodeConfigInputKeys,
    description: l10n.nodeConfigInputKeysHelp,
    child: VariableField(
      controller: inputs,
      hintText: '{{repo_local_path}}, {{pr_title}}',
    ),
  ),
  if (output != null)
    ListenableBuilder(
      listenable: output,
      builder: (context, _) => NodeFieldLabel(
        label: l10n.nodeConfigOutputKey,
        description: output.text.trim().isEmpty
            ? null
            : l10n.nodeConfigOutputKeyHelp('{{${output.text.trim()}}}'),
        child: CcTextField(controller: output, hintText: 'qa_findings'),
      ),
    ),
];

/// How many days of backups a "delete old backups" node keeps.
List<Widget> nodeRetentionFields(
  AppLocalizations l10n,
  TextEditingController days,
) => [
  ListenableBuilder(
    listenable: days,
    builder: (context, _) => NodeFieldLabel(
      label: l10n.nodeConfigBackupRetentionDays,
      description: l10n.nodeConfigBackupRetentionDaysHelp,
      child: CcTextField(
        controller: days,
        errorText: (int.tryParse(days.text.trim()) ?? 0) <= 0
            ? l10n.nodeConfigBackupRetentionDaysHelp
            : null,
        keyboardType: TextInputType.number,
      ),
    ),
  ),
];
