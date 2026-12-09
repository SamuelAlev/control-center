import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_generation.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_lifecycle_repository.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/pr_review/providers/compose_pr_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records the arguments passed to [publishToForge] so the test can assert the
/// compose form forwarded the draft flag, assignees and reviewers correctly.
class _RecordingLifecycleRepository implements PrLifecycleRepository {
  String? createdDraftWorkspaceId;
  Map<String, dynamic>? lastCreateOnGitHub;
  ({String workspaceId, String id})? deleted;

  /// Runs while the draft row is being created.
  void Function()? onCreateDraft;

  /// Runs while the create request is in flight (between draft and publish).
  void Function()? onPublish;

  /// What the forge answers; no `number` means it returned no pull request.
  Map<String, dynamic> publishResult = const {
    'number': 42,
    'html_url': 'https://github.com/o/r/pull/42',
  };

  @override
  Future<String> createDraft({
    required String workspaceId,
    required String title,
    required String body,
    String? diffSummary,
  }) async {
    onCreateDraft?.call();
    createdDraftWorkspaceId = workspaceId;
    return 'draft-1';
  }

  @override
  Future<Map<String, dynamic>> publishToForge({
    required String workspaceId,
    required String prId,
    required String owner,
    required String repo,
    required String title,
    required String body,
    required String head,
    required String base,
    bool draft = false,
    List<String> assignees = const [],
    List<String> reviewerUsers = const [],
    List<String> reviewerTeams = const [],
  }) async {
    onPublish?.call();
    lastCreateOnGitHub = {
      'prId': prId,
      'owner': owner,
      'repo': repo,
      'title': title,
      'body': body,
      'head': head,
      'base': base,
      'draft': draft,
      'assignees': assignees,
      'reviewerUsers': reviewerUsers,
      'reviewerTeams': reviewerTeams,
    };
    return publishResult;
  }

  @override
  Future<void> delete(String workspaceId, String id) async {
    deleted = (workspaceId: workspaceId, id: id);
  }

  @override
  Future<PrGeneration?> getById(String workspaceId, String id) async => null;

  @override
  Future<void> updateDraft(
    String workspaceId,
    String prId, {
    String? title,
    String? body,
    String? status,
    int? prNumber,
    String? prUrl,
  }) async {}

  @override
  Stream<List<PrGeneration>> watchByWorkspace(String workspaceId) =>
      const Stream.empty();
}

/// A fixed active-workspace notifier that skips the prefs/db lookups.
class _FixedActiveWorkspaceId extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';

  /// Switches the active workspace without the prefs/db side effects.
  void switchTo(String id) => state = id;
}

void main() {
  Repo repo() => Repo(
    id: 'repo-1',
    name: 'o/r',
    path: '/tmp/r',
    remoteOwner: 'o',
    remoteName: 'r',
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
  );

  ProviderContainer makeContainer(_RecordingLifecycleRepository lifecycle) {
    final container = ProviderContainer(
      overrides: [
        prLifecycleRepositoryProvider.overrideWithValue(lifecycle),
        activeRepoProvider.overrideWithValue(repo()),
        activeWorkspaceIdProvider.overrideWith(_FixedActiveWorkspaceId.new),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test(
    'submit forwards branches, assignees and reviewers, draft=false',
    () async {
      final lifecycle = _RecordingLifecycleRepository();
      final container = makeContainer(lifecycle);
      final notifier = container.read(composePrProvider.notifier);

      notifier.setBase('main');
      notifier.setHead('feature/x');
      notifier.setTitle('My change');
      notifier.setBody('Body text');
      notifier.setAssignees(const [PrUser(login: 'alice', avatarUrl: '')]);
      notifier.setReviewers([
        const PrReviewerCandidate(
          kind: ReviewerKind.user,
          key: 'bob',
          label: 'bob',
        ),
        const PrReviewerCandidate(
          kind: ReviewerKind.team,
          key: 'core',
          label: 'core',
        ),
      ]);

      final number = await notifier.submit(asDraft: false);

      expect(number, 42);
      expect(lifecycle.createdDraftWorkspaceId, 'ws-1');
      final call = lifecycle.lastCreateOnGitHub!;
      expect(call['owner'], 'o');
      expect(call['repo'], 'r');
      expect(call['base'], 'main');
      expect(call['head'], 'feature/x');
      expect(call['title'], 'My change');
      expect(call['draft'], false);
      expect(call['assignees'], ['alice']);
      expect(call['reviewerUsers'], ['bob']);
      expect(call['reviewerTeams'], ['core']);
    },
  );

  test('a draft the forge did not publish is deleted in the workspace it was '
      'created in, even after the active workspace changed', () async {
    final lifecycle = _RecordingLifecycleRepository()..publishResult = const {};
    final container = makeContainer(lifecycle);
    container.listen(composePrProvider, (_, _) {});
    lifecycle.onPublish = () =>
        (container.read(activeWorkspaceIdProvider.notifier)
                as _FixedActiveWorkspaceId)
            .switchTo('ws-2');
    final notifier = container.read(composePrProvider.notifier);

    notifier.setBase('main');
    notifier.setHead('feature/w');
    notifier.setTitle('Orphan check');

    final number = await notifier.submit(asDraft: false);

    expect(number, isNull);
    expect(lifecycle.createdDraftWorkspaceId, 'ws-1');
    expect(lifecycle.deleted, (workspaceId: 'ws-1', id: 'draft-1'));
  });

  test('submit publishes the form as it was when submit started', () async {
    final lifecycle = _RecordingLifecycleRepository();
    final container = makeContainer(lifecycle);
    container.listen(composePrProvider, (_, _) {});
    final notifier = container.read(composePrProvider.notifier);
    lifecycle.onCreateDraft = () => notifier.setTitle('Edited mid-flight');

    notifier.setBase('main');
    notifier.setHead('feature/v');
    notifier.setTitle('Original');

    expect(await notifier.submit(asDraft: false), 42);
    expect(lifecycle.lastCreateOnGitHub!['title'], 'Original');
  });

  test('submit passes draft=true for create-as-draft', () async {
    final lifecycle = _RecordingLifecycleRepository();
    final container = makeContainer(lifecycle);
    final notifier = container.read(composePrProvider.notifier);

    notifier.setBase('main');
    notifier.setHead('feature/y');
    notifier.setTitle('Draft change');

    final number = await notifier.submit(asDraft: true);

    expect(number, 42);
    expect(lifecycle.lastCreateOnGitHub!['draft'], true);
  });

  test('submit is a no-op without a title (cannot submit)', () async {
    final lifecycle = _RecordingLifecycleRepository();
    final container = makeContainer(lifecycle);
    final notifier = container.read(composePrProvider.notifier);

    notifier.setBase('main');
    notifier.setHead('feature/z');

    final number = await notifier.submit(asDraft: false);

    expect(number, isNull);
    expect(lifecycle.lastCreateOnGitHub, isNull);
  });
}
