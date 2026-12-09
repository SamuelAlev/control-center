import 'package:drift/drift.dart';

/// Review comment drafts: one person's unsent text on one pull request.
///
/// A draft belongs to the member who typed it, so two members reviewing the
/// same pull request each keep their own.
class ReviewDrafts extends Table {
  /// The member whose draft this is.
  TextColumn get userId => text()();

  /// The forge hosting the repository (`ForgeHost.wire`).
  TextColumn get forge => text()();

  /// Repository owner (user, organization or group).
  TextColumn get owner => text()();

  /// Repository name.
  TextColumn get repo => text()();

  /// Pull request number.
  IntColumn get prNumber => integer()();

  /// The draft comment text (markdown).
  TextColumn get commentText => text()();

  /// Last update timestamp.
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {userId, forge, owner, repo, prNumber};
}
