import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

void main() {
  late WorkspaceDatabase db;

  setUp(() async {
    db = createTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  group('ReviewDao - drafts', () {
    Future<void> put(
      String text, {
      String userId = 'alice',
      String forge = 'github',
      String owner = 'acme',
      String repo = 'repo',
      int prNumber = 42,
    }) => db.reviewDao.upsertDraft(
      userId: userId,
      forge: forge,
      owner: owner,
      repo: repo,
      prNumber: prNumber,
      commentText: text,
    );

    Future<String?> read({
      String userId = 'alice',
      String forge = 'github',
      String owner = 'acme',
      String repo = 'repo',
      int prNumber = 42,
    }) => db.reviewDao.getDraft(
      userId: userId,
      forge: forge,
      owner: owner,
      repo: repo,
      prNumber: prNumber,
    );

    test('a draft is read back', () async {
      await put('LGTM pending CI');
      expect(await read(), 'LGTM pending CI');
    });

    test('no draft reads as null', () async {
      expect(await read(prNumber: 99), isNull);
    });

    test('writing again replaces the text and moves the time', () async {
      await put('first');
      await db.customStatement('UPDATE review_drafts SET updated_at = 1000');
      await put('second');

      expect(await read(), 'second');
      final row = await db.select(db.reviewDrafts).getSingle();
      expect(
        row.updatedAt.isAfter(
          DateTime.now().subtract(const Duration(minutes: 1)),
        ),
        isTrue,
      );
    });

    test('each pull request has its own draft', () async {
      await put('draft-1', prNumber: 1);
      await put('draft-2', prNumber: 2);
      await put('other owner', owner: 'owner2', prNumber: 1);
      await put('other repo', repo: 'repo2', prNumber: 1);

      expect(await read(prNumber: 1), 'draft-1');
      expect(await read(prNumber: 2), 'draft-2');
      expect(await read(owner: 'owner2', prNumber: 1), 'other owner');
      expect(await read(repo: 'repo2', prNumber: 1), 'other repo');
    });

    test('a draft belongs to one member on one forge', () async {
      await put('alice draft');
      await put('bob draft', userId: 'bob');
      await put('alice gitlab draft', forge: 'gitlab');

      expect(await read(), 'alice draft');
      expect(await read(userId: 'bob'), 'bob draft');
      expect(await read(forge: 'gitlab'), 'alice gitlab draft');
      expect(await read(userId: 'carol'), isNull);

      await db.reviewDao.clearDraft(
        userId: 'alice',
        forge: 'github',
        owner: 'acme',
        repo: 'repo',
        prNumber: 42,
      );
      expect(await read(), isNull);
      expect(await read(userId: 'bob'), 'bob draft');
      expect(await read(forge: 'gitlab'), 'alice gitlab draft');
    });

    test('clearing a draft that is not there does nothing', () async {
      await db.reviewDao.clearDraft(
        userId: 'alice',
        forge: 'github',
        owner: 'acme',
        repo: 'repo',
        prNumber: 999,
      );
      expect(await db.select(db.reviewDrafts).get(), isEmpty);
    });
  });
}
