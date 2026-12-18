import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/entities/rig.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_browser_engine.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_display.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_infra/cc_infra.dart'
    show RigRunWorkdir, execRigEgressAllowlist;
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// The slot an agent's terminal machine takes in its space.
///
/// Its own slot, not the space's default: a person's terminal is the
/// default slot and carries their write-scoped forge credentials, and a
/// machine an agent opens must neither join it nor be joined by it.
const String kAgentTerminalSlotId = 'agent';

/// The surfaces `rig_open` opens: the enclosed ones. A device is
/// `rig_open_device`'s, and an app window opens only when its app is
/// launched from the space environment.
const Map<String, String> _openSurfaces = {
  'computer': 'A Linux desktop, driven with computer_use.',
  'terminal':
      'A Linux machine with no screen, for running programs with rig_exec. '
      "It starts with a copy of the run's working directory.",
  'browser': 'A headless browser, driven with browser_use.',
};

/// How [rigOpenOutcome] reports a machine.
Map<String, dynamic> _describeOpened(Rig rig, {required bool reused}) => {
  'rig_id': rig.id,
  'surface': rig.spec.isExec ? 'terminal' : rig.surface.wire,
  if (rig.surface == RigSurface.browser) 'engine': rig.spec.browserEngine.wire,
  'phase': rig.status.phase.wire,
  if (rig.status.detail != null) 'detail': rig.status.detail,
  'reused': reused,
};

/// Opens [spec] in [call]'s space as the run's agent, or reuses the machine
/// already there, and says which. Shared by `rig_open` and
/// `rig_open_device`.
///
/// The open closes nothing to make room ([RigBudgetPolicy.refuse]); a full
/// budget names the idle machines of the space instead ([rigBudgetRefusal]).
Future<({Rig? rig, bool reused, CallResult? refusal})> rigOpenOutcome(
  RigPort rigs,
  RigRunCall call, {
  required RigSpec spec,
}) async {
  final existing = await defaultRigOf(
    rigs,
    call,
    surface: spec.surface,
    engine: spec.browserEngine,
    exec: spec.isExec,
    slotId: spec.slotId,
  );
  if (existing != null) {
    return (rig: existing, reused: true, refusal: null);
  }
  final Rig rig;
  try {
    rig = await rigs.open(
      workspaceId: call.workspaceId,
      spec: spec,
      openedBy: call.actor,
      budget: RigBudgetPolicy.refuse,
    );
  } on RigBudgetFullException catch (e) {
    return (rig: null, reused: false, refusal: rigBudgetRefusal(e, call));
  } on StateError catch (e) {
    return (
      rig: null,
      reused: false,
      refusal: CallResult.error('The rig could not be opened: ${e.message}'),
    );
  } on ArgumentError catch (e) {
    return (
      rig: null,
      reused: false,
      refusal: CallResult.error('The rig could not be opened: ${e.message}'),
    );
  }
  // The open can hand back a machine that was already there.
  if (!rig.spec.visibleTo(call.person) || !rig.spec.drivableBy(call.person)) {
    return (
      rig: null,
      reused: false,
      refusal: CallResult.error(rigHolderOnlyRefusal),
    );
  }
  return (rig: rig, reused: false, refusal: null);
}

/// `rig_open` — open (or reuse) one of the space's enclosed machines.
class RigOpenTool extends RigRunTool {
  /// Creates a [RigOpenTool]. `workdirOf` finds the calling run's working
  /// directory, which a terminal machine starts with a copy of.
  /// [readyTimeout] bounds the wait before a `url` is loaded, polling every
  /// [pollInterval].
  RigOpenTool({
    required this._rigs,
    this._workdirOf,
    this.readyTimeout = const Duration(seconds: 90),
    this.pollInterval = const Duration(seconds: 1),
  });

  final RigPort _rigs;
  final RigRunWorkdir? _workdirOf;

  /// How long an open with a `url` waits for the browser to be ready.
  final Duration readyTimeout;

  /// How often that wait looks.
  final Duration pollInterval;

  @override
  String get name => 'rig_open';

  @override
  String get description =>
      "Opens one of this space's enclosed machines, or returns the one "
      'already open: "computer" (a Linux desktop for computer_use), '
      '"terminal" (a Linux machine with no screen for rig_exec, holding a '
      "copy of the run's working directory) or \"browser\" (for "
      'browser_use; pass engine for Firefox or WebKit, and url to load a '
      'page once it is up). A machine boots in tens of seconds: the answer '
      'says its phase, and rig_list shows when it is ready. Nothing closes '
      'to make room: when the host has no memory left the call fails and '
      'names the idle machines of this space that rig_close would free. An '
      'Android device or iOS Simulator opens with rig_open_device.';

  @override
  String get resultNote =>
      'JSON {rig_id, surface, engine?, phase, detail?, reused: boolean, '
      'loaded?: string, note?: string}.';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.enclosureControl,
    ActionClass.networkEgress,
    ActionClass.processSpawn,
  };

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'surface': {
        'type': 'string',
        'enum': _openSurfaces.keys.toList(),
        'description': _openSurfaces.entries
            .map((e) => '${e.key}: ${e.value}')
            .join(' '),
      },
      'engine': {
        'type': 'string',
        'enum': [for (final e in RigBrowserEngine.values) e.wire],
        'description':
            'browser only: which browser. Chromium by default. Each engine is '
            'its own machine.',
      },
      'url': {
        'type': 'string',
        'description':
            'browser only: an absolute http/https URL to load once the '
            'browser is up.',
      },
      'display': {
        'type': 'array',
        'items': {'type': 'integer'},
        'minItems': 2,
        'maxItems': 2,
        'description':
            'computer and browser only: [width, height] of the screen, from '
            '640x480 up to '
            '${RigDisplaySize.agentCeiling.width}x'
            '${RigDisplaySize.agentCeiling.height} (the default). Ignored '
            'when the machine is already open.',
      },
    },
    'required': ['workspace_id', 'surface'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final surface = rigOptString(arguments, 'surface');
    switch (surface) {
      case 'mobile' || 'ios':
        return CallResult.error(
          'A device opens with rig_open_device, not rig_open.',
        );
      case 'window':
        return CallResult.error(
          'No tool opens an app window: one appears once its app is launched '
          'from the space environment.',
        );
      case 'computer' || 'terminal' || 'browser':
        break;
      default:
        return CallResult.error(
          'Missing or invalid argument: surface (expected one of '
          '${_openSurfaces.keys.join(', ')})',
        );
    }
    final engineArg = arguments['engine'];
    final engine = engineArg == null
        ? RigBrowserEngine.fallback
        : engineArg is String
        ? RigBrowserEngine.fromWire(engineArg)
        : null;
    if (engine == null) {
      return CallResult.error(
        'Unknown browser engine "$engineArg". Use '
        '${RigBrowserEngine.values.map((e) => e.wire).join(', ')}.',
      );
    }
    final urlArg = rigOptString(arguments, 'url');
    Uri? url;
    if (urlArg != null) {
      if (surface != 'browser') {
        return CallResult.error('url opens a page, so it needs a browser.');
      }
      url = Uri.tryParse(urlArg);
      if (url == null ||
          !(url.scheme == 'http' || url.scheme == 'https') ||
          url.host.isEmpty) {
        return CallResult.error(
          'Invalid argument: url (expected an absolute http or https URL)',
        );
      }
    }
    RigDisplaySize? display;
    if (arguments['display'] != null) {
      final point = rigOptPoint(arguments, 'display');
      const ceiling = RigDisplaySize.agentCeiling;
      if (surface == 'terminal') {
        return CallResult.error('A terminal machine has no screen to size.');
      }
      if (point == null ||
          point.$1 < 640 ||
          point.$2 < 480 ||
          point.$1 > ceiling.width ||
          point.$2 > ceiling.height) {
        return CallResult.error(
          'Invalid argument: display (expected [width, height] from 640x480 '
          'up to ${ceiling.width}x${ceiling.height})',
        );
      }
      display = RigDisplaySize(point.$1, point.$2);
    }

    final RigSpec spec;
    if (surface == 'terminal') {
      final agentId = call.agentId;
      final workdir = agentId == null
          ? null
          : _workdirOf?.call(
              workspaceId: call.workspaceId,
              agentId: agentId,
              spaceId: call.spaceId,
              conversationId: call.conversationId,
            );
      // No opener and no repository: the machine carries nobody's
      // credentials, and its forge scope stays read.
      spec = RigSpec.exec(
        conversationId: call.spaceId,
        worktreePath: workdir,
        egressAllowlist: execRigEgressAllowlist(),
      ).copyWith(agentId: call.agentId, slotId: kAgentTerminalSlotId);
    } else {
      spec = agentRigSpec(
        call,
        surface: surface == 'browser'
            ? RigSurface.browser
            : RigSurface.computer,
        engine: engine,
        display: display,
      );
    }

    final (:rig, :reused, :refusal) = await rigOpenOutcome(
      _rigs,
      call,
      spec: spec,
    );
    if (rig == null) {
      return refusal!;
    }
    final out = _describeOpened(rig, reused: reused);
    if (url != null) {
      final loaded = await _load(rig, url, call, abandoned);
      out.addAll(loaded);
    }
    return CallResult.success(jsonEncode(out));
  }

  /// Waits for [rig] to be ready, then loads [url] in it.
  Future<Map<String, dynamic>> _load(
    Rig rig,
    Uri url,
    RigRunCall call,
    Future<void>? abandoned,
  ) async {
    var stop = false;
    abandoned?.then((_) => stop = true).ignore();
    final deadline = DateTime.now().add(readyTimeout);
    var current = rig;
    while (current.status is RigProvisioning &&
        !stop &&
        DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(pollInterval);
      final fresh = await _rigs.get(call.workspaceId, rig.id);
      if (fresh == null) {
        return {'note': 'The rig closed before the page could load.'};
      }
      current = fresh;
    }
    if (!current.status.isLive || current.status is RigProvisioning) {
      return {
        'note':
            'The browser is not ready yet (${current.status.phase.wire}), so '
            'the page was not loaded. Navigate with browser_use once rig_list '
            'shows it ready.',
      };
    }
    final result = await _rigs.act(
      workspaceId: call.workspaceId,
      rigId: rig.id,
      action: BrowserNavigate(url),
      actor: call.actor,
    );
    return result.isError
        ? {'note': 'The page did not load: ${result.text}'}
        : {'loaded': result.text, 'phase': current.status.phase.wire};
  }
}
