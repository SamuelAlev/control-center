import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_variables.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart'
    show kPipelineStartEventTypeKey;
import 'package:cc_domain/features/pipelines/domain/services/pipeline_trigger_variables.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_variable.dart';

/// What one step of a pipeline can read, worked out from the graph alone.
///
/// A run keeps one flat map of state and one trigger payload, and a
/// `{{key}}` reads the first of them that has the key. So "what is available
/// here" is: what every run has, what the triggers leading here send, what a
/// person fills in for a manual run, and what the steps that run before this
/// one write. Nothing here is executed; the answer is the same in the editor,
/// in the validator and for an agent authoring a pipeline.
class PipelineVariableCatalog {
  /// Creates a catalog over a graph's [steps] and its declared run [inputs].
  PipelineVariableCatalog({required this.steps, this.inputs = const []})
    : _byId = {for (final s in steps) s.id: s};

  /// Creates a catalog over [definition].
  PipelineVariableCatalog.of(PipelineDefinition definition)
    : this(steps: definition.steps, inputs: definition.inputs);

  /// The steps of the graph read.
  final List<PipelineStepDefinition> steps;

  /// The inputs a manual run of it asks for.
  final List<PipelineInput> inputs;

  final Map<String, PipelineStepDefinition> _byId;
  final Map<String, PipelineStepVariables> _cache = {};

  /// The variables the step [stepId] can read. Empty for an unknown step.
  PipelineStepVariables forStep(String stepId) =>
      _cache.putIfAbsent(stepId, () => _build(stepId));

  /// The steps that run before [stepId], nearest first.
  List<PipelineStepDefinition> upstreamOf(String stepId) {
    final seen = <String>{stepId};
    final order = <PipelineStepDefinition>[];
    var frontier = [stepId];
    while (frontier.isNotEmpty) {
      final next = <String>[];
      for (final id in frontier) {
        final step = _byId[id];
        if (step == null) {
          continue;
        }
        final sources = [
          for (final t in step.triggers) ...t.sourceStepIds,
          ...step.waitForStepIds,
        ];
        for (final src in sources) {
          final source = _byId[src];
          if (source != null && seen.add(src)) {
            order.add(source);
            next.add(src);
          }
        }
      }
      frontier = next;
    }
    return order;
  }

  PipelineStepVariables _build(String stepId) {
    final step = _byId[stepId];
    if (step == null) {
      return const PipelineStepVariables._({}, {}, openPayload: false);
    }
    final upstream = upstreamOf(stepId);
    // Lowest precedence first; a later source replaces an earlier one, the
    // way a run resolves a key: state, then the run's own ids, then payload.
    final vars = <String, PipelineVariable>{};

    final triggers = upstream.where((s) => s.kind == StepKind.trigger).toList();
    var open = false;
    var manual = false;
    final sentBy = <String, List<String>>{};
    final specs = <String, PipelineVariableSpec>{};
    final optionalSomewhere = <String>{};
    for (final trigger in triggers) {
      final eventType = trigger.config.extras[kPipelineStartEventTypeKey];
      final known = kPipelineTriggerVariables[eventType];
      if (eventType is! String || known == null) {
        open = true;
        continue;
      }
      manual = manual || eventType == PipelineTrigger.manualEventType;
      for (final spec in known) {
        sentBy.putIfAbsent(spec.key, () => []).add(eventType);
        specs.putIfAbsent(spec.key, () => spec);
        if (spec.optional) {
          optionalSomewhere.add(spec.key);
        }
      }
    }
    for (final MapEntry(:key, value: events) in sentBy.entries) {
      vars[key] = _fromSpec(
        specs[key]!,
        PipelineVariableSource.trigger,
        sourceId: events.first,
        mayBeMissing:
            events.length < triggers.length || optionalSomewhere.contains(key),
      );
    }
    // Last of the payload: it is the one key every trigger shares.
    if (triggers.isNotEmpty) {
      vars[kRequestedByVariable.key] = _fromSpec(
        kRequestedByVariable,
        PipelineVariableSource.trigger,
      );
    }
    if (manual || open) {
      for (final input in inputs) {
        for (final v in _inputVariables(
          input,
          onlyStart: triggers.length == 1,
        )) {
          vars[v.key] = v;
        }
      }
    }
    for (final spec in kRunVariables) {
      vars[spec.key] = _fromSpec(spec, PipelineVariableSource.run);
    }
    // Farthest first, so the nearest writer of a key is the one named.
    for (final source in upstream.reversed) {
      for (final v in writesOf(source)) {
        vars[v.key] = v;
      }
    }
    if (step.bodyKey == BuiltInBodyKeys.forEach) {
      final raw = step.config.extras['itemKey'];
      final itemKey = raw is String && raw.trim().isNotEmpty
          ? raw.trim()
          : 'item';
      vars[itemKey] = PipelineVariable(
        key: itemKey,
        source: PipelineVariableSource.loop,
        type: PipelineVariableType.any,
        description:
            'The item this loop is working on. It exists only in this '
            "step's prompt.",
        sourceId: step.id,
        sourceLabel: step.config.label,
      );
    }

    final elsewhere = <String, PipelineVariable>{};
    final upstreamIds = {for (final s in upstream) s.id};
    for (final other in steps) {
      if (other.id == stepId || upstreamIds.contains(other.id)) {
        continue;
      }
      for (final v in writesOf(other)) {
        if (!vars.containsKey(v.key)) {
          elsewhere.putIfAbsent(v.key, () => v);
        }
      }
    }
    return PipelineStepVariables._(
      vars,
      elsewhere,
      openPayload: open,
      own: {for (final v in writesOf(step)) v.key},
    );
  }

  /// What [step] writes into run state: its output key, then the keys its
  /// body writes under names of its own.
  static List<PipelineVariable> writesOf(PipelineStepDefinition step) {
    final out = <PipelineVariable>[];
    final gate = step.config.runWhen;
    final outputKey = pipelineStepOutputKey(step);
    final output = pipelineBodyOutput(step);
    if (outputKey != null && !_ignoresOutputKey.contains(step.bodyKey)) {
      out.add(
        PipelineVariable(
          key: outputKey,
          source: PipelineVariableSource.step,
          type: output?.type ?? PipelineVariableType.any,
          description: output?.description,
          sourceId: step.id,
          sourceLabel: step.config.label,
          mayBeMissing: gate != null && gate.skippedOutput == null,
        ),
      );
    }
    for (final spec in pipelineBodyFixedWrites(step)) {
      if (spec.key == outputKey) {
        continue;
      }
      out.add(
        _fromSpec(
          spec,
          PipelineVariableSource.step,
          sourceId: step.id,
          sourceLabel: step.config.label,
          mayBeMissing: spec.optional || gate != null,
        ),
      );
    }
    return out;
  }

  static List<PipelineVariable> _inputVariables(
    PipelineInput input, {
    required bool onlyStart,
  }) {
    if (input.type == PipelineInputType.repo) {
      return [
        for (final spec in kRepoInputVariables)
          _fromSpec(
            spec,
            PipelineVariableSource.input,
            sourceId: input.key,
            sourceLabel: input.label,
            mayBeMissing: spec.optional || !input.required || !onlyStart,
          ),
      ];
    }
    return [
      PipelineVariable(
        key: input.key,
        source: PipelineVariableSource.input,
        type: switch (input.type) {
          PipelineInputType.number => PipelineVariableType.number,
          PipelineInputType.boolean => PipelineVariableType.boolean,
          _ => PipelineVariableType.text,
        },
        description: input.helpText,
        sourceId: input.key,
        sourceLabel: input.label,
        mayBeMissing:
            !onlyStart ||
            (!input.required &&
                input.defaultValue == null &&
                input.type != PipelineInputType.boolean),
      ),
    ];
  }

  static PipelineVariable _fromSpec(
    PipelineVariableSpec spec,
    PipelineVariableSource source, {
    String? sourceId,
    String? sourceLabel,
    bool? mayBeMissing,
  }) => PipelineVariable(
    key: spec.key,
    source: source,
    type: spec.type,
    description: spec.description,
    sourceId: sourceId,
    sourceLabel: sourceLabel,
    mayBeMissing: mayBeMissing ?? spec.optional,
  );
}

/// Bodies that write under names of their own and never read the output key.
const Set<String> _ignoresOutputKey = {
  BuiltInBodyKeys.trigger,
  BuiltInBodyKeys.condition,
  BuiltInBodyKeys.notify,
  BuiltInBodyKeys.messagingPostSpace,
  BuiltInBodyKeys.prReviewComment,
};

/// The variables one step can read.
class PipelineStepVariables {
  const PipelineStepVariables._(
    this._known,
    this._elsewhere, {
    required this.openPayload,
    this.own = const {},
  });

  /// Nothing available: a step outside any graph.
  static const PipelineStepVariables none = PipelineStepVariables._(
    {},
    {},
    openPayload: false,
  );

  final Map<String, PipelineVariable> _known;
  final Map<String, PipelineVariable> _elsewhere;

  /// The keys this step itself writes.
  final Set<String> own;

  /// Whether a trigger leading here sends a payload this catalog cannot list
  /// (an event without a table, a trigger step not yet bound to a kind). A
  /// key [resolve] does not find may then still arrive.
  final bool openPayload;

  /// Every variable the step can read, nearest step outputs first, then run
  /// inputs, trigger payload and what every run has.
  List<PipelineVariable> get all {
    final list = _known.values.toList();
    Iterable<PipelineVariable> from(PipelineVariableSource source) =>
        list.where((v) => v.source == source);
    return [
      ...from(PipelineVariableSource.loop),
      // Steps were added farthest first; show the nearest first.
      ...from(PipelineVariableSource.step).toList().reversed,
      ...from(PipelineVariableSource.input),
      ...from(PipelineVariableSource.trigger),
      ...from(PipelineVariableSource.run),
    ];
  }

  /// The variable a reference to [ref] reads, or null when nothing listed
  /// provides it. [ref] is what sits between the braces: `key`,
  /// `$state.key` or `$trigger.key`.
  PipelineVariable? resolve(String ref) {
    if (ref.startsWith(r'$trigger.')) {
      final v = _known[ref.substring(9)];
      return v != null &&
              (v.source == PipelineVariableSource.trigger ||
                  v.source == PipelineVariableSource.input)
          ? v
          : null;
    }
    if (ref.startsWith(r'$state.')) {
      final v = _known[ref.substring(7)];
      return v != null && v.source == PipelineVariableSource.step ? v : null;
    }
    return _known[ref];
  }

  /// A step that writes [ref]'s key but does not run before this one, or
  /// null. The usual cause of a reference that reads nothing: the writer is
  /// on another branch, or downstream.
  PipelineVariable? writtenElsewhere(String ref) =>
      ref.startsWith(r'$trigger.') ? null : _elsewhere[_bare(ref)];

  /// Whether this step itself writes [ref]'s key (a reducer reading its own
  /// earlier value, a retry).
  bool writesItself(String ref) => own.contains(_bare(ref));

  static String _bare(String ref) =>
      ref.startsWith(r'$state.') ? ref.substring(7) : ref;
}
