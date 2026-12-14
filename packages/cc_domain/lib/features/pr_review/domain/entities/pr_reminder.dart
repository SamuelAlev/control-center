import 'package:cc_domain/core/domain/value_objects/forge_host.dart';

/// A person's reminder about one pull request: at [remindAt] the server sends
/// [userId], and nobody else, a notification that opens the pull request.
///
/// One per person and pull request: setting another replaces it. It lives in
/// the workspace's own database and is gone once it fires or is cancelled.
class PrReminder {
  /// Creates a [PrReminder]. Throws [ArgumentError] on an empty id, workspace,
  /// user or repository, a repository name without an owner, or a
  /// non-positive pull request number.
  PrReminder({
    required this.id,
    required this.workspaceId,
    required this.userId,
    required this.forge,
    required this.repoFullName,
    required this.prNumber,
    required this.prTitle,
    required DateTime remindAt,
    required DateTime createdAt,
  }) : remindAt = remindAt.toUtc(),
       createdAt = createdAt.toUtc() {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'must not be empty');
    }
    if (workspaceId.isEmpty) {
      throw ArgumentError.value(workspaceId, 'workspaceId', 'must not be empty');
    }
    if (userId.isEmpty) {
      throw ArgumentError.value(userId, 'userId', 'must not be empty');
    }
    if (!isValidReminderRepoName(repoFullName)) {
      throw ArgumentError.value(
        repoFullName,
        'repoFullName',
        'must be owner/name',
      );
    }
    if (prNumber <= 0) {
      throw ArgumentError.value(prNumber, 'prNumber', 'must be positive');
    }
  }

  /// The reminder's id.
  final String id;

  /// The workspace whose database holds it.
  final String workspaceId;

  /// The person who set it: the only one it notifies, sees or cancels it.
  final String userId;

  /// The forge the pull request lives on.
  final ForgeHost forge;

  /// The repository, `owner/name` (a GitLab owner may hold a slash).
  final String repoFullName;

  /// The pull request number.
  final int prNumber;

  /// The pull request's title when the reminder was set, for the notification
  /// body. At most [maxPrReminderTitleLength] characters.
  final String prTitle;

  /// When it fires (UTC).
  final DateTime remindAt;

  /// When it was set (UTC).
  final DateTime createdAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrReminder &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          userId == other.userId &&
          forge == other.forge &&
          repoFullName == other.repoFullName &&
          prNumber == other.prNumber &&
          prTitle == other.prTitle &&
          remindAt == other.remindAt &&
          createdAt == other.createdAt;

  @override
  int get hashCode => Object.hash(
    id,
    workspaceId,
    userId,
    forge,
    repoFullName,
    prNumber,
    prTitle,
    remindAt,
    createdAt,
  );
}

/// The longest pull request title a reminder keeps. A longer one is cut.
const int maxPrReminderTitleLength = 300;

/// How far ahead a reminder may be set.
const Duration maxPrReminderLead = Duration(days: 366);

/// Whether [repoFullName] reads as `owner/name`, both parts non-empty.
bool isValidReminderRepoName(String repoFullName) {
  final slash = repoFullName.lastIndexOf('/');
  return slash > 0 && slash < repoFullName.length - 1;
}
