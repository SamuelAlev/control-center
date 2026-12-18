import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu_items.dart';
import 'package:control_center/features/messaging/providers/worktree_file_ops_provider.dart';
import 'package:control_center/l10n/app_localizations_en.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/source_control/scm_commit_box.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/fake_rpc_client.dart';
import '../../../../../helpers/test_wrap.dart';

const ScmRepoMenuState _ready = (
  branch: 'feature/a',
  hasRemote: true,
  enabled: true,
  staged: 1,
  unstaged: 2,
  revertible: 1,
);

ScmRepoMenuActions _actions(List<String> log) => ScmRepoMenuActions(
  pull: ({required rebase}) => log.add('pull rebase=$rebase'),
  push: () => log.add('push'),
  sync: () => log.add('sync'),
  fetch: ({required prune}) => log.add('fetch prune=$prune'),
  commit: (action, scope) => log.add('${action.name} ${scope.name}'),
  undoLastCommit: () => log.add('undo'),
  stageAll: () => log.add('stageAll'),
  unstageAll: () => log.add('unstageAll'),
  discardAll: () => log.add('discardAll'),
  copyPatch: () => log.add('copyPatch'),
  integrate: ({required rebase}) => log.add('integrate rebase=$rebase'),
  createBranch: ({required pickStart}) => log.add('create from=$pickStart'),
  renameBranch: () => log.add('rename'),
  deleteBranch: () => log.add('deleteBranch'),
  deleteRemoteBranch: () => log.add('deleteRemoteBranch'),
  stash: ({untracked = false, staged = false}) =>
      log.add('stash untracked=$untracked staged=$staged'),
  applyStash: ({required pop, required latest}) =>
      log.add('apply pop=$pop latest=$latest'),
  dropStash: ({required all}) => log.add('drop all=$all'),
  createTag: () => log.add('createTag'),
  deleteTag: ({required remote}) => log.add('deleteTag remote=$remote'),
);

List<CcMenuItem> _items(ScmRepoMenuState state, [List<String>? log]) =>
    buildScmRepoMenuItems(AppLocalizationsEn(), state, _actions(log ?? []));

CcMenuItem _sub(List<CcMenuItem> items, String label) =>
    items.firstWhere((i) => i.label == label && i.children.isNotEmpty);

CcMenuItem _row(List<CcMenuItem> items, String label) =>
    items.firstWhere((i) => i.label == label && i.children.isEmpty);

class _Host extends FakeRpcHost {
  late final rpc = client();
}

Future<List<String>> _pumpMenu(
  WidgetTester tester,
  _Host host, {
  ScmRepoMenuState state = _ready,
  TextDirection textDirection = TextDirection.ltr,
}) async {
  final log = <String>[];
  await tester.pumpWidget(
    ProviderScope(
      overrides: [rpcClientProvider.overrideWithValue(host.rpc)],
      child: testWrap(
        Align(
          alignment: AlignmentDirectional.topEnd,
          child: ScmRepoMenu(
            workspaceId: 'ws',
            spaceId: 'space',
            repoId: 'repo',
            state: state,
            run: (action) async {
              log.add('busy');
              await action();
              log.add('refreshed');
            },
            onCommit: (ScmCommitAction a, ScmCommitScope s) =>
                log.add('${a.name} ${s.name}'),
            onStageAll: () => log.add('stageAll'),
            onUnstageAll: () => log.add('unstageAll'),
            onDiscardAll: () => log.add('discardAll'),
            onSync: () => log.add('sync'),
            onPull: ({required rebase}) => log.add('pull rebase=$rebase'),
            onPush: () => log.add('push'),
            onCheckout: (WorktreeCheckoutRequest r) async =>
                log.add('checkout ${r.branch} from=${r.startPoint}'),
            onCommitUndone: (m) => log.add('message $m'),
            onRefresh: () => log.add('refresh'),
          ),
        ),
        textDirection: textDirection,
      ),
    ),
  );
  await tester.pump();
  return log;
}

Future<void> _open(WidgetTester tester, [String? submenu]) async {
  await tester.tap(
    find.byWidgetPredicate(
      (w) => w is CcIconButton && w.icon == AppIcons.moreHorizontal,
    ),
  );
  await tester.pumpAndSettle();
  if (submenu != null) {
    await tester.tap(find.text(submenu));
    await tester.pumpAndSettle();
  }
}

void main() {
  group('rows', () {
    test('pull, push and fetch lead, then one submenu per subject', () {
      final items = _items(_ready);
      expect(
        [
          for (final i in items)
            if (i.label.isNotEmpty) i.label,
        ],
        [
          'Pull',
          'Push',
          'Fetch',
          'Commit',
          'Changes',
          'Pull, push',
          'Branch',
          'Stash',
          'Tags',
        ],
      );
      expect([
        for (final i in items.skip(4)) i.children.isNotEmpty,
      ], everyElement(isTrue));
    });

    test('every row reaches its own action', () {
      final log = <String>[];
      final items = _items(_ready, log);
      for (final item in items) {
        item.onSelected();
        for (final child in item.children) {
          child.onSelected();
        }
      }
      expect(log.toSet(), {
        'pull rebase=false',
        'pull rebase=true',
        'push',
        'sync',
        'fetch prune=false',
        'fetch prune=true',
        'commit smart',
        'commit staged',
        'commit all',
        'amend smart',
        'amend staged',
        'amend all',
        'undo',
        'stageAll',
        'unstageAll',
        'discardAll',
        'copyPatch',
        'integrate rebase=false',
        'integrate rebase=true',
        'create from=false',
        'create from=true',
        'rename',
        'deleteBranch',
        'deleteRemoteBranch',
        'stash untracked=false staged=false',
        'stash untracked=true staged=false',
        'stash untracked=false staged=true',
        'apply pop=false latest=true',
        'apply pop=false latest=false',
        'apply pop=true latest=true',
        'apply pop=true latest=false',
        'drop all=false',
        'drop all=true',
        'createTag',
        'deleteTag remote=false',
        'deleteTag remote=true',
      });
    });

    test('a running action disables every row', () {
      final items = _items((
        branch: 'feature/a',
        hasRemote: true,
        enabled: false,
        staged: 1,
        unstaged: 1,
        revertible: 1,
      ));
      final leaves = [
        for (final i in items)
          if (i.children.isEmpty) i else ...i.children,
      ].where((i) => i.label.isNotEmpty);
      // Copying the changes reads; it is the one row a running action leaves.
      expect(
        [
          for (final i in leaves)
            if (i.enabled) i.label,
        ],
        ['Copy as patch'],
      );
    });

    test('a clean tree has nothing to commit, stash or discard', () {
      final items = _items((
        branch: 'feature/a',
        hasRemote: true,
        enabled: true,
        staged: 0,
        unstaged: 0,
        revertible: 0,
      ));
      final commit = _sub(items, 'Commit').children;
      expect(_row(commit, 'Commit').enabled, isFalse);
      expect(_row(commit, 'Commit staged').enabled, isFalse);
      expect(_row(commit, 'Commit all').enabled, isFalse);
      // An amend with nothing staged rewrites the message.
      expect(_row(commit, 'Amend').enabled, isTrue);
      expect(_row(commit, 'Undo last commit').enabled, isTrue);
      final changes = _sub(items, 'Changes').children;
      expect(changes.where((i) => i.enabled && i.label.isNotEmpty), isEmpty);
      final stash = _sub(items, 'Stash').children;
      expect(_row(stash, 'Stash').enabled, isFalse);
      expect(_row(stash, 'Pop latest').enabled, isTrue);
    });

    test('a detached HEAD has no branch to pull, push, rename or rebase', () {
      final items = _items((
        branch: '',
        hasRemote: true,
        enabled: true,
        staged: 0,
        unstaged: 1,
        revertible: 1,
      ));
      expect(_row(items, 'Pull').enabled, isFalse);
      expect(_row(items, 'Push').enabled, isFalse);
      expect(_row(items, 'Fetch').enabled, isTrue);
      final branch = _sub(items, 'Branch').children;
      expect(_row(branch, 'Rename…').enabled, isFalse);
      expect(_row(branch, 'Rebase…').enabled, isFalse);
      expect(_row(branch, 'Merge…').enabled, isTrue);
      expect(_row(branch, 'Create new branch…').enabled, isTrue);
    });

    test('a repository with no remote keeps only the local actions', () {
      final items = _items((
        branch: 'feature/a',
        hasRemote: false,
        enabled: true,
        staged: 1,
        unstaged: 0,
        revertible: 0,
      ));
      expect(_row(items, 'Pull').enabled, isFalse);
      expect(_row(items, 'Push').enabled, isFalse);
      expect(_row(items, 'Fetch').enabled, isFalse);
      expect(
        _sub(items, 'Pull, push').children.where((i) => i.enabled),
        isEmpty,
      );
      expect(_row(_sub(items, 'Tags').children, 'Create…').enabled, isTrue);
      expect(
        _row(_sub(items, 'Tags').children, 'Delete remote…').enabled,
        isFalse,
      );
      expect(_row(_sub(items, 'Commit').children, 'Commit').enabled, isTrue);
    });

    test('rows that lose work for everyone are marked destructive', () {
      final items = _items(_ready);
      final marked = [
        for (final i in items)
          for (final c in i.children)
            if (c.destructive) '${i.label} > ${c.label}',
      ];
      expect(marked, [
        'Changes > Discard all',
        'Branch > Delete remote…',
        'Stash > Drop…',
        'Stash > Drop all…',
        'Tags > Delete remote…',
      ]);
    });
  });

  group('menu', () {
    testWidgets('the panel-owned rows hand back to the panel', (tester) async {
      final host = _Host();
      final log = await _pumpMenu(tester, host);
      await _open(tester);
      await tester.tap(find.text('Pull'));
      await tester.pumpAndSettle();
      await _open(tester, 'Commit');
      await tester.tap(find.text('Commit all'));
      await tester.pumpAndSettle();
      expect(log, ['pull rebase=false', 'commit all']);
    });

    testWidgets('a stash runs busy, refreshes and says it is done', (
      tester,
    ) async {
      final calls = <String, Map<String, dynamic>>{};
      final host = _Host()
        ..onCall = (op, args) {
          calls[op] = args;
          return {'ok': true};
        };
      final log = await _pumpMenu(tester, host);
      await _open(tester, 'Stash');
      await tester.tap(find.text('Stash (include untracked)'));
      await tester.pumpAndSettle();
      expect(calls['worktree.stashSave'], {
        'workspace_id': 'ws',
        'space_id': 'space',
        'repo_id': 'repo',
        'include_untracked': true,
        'staged_only': false,
      });
      expect(log, ['busy', 'refreshed']);
      expect(find.text('Stashed'), findsOneWidget);
    });

    testWidgets('a refusal reads in the app’s words, not the code', (
      tester,
    ) async {
      final host = _Host()
        ..onCall = (op, args) => {'ok': false, 'reason': 'nothing_to_undo'};
      final log = await _pumpMenu(tester, host);
      await _open(tester, 'Commit');
      await tester.tap(find.text('Undo last commit'));
      await tester.pumpAndSettle();
      expect(find.text('There is no earlier commit to go back to'), findsOne);
      expect(log, ['busy', 'refreshed']);
    });

    testWidgets('an undone commit hands its message back', (tester) async {
      final host = _Host()
        ..onCall = (op, args) => {'ok': true, 'message': 'Fix the parser'};
      final log = await _pumpMenu(tester, host);
      await _open(tester, 'Commit');
      await tester.tap(find.text('Undo last commit'));
      await tester.pumpAndSettle();
      expect(log, ['busy', 'refreshed', 'message Fix the parser']);
      expect(find.text('Last commit undone'), findsOneWidget);
    });

    testWidgets('git’s own message shows when there is no code for it', (
      tester,
    ) async {
      final host = _Host()
        ..onCall = (op, args) => {
          'ok': false,
          'reason': 'git_failed',
          'error': 'fatal: unable to access the remote',
        };
      await _pumpMenu(tester, host);
      await _open(tester);
      await tester.tap(find.text('Fetch'));
      await tester.pumpAndSettle();
      expect(find.text('fatal: unable to access the remote'), findsOneWidget);
    });

    testWidgets('dropping every stash asks first and can be called off', (
      tester,
    ) async {
      final ops = <String>[];
      final host = _Host()
        ..onCall = (op, args) {
          ops.add(op);
          return op == 'worktree.stashList'
              ? {
                  'ok': true,
                  'stashes': [
                    {'index': 0, 'message': 'WIP on feature/a', 'at': null},
                  ],
                }
              : {'ok': true};
        };
      await _pumpMenu(tester, host);
      await _open(tester, 'Stash');
      await tester.tap(find.text('Drop all…'));
      await tester.pumpAndSettle();
      expect(find.text('Drop all stashes?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(ops, ['worktree.stashList']);

      await _open(tester, 'Stash');
      await tester.tap(find.text('Drop all…'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Drop'));
      await tester.pumpAndSettle();
      expect(ops.last, 'worktree.stashDrop');
      expect(find.text('All stashes dropped'), findsOneWidget);
    });

    testWidgets('an unmerged branch is deleted only after a second yes', (
      tester,
    ) async {
      final deletes = <Object?>[];
      final host = _Host()
        ..onCall = (op, args) {
          if (op == 'worktree.listBranches') {
            return {
              'ok': true,
              'current': 'feature/a',
              'detached': false,
              'refs': [
                {'name': 'feature/a', 'kind': 'branch', 'current': true},
                {'name': 'old-idea', 'kind': 'branch', 'current': false},
                {'name': 'origin/main', 'kind': 'remote', 'current': false},
              ],
            };
          }
          deletes.add(args['force']);
          return args['force'] == true
              ? {'ok': true}
              : {'ok': false, 'reason': 'not_merged'};
        };
      await _pumpMenu(tester, host);
      await _open(tester, 'Branch');
      await tester.tap(find.text('Delete…'));
      await tester.pumpAndSettle();
      // Only other local branches are offered.
      expect(find.text('feature/a'), findsNothing);
      expect(find.text('origin/main'), findsNothing);
      await tester.tap(find.text('old-idea'));
      await tester.pumpAndSettle();
      expect(find.text('Delete unmerged branch?'), findsOneWidget);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(deletes, [false, true]);
    });

    testWidgets('the menu opens under the button in RTL too', (tester) async {
      final host = _Host();
      await _pumpMenu(tester, host, textDirection: TextDirection.rtl);
      await _open(tester);
      final button = tester.getRect(
        find.byWidgetPredicate(
          (w) => w is CcIconButton && w.icon == AppIcons.moreHorizontal,
        ),
      );
      final row = tester.getRect(find.text('Pull'));
      expect(row.top, greaterThan(button.bottom));
      // Anchored to the button's start-side edge (the left, in RTL), inside
      // the window.
      expect(row.left, greaterThanOrEqualTo(0));
      expect(row.left, lessThan(400));
    });
  });
}
