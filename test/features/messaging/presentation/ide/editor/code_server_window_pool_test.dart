import 'package:control_center/features/messaging/presentation/ide/editor/code_server_window_pool.dart';
import 'package:control_center/shared/editor/editor_layout_controller.dart';
import 'package:control_center/shared/editor/editor_layout_node.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:flutter_test/flutter_test.dart';

const _kind = 'codeServer';

EditorTab _file(String path, {String space = 's1', String? repo}) => EditorTab(
  kind: _kind,
  label: path,
  args: {'spaceId': space, 'repoId': ?repo, 'path': path},
);

EditorTab _other(String label) => EditorTab(kind: 'chat', label: label);

CodeServerTarget? _targetOf(EditorTab tab) => tab.kind == _kind
    ? CodeServerTarget(
        spaceId: tab.args['spaceId']! as String,
        repoId: tab.args['repoId'] as String?,
        path: tab.args['path'] as String?,
      )
    : null;

class _Harness {
  _Harness(List<EditorTab> tabs) {
    final group = EditorTabGroupController();
    for (final t in tabs) {
      group.insert(group.tabs.length, t);
    }
    group.selectedIndex = 0;
    layout = EditorLayoutController.single(controller: group);
    pool = CodeServerWindowPool(
      targetOf: _targetOf,
      openFile: (worktree, windowId, path, line) async =>
          opens.add('$windowId:$path'),
      closeFile: (worktree, path) async => closes.add(path),
    )..attach(layout);
    addTearDown(dispose);
  }

  late final EditorLayoutController layout;
  late final CodeServerWindowPool pool;
  final opens = <String>[];
  final closes = <String>[];
  bool _disposed = false;

  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    pool.dispose();
    layout.dispose();
  }

  EditorTabGroupController get leaf0 =>
      (layout.root is EditorLeafNode
              ? layout.root as EditorLeafNode
              : (layout.root as EditorSplitNode).children.first
                    as EditorLeafNode)
          .controller;

  void select(EditorTab tab) {
    final leafId = layout.leafIdContaining(tab)!;
    layout.focusOrOpenInLeaf(leafId, (t) => identical(t, tab), () => tab);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a tab switch moves the one window and switches its file', () {
    final a = _file('lib/a.dart');
    final b = _file('lib/b.dart');
    final h = _Harness([a, b]);

    final window = h.pool.windowOf(a)!;
    expect(window.boot.path, 'lib/a.dart');
    h.pool.bridgeReady(window, 'w1');
    expect(h.opens, isEmpty, reason: 'the window booted on a.dart');

    h.select(b);
    expect(h.pool.windowOf(b), same(window));
    expect(h.pool.windowOf(a), isNull);
    expect(h.pool.parked, isEmpty);
    expect(h.opens, ['w1:lib/b.dart']);

    h.select(a);
    expect(h.pool.windowOf(a), same(window));
    expect(h.opens, ['w1:lib/b.dart', 'w1:lib/a.dart']);
  });

  test('a switch before the bridge is up waits for it', () {
    final a = _file('lib/a.dart');
    final b = _file('lib/b.dart');
    final c = _file('lib/c.dart');
    final h = _Harness([a, b, c]);
    final window = h.pool.windowOf(a)!;

    h
      ..select(b)
      ..select(c);
    expect(h.opens, isEmpty);

    h.pool.bridgeReady(window, 'w1');
    expect(h.opens, ['w1:lib/c.dart']);
  });

  test('a remounted window re-requests its owner file on the new bridge', () {
    final a = _file('lib/a.dart');
    final b = _file('lib/b.dart');
    final h = _Harness([a, b]);
    final window = h.pool.windowOf(a)!;
    h.pool.bridgeReady(window, 'w1');
    h.select(b);

    h.pool.windowBooting(window);
    expect(window.shownPath, 'lib/a.dart');
    h.pool.bridgeReady(window, 'w2');
    expect(h.opens.last, 'w2:lib/b.dart');
  });

  test(
    'a non-editor tab parks the window and the next editor tab takes it',
    () {
      final a = _file('lib/a.dart');
      final chat = _other('chat');
      final b = _file('lib/b.dart');
      final h = _Harness([a, chat, b]);
      final window = h.pool.windowOf(a)!;

      h.select(chat);
      expect(h.pool.parked, [window]);

      h.select(b);
      expect(h.pool.windowOf(b), same(window));
      expect(h.pool.parked, isEmpty);
    },
  );

  test('side-by-side tabs of one worktree get a window each', () {
    final a = _file('lib/a.dart');
    final b = _file('lib/b.dart');
    final h = _Harness([a]);
    h.layout.openInSplit(h.layout.activeLeafId, b, DropEdge.right);

    final wa = h.pool.windowOf(a)!;
    final wb = h.pool.windowOf(b)!;
    expect(wa, isNot(same(wb)));

    // The right pane switches to a chat: its window parks, and comes back for
    // the next editor tab there.
    final chat = _other('chat');
    final rightLeaf = h.layout.leafIdContaining(b)!;
    h.layout.focusOrOpenInLeaf(rightLeaf, (_) => false, () => chat);
    expect(h.pool.parked, [wb]);

    final c = _file('lib/c.dart');
    h.layout.focusOrOpenInLeaf(rightLeaf, (_) => false, () => c);
    expect(h.pool.windowOf(c), same(wb));
    expect(h.pool.windowOf(a), same(wa));
  });

  test('switching spaces retargets the parked window in-place', () {
    final a = _file('lib/a.dart');
    final h = _Harness([a]);
    final wa = h.pool.windowOf(a)!;
    h.pool.bridgeReady(wa, 'w1');

    // Leaving space 1 into space 2 with another editor tab reuses wa in-place.
    final b = _file('lib/b.dart', space: 's2');
    final next = EditorLayoutController.single(
      controller: EditorTabGroupController()..insert(0, b),
    );
    next.activeLeaf.controller.selectedIndex = 0;
    addTearDown(next.dispose);
    h.pool.attach(next);

    expect(h.pool.windowOf(b), same(wa));
    expect(h.pool.parked, isEmpty);
    expect(wa.boot.spaceId, 's2');
    expect(wa.boot.path, 'lib/b.dart');
    expect(wa.isBooting, isTrue);
    expect(wa.bridgeId, isNull);
  });

  test('closing a tab closes its file unless another tab still shows it', () {
    final a = _file('lib/a.dart');
    final b = _file('lib/b.dart');
    final b2 = _file('lib/b.dart');
    final h = _Harness([a, b, b2]);

    h.layout.closeTabByIdentity(b);
    expect(h.closes, isEmpty);
    h.layout.closeTabByIdentity(b2);
    expect(h.closes, ['lib/b.dart']);
  });

  test('a worktree with no tab left keeps at most one parked window', () {
    final a = _file('lib/a.dart');
    final chat = _other('chat');
    final h = _Harness([a, chat]);

    h.layout.closeTabByIdentity(a);
    expect(h.pool.windowOf(a), isNull);
    expect(h.pool.parked, hasLength(1));
    expect(h.closes, ['lib/a.dart']);
  });

  test('an in-editor navigation needs no open when its tab takes over', () {
    final a = _file('lib/a.dart');
    final h = _Harness([a]);
    final window = h.pool.windowOf(a)!;
    h.pool.bridgeReady(window, 'w1');

    expect(h.pool.ownerOfBridge('w1'), same(a));
    h.pool.noteNavigated('w1', 'lib/target.dart');
    final target = _file('lib/target.dart');
    h.leaf0.openTab(target);

    expect(h.pool.windowOf(target), same(window));
    expect(h.opens, isEmpty);
  });

  test('swapping in another layout closes no files', () {
    final a = _file('lib/a.dart');
    final h = _Harness([a]);
    final next = EditorLayoutController.single();

    h.pool.attach(next);
    expect(h.closes, isEmpty);
    expect(h.pool.windowOf(a), isNull);
  });

  test('parked windows are bounded by maxIdleWindows', () {
    final a = _file('lib/a.dart');
    final b = _file('lib/b.dart');
    final h = _Harness([a]);
    h.layout.openInSplit(h.layout.activeLeafId, b, DropEdge.right);
    final wa = h.pool.windowOf(a)!;
    final wb = h.pool.windowOf(b)!;
    expect(wa, isNot(same(wb)));

    // Swap to a layout with no editor tabs: both windows become unowned, so
    // only maxIdleWindows (1) is retained.
    final empty = EditorLayoutController.single();
    addTearDown(empty.dispose);
    h.pool.attach(empty);
    expect(h.pool.parked, hasLength(1));
  });

  testWidgets('parked window expires after idleWindowTtl and evictParked clears it', (
    tester,
  ) async {
    final a = _file('lib/a.dart');
    final chat = _other('chat');
    final group = EditorTabGroupController()
      ..insert(0, a)
      ..insert(1, chat)
      ..selectedIndex = 0;
    final layout = EditorLayoutController.single(controller: group);
    final pool = CodeServerWindowPool(
      targetOf: _targetOf,
      openFile: (_, _, _, _) async {},
      closeFile: (_, _) async {},
      idleWindowTtl: const Duration(seconds: 30),
    )..attach(layout);
    addTearDown(() {
      pool.dispose();
      layout.dispose();
    });

    final leafId = layout.leafIdContaining(chat)!;
    layout.focusOrOpenInLeaf(leafId, (t) => identical(t, chat), () => chat);
    expect(pool.parked, hasLength(1));

    await tester.pump(const Duration(seconds: 29));
    expect(pool.parked, hasLength(1));
    await tester.pump(const Duration(seconds: 1));
    expect(pool.parked, isEmpty);

    // Explicit evictParked() drops a parked window immediately.
    layout.focusOrOpenInLeaf(leafId, (t) => identical(t, a), () => a);
    layout.focusOrOpenInLeaf(leafId, (t) => identical(t, chat), () => chat);
    expect(pool.parked, hasLength(1));
    pool.evictParked();
    expect(pool.parked, isEmpty);
  });
}
