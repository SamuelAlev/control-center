import 'package:cc_persistence/database/tables/review_drafts.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'review_dao.g.dart';

/// Data access object for [ReviewDrafts]: one draft per member, forge,
/// repository and pull request.
@DriftAccessor(tables: [ReviewDrafts])
class ReviewDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$ReviewDaoMixin {
  /// Creates a [ReviewDao] for the given database.
  ReviewDao(super.attachedDatabase);

  Expression<bool> _is(
    ReviewDrafts t, {
    required String userId,
    required String forge,
    required String owner,
    required String repo,
    required int prNumber,
  }) =>
      t.userId.equals(userId) &
      t.forge.equals(forge) &
      t.owner.equals(owner) &
      t.repo.equals(repo) &
      t.prNumber.equals(prNumber);

  /// Saves [userId]'s draft on a pull request, replacing the one they had.
  Future<void> upsertDraft({
    required String userId,
    required String forge,
    required String owner,
    required String repo,
    required int prNumber,
    required String commentText,
  }) => into(reviewDrafts).insertOnConflictUpdate(
    ReviewDraftsCompanion.insert(
      userId: userId,
      forge: forge,
      owner: owner,
      repo: repo,
      prNumber: prNumber,
      commentText: commentText,
      updatedAt: Value(DateTime.now()),
    ),
  );

  /// [userId]'s draft on a pull request, or null.
  Future<String?> getDraft({
    required String userId,
    required String forge,
    required String owner,
    required String repo,
    required int prNumber,
  }) async {
    final row =
        await (select(reviewDrafts)..where(
              (t) => _is(
                t,
                userId: userId,
                forge: forge,
                owner: owner,
                repo: repo,
                prNumber: prNumber,
              ),
            ))
            .getSingleOrNull();
    return row?.commentText;
  }

  /// Clears [userId]'s draft on a pull request after it has been used.
  Future<void> clearDraft({
    required String userId,
    required String forge,
    required String owner,
    required String repo,
    required int prNumber,
  }) =>
      (delete(reviewDrafts)..where(
            (t) => _is(
              t,
              userId: userId,
              forge: forge,
              owner: owner,
              repo: repo,
              prNumber: prNumber,
            ),
          ))
          .go();
}
