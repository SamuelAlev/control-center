import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_port.dart';
import 'package:cc_domain/features/rigs/domain/ports/rig_ports_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';

/// What `rig_ports` answers when it is asked to change the forwards of a
/// machine somebody else holds control of.
const kRigPortsHeldRefusal =
    'Someone else has taken control of this rig, so its port forwards are '
    'theirs to change until they hand it back. Listing them still works.';

/// `rig_ports` — what a terminal machine of the space listens on, and the
/// forwards that reach it.
///
/// The same [RigPortsPort] calls the `rig.addPort`, `rig.removePort` and
/// `rig.setPortDomain` ops make, behind the same space rule every rig tool
/// applies. Exposing a port on the network is a person's act and is not
/// offered here.
class RigPortsTool extends RigRunTool {
  /// Creates a [RigPortsTool].
  RigPortsTool({required this._rigs, required this._ports});

  final RigPort _rigs;
  final RigPortsPort _ports;

  @override
  String get name => 'rig_ports';

  @override
  String get description =>
      "Lists and changes the ports forwarded out of one of this space's "
      'terminal machines. list shows each listening port, the server port '
      'it answers on, its process and any dev domain (myapp.test) the '
      "space's browser reaches it by. add forwards a port by hand (it "
      'stays when its process stops), remove drops one, and set_domain '
      'routes a dev domain to a port (an empty domain clears it). Ports '
      'answer on the server loopback only.';

  @override
  String get resultNote =>
      'JSON {rig_id, auto_forward, ports: [{guest_port, host_port, domain?, '
      'process?, active, origin}]}.';

  @override
  Set<ActionClass> get actionClasses => const {
    ActionClass.enclosureControl,
    ActionClass.networkEgress,
  };

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      ...rigRunProperties(),
      'rig_id': {'type': 'string', 'description': 'The terminal machine.'},
      'op': {
        'type': 'string',
        'enum': ['list', 'add', 'remove', 'set_domain'],
        'description': 'What to do. Defaults to list.',
      },
      'port': {
        'type': 'integer',
        'minimum': 1,
        'maximum': 65535,
        'description': 'The port inside the machine (add, remove, set_domain).',
      },
      'domain': {
        'type': 'string',
        'description':
            'set_domain: a dev domain such as myapp.test; empty clears it.',
      },
    },
    'required': ['workspace_id', 'rig_id'],
  };

  @override
  Future<CallResult> runRig(
    Map<String, dynamic> arguments,
    RigRunCall call, {
    Future<void>? abandoned,
  }) async {
    final op = rigOptString(arguments, 'op') ?? 'list';
    if (!const {'list', 'add', 'remove', 'set_domain'}.contains(op)) {
      return CallResult.error(
        'Invalid argument: op (expected list, add, remove or set_domain)',
      );
    }
    final port = rigOptInt(arguments, 'port');
    if (op != 'list' && (port == null || port < 1 || port > 65535)) {
      return CallResult.error(
        'Missing or invalid argument: port (expected 1 to 65535)',
      );
    }
    final (:rig, :refusal) = await drivableRigOf(
      _rigs,
      call,
      arguments['rig_id'],
    );
    if (rig == null) {
      return refusal!;
    }
    // The port service takes no actor, so the take-over rule the rig's own
    // verbs keep is checked here: while someone else holds the machine, its
    // forwards are theirs to change.
    if (op != 'list' && !rig.admitsInput(call.actor)) {
      return CallResult.error(kRigPortsHeldRefusal);
    }
    final ws = call.workspaceId;
    switch (op) {
      case 'add':
        if (!await _ports.addPortForward(ws, rig.id, port!)) {
          return CallResult.error(_notForwarding(rig.id, port));
        }
      case 'remove':
        if (!await _ports.removePortForward(ws, rig.id, port!)) {
          return CallResult.error(_notForwarding(rig.id, port));
        }
      case 'set_domain':
        final raw = arguments['domain'];
        if (raw != null && raw is! String) {
          return CallResult.error(
            'Invalid argument: domain (expected a string)',
          );
        }
        final domain = raw is String && raw.trim().isNotEmpty
            ? raw.trim()
            : null;
        try {
          if (!await _ports.setPortDomain(ws, rig.id, port!, domain)) {
            return CallResult.error(_notForwarding(rig.id, port));
          }
        } on ArgumentError catch (e) {
          return CallResult.error('Invalid argument: domain (${e.message})');
        }
    }
    final snapshot = _ports.portsOf(ws, rig.id);
    if (snapshot == null) {
      return CallResult.error(
        'Rig ${rig.id} forwards no ports: only a running terminal machine '
        'does.',
      );
    }
    final ports = snapshot['ports'];
    return CallResult.success(
      jsonEncode({
        'rig_id': rig.id,
        'auto_forward': snapshot['auto_forward'],
        'ports': [
          if (ports is List)
            for (final f in ports)
              if (f is Map)
                {
                  'guest_port': f['guest_port'],
                  'host_port': f['host_port'],
                  if (f['domain'] != null) 'domain': f['domain'],
                  if (f['process'] != null) 'process': f['process'],
                  'active': f['active'],
                  'origin': f['origin'],
                },
        ],
      }),
    );
  }

  static String _notForwarding(String rigId, int port) =>
      'Port $port of rig $rigId was not changed: only a running terminal '
      'machine forwards ports, and remove and set_domain need a port it '
      'already forwards.';
}
