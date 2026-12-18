import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/node_type_library.dart'
    show NodeType;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/call_pipeline_fields.dart';
import 'package:control_center/features/pipelines/presentation/widgets/condition_config_editor.dart';
import 'package:control_center/features/pipelines/presentation/widgets/goal_pursue_extras_section.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_agent_picker.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_fields.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_header.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_section.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_repo_scope_field.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/pipeline_variable_scope.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/template_text_controller.dart';
import 'package:control_center/features/pipelines/presentation/widgets/variables/variable_field.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Right-hand side panel for editing the selected node.
class NodeConfigEditor extends StatefulWidget {
  /// Creates a [NodeConfigEditor].
  const NodeConfigEditor({
    super.key,
    required this.step,
    required this.nodeType,
    required this.allSteps,
    required this.inputs,
    required this.workspaceAgents,
    required this.workspaceRepos,
    required this.workspaceSpaces,
    required this.callablePipelines,
    required this.onChange,
    required this.onDelete,
  });

  /// The currently selected step.
  final PipelineStepDefinition step;

  /// The library entry [step] was made from, or null when it has none. Names
  /// the panel and says what the node does.
  final NodeType? nodeType;

  /// All steps in the pipeline: they label route-key fields, and with
  /// [inputs] they decide which variables this node can read.
  final List<PipelineStepDefinition> allSteps;

  /// The inputs a manual run of the pipeline asks for.
  final List<PipelineInput> inputs;

  /// Agents in the active workspace (for the agent autocomplete).
  final List<Agent> workspaceAgents;

  /// Repos in the active workspace, for the checkout-scope selector shown on
  /// the node that OPENS a conversation.
  final List<Repo> workspaceRepos;

  /// Spaces in the active workspace an agent node can be pointed at instead
  /// of the room the run opens.
  final List<Space> workspaceSpaces;

  /// The pipelines a sub-pipeline node may run: the workspace's, without
  /// the one being edited.
  final List<PipelineDefinition> callablePipelines;

  /// Called whenever the user edits a field.
  final void Function(PipelineStepDefinition updated) onChange;

  /// Called when the user clicks the delete button.
  final VoidCallback onDelete;

  @override
  State<NodeConfigEditor> createState() => _NodeConfigEditorState();
}

class _NodeConfigEditorState extends State<NodeConfigEditor> {
  late TemplateTextController _labelCtrl;
  late TemplateTextController _promptCtrl;
  late TemplateTextController _scriptCtrl;
  late TemplateTextController _inputsCtrl;
  late TextEditingController _outputCtrl;
  late TextEditingController _timeoutCtrl;
  late TextEditingController _retryCtrl;
  late TextEditingController _teamIdCtrl;
  late TextEditingController _schemaCtrl;
  late TextEditingController _retentionDaysCtrl;

  /// The name of the conversation this node works in: the stream a space node
  /// opens, or the one an agent node writes its turn into. Kept out of [_extras]
  /// until [_emit] so a half-typed title does not round-trip through the config
  /// on every keystroke.
  late TemplateTextController _conversationTitleCtrl;

  /// The room's own name (`extras['spaceName']`), on the node that opens one.
  /// Empty falls back to the node's label — which is what every seeded pipeline
  /// relies on, so the field is left blank rather than pre-filled with it.
  late TemplateTextController _spaceNameCtrl;

  /// Text fields a body reads straight from `extras`, by extras key: the
  /// notification's `title` and `body`, the loop's `iterableKey` and
  /// `itemKey`. Built for the selected node's body only ([_textExtraKeys]).
  var _extraCtrls = <String, TemplateTextController>{};
  String? _reducer;
  String? _dispatchMode;
  bool _continueOnFail = false;

  /// Whether the space node also opens a conversation in the room
  /// (`extras['createConversation']`). Off means the room opens empty and each
  /// agent node downstream opens its own named stream.
  bool _createsConversation = false;

  /// Body-specific config (e.g. the condition predicate / switch). Edited
  /// in-place by [ConditionConfigEditor] for router nodes.
  late Map<String, dynamic> _extras;

  /// Inbound edges as `sourceStepId -> routeKey?`. One [StepTrigger] is emitted
  /// per entry; a non-null route key makes that edge conditional on an upstream
  /// router choosing it.
  late Map<String, String?> _edges;

  /// The node's checkout scope, as [NodeRepoScopeField] last emitted it: one
  /// `<repoId>` or `<repoId>@<branch>` entry per repo, empty for "every
  /// workspace repo". The field owns the picker, the branch controllers and
  /// the normalization; this is only what comes back out of it.
  late List<String> _repoIds;

  /// The room a dispatching node works in (`extras['spaceId']`): a
  /// `{{state_key}}` reference to the room an "Open conversation" node
  /// publishes, or the id of an existing space. Null when not set, which the
  /// validator refuses.
  String? _spaceId;

  /// Sections the author opened or closed, by section id.
  final _sectionOpen = <String, bool>{};

  @override
  void initState() {
    super.initState();
    _initControllers();
  }

  @override
  void didUpdateWidget(covariant NodeConfigEditor old) {
    super.didUpdateWidget(old);
    if (old.step.id != widget.step.id) {
      _disposeControllers();
      _initControllers();
    } else {
      // Canvas wiring is the source of topology; keep local route-key
      // edits aligned when an inbound edge is added or removed there.
      _edges = _edgesFromTriggers(widget.step.triggers);
    }
  }

  void _initControllers() {
    final c = widget.step.config;
    _labelCtrl = TemplateTextController(text: c.label ?? widget.step.id);
    _promptCtrl = TemplateTextController(text: c.prompt ?? '');
    _scriptCtrl = TemplateTextController(text: c.script ?? '');
    _inputsCtrl = TemplateTextController(
      text: variablesAsReferences(c.inputKeys),
    );
    _outputCtrl = TextEditingController(text: c.outputKey ?? '');
    _timeoutCtrl = TextEditingController(
      text: c.timeoutMs == null ? '' : '${c.timeoutMs}',
    );
    _retryCtrl = TextEditingController(
      text: c.retryPolicy == null ? '' : '${c.retryPolicy!.maxAttempts}',
    );
    _teamIdCtrl = TextEditingController(text: c.teamId ?? '');
    _schemaCtrl = TextEditingController(
      text: c.outputSchema == null ? '' : jsonEncode(c.outputSchema),
    );
    _retentionDaysCtrl = TextEditingController(
      text: '${c.extras['retentionDays'] ?? 30}',
    );
    _conversationTitleCtrl = TemplateTextController(
      text: c.conversationTitle ?? '',
    );
    _spaceNameCtrl = TemplateTextController(
      text: c.extras['spaceName'] is String
          ? c.extras['spaceName'] as String
          : '',
    );
    _extraCtrls = {
      for (final key in _textExtraKeys)
        key: TemplateTextController(text: _extraText(key, c.extras[key])),
    };
    _reducer = c.reducer;
    _dispatchMode = c.dispatchMode;
    _continueOnFail = c.continueOnFail;
    _createsConversation = c.createsConversation;
    _extras = Map<String, dynamic>.from(c.extras);
    _edges = _edgesFromTriggers(widget.step.triggers);
    _repoIds = c.repoIds;
    _spaceId = c.spaceId;
    for (final ctrl in _listenedControllers) {
      ctrl.addListener(_emit);
    }
  }

  /// How a text extra is shown: the loop's list, a variable, in braces.
  String _extraText(String key, Object? value) => value is! String
      ? ''
      : (key == 'iterableKey' ? variableAsReference(value) : value);

  /// The `extras` keys the selected node's body reads as plain text.
  List<String> get _textExtraKeys => switch (widget.step.bodyKey) {
    BuiltInBodyKeys.notify => const ['title', 'body'],
    BuiltInBodyKeys.forEach => const ['iterableKey', 'itemKey'],
    _ => const [],
  };

  /// Every controller whose edits are pushed straight back into the config.
  List<TextEditingController> get _listenedControllers => [
    _labelCtrl,
    _promptCtrl,
    _scriptCtrl,
    _inputsCtrl,
    _outputCtrl,
    _timeoutCtrl,
    _retryCtrl,
    _teamIdCtrl,
    _retentionDaysCtrl,
    _schemaCtrl,
    _conversationTitleCtrl,
    _spaceNameCtrl,
    ..._extraCtrls.values,
  ];

  void _disposeControllers() {
    for (final ctrl in _listenedControllers) {
      ctrl.removeListener(_emit);
      ctrl.dispose();
    }
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  /// Whether this node is the one that OPENS a conversation for the run. Only
  /// there do the repo scope and the conversation toggle mean anything: an
  /// agent node joins a room somebody else opened.
  bool get _opensConversation =>
      widget.step.bodyKey == BuiltInBodyKeys.createSpace;

  /// Whether this node dispatches agents INTO a room somebody else opened, and
  /// so names the stream its turn is written to (`extras['conversationTitle']`).
  ///
  /// Without a name the step writes into the space's standing conversation, so
  /// a fan-out of steps interleaves every agent's turn into one thread. That
  /// makes the title part of the node's configuration, not an internal detail.
  bool get _namesAStream => const {
    BuiltInBodyKeys.promptAgent,
    BuiltInBodyKeys.teamDispatch,
    BuiltInBodyKeys.forEach,
    BuiltInBodyKeys.humanGate,
    kGoalPursueBodyKey,
  }.contains(widget.step.bodyKey);

  void _emit({String? agentId, Map<String, dynamic>? extras}) {
    _extras = extras ?? _extras;
    final title = _conversationTitleCtrl.text.trim();
    // The conversation TOGGLE lives on the space node only. Its title is shared
    // vocabulary: on a space node it names the stream the node opens, on an
    // agent node the stream it writes into — and a node that is neither must
    // not have either key written by a control it never shows.
    if (widget.step.bodyKey == BuiltInBodyKeys.createSpace) {
      if (_createsConversation) {
        _extras['createConversation'] = true;
      } else {
        _extras.remove('createConversation');
      }
      if (_createsConversation && title.isNotEmpty) {
        _extras['conversationTitle'] = title;
      } else {
        _extras.remove('conversationTitle');
      }
      final spaceName = _spaceNameCtrl.text.trim();
      if (spaceName.isNotEmpty) {
        _extras['spaceName'] = spaceName;
      } else {
        _extras.remove('spaceName');
      }
    } else if (_namesAStream) {
      if (_spaceId case final String room) {
        _extras['spaceId'] = room;
      } else {
        _extras.remove('spaceId');
      }
      if (title.isNotEmpty) {
        _extras['conversationTitle'] = title;
      } else {
        _extras.remove('conversationTitle');
      }
    }
    for (final MapEntry(:key, value: ctrl) in _extraCtrls.entries) {
      if (ctrl.text.trim().isEmpty) {
        _extras.remove(key);
      } else {
        _extras[key] = key == 'iterableKey'
            ? variableAsKey(ctrl.text)
            : ctrl.text;
      }
    }
    if (widget.step.bodyKey == BuiltInBodyKeys.deleteOldBackups) {
      final days = int.tryParse(_retentionDaysCtrl.text.trim());
      if (days != null && days > 0) {
        _extras['retentionDays'] = days;
      }
    }
    final cleanInputs = variablesAsKeys(_inputsCtrl.text);
    final timeoutMs = int.tryParse(_timeoutCtrl.text.trim());
    final maxAttempts = int.tryParse(_retryCtrl.text.trim());
    // Parse the output-schema JSON leniently; keep the prior value if invalid
    // so a half-typed schema doesn't wipe the field.
    Map<String, dynamic>? outputSchema = widget.step.config.outputSchema;
    final schemaText = _schemaCtrl.text.trim();
    if (schemaText.isEmpty) {
      outputSchema = null;
    } else {
      try {
        final decoded = jsonDecode(schemaText);
        if (decoded is Map<String, dynamic>) {
          outputSchema = decoded;
        }
      } on FormatException {
        // keep previous value
      }
    }
    widget.onChange(
      PipelineStepDefinition(
        id: widget.step.id,
        kind: widget.step.kind,
        bodyKey: widget.step.bodyKey,
        triggers: _buildTriggers(),
        waitForStepIds: widget.step.kind == StepKind.join
            ? _buildTriggers()
                  .expand((t) => t.sourceStepIds)
                  .toList(growable: false)
            : const [],
        x: widget.step.x,
        y: widget.step.y,
        config: PipelineNodeConfig(
          label: _labelCtrl.text.trim().isEmpty ? null : _labelCtrl.text.trim(),
          prompt: _promptCtrl.text.isEmpty ? null : _promptCtrl.text,
          script: _scriptCtrl.text.isEmpty ? null : _scriptCtrl.text,
          agentId: agentId ?? widget.step.config.agentId,
          inputKeys: cleanInputs,
          repoIds: _repoIds,
          outputKey: _outputCtrl.text.trim().isEmpty
              ? null
              : _outputCtrl.text.trim(),
          outputSchema: outputSchema,
          reducer: _reducer,
          retryPolicy: maxAttempts == null
              ? null
              : StepRetryPolicy(maxAttempts: maxAttempts),
          continueOnFail: _continueOnFail,
          timeoutMs: timeoutMs,
          teamId: _teamIdCtrl.text.trim().isEmpty
              ? null
              : _teamIdCtrl.text.trim(),
          dispatchMode: _dispatchMode,
          extras: _extras,
        ),
      ),
    );
  }

  void _updateKind(StepKind kind) {
    widget.onChange(
      PipelineStepDefinition(
        id: widget.step.id,
        kind: kind,
        bodyKey: widget.step.bodyKey,
        triggers: _buildTriggers(),
        waitForStepIds: kind == StepKind.join
            ? _buildTriggers()
                  .expand((t) => t.sourceStepIds)
                  .toList(growable: false)
            : const [],
        x: widget.step.x,
        y: widget.step.y,
        config: widget.step.config,
      ),
    );
  }

  /// Flattens the step's triggers into the editable `sourceId -> routeKey` map.
  Map<String, String?> _edgesFromTriggers(List<StepTrigger> triggers) {
    final edges = <String, String?>{};
    for (final t in triggers) {
      for (final src in t.sourceStepIds) {
        edges[src] = t.routeKey;
      }
    }
    return edges;
  }

  /// Emits one [StepTrigger] per inbound edge, carrying its (optional) route
  /// key. Topology comes from the canvas; this only preserves route keys.
  List<StepTrigger> _buildTriggers() {
    return [
      for (final e in _edges.entries)
        StepTrigger(
          sourceStepIds: [e.key],
          routeKey: (e.value == null || e.value!.isEmpty) ? null : e.value,
        ),
    ];
  }

  void _setRouteKey(String sourceId, String value) {
    _edges[sourceId] = value.trim().isEmpty ? null : value.trim();
    _emit();
  }

  /// Whether section [id] is open: the author's last toggle, else its
  /// default. Kept across node selections, so a section opened on one node is
  /// still open on the next.
  bool _isOpen(String id, {required bool byDefault}) =>
      _sectionOpen[id] ?? byDefault;

  Widget _section(
    String id,
    String title,
    List<Widget> children, {
    bool openByDefault = true,
    int setCount = 0,
  }) {
    final open = _isOpen(id, byDefault: openByDefault);
    return NodeConfigSection(
      id: id,
      title: title,
      expanded: open,
      summary: setCount > 0
          ? AppLocalizations.of(context).nodeSectionSetCount(setCount)
          : null,
      onToggle: () => setState(() => _sectionOpen[id] = !open),
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) => PipelineVariableScope.forNode(
    context,
    steps: widget.allSteps,
    inputs: widget.inputs,
    stepId: widget.step.id,
    child: Builder(builder: _panel),
  );

  Widget _panel(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ds = context.designSystem ?? DesignSystemTokens.light();
    final byId = {for (final s in widget.allSteps) s.id: s};
    final bodyKey = widget.step.bodyKey;
    final kind = widget.step.kind;
    final isGoal = bodyKey == kGoalPursueBodyKey;
    // Every body that dispatches one agent with a prompt: the loop runs it
    // per item, the gate asks it to approve.
    final usesAgent = const {
      BuiltInBodyKeys.promptAgent,
      BuiltInBodyKeys.forEach,
      BuiltInBodyKeys.humanGate,
      kGoalPursueBodyKey,
    }.contains(bodyKey);
    final isLoop = bodyKey == BuiltInBodyKeys.forEach;
    final prompt = NodeFieldLabel(
      label: isGoal ? l10n.nodeConfigObjective : l10n.nodeConfigPrompt,
      description: l10n.nodeConfigPromptHelp,
      child: VariableField.area(
        controller: _promptCtrl,
        minLines: 4,
        maxLines: 14,
      ),
    );
    final isCondition = bodyKey == BuiltInBodyKeys.condition;
    final isTeam = bodyKey == BuiltInBodyKeys.teamDispatch;
    final routerEdges = [
      for (final src in _edges.keys)
        if (byId[src]?.kind == StepKind.router) src,
    ];
    final choosesStart = kind == StepKind.listen || kind == StepKind.join;

    // The stream this node's agent writes into. It sits with the agent (or
    // the team) when the node has one, and in a section of its own when not.
    final room = NodeRoomField(
      key: ValueKey('room-${widget.step.id}'),
      steps: widget.allSteps,
      spaces: widget.workspaceSpaces,
      value: _spaceId,
      onChanged: (v) {
        setState(() => _spaceId = v);
        _emit();
      },
    );
    final streamName = NodeFieldLabel(
      label: l10n.nodeConfigStreamTitle,
      description: l10n.nodeConfigStreamTitleHelp,
      child: CcTextField(
        controller: _conversationTitleCtrl,
        hintText: l10n.nodeConfigConversationTitleHint,
      ),
    );

    return ColoredBox(
      color: ds.bgPrimary,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          NodeConfigHeader(
            key: ValueKey('header-${widget.step.id}'),
            title: widget.nodeType?.displayName ?? l10n.nodeConfigTitle,
            stepId: widget.step.id,
            description: widget.nodeType?.description,
            onDelete: widget.onDelete,
          ),
          _section('general', l10n.general, [
            NodeFieldLabel(
              label: l10n.name,
              child: VariableField(controller: _labelCtrl),
            ),
          ]),
          if (usesAgent)
            _section('task', l10n.nodeSectionTask, [
              NodeFieldLabel(
                label: l10n.nodeConfigAgent,
                child: NodeAgentPicker(
                  // Re-seed the field when the selected node (and thus its
                  // staged agent) changes.
                  key: ValueKey('agent-${widget.step.id}'),
                  agents: {
                    for (final a in widget.workspaceAgents)
                      '${a.name} · ${a.title}': a.id,
                  },
                  selectedAgentId: widget.step.config.agentId,
                  hint: l10n.nodeConfigAgentHint,
                  onSelected: (id) => _emit(agentId: id),
                ),
              ),
              prompt,
              room,
              streamName,
            ]),
          if (isGoal)
            _section('goal', l10n.nodeSectionGoal, [
              GoalPursueExtrasSection(
                key: ValueKey('goal-${widget.step.id}'),
                extras: _extras,
                agentId: widget.step.config.agentId,
                objective: widget.step.config.prompt,
                onChanged: (extras) => _emit(extras: extras),
              ),
            ]),
          if (bodyKey == BuiltInBodyKeys.bashScript)
            _section('script', l10n.codeExecutionScript, [
              NodeFieldLabel(
                label: l10n.nodeConfigScript,
                description: l10n.nodeConfigScriptHelp,
                child: VariableField.area(
                  controller: _scriptCtrl,
                  minLines: 4,
                  maxLines: 18,
                ),
              ),
            ]),
          if (_opensConversation)
            _section(
              'space',
              l10n.spaceLabel,
              nodeSpaceFields(
                l10n,
                stepId: widget.step.id,
                name: _spaceNameCtrl,
                conversationTitle: _conversationTitleCtrl,
                configuredRepos: widget.step.config.repoIds,
                workspaceRepos: widget.workspaceRepos,
                onRepos: (ids) {
                  _repoIds = ids;
                  _emit();
                },
                createsConversation: _createsConversation,
                onCreatesConversation: (v) {
                  setState(() => _createsConversation = v);
                  _emit();
                },
              ),
            ),
          if (isCondition)
            _section('condition', l10n.conditionSectionTitle, [
              ConditionConfigEditor(
                extras: _extras,
                onChanged: (extras) {
                  _extras = extras;
                  _emit();
                },
              ),
            ]),
          if (isTeam)
            _section('team', l10n.team, [
              NodeFieldLabel(
                label: l10n.nodeConfigTeamId,
                child: CcTextField(controller: _teamIdCtrl),
              ),
              NodeFieldLabel(
                label: l10n.nodeConfigDispatchMode,
                child: CcSelect<String>(
                  options: const [
                    CcSelectOption(value: 'allParallel', label: 'allParallel'),
                    CcSelectOption(value: 'manager', label: 'manager'),
                  ],
                  value: _dispatchMode,
                  onChanged: (v) {
                    setState(() => _dispatchMode = v);
                    _emit();
                  },
                ),
              ),
              prompt,
              room,
              streamName,
            ]),
          if (isLoop)
            _section(
              'loop',
              l10n.nodeSectionLoop,
              nodeLoopFields(l10n, _extraCtrls),
            ),
          if (bodyKey == BuiltInBodyKeys.callFlow)
            _section('subPipeline', l10n.nodeSectionSubPipeline, [
              CallPipelineFields(
                key: ValueKey('call-${widget.step.id}'),
                extras: _extras,
                pipelines: widget.callablePipelines,
                onChanged: (extras) => _emit(extras: extras),
              ),
            ]),
          if (bodyKey == BuiltInBodyKeys.notify)
            _section(
              'notification',
              l10n.nodeSectionNotification,
              nodeNotificationFields(l10n, _extraCtrls),
            ),
          if (bodyKey == BuiltInBodyKeys.deleteOldBackups)
            _section(
              'retention',
              l10n.nodeSectionRetention,
              nodeRetentionFields(l10n, _retentionDaysCtrl),
            ),
          _section(
            'data',
            l10n.nodeSectionData,
            // A router's result is the branch it picks, not a state key.
            nodeDataFields(l10n, _inputsCtrl, isCondition ? null : _outputCtrl),
          ),
          if (choosesStart || routerEdges.isNotEmpty)
            _section(
              'flow',
              l10n.nodeSectionFlow,
              nodeFlowFields(
                l10n,
                stepId: widget.step.id,
                kind: choosesStart ? kind : null,
                onKind: _updateKind,
                routes: {
                  for (final src in routerEdges)
                    src: (byId[src]?.config.label ?? src, _edges[src] ?? ''),
                },
                onRoute: _setRouteKey,
              ),
              // Open when it already holds a decision the author made.
              openByDefault: routerEdges.isNotEmpty || kind == StepKind.join,
            ),
          _section(
            'failure',
            l10n.nodeSectionFailure,
            nodeFailureFields(
              l10n,
              timeout: _timeoutCtrl,
              retry: _retryCtrl,
              continueOnFail: _continueOnFail,
              onContinueOnFail: (v) {
                setState(() => _continueOnFail = v);
                _emit();
              },
            ),
            openByDefault: false,
            setCount:
                (_timeoutCtrl.text.trim().isEmpty ? 0 : 1) +
                (_retryCtrl.text.trim().isEmpty ? 0 : 1) +
                (_continueOnFail ? 1 : 0),
          ),
          // A router writes no output key, so there is nothing to merge or
          // validate.
          if (!isCondition)
            _section(
              'outputRules',
              l10n.nodeSectionOutputRules,
              nodeOutputRuleFields(
                l10n,
                reducer: _reducer,
                onReducer: (v) {
                  setState(() => _reducer = v);
                  _emit();
                },
                schema: _schemaCtrl,
              ),
              openByDefault: false,
              setCount:
                  (_reducer == null ? 0 : 1) +
                  (_schemaCtrl.text.trim().isEmpty ? 0 : 1),
            ),
        ],
      ),
    );
  }
}
