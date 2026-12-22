import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/model_routing/domain/services/model_catalog.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_domain/features/settings/domain/services/harness_thinking_levels.dart';
import 'package:cc_harness/provider.dart' show HarnessModelInfo;
import 'package:cc_infra/src/detection/acp_models_service.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';

/// One model a workspace's runs may use, on the lane ([adapterId]) that runs
/// it, with the effort levels it accepts.
class AvailableRunModel {
  /// Creates an [AvailableRunModel].
  const AvailableRunModel({required this.adapterId, required this.model});

  /// The lane (adapter) the model runs on.
  final String adapterId;

  /// The model: id, name, context window and effort levels.
  final AcpModel model;

  /// `adapter/model`, the form the model list prints and `spawn_agent`
  /// takes.
  String get ref => '$adapterId/${model.id}';
}

/// The live models of the built-in harness's connected providers, and
/// whether a connected provider did not answer with nothing of it
/// remembered (`unanswered`).
typedef HarnessLaneListing = ({List<HarnessModelInfo> models, bool unanswered});

/// The built-in harness's [HarnessLaneListing] for a workspace
/// (`providers.listModels`); [fresh] asks every provider now instead of
/// answering a remembered listing.
typedef HarnessModelLister =
    Future<HarnessLaneListing> Function(String workspaceId, {bool fresh});

/// A CLI lane's [RunLaneModels] (`AcpModelsService.runLane`): [wait] false
/// answers "unknown" rather than waiting for a first read of the CLI,
/// [fresh] reads it again now.
typedef RunLaneLister =
    Future<RunLaneModels> Function(String adapterId, {bool wait, bool fresh});

/// Where an installed `binary` is, or null when this server has none
/// (`resolveBinaryPath`).
typedef RunnerBinaryResolver = Future<String?> Function(String binary);

/// What [RunModelCatalog.listing] answers: the models runs may use, and the
/// lanes whose list could not be read now ([failedLanes]), which are not
/// the same as lanes that offer nothing.
class RunModelListing {
  /// Creates a [RunModelListing].
  const RunModelListing({required this.models, required this.failedLanes});

  /// Every model runs may use, lane by lane; a failed lane's stand-in list
  /// (Claude Code's family aliases) included, for picking.
  final List<AvailableRunModel> models;

  /// The lanes whose list failed: whether they could run is unknown.
  final List<Adapter> failedLanes;
}

/// What one lane answers: its models (null: its CLI is not installed here,
/// nothing on it can run) and whether they are the lane's own list
/// (`known`; false: a list that could not be read, the lane is unknown).
typedef _LaneAnswer = ({List<AcpModel>? models, bool known});

/// The models a workspace's runs may use, lane by lane, in the order of
/// [predefinedAdapters]: the built-in harness's live provider models (effort
/// levels from the models.dev catalog, [harnessThinkingLevels]) and every
/// other lane's own list ([RunLaneLister]). A lane that runs a CLI offers
/// nothing while its binary is not installed on this server (it cannot
/// run); a lane whose list fails or is not known is named
/// ([RunModelListing.failedLanes]) and judges nothing: settings on it are
/// accepted, and the run itself refuses what it cannot run.
///
/// The one answer for the model list a run reads (`list_models`), the check
/// `spawn_agent` and dispatch make before starting a model
/// ([isAvailable]), the check of sends and wakes ([mayRun]), the composer's
/// picker and the default a new workspace starts on ([firstUsable]).
class RunModelCatalog {
  /// Creates a [RunModelCatalog].
  RunModelCatalog({
    required this._harnessModels,
    required this._laneModels,
    required this._catalog,
    required this._settings,
    required this._resolveBinary,
    List<Adapter>? adapters,
    DateTime Function()? clock,
  }) : _adapters = adapters ?? predefinedAdapters,
       _clock = clock ?? DateTime.now;

  final HarnessModelLister _harnessModels;
  final RunLaneLister _laneModels;
  final Future<ModelCatalog> Function() _catalog;
  final WorkspaceSettingsRepository _settings;
  final RunnerBinaryResolver _resolveBinary;
  final List<Adapter> _adapters;
  final DateTime Function() _clock;

  /// How long an answer of [_installed] stands.
  static const Duration _installedFor = Duration(seconds: 30);
  final Map<String, ({bool found, DateTime at})> _installedAt = {};

  /// The shortest gap between the end of a forced relist ([listing] with
  /// `refresh`) and the next: one inside it, or one asked while a forced
  /// relist is still reading, answers from what that one read (it waits for
  /// it first). The caches are the server's, so the floor is too: one
  /// forced read at a time, however many members and clients ask.
  static const Duration refreshFloor = Duration(seconds: 2);
  DateTime? _forcedAt;
  Future<void>? _forcing;

  /// Every model [workspaceId]'s runs may use.
  Future<List<AvailableRunModel>> list(String workspaceId) async =>
      (await listing(workspaceId)).models;

  /// Every model [workspaceId]'s runs may use, and the lanes whose list
  /// failed (`runModels.list`). [refresh] reads every lane again now: the
  /// harness's providers, whether each CLI is installed, a CLI's own list
  /// (at most once per [refreshFloor]).
  Future<RunModelListing> listing(
    String workspaceId, {
    bool refresh = false,
  }) async {
    if (refresh) {
      final forcing = _forcing;
      final forcedAt = _forcedAt;
      if (forcing != null) {
        await forcing;
      } else if (forcedAt == null ||
          _clock().difference(forcedAt) >= refreshFloor) {
        final read = _read(workspaceId, fresh: true);
        final done = read.then<void>((_) {}, onError: (_) {});
        _forcing = done;
        try {
          return await read;
        } finally {
          _forcing = null;
          _forcedAt = _clock();
        }
      }
    }
    return _read(workspaceId, fresh: false);
  }

  /// Every lane's answer for [workspaceId], each read anew when [fresh].
  Future<RunModelListing> _read(
    String workspaceId, {
    required bool fresh,
  }) async {
    final models = <AvailableRunModel>[];
    final failed = <Adapter>[];
    for (final adapter in _adapters) {
      try {
        final answer = await _lane(workspaceId, adapter, fresh: fresh);
        for (final model in answer.models ?? const <AcpModel>[]) {
          models.add(AvailableRunModel(adapterId: adapter.id, model: model));
        }
        if (!answer.known) {
          failed.add(adapter);
        }
      } on Object catch (e) {
        CcInfraLog.warning(
          'run models: the ${adapter.id} model list failed for '
          '$workspaceId: $e',
        );
        failed.add(adapter);
      }
    }
    return RunModelListing(models: models, failedLanes: failed);
  }

  /// [adapter]'s answer for [workspaceId] ([_LaneAnswer]). Throws when the
  /// list cannot be read now: the lane's own failure, or a harness whose
  /// connected providers listed nothing because none answered. [wait]
  /// false does not wait for a CLI's first read.
  Future<_LaneAnswer> _lane(
    String workspaceId,
    Adapter adapter, {
    bool wait = true,
    bool fresh = false,
  }) async {
    if (adapter.transport != AdapterTransport.harness) {
      if (!await _installed(adapter, fresh: fresh)) {
        return (models: null, known: true);
      }
      final lane = await _laneModels(adapter.id, wait: wait, fresh: fresh);
      return (models: lane.models, known: lane.known);
    }
    final live = await _harnessModels(workspaceId, fresh: fresh);
    if (live.models.isEmpty && live.unanswered) {
      throw StateError('no connected provider answered');
    }
    if (live.models.isEmpty) {
      return (models: const <AcpModel>[], known: true);
    }
    final catalog = await _catalog();
    return (
      models: [
        for (final info in live.models)
          if (info.id.isNotEmpty) _harnessModel(info, catalog),
      ],
      known: true,
    );
  }

  /// Whether [adapter]'s CLI resolves on this server, asked at most every
  /// [_installedFor] unless [fresh].
  Future<bool> _installed(Adapter adapter, {bool fresh = false}) async {
    final now = _clock();
    final known = _installedAt[adapter.cliName];
    if (!fresh && known != null && now.difference(known.at) < _installedFor) {
      return known.found;
    }
    final found = await _resolveBinary(adapter.cliName) != null;
    _installedAt[adapter.cliName] = (found: found, at: now);
    return found;
  }

  /// The usable model [ref] (`adapter/model`) names, or null.
  Future<AvailableRunModel?> find(String workspaceId, String ref) async {
    final parts = splitModelRef(ref);
    if (parts == null) {
      return null;
    }
    for (final model in await list(workspaceId)) {
      if (model.adapterId == parts.adapterId &&
          model.model.id == parts.modelId) {
        return model;
      }
    }
    return null;
  }

  /// Whether [settings] names a usable model of [workspaceId] and an effort
  /// that model accepts (none, for a model without effort levels, is always
  /// accepted). A lane whose list failed or is not known (a CLI whose
  /// probe failed or has not answered yet) accepts any settings on it: its
  /// list is unknown, and the run refuses what it cannot run.
  /// Settings whose model or effort is not a value a run takes
  /// ([RunSettings.isRunnable]) are never available.
  Future<bool> isAvailable(String workspaceId, RunSettings settings) async {
    final adapter = _adapterOf(settings);
    if (adapter == null || !settings.isRunnable) {
      return false;
    }
    final answer = await _judged(workspaceId, adapter);
    return answer == null || _lists(answer, settings);
  }

  /// Whether [settings]' lane is known now and itself lists the model at
  /// that effort: what a member's pick must be to become a workspace's
  /// first default (`WorkspaceDefaultRunSettings.adoptPick`). A lane whose
  /// list failed or is not known yet lists nothing here, though
  /// [isAvailable] accepts any settings on it.
  Future<bool> isListed(String workspaceId, RunSettings settings) async {
    final adapter = _adapterOf(settings);
    if (adapter == null || !settings.isRunnable) {
      return false;
    }
    final answer = await _judged(workspaceId, adapter);
    return answer != null && _lists(answer, settings);
  }

  static bool _lists(_LaneAnswer answer, RunSettings settings) {
    final model = answer.models
        ?.where((m) => m.id == settings.modelId)
        .firstOrNull;
    return model != null && _takesEffort(model, settings.effort);
  }

  /// Whether a run on [settings] may start in [workspaceId]: false for a
  /// lane this server does not have or whose CLI is not installed here, and
  /// for a model (or an effort) a lane that lists models does not offer. A
  /// lane whose list is empty, failed or not known is not judged, and
  /// neither is a built-in harness model (`provider/model`) of a provider
  /// that listed nothing (it is not answering now): the run itself refuses
  /// what its lane cannot run, and a passing provider outage must not
  /// refuse every message. Settings whose model or effort is not a value a
  /// run takes ([RunSettings.isRunnable]) never run, on any lane. Sends,
  /// retries and wakes all ask this, so they agree.
  Future<bool> mayRun(String workspaceId, RunSettings settings) async {
    final adapter = _adapterOf(settings);
    if (adapter == null || !settings.isRunnable) {
      return false;
    }
    final answer = await _judged(workspaceId, adapter);
    if (answer == null) {
      return true;
    }
    final lane = answer.models;
    if (lane == null) {
      return false;
    }
    if (lane.isEmpty) {
      return true;
    }
    final model = lane.where((m) => m.id == settings.modelId).firstOrNull;
    if (model == null) {
      final slash = settings.modelId.indexOf('/');
      final provider = slash > 0
          ? settings.modelId.substring(0, slash + 1)
          : null;
      return adapter.transport == AdapterTransport.harness &&
          provider != null &&
          !lane.any((m) => m.id.startsWith(provider));
    }
    return _takesEffort(model, settings.effort);
  }

  Adapter? _adapterOf(RunSettings settings) =>
      _adapters.where((a) => a.id == settings.adapterId).firstOrNull;

  /// [adapter]'s answer when it can judge settings, else null (its list
  /// failed or is not known). Does not wait for a CLI's first read: a
  /// check must not hold a send for a probe.
  Future<_LaneAnswer?> _judged(String workspaceId, Adapter adapter) async {
    try {
      final answer = await _lane(workspaceId, adapter, wait: false);
      return answer.known ? answer : null;
    } on Object catch (e) {
      CcInfraLog.warning(
        'run models: the ${adapter.id} model list failed for $workspaceId: '
        '$e',
      );
      return null;
    }
  }

  static bool _takesEffort(AcpModel model, String? effort) {
    final levels = model.thinkingLevels;
    return effort == null ||
        (levels != null && levels.any((level) => level.id == effort));
  }

  /// The run settings of the first usable model, at its default effort; null
  /// when [workspaceId] can run none now (no harness provider connected, no
  /// CLI lane installed): the default a new workspace is seeded with. A lane
  /// whose list failed or is not known seeds nothing (its stand-in list is
  /// for picking, not a default).
  Future<RunSettings?> firstUsable(String workspaceId) async {
    final listing = await this.listing(workspaceId);
    final failed = {for (final lane in listing.failedLanes) lane.id};
    final first = listing.models
        .where((m) => !failed.contains(m.adapterId))
        .firstOrNull;
    if (first == null) {
      return null;
    }
    return RunSettings(
      adapterId: first.adapterId,
      modelId: first.model.id,
      effort: first.model.defaultThinkingLevel,
    );
  }

  /// The workspace's default run settings (`default_run_settings`), or null
  /// when unset.
  Future<RunSettings?> workspaceDefault(String workspaceId) async =>
      decodeRunSettingsSetting(
        await _settings.get(workspaceId, defaultRunSettingsSettingKey),
      );

  static AcpModel _harnessModel(HarnessModelInfo info, ModelCatalog catalog) {
    final known = catalog.resolve(info.id);
    final effort = harnessThinkingLevels(known);
    final name = info.displayName;
    return AcpModel(
      id: info.id,
      name: name == null || name.isEmpty ? info.id : name,
      contextWindow: info.contextWindow ?? known?.limits.context,
      thinkingLevels: effort.levels,
      defaultThinkingLevel: effort.defaultLevel,
    );
  }
}
