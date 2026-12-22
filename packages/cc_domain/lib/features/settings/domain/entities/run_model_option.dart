import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';

/// One model a workspace's runs can be started on: the lane ([adapterId])
/// and the model the lane lists, with its effort levels.
///
/// The composer's model dialog, the Agent node's model field and the
/// workspace default all pick one of these; [settingsWith] turns the pick
/// into the [RunSettings] that travel with a conversation.
class RunModelOption {
  /// Creates a [RunModelOption]. [adapterId] and [modelId] must be non-empty
  /// and [defaultEffort], when set, one of [effortLevels].
  RunModelOption({
    required this.adapterId,
    required this.adapterName,
    required this.modelId,
    required this.name,
    List<ThinkingLevel> effortLevels = const [],
    this.defaultEffort,
    this.contextWindow,
  }) : effortLevels = List.unmodifiable(effortLevels) {
    if (adapterId.trim().isEmpty) {
      throw ArgumentError.value(adapterId, 'adapterId', 'must not be empty');
    }
    if (modelId.trim().isEmpty) {
      throw ArgumentError.value(modelId, 'modelId', 'must not be empty');
    }
    final fallback = defaultEffort;
    if (fallback != null && !this.effortLevels.any((l) => l.id == fallback)) {
      throw ArgumentError.value(
        fallback,
        'defaultEffort',
        'must be one of the effort levels',
      );
    }
    final window = contextWindow;
    if (window != null && window <= 0) {
      throw ArgumentError.value(window, 'contextWindow', 'must be positive');
    }
  }

  /// The lane (adapter) the model runs on.
  final String adapterId;

  /// The lane's display name.
  final String adapterName;

  /// The model id as the lane knows it.
  final String modelId;

  /// The model's display name.
  final String name;

  /// The effort levels the model takes, lowest first; empty when it has
  /// none (the effort slider is hidden then).
  final List<ThinkingLevel> effortLevels;

  /// The level the lane uses when none is picked, or null.
  final String? defaultEffort;

  /// The model's context window in tokens, when the lane reports it.
  final int? contextWindow;

  /// `adapter/model`, the form `spawn_agent` and the retry override take.
  String get ref => '$adapterId/$modelId';

  /// Whether this option is the model [settings] names (lane and model;
  /// effort is not compared).
  bool matches(RunSettings settings) =>
      settings.adapterId == adapterId && settings.modelId == modelId;

  /// The [RunSettings] for this model at [effort]; an effort the model does
  /// not take is dropped (null).
  RunSettings settingsWith({String? effort}) => RunSettings(
    adapterId: adapterId,
    modelId: modelId,
    effort: effortLevels.any((l) => l.id == effort) ? effort : null,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RunModelOption &&
          adapterId == other.adapterId &&
          adapterName == other.adapterName &&
          modelId == other.modelId &&
          name == other.name &&
          _sameLevels(effortLevels, other.effortLevels) &&
          defaultEffort == other.defaultEffort &&
          contextWindow == other.contextWindow;

  @override
  int get hashCode => Object.hash(
    adapterId,
    adapterName,
    modelId,
    name,
    Object.hashAll(effortLevels.map((l) => l.id)),
    defaultEffort,
    contextWindow,
  );

  @override
  String toString() => 'RunModelOption($ref)';

  static bool _sameLevels(List<ThinkingLevel> a, List<ThinkingLevel> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id || a[i].label != b[i].label) {
        return false;
      }
    }
    return true;
  }
}
