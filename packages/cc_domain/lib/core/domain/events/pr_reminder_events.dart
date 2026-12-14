import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';

/// A reminder a person set on a pull request came due.
///
/// Raised by the server's reminder sweep, once per reminder (a reminder that
/// came due while the server was down is raised on its next pass). Directed
/// at [forUserId], the person who set it, and nobody else.
class PrReminderDue implements DomainEvent {
  /// Creates a [PrReminderDue].
  const PrReminderDue({
    required this.workspaceId,
    required this.forUserId,
    required this.reminderId,
    required this.forge,
    required this.repoOwner,
    required this.repoName,
    required this.prNumber,
    required this.prTitle,
    required this.remindAt,
    required this.occurredAt,
  });

  /// The workspace the reminder was set in.
  final String workspaceId;

  /// The person who set it: the only one notified.
  final String forUserId;

  /// The reminder's id.
  final String reminderId;

  /// The pull request's forge.
  final ForgeHost forge;

  /// The repository owner (a GitLab group path may hold slashes).
  final String repoOwner;

  /// The repository name.
  final String repoName;

  /// The pull request number.
  final int prNumber;

  /// The pull request's title when the reminder was set.
  final String prTitle;

  /// When the reminder was due.
  final DateTime remindAt;

  @override
  final DateTime occurredAt;
}
