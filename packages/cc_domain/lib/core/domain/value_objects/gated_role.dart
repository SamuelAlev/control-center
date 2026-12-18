import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';

/// The workspace role of a person calling a control-plane service, when the
/// entry point already resolved and gated it.
///
/// A person's own client reaches a service through the RPC dispatcher, which
/// checked membership and the op's role floor before the handler ran, and
/// the op hands over the role the dispatcher read ([role]; null on a host
/// built without identity wiring). An agent tool passes no [GatedRole]: the
/// service then reads the acting person's membership at the call and refuses
/// a non-member, and a read-only member on a write. A role is never carried
/// from a run's start, so a demotion takes effect at the next call.
final class GatedRole {
  /// Creates a [GatedRole] for a call the dispatcher let through as [role].
  const GatedRole(this.role);

  /// The role the dispatcher resolved, or null when it resolved none.
  final WorkspaceRole? role;
}
