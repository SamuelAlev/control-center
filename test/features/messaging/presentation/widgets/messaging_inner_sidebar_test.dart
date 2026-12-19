import 'dart:async';
import 'dart:ui' show Tristate;

import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_editor_chrome.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_rig_host.dart';
import 'package:control_center/features/messaging/presentation/widgets/conversations_sidebar_section.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_flyout.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folders_list.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_height_reveal.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_hover_card.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_pr_card_list.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_pr_subtitle.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_adornments.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_layout.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_group.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_item.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_menus.dart';
import 'package:control_center/features/messaging/presentation/widgets/spaces_sub_sidebar.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_conversation_tab_order_provider.dart';
import 'package:control_center/features/messaging/providers/space_folder_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/rigs/presentation/rig_tab_surfaces.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/editor/editor_layout_controller.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/fake_rpc_client.dart';

const _workspaceId = 'ws-1';

class _ActiveWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => _workspaceId;
}

PullRequest _pullRequest(int number) => PullRequest(
  id: number,
  number: number,
  title: 'PR $number',
  body: '',
  state: PrState.open,
  isDraft: false,
  author: null,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  repoFullName: 'acme/shop-ui',
  htmlUrl: 'https://example.invalid/acme/shop-ui/pull/$number',
  headRef: 'space/6b2256bb',
  baseRef: 'main',
);

final _space = Space(
  id: 'g-1',
  name: 'Dev Team',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

final _spaceB = Space(
  id: 'g-2',
  name: 'Ops',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

/// Two ACTIVE conversations in `_space` — a space only lists its
/// conversations beneath the row when more than one is live.
final _twoConversations = [
  Conversation(
    id: 'conv-1',
    workspaceId: _workspaceId,
    spaceId: 'g-1',
    title: 'Main thread',
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
  ),
  Conversation(
    id: 'conv-2',
    workspaceId: _workspaceId,
    spaceId: 'g-1',
    title: 'Design review',
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
  ),
];

Repo _repo(String id, String fullName) => Repo(
  id: id,
  name: fullName,
  path: '/src/$id',
  remoteOwner: fullName.split('/').first,
  remoteName: fullName.split('/').last,
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

/// Common provider overrides so the sidebar's per-row providers resolve to
/// cheap defaults instead of reaching for DB/RPC infrastructure.
List<Override> _commonOverrides({
  required List<Space> spaces,
  Set<String> unreadSpaceIds = const {},
  Map<String, List<SpaceParticipant>> participants = const {},
  Map<String, List<PullRequest>> pullRequests = const {},
  FakeRpcHost? rpcHost,
}) => [
  activeWorkspaceIdProvider.overrideWith(_ActiveWorkspaceIdNotifier.new),
  // Hovering a space row prefetches it over RPC; every op answers empty.
  rpcClientProvider.overrideWithValue(
    (rpcHost ??
            (FakeRpcHost()..onCall = (op, args) => const <String, dynamic>{}))
        .client(),
  ),
  workspaceVisibleSpacesProvider(_workspaceId).overrideWithValue(spaces),
  appPreferencesProvider.overrideWithValue(prefs),
  workspacesProvider.overrideWith((ref) => Stream.value(const [])),
  for (final c in spaces) ...[
    spaceStatusProvider(c.id).overrideWithValue(SpaceStatus.idle),
    spaceUnreadProvider(c.id).overrideWithValue(unreadSpaceIds.contains(c.id)),
    spacePrsProvider(c.id).overrideWithValue(pullRequests[c.id] ?? const []),
    spacePrsResolvedProvider(c.id).overrideWithValue(true),
    spaceBranchPullRequestsProvider(
      c.id,
    ).overrideWith((ref) => Stream.value((complete: true, matches: const []))),
    spaceParticipantsProvider(c.id).overrideWith(
      (ref) => Stream.value(participants[c.id] ?? const <SpaceParticipant>[]),
    ),
  ],
];

/// A space with two live conversations — the sidebar lists them under the
/// space row. [unread] lights the unread dot on those conversation ids.
List<Override> _listedConversationOverrides({
  Map<String, bool> unread = const {},
}) => [
  spaceConversationsProvider(
    'g-1',
  ).overrideWith((ref) => Stream.value(_twoConversations)),
  spaceBusyConversationIdsProvider('g-1').overrideWithValue(const <String>{}),
  spaceRunStartedAtProvider(
    'g-1',
  ).overrideWithValue(const <String, DateTime>{}),
  for (final c in _twoConversations)
    conversationUnreadProvider((
      spaceId: 'g-1',
      conversationId: c.id,
    )).overrideWithValue(unread[c.id] ?? false),
];

/// The space list under its heading, as the app sidebar stacks them.
class _SpacesSidebar extends StatelessWidget {
  const _SpacesSidebar();

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [SpacesSidebarHeader(), ConversationsSidebarSection()],
  );
}

/// Hosts [ConversationsSidebarSection] at a spaces location so the widget's
/// `GoRouterState`/`currentWorkspaceId` reads resolve. The URL is the source of
/// truth for the selected space, so [location] sets the active highlight.
GoRouter _router(String location) => GoRouter(
  initialLocation: location,
  routes: [
    GoRoute(
      path: '/workspaces/:workspaceId/spaces',
      builder: (_, _) => const Scaffold(body: _SpacesSidebar()),
      routes: [
        GoRoute(
          path: ':spaceId',
          builder: (_, _) => const Scaffold(body: _SpacesSidebar()),
        ),
      ],
    ),
  ],
);

Widget _wrap(
  GoRouter router, {
  bool reducedMotion = false,
  TextDirection? textDirection,
}) => CcTheme(
  data: CcThemeData.light(reducedMotion: reducedMotion),
  child: MaterialApp.router(
    routerConfig: router,
    localizationsDelegates: appLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    // Above the navigator, so its overlay (menus, dialogs) follows it too.
    builder: textDirection == null
        ? null
        : (context, child) => Directionality(
            textDirection: textDirection,
            child: child ?? const SizedBox.shrink(),
          ),
  ),
);

late AppPreferences prefs;

Finder _overflowTrigger() => find.byWidgetPredicate(
  (widget) => widget is CcIcon && widget.icon == AppIcons.moreVertical,
);
Color _overflowTriggerWash(WidgetTester tester) {
  final decoration = tester.widget<DecoratedBox>(
    find.ancestor(
      of: _overflowTrigger(),
      matching: find.byWidgetPredicate(
        (widget) => widget is DecoratedBox && widget.child is CcIcon,
      ),
    ),
  );
  return (decoration.decoration as BoxDecoration).color!;
}

double _spaceCardHeight(WidgetTester tester, String name) {
  return tester
      .getSize(
        find.ancestor(
          of: find.text(name),
          matching: find.byType(SpaceSidebarGroup),
        ),
      )
      .height;
}

/// The open card grows over several frames. One elapsed pump advances it by
/// a single slice, so a conversation is not inside the card until it settles.
Future<void> _pumpOpenCard(WidgetTester tester) async {
  await tester.pump();
  for (var i = 0; i < 24; i++) {
    await tester.pump(const Duration(milliseconds: 32));
  }
}

/// Steps the reveal. A frame advances it by at most one 60Hz slice, so a
/// single long [WidgetTester.pump] does not finish the travel.
Future<void> _elapseReveal(WidgetTester tester, Duration total) async {
  var left = total.inMilliseconds;
  while (left > 0) {
    final step = left < 16 ? left : 16;
    await tester.pump(Duration(milliseconds: step));
    left -= step;
  }
}

/// Hovers [row] so its overflow trigger takes layout space, then opens the
/// dropdown. Widget tests default to a touch pointer, so hover is a real
/// mouse move, matching the production reveal.
Future<void> _openOverflow(WidgetTester tester, Finder row) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  try {
    await mouse.moveTo(tester.getCenter(row));
    await tester.pump();
    await tester.tap(_overflowTrigger());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  } finally {
    await mouse.removePointer();
  }
}

/// A folder as the server lists it to this person.
SpaceFolderView _folder(
  String id,
  String name,
  List<String> spaceIds, {
  bool canEdit = true,
  bool canDelete = true,
  bool shared = false,
  SpaceFolderIcon? icon,
  SpaceFolderColor color = SpaceFolderColor.neutral,
}) => SpaceFolderView(
  folder: SpaceFolder(
    id: id,
    workspaceId: _workspaceId,
    name: name,
    icon: icon,
    color: color,
    createdByUserId: 'user-1',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  ),
  spaceIds: spaceIds,
  canEdit: canEdit,
  canShare: canEdit,
  canDelete: canDelete,
  shared: shared,
);

/// A fake server holding the workspace's folders. Folder ops go through the
/// real repository, change the folders the way the server does (a space sits
/// in at most one folder) and are pushed back to the sidebar; preference
/// writes are echoed like the server's own-preferences stream.
class _FolderServerFixture {
  _FolderServerFixture(List<SpaceFolderView> folders)
    : _folders = [...folders] {
    host.onCall = (op, args) {
      if (op != 'prefs.set' && !op.contains('Folder')) {
        // The sidebar's own reads (hover prefetch) answer empty.
        return const <String, dynamic>{};
      }
      ops.add([op, args]);
      onOp?.call(op);
      switch (op) {
        case 'messaging.createSpaceFolder':
          final id = 'folder-${++_created}';
          final spaceIds = [...?(args['space_ids'] as List?)?.cast<String>()];
          _unfile(spaceIds);
          _folders.add(_folder(id, args['name'] as String, spaceIds));
          _publish();
          return {'folder_id': id};
        case 'messaging.moveSpaceToFolder':
          final spaceId = args['space_id'] as String;
          final folderId = args['folder_id'] as String?;
          _unfile([spaceId]);
          if (folderId != null) {
            _replace(folderId, (view) => [...view.spaceIds, spaceId]);
          }
          _publish();
        case 'messaging.deleteSpaceFolder':
          _folders.removeWhere((view) => view.folder.id == args['folder_id']);
          _publish();
        case 'prefs.set':
          prefs[args['key'] as String] = args['value'] as String;
          _prefUpdates.add(Map.of(prefs));
      }
      return const <String, dynamic>{'ok': true};
    };
    addTearDown(() async {
      await _updates.close();
      await _prefUpdates.close();
      await host.close();
    });
  }

  final List<SpaceFolderView> _folders;
  final FakeRpcHost host = FakeRpcHost();
  final StreamController<List<SpaceFolderView>> _updates =
      StreamController<List<SpaceFolderView>>.broadcast();
  final StreamController<Map<String, String>> _prefUpdates =
      StreamController<Map<String, String>>.broadcast();
  final Map<String, String> prefs = {};
  int _created = 0;

  /// Folder ops and preference writes sent, as `[op, args]`.
  final List<List<Object>> ops = [];
  void Function(String op)? onOp;

  /// The folder ops sent, preference writes left out.
  List<List<Object>> get folderOps => [
    for (final op in ops)
      if (op.first != 'prefs.set') op,
  ];

  /// Each `messaging.moveSpaceToFolder` as `[space, folder or null]`.
  List<List<String?>> get moves => [
    for (final op in ops)
      if (op.first == 'messaging.moveSpaceToFolder')
        [
          (op.last as Map)['space_id'] as String,
          (op.last as Map)['folder_id'] as String?,
        ],
  ];

  /// Each folder's spaces on the server, in folder order.
  List<List<String>> get memberships => [
    for (final view in _folders) view.spaceIds,
  ];

  void _unfile(List<String> spaceIds) {
    for (final view in [..._folders]) {
      if (view.spaceIds.any(spaceIds.contains)) {
        _replace(
          view.folder.id,
          (view) => [
            for (final id in view.spaceIds)
              if (!spaceIds.contains(id)) id,
          ],
        );
      }
    }
  }

  void _replace(
    String folderId,
    List<String> Function(SpaceFolderView view) spaceIds,
  ) {
    final index = _folders.indexWhere((view) => view.folder.id == folderId);
    final view = _folders[index];
    _folders[index] = SpaceFolderView(
      folder: view.folder,
      spaceIds: spaceIds(view),
      canEdit: view.canEdit,
      canShare: view.canShare,
      canDelete: view.canDelete,
      shared: view.shared,
    );
  }

  void _publish() => _updates.add(List.of(_folders));

  List<Override> overrides(List<Space> spaces) => [
    ..._commonOverrides(spaces: spaces, rpcHost: host),
    spaceFolderViewsProvider(_workspaceId).overrideWith((ref) async* {
      // The current folders, not the first ones: the watch re-subscribes.
      yield List.of(_folders);
      yield* _updates.stream;
    }),
    ownServerPrefsProvider.overrideWith((ref) async* {
      yield Map.of(prefs);
      yield* _prefUpdates.stream;
    }),
  ];
}

/// The new-folder dialog's name field (its icon tab has a search field too).
Finder _folderNameField(AppLocalizations l10n) => find.byWidgetPredicate(
  (widget) => widget is CcTextField && widget.hintText == l10n.folderName,
);

/// Whether the folder row named [folderName] carries the mark labelled
/// [label] (pinned, shared).
Finder _folderMark(String folderName, String label) => find.descendant(
  of: find.widgetWithText(CcSidebarItem, folderName),
  matching: find.byWidgetPredicate(
    (widget) => widget is Semantics && widget.properties.label == label,
  ),
);

/// A point inside the space list's context area that no row covers, as low
/// as possible: where a right-click reaches the empty-area menu.
Offset _emptyListPoint(WidgetTester tester) {
  final area = tester.getRect(find.byType(SpaceSidebarContextArea));
  Rect rectOf(Element element) {
    final box = element.renderObject! as RenderBox;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  final rows = [
    for (final element in find.byType(SpaceSidebarGroup).evaluate())
      rectOf(element),
    for (final element in find.byType(CcSidebarItem).evaluate())
      rectOf(element),
  ];
  final x = area.center.dx;
  for (var y = area.bottom - 1; y > area.top; y--) {
    final point = Offset(x, y);
    if (!rows.any((row) => row.contains(point))) {
      return point;
    }
  }
  fail('the space list has no empty area outside its rows: $area, $rows');
}

Future<void> _openFolderMenu(WidgetTester tester, String folderName) async {
  await tester.tapAt(
    tester.getCenter(find.text(folderName)) + const Offset(8, 2),
    buttons: kSecondaryMouseButton,
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> _openFolderDelete(
  WidgetTester tester, {
  required String folderName,
}) async {
  final l10n = await appLocalizationsDelegate.load(const Locale('en'));
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  await mouse.addPointer(location: Offset.zero);
  try {
    await mouse.moveTo(tester.getCenter(find.text(folderName)));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel(l10n.spaceFolderActions));
    await tester.pump();
  } finally {
    await mouse.removePointer();
  }
  await tester.tap(find.text(l10n.deleteSpaceFolder));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> _dragSpaceTo(
  WidgetTester tester,
  String spaceName,
  Finder target,
) => _dragSpaceToPosition(tester, spaceName, () => tester.getCenter(target));

Future<void> _dragSpaceToPosition(
  WidgetTester tester,
  String spaceName,
  Offset Function() target,
) async {
  final gesture = await tester.startGesture(
    tester.getCenter(find.text(spaceName)),
    kind: PointerDeviceKind.mouse,
  );
  await gesture.moveBy(const Offset(35, 0));
  await tester.pump();
  await gesture.moveTo(target());
  await tester.pump();
  await gesture.up();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Offset _freeSidebarPosition(WidgetTester tester) {
  final list = tester.getRect(find.byType(SpaceFoldersList));
  return Offset(list.center.dx, list.bottom + 36);
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    prefs = AppPreferences.inMemory();
  });

  group('ConversationsSidebarSection', () {
    testWidgets('renders the Spaces section label', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: const []),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The section label renders as an eyebrow.
      expect(find.text('Spaces'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('shows empty state hint when no spaces', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: const []),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('No spaces yet'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('renders space items by name', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: [_space]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Dev Team'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('folder accordion hides only its member spaces', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space, _spaceB]),
            spaceFoldersProvider(_workspaceId).overrideWithValue([
              _folder('folder-1', 'Active work', ['g-1']),
            ]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Active work'), findsOneWidget);
      expect(find.text('Dev Team'), findsOneWidget);
      expect(find.text('Ops'), findsOneWidget);

      await tester.tap(find.text('Active work'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Dev Team'), findsNothing);
      expect(find.text('Ops'), findsOneWidget);

      await tester.tap(find.text('Active work'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Dev Team'), findsOneWidget);
      await tester.pumpWidget(Container());
    });

    testWidgets('a rest on a space row raises the flyout beside the sidebar; '
        'it then follows the pointer, and a sweep raises nothing', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(
            spaces: [_space, _spaceB],
            pullRequests: {
              _space.id: [_pullRequest(761)],
            },
          ),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      addTearDown(() => tester.pumpWidget(Container()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final card = find.byType(SpaceHoverCard);
      Finder row(String name) => find.ancestor(
        of: find.text(name),
        matching: find.byType(SpaceFlyoutTarget),
      );
      String shownName() => tester.widget<SpaceHoverCard>(card).name;
      const short = Duration(milliseconds: 200);
      expect(short, lessThan(kSpaceFlyoutDwell));

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      // A sweep: each row restarts the wait, so the time on the first row
      // never counts for the second.
      await mouse.moveTo(tester.getCenter(row('Dev Team')));
      await tester.pump(short);
      await mouse.moveTo(tester.getCenter(row('Ops')));
      await tester.pump(short);
      expect(card, findsNothing);

      // Resting there raises it.
      await tester.pump(kSpaceFlyoutDwell);
      await tester.pump(const Duration(milliseconds: 300));
      expect(card, findsOneWidget);
      expect(shownName(), 'Ops');
      // The panel's caption size, not the row's text style carried over.
      expect(
        DefaultTextStyle.of(
          tester.element(find.byType(SpaceHoverCard)),
        ).style.fontSize,
        CcTypography.caption.fontSize,
      );
      // Beside the sidebar with air between, level with its row, never on it.
      final ops = tester.getRect(row('Ops'));
      final panel = tester.getRect(
        find.ancestor(of: card, matching: find.byType(DecoratedBox)).first,
      );
      expect(panel.left, greaterThanOrEqualTo(ops.right + kSpaceFlyoutGap));
      expect(panel.top, closeTo(ops.top, 0.5));

      // Up already: the next row takes it at once and it slides there.
      await mouse.moveTo(tester.getCenter(row('Dev Team')));
      await tester.pump();
      expect(card, findsOneWidget);
      expect(shownName(), 'Dev Team');
      // The name's own tooltip and the pull request line's stay away.
      expect(find.byType(SpacePrCardList), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 40));
      final dev = tester.getRect(row('Dev Team'));
      double top() => tester
          .getRect(
            find.ancestor(of: card, matching: find.byType(DecoratedBox)).first,
          )
          .top;
      expect(top(), inExclusiveRange(dev.top, ops.top), reason: 'mid-slide');
      await tester.pump(const Duration(milliseconds: 300));
      expect(top(), closeTo(dev.top, 0.5));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Dev Team'), findsNWidgets(2));

      // Off the list it goes, and the next row waits again.
      await mouse.moveTo(Offset.zero);
      await tester.pump(kSpaceFlyoutLinger);
      await tester.pump();
      expect(card, findsNothing);
      await mouse.moveTo(tester.getCenter(row('Ops')));
      await tester.pump(short);
      expect(card, findsNothing);
      await mouse.moveTo(Offset.zero);
      await tester.pump(const Duration(seconds: 1));
      expect(card, findsNothing);
    });

    testWidgets('folder overflow only activates when hovered, like spaces', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            spaceFoldersProvider(_workspaceId).overrideWithValue([
              _folder('one', 'Planning', ['g-1']),
              _folder('two', 'Delivery', const []),
            ]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(_overflowTrigger(), findsNothing);
      expect(
        find.descendant(
          of: find.widgetWithText(CcSidebarItem, 'Delivery'),
          matching: find.byIcon(AppIcons.chevronDown),
        ),
        findsNothing,
      );
      expect(
        find.descendant(
          of: find.widgetWithText(CcSidebarItem, 'Planning'),
          matching: find.byIcon(AppIcons.chevronDown),
        ),
        findsOneWidget,
      );

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(tester.getCenter(find.text('Planning')));
      await tester.pump();
      expect(_overflowTriggerWash(tester).a, 0);
      final folderMenuX = tester.getCenter(_overflowTrigger()).dx;
      await mouse.moveTo(tester.getCenter(_overflowTrigger()));
      await tester.pump();
      expect(_overflowTriggerWash(tester).a, closeTo(0.16, 0.001));
      await mouse.moveTo(tester.getCenter(find.text('Dev Team')));
      await tester.pump();
      expect(_overflowTriggerWash(tester).a, 0);
      final spaceMenuX = tester.getCenter(_overflowTrigger()).dx;
      // The folder's caret keeps the end column, a space row's overflow axis;
      // the folder's own overflow sits one column in from it.
      final caretX = tester
          .getCenter(
            find.descendant(
              of: find.widgetWithText(CcSidebarItem, 'Planning'),
              matching: find.byIcon(AppIcons.chevronDown),
            ),
          )
          .dx;
      expect(caretX, closeTo(spaceMenuX, 0.5));
      expect(
        folderMenuX,
        closeTo(spaceMenuX - kSpaceSidebarTrailingControl, 0.5),
      );
      // An empty folder has no caret: its overflow takes the end column.
      await mouse.moveTo(tester.getCenter(find.text('Delivery')));
      await tester.pump();
      expect(tester.getCenter(_overflowTrigger()).dx, closeTo(spaceMenuX, 0.5));
      await mouse.moveTo(tester.getCenter(_overflowTrigger()));
      await tester.pump();
      expect(_overflowTriggerWash(tester).a, closeTo(0.16, 0.001));
      await mouse.moveTo(Offset.zero);
      await tester.pump();
      expect(_overflowTrigger(), findsNothing);
      await mouse.removePointer();
      await tester.pumpWidget(Container());
    });

    testWidgets('a mouse drag survives the card remounting under the pointer', (
      tester,
    ) async {
      final fixture = _FolderServerFixture(const []);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final drag = await tester.startGesture(
        tester.getCenter(find.text('Ops')),
        kind: PointerDeviceKind.mouse,
      );
      // A mouse starts the drag inside the press's slop, so the card is
      // replaced by `childWhenDragging` while its press is still held.
      await drag.moveBy(const Offset(3, 0));
      await tester.pump();
      await drag.moveBy(const Offset(40, 0));
      await tester.pump();
      await drag.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);
    });

    testWidgets('dragging spaces shows an unfile drop zone and moves them', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
        _folder('two', 'Delivery', const []),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _dragSpaceTo(tester, 'Ops', find.text('Delivery'));
      expect(fixture.moves, [
        ['g-2', 'two'],
      ]);
      expect(fixture.memberships, [
        ['g-1'],
        ['g-2'],
      ]);
      expect(
        find.descendant(
          of: find.widgetWithText(CcSidebarItem, 'Delivery'),
          matching: find.byIcon(AppIcons.chevronDown),
        ),
        findsOneWidget,
      );

      await _dragSpaceTo(tester, 'Ops', find.text('Planning'));
      expect(fixture.moves.last, ['g-2', 'one']);
      expect(fixture.memberships, [
        ['g-1', 'g-2'],
        isEmpty,
      ]);
      expect(
        find.descendant(
          of: find.widgetWithText(CcSidebarItem, 'Delivery'),
          matching: find.byIcon(AppIcons.chevronDown),
        ),
        findsNothing,
      );

      final zone = find.byKey(const ValueKey('unfile-space-drop-zone'));
      expect(zone, findsNothing);
      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Ops')),
        kind: PointerDeviceKind.mouse,
      );
      await gesture.moveBy(const Offset(35, 0));
      await tester.pump();
      expect(zone, findsOneWidget);
      expect(tester.getSize(zone).height, 48);
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.removeSpaceFromFolder), findsOneWidget);
      BoxDecoration decoration() =>
          tester.widget<AnimatedContainer>(zone).decoration! as BoxDecoration;
      final tokens = tester.element(zone).ds;
      expect(decoration().border!.top.color, tokens.borderSecondary);
      await gesture.moveTo(tester.getCenter(zone));
      await tester.pump();
      expect(decoration().border!.top.color, tokens.accent);
      await gesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(zone, findsNothing);
      expect(fixture.moves.last, ['g-2', null]);
      expect(fixture.memberships, [
        ['g-1'],
        isEmpty,
      ]);
      expect(fixture.ops, hasLength(3));
      expect(
        find.ancestor(
          of: find.text('Ops'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsNothing,
      );
      final unfiledGesture = await tester.startGesture(
        tester.getCenter(find.text('Ops')),
        kind: PointerDeviceKind.mouse,
      );
      await unfiledGesture.moveBy(const Offset(35, 0));
      await tester.pump();
      expect(zone, findsNothing);
      await unfiledGesture.up();
      await tester.pump();
      expect(fixture.ops, hasLength(3));
      await tester.pumpWidget(Container());
    });

    testWidgets(
      'compact sidebar drags into folders, free space and onto spaces',
      (tester) async {
        final fixture = _FolderServerFixture([
          _folder('one', 'Planning', const []),
        ]);
        final router = GoRouter(
          initialLocation: spacesRoute(_workspaceId),
          routes: [
            GoRoute(
              path: '/workspaces/:workspaceId/spaces',
              builder: (_, _) => const Scaffold(
                body: SizedBox(width: 240, child: SpacesSubSidebar()),
              ),
            ),
          ],
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: fixture.overrides([_space, _spaceB]),
            child: _wrap(router),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        await _dragSpaceTo(tester, 'Dev Team', find.text('Planning'));
        expect(fixture.moves, [
          ['g-1', 'one'],
        ]);
        expect(fixture.memberships, [
          ['g-1'],
        ]);
        final drag = await tester.startGesture(
          tester.getCenter(find.text('Dev Team')),
          kind: PointerDeviceKind.mouse,
        );
        await drag.moveBy(const Offset(35, 0));
        await tester.pump();
        final zone = find.byKey(const ValueKey('unfile-space-drop-zone'));
        expect(zone, findsOneWidget);
        final list = tester.getRect(find.byType(SpaceFoldersList));
        await drag.moveTo(Offset(list.right + 60, list.center.dy));
        await tester.pump();
        await drag.up();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(zone, findsNothing);
        // Dropped in the main pane: the space stays filed.
        expect(fixture.ops, hasLength(1));
        await _dragSpaceToPosition(
          tester,
          'Dev Team',
          () => _freeSidebarPosition(tester),
        );
        expect(fixture.moves.last, ['g-1', null]);
        expect(fixture.memberships, [isEmpty]);
        expect(fixture.ops, hasLength(2));

        await _dragSpaceTo(tester, 'Dev Team', find.text('Ops'));
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        expect(find.text(l10n.newSpaceFolder), findsWidgets);
        expect(find.byType(CcDialog), findsOneWidget);
        await tester.enterText(_folderNameField(l10n), 'Paired');
        await tester.pump();
        await tester.tap(find.text(l10n.create));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(fixture.ops.last, [
          'messaging.createSpaceFolder',
          {
            'workspace_id': _workspaceId,
            'name': 'Paired',
            'icon': null,
            'color': 'neutral',
            'space_ids': ['g-2', 'g-1'],
          },
        ]);
        expect(fixture.memberships.last, ['g-2', 'g-1']);
        expect(fixture.ops, hasLength(3));
        await tester.pumpWidget(Container());
      },
    );

    testWidgets('dropping a space on its own folder sends nothing', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      // Unmount while the fake server is still open, even on a failure.
      addTearDown(() => tester.pumpWidget(Container()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _dragSpaceTo(tester, 'Dev Team', find.text('Planning'));
      expect(fixture.memberships, [
        ['g-1'],
      ]);
      expect(fixture.ops, isEmpty);
      await tester.pumpWidget(Container());
    });

    testWidgets(
      'dragging between spaces asks for a name before creating a folder',
      (tester) async {
        final fixture = _FolderServerFixture(const []);
        await tester.pumpWidget(
          ProviderScope(
            overrides: fixture.overrides([_space, _spaceB]),
            child: _wrap(_router(spacesRoute(_workspaceId))),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));

        await _dragSpaceTo(tester, 'Ops', find.text('Dev Team'));
        expect(find.byType(CcDialog), findsOneWidget);
        expect(find.text(l10n.newSpaceFolder), findsWidgets);
        expect(fixture.ops, isEmpty);
        await tester.tap(find.text(l10n.cancel));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(fixture.ops, isEmpty);
        expect(find.text('Ops'), findsOneWidget);

        await _dragSpaceTo(tester, 'Ops', find.text('Dev Team'));
        await tester.enterText(_folderNameField(l10n), 'Shared work');
        await tester.pump();
        await tester.tap(find.text(l10n.create));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(fixture.folderOps, hasLength(1));
        expect(fixture.folderOps.single.first, 'messaging.createSpaceFolder');
        expect((fixture.folderOps.single.last as Map)['space_ids'], [
          'g-1',
          'g-2',
        ]);
        expect((fixture.folderOps.single.last as Map)['name'], 'Shared work');
        for (final name in ['Dev Team', 'Ops']) {
          expect(
            find.ancestor(
              of: find.text(name),
              matching: find.byType(CcSidebarBranch),
            ),
            findsOneWidget,
          );
        }
        await tester.pumpWidget(Container());
      },
    );

    testWidgets('dragging filed spaces together refiles them in the new '
        'folder', (tester) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
        _folder('two', 'Delivery', ['g-2']),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await _dragSpaceTo(tester, 'Ops', find.text('Dev Team'));
      expect(fixture.ops, isEmpty);
      await tester.enterText(_folderNameField(l10n), 'New work');
      await tester.pump();
      await tester.tap(find.text(l10n.create));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      // One create files both: the server takes them out of their old folders.
      expect(fixture.ops, hasLength(1));
      expect(fixture.moves, isEmpty);
      expect((fixture.ops.single.last as Map)['space_ids'], ['g-1', 'g-2']);
      expect(fixture.memberships, [
        isEmpty,
        isEmpty,
        ['g-1', 'g-2'],
      ]);
      for (final name in ['Planning', 'Delivery']) {
        expect(
          find.descendant(
            of: find.widgetWithText(CcSidebarItem, name),
            matching: find.byIcon(AppIcons.chevronDown),
          ),
          findsNothing,
        );
      }
      await tester.pumpWidget(Container());
    });

    testWidgets('space overflow opens a picker and files into a new folder', (
      tester,
    ) async {
      final fixture = _FolderServerFixture(const []);
      final port = _FakeMessagingPort();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...fixture.overrides([_space, _spaceB]),
            messagingServiceProvider.overrideWithValue(port),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await _openOverflow(tester, find.text('Ops'));
      await tester.tap(find.text(l10n.moveSpaceToFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.noSpaceFoldersYet), findsOneWidget);
      await tester.tap(find.text(l10n.newSpaceFolder));
      await tester.pump();
      await tester.enterText(find.byType(CcTextField), 'Active work');
      await tester.tap(find.text(l10n.create));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      // The folder is created with the space already in it: no second move.
      expect(fixture.ops, [
        [
          'messaging.createSpaceFolder',
          {
            'workspace_id': _workspaceId,
            'name': 'Active work',
            'icon': null,
            'color': 'neutral',
            'space_ids': ['g-2'],
          },
        ],
      ]);
      expect(
        find.ancestor(
          of: find.text('Ops'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsOneWidget,
      );

      await _openFolderDelete(tester, folderName: 'Active work');
      expect(find.text(l10n.keepSpacesInFolder), findsOneWidget);
      expect(port.deleted, isEmpty);
      await tester.tap(find.text(l10n.deleteSpaceFolder).last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.ops.last, [
        'messaging.deleteSpaceFolder',
        {'workspace_id': _workspaceId, 'folder_id': 'folder-1'},
      ]);
      expect(fixture.memberships, isEmpty);
      expect(port.deleted, isEmpty);
      expect(find.text('Ops'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.text('Ops'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsNothing,
      );
      await tester.pumpWidget(Container());
    });

    testWidgets('picker moves a filed space between folders and unfiles it', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
        _folder('two', 'Delivery', const []),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await _openOverflow(tester, find.text('Dev Team'));
      await tester.tap(find.text(l10n.moveSpaceToFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Delivery').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.moves, [
        ['g-1', 'two'],
      ]);
      expect(fixture.memberships, [
        isEmpty,
        ['g-1'],
      ]);
      expect(
        find.ancestor(
          of: find.text('Dev Team'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsOneWidget,
      );

      await _openOverflow(tester, find.text('Dev Team'));
      await tester.tap(find.text(l10n.moveSpaceToFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text(l10n.removeSpaceFromFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.moves.last, ['g-1', null]);
      expect(fixture.memberships, [isEmpty, isEmpty]);
      expect(
        find.ancestor(
          of: find.text('Dev Team'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsNothing,
      );
      await tester.pumpWidget(Container());
    });

    testWidgets('the picker offers only folders the person can file in', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', const []),
        _folder('two', 'Read only', const [], canEdit: false),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await _openOverflow(tester, find.text('Dev Team'));
      await tester.tap(find.text(l10n.moveSpaceToFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final dialog = find.byType(CcDialog);
      expect(
        find.descendant(of: dialog, matching: find.text('Planning')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('Read only')),
        findsNothing,
      );
      await tester.tap(find.text(l10n.cancel));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.ops, isEmpty);
      await tester.pumpWidget(Container());
    });

    testWidgets('compact space overflow files via the folder picker', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', const []),
      ]);
      final router = GoRouter(
        initialLocation: spacesRoute(_workspaceId),
        routes: [
          GoRoute(
            path: '/workspaces/:workspaceId/spaces',
            builder: (_, _) => const Scaffold(
              body: SizedBox(width: 240, child: SpacesSubSidebar()),
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space]),
          child: _wrap(router),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      await _openOverflow(tester, find.text('Dev Team'));
      await tester.tap(find.text(l10n.moveSpaceToFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Planning').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.moves, [
        ['g-1', 'one'],
      ]);
      expect(fixture.memberships, [
        ['g-1'],
      ]);
      expect(
        find.ancestor(
          of: find.text('Dev Team'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsOneWidget,
      );
      await tester.pumpWidget(Container());
    });

    testWidgets('folder deletion cancel preserves membership and spaces', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
      ]);
      final port = _FakeMessagingPort();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...fixture.overrides([_space]),
            messagingServiceProvider.overrideWithValue(port),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      await _openFolderDelete(tester, folderName: 'Planning');
      expect(tester.widget<CcCheckbox>(find.byType(CcCheckbox)).value, isFalse);
      await tester.tap(find.byType(CcCheckbox));
      await tester.pump();
      expect(tester.widget<CcCheckbox>(find.byType(CcCheckbox)).value, isTrue);
      await tester.tap(find.text(l10n.cancel));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.ops, isEmpty);
      expect(port.deleted, isEmpty);
      expect(find.text('Planning'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.text('Dev Team'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsOneWidget,
      );
      await tester.pumpWidget(Container());
    });

    testWidgets(
      'checked folder deletion deletes only current workspace spaces before folder',
      (tester) async {
        final fixture = _FolderServerFixture([
          _folder('one', 'Planning', ['g-1', 'stale', 'g-2']),
        ]);
        final port = _FakeMessagingPort();
        final events = <String>[];
        port.onDelete = (id) => events.add('delete:$id');
        fixture.onOp = events.add;
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ...fixture.overrides([_space, _spaceB]),
              workspaceSpacesProvider(
                _workspaceId,
              ).overrideWith((ref) => Stream.value([_space, _spaceB])),
              messagingServiceProvider.overrideWithValue(port),
            ],
            child: Consumer(
              builder: (context, ref, _) {
                // The real sidebar watches this stream through visible spaces.
                ref.watch(workspaceSpacesProvider(_workspaceId));
                return _wrap(_router(spacesRoute(_workspaceId)));
              },
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        await _openFolderDelete(tester, folderName: 'Planning');
        expect(
          tester.widget<CcCheckbox>(find.byType(CcCheckbox)).value,
          isFalse,
        );
        expect(fixture.ops, isEmpty);
        expect(port.deleted, isEmpty);
        await tester.tap(find.byType(CcCheckbox));
        await tester.pump();
        expect(
          tester.widget<CcCheckbox>(find.byType(CcCheckbox)).value,
          isTrue,
        );
        expect(find.text(l10n.deleteFolderWithSpacesWarning), findsOneWidget);
        await tester.tap(find.text(l10n.deleteFolderAndSpaces));
        await tester.pumpAndSettle();
        expect(port.deleted, [(_workspaceId, 'g-1'), (_workspaceId, 'g-2')]);
        expect(events, [
          'delete:g-1',
          'delete:g-2',
          'messaging.deleteSpaceFolder',
        ]);
        expect(fixture.memberships, isEmpty);
        expect(find.text('Planning'), findsNothing);
        await tester.pumpWidget(Container());
      },
    );

    testWidgets('contextual list filters inside folders without hiding peers', (
      tester,
    ) async {
      final router = GoRouter(
        initialLocation: spacesRoute(_workspaceId),
        routes: [
          GoRoute(
            path: '/workspaces/:workspaceId/spaces',
            builder: (_, _) => const Scaffold(
              body: SizedBox(width: 240, child: SpacesSubSidebar()),
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space, _spaceB]),
            spaceFoldersProvider(_workspaceId).overrideWithValue([
              _folder('folder-1', 'Active work', ['g-1']),
            ]),
          ],
          child: _wrap(router),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Dev Team'), findsOneWidget);
      await tester.enterText(find.byType(CcTextField), 'Ops');
      await tester.pump();
      expect(find.text('Dev Team'), findsNothing);
      expect(
        find.descendant(
          of: find.byType(SpaceSidebarItem),
          matching: find.text('Ops'),
        ),
        findsOneWidget,
      );
      expect(find.text('Active work'), findsNothing);
      await tester.pumpWidget(Container());
    });

    testWidgets('a space shows its pull requests under the name', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(
            spaces: [_space],
            pullRequests: {
              _space.id: [_pullRequest(761)],
            },
          ),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Dev Team'), findsOneWidget);
      final subtitle = find.byType(SpacePrSubtitle);
      expect(subtitle, findsOneWidget);
      expect(find.byIcon(AppIcons.gitPullRequest), findsOneWidget);
      final prs = tester.getRect(subtitle);
      final row = tester.getRect(
        find.ancestor(of: subtitle, matching: find.byType(SpaceRow)),
      );
      expect(
        row.top,
        lessThanOrEqualTo(prs.top),
        reason: 'The hover wash is the whole row, including the subtitle.',
      );
      expect(row.bottom, greaterThanOrEqualTo(prs.bottom));
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('a closed space keeps the open panel vertical spacing', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(
            spaces: [_space, _spaceB],
            pullRequests: {
              _space.id: [_pullRequest(761)],
              _spaceB.id: [_pullRequest(762)],
            },
          ),
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-2'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final groups = find.byType(SpaceSidebarGroup);
      expect(groups, findsNWidgets(2));

      double titleInset(int index, String name) {
        final groupTop = tester.getTopLeft(groups.at(index)).dy;
        final titleTop = tester
            .getTopLeft(
              find.descendant(of: groups.at(index), matching: find.text(name)),
            )
            .dy;
        return titleTop - groupTop;
      }

      final closed = titleInset(0, 'Dev Team');
      final open = titleInset(1, 'Ops');
      expect(closed, open);
      // Panel inset is [AppSpacing.xs], plus the two-line row's own air.
      expect(closed, greaterThanOrEqualTo(AppSpacing.xs));
      expect(closed, lessThan(AppSpacing.sm));

      // The inset is part of the row's box. A press paints that box, so it
      // has to cover the card instead of sitting inside a second background.
      for (var i = 0; i < 2; i++) {
        final group = tester.getRect(groups.at(i));
        final row = tester.getRect(
          find.descendant(of: groups.at(i), matching: find.byType(SpaceRow)),
        );
        expect(row.top, group.top);
        expect(row.bottom, group.bottom);
        expect(row.left, group.left);
        expect(row.right, group.right);
      }

      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('spaces header has no collapse caret and stays open', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: const []),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byIcon(AppIcons.archive), findsOneWidget);
      expect(find.byIcon(AppIcons.plus), findsWidgets);
      expect(find.byIcon(AppIcons.chevronDown), findsNothing);
      expect(find.text('No spaces yet'), findsOneWidget);

      await tester.tap(find.text('Spaces'));
      await tester.pump();

      expect(find.text('No spaces yet'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('selected space (from URL) still renders', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: [_space]),
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Dev Team'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('unnamed space shows Space label', (tester) async {
      final unnamed = Space(
        id: 'g-unnamed',
        name: '',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: [unnamed]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Space'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('tapping a space navigates to its space route', (tester) async {
      final router = _router(spacesRoute(_workspaceId));

      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: [_space]),
          child: _wrap(router),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.text('Dev Team'));
      await tester.pumpAndSettle();

      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        spaceRoute(_workspaceId, 'g-1'),
      );
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('overflow menu archives the space instead of deleting it', (
      tester,
    ) async {
      final fixture = _FolderServerFixture(const []);
      final port = _FakeMessagingPort();
      final router = _router(spaceRoute(_workspaceId, 'g-1'));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...fixture.overrides([_space]),
            messagingServiceProvider.overrideWithValue(port),
          ],
          child: _wrap(router),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The row menu's only destructive-adjacent action is Archive — a
      // reversible hide, so it fires with no confirmation dialog.
      await _openOverflow(tester, find.text('Dev Team'));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.archiveSpace), findsOneWidget);
      expect(find.text(l10n.deleteSpace), findsNothing);

      await tester.tap(find.text(l10n.archiveSpace));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(port.archived, [(_workspaceId, 'g-1')]);
      expect(port.deleted, isEmpty);
      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        spacesRoute(_workspaceId),
        reason: 'the archived space leaves the URL for the space list',
      );
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('archiving a filed space keeps its folder for restore', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
      ]);
      final port = _FakeMessagingPort();
      final events = <String>[];
      port.onArchive = (id) => events.add('archive:$id');
      fixture.onOp = events.add;
      final archivedSpace = Space(
        id: 'g-1',
        name: 'Dev Team',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
        archivedAt: DateTime(2026),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...fixture.overrides([_space]),
            messagingServiceProvider.overrideWithValue(port),
            archivedSpacesProvider(
              _workspaceId,
            ).overrideWithValue([archivedSpace]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.ancestor(
          of: find.text('Dev Team'),
          matching: find.byType(CcSidebarBranch),
        ),
        findsOneWidget,
      );
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      await _openOverflow(tester, find.text('Dev Team'));
      await tester.tap(find.text(l10n.archiveSpace));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(port.archived, [(_workspaceId, 'g-1')]);
      // A folder is shared: archiving neither unfiles the space nor writes
      // the person's arrangement.
      expect(events, ['archive:g-1']);
      expect(fixture.ops, isEmpty);
      expect(fixture.memberships, [
        ['g-1'],
      ]);

      await tester.tap(find.byIcon(AppIcons.archive));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.byIcon(AppIcons.archiveRestore));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(port.unarchived, [(_workspaceId, 'g-1')]);
      expect(fixture.ops, isEmpty);
      // Restored, it is back where the team filed it: every copy of its name
      // (restoring opens the space, so its card is mid-transition) sits in the
      // folder, none among the unfiled spaces.
      final inFolder = find.descendant(
        of: find.byKey(const ValueKey('children-one')),
        matching: find.text('Dev Team'),
      );
      expect(inFolder, findsWidgets);
      expect(
        inFolder.evaluate().length,
        find
            .descendant(
              of: find.byType(SpaceFoldersList),
              matching: find.text('Dev Team'),
            )
            .evaluate()
            .length,
      );
      expect(port.deleted, isEmpty);
      await tester.pumpWidget(Container());
    });

    testWidgets('overflow trigger is hidden until the row is hovered', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _commonOverrides(spaces: [_space]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(_overflowTrigger(), findsNothing);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.text('Dev Team')));
      await tester.pump();

      expect(_overflowTrigger(), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets(
      'overflow trigger hides after the menu closes and the pointer leaves',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: _commonOverrides(spaces: [_space]),
            child: _wrap(_router(spacesRoute(_workspaceId))),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer(location: Offset.zero);
        addTearDown(mouse.removePointer);
        await mouse.moveTo(tester.getCenter(find.text('Dev Team')));
        await tester.pump();

        await tester.tap(_overflowTrigger());
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        expect(find.text(l10n.archiveSpace), findsOneWidget);
        expect(_overflowTrigger(), findsOneWidget);

        await tester.tapAt(const Offset(700, 500));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text(l10n.archiveSpace), findsNothing);
        // The mouse is still over the row, so the trigger stays revealed.
        expect(_overflowTrigger(), findsOneWidget);

        await mouse.moveTo(const Offset(-20, -20));
        await tester.pump();

        expect(_overflowTrigger(), findsNothing);

        await mouse.moveTo(tester.getCenter(find.text('Dev Team')));
        await tester.pump();
        expect(_overflowTrigger(), findsOneWidget);

        await mouse.moveTo(const Offset(-20, -20));
        await tester.pump();
        expect(_overflowTrigger(), findsNothing);

        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'right-click on a space row opens its context menu under the cursor '
      'without navigating',
      (tester) async {
        final fixture = _FolderServerFixture(const []);
        final port = _FakeMessagingPort();
        final router = _router(spaceRoute(_workspaceId, 'g-2'));
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ...fixture.overrides([_space, _spaceB]),
              messagingServiceProvider.overrideWithValue(port),
            ],
            child: _wrap(router),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final clickPos =
            tester.getCenter(find.text('Dev Team')) + const Offset(12, 4);
        await tester.tapAt(clickPos, buttons: kSecondaryMouseButton);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        expect(find.text(l10n.renameSpace), findsOneWidget);
        expect(find.text(l10n.editSpaceRepos), findsOneWidget);
        expect(find.text(l10n.archiveSpace), findsOneWidget);
        expect(
          router.routeInformationProvider.value.uri.path,
          spaceRoute(_workspaceId, 'g-2'),
        );

        final menuTopLeft = tester.getTopLeft(
          find.byType(SingleChildScrollView).last,
        );
        expect(menuTopLeft.dx, closeTo(clickPos.dx, 2));
        expect(menuTopLeft.dy, closeTo(clickPos.dy, 2));

        await tester.tapAt(const Offset(700, 500));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text(l10n.renameSpace), findsNothing);

        await tester.tapAt(clickPos, buttons: kSecondaryMouseButton);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text(l10n.archiveSpace));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(port.archived, [(_workspaceId, 'g-1')]);

        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'right-click on a folder row opens its context menu under the cursor '
      'without toggling',
      (tester) async {
        final fixture = _FolderServerFixture([
          _folder('one', 'Planning', ['g-1']),
        ]);
        await tester.pumpWidget(
          ProviderScope(
            overrides: fixture.overrides([_space]),
            child: _wrap(_router(spacesRoute(_workspaceId))),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final clickPos =
            tester.getCenter(find.text('Planning')) + const Offset(8, 2);
        await tester.tapAt(clickPos, buttons: kSecondaryMouseButton);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        for (final label in [
          l10n.spaceFolderPin,
          l10n.newSpace,
          l10n.renameSpaceFolder,
          l10n.spaceFolderCustomize,
          l10n.documentShareMenu,
          l10n.sidebarMoveUp,
          l10n.sidebarMoveDown,
          l10n.deleteSpaceFolder,
        ]) {
          expect(find.text(label), findsOneWidget, reason: label);
        }
        expect(find.text(l10n.spaceFolderUnpin), findsNothing);
        expect(find.text('Dev Team'), findsOneWidget);

        final menuTopLeft = tester.getTopLeft(
          find.byType(SingleChildScrollView).last,
        );
        expect(menuTopLeft.dx, closeTo(clickPos.dx, 2));
        expect(menuTopLeft.dy, closeTo(clickPos.dy, 2));

        await tester.tapAt(const Offset(700, 500));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text(l10n.renameSpaceFolder), findsNothing);
        expect(fixture.ops, isEmpty);

        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets('a folder the person cannot edit offers no rename, customize '
        'or delete, and takes no dropped space', (tester) async {
      final fixture = _FolderServerFixture([
        _folder(
          'one',
          'Planning',
          const [],
          canEdit: false,
          canDelete: false,
          shared: true,
        ),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await _openFolderMenu(tester, 'Planning');
      for (final label in [
        l10n.spaceFolderPin,
        l10n.documentShareMenu,
        l10n.sidebarMoveUp,
        l10n.sidebarMoveDown,
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
      for (final label in [
        l10n.renameSpaceFolder,
        l10n.spaceFolderCustomize,
        l10n.deleteSpaceFolder,
      ]) {
        expect(find.text(label), findsNothing, reason: label);
      }
      await tester.tapAt(const Offset(700, 500));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _dragSpaceTo(tester, 'Dev Team', find.text('Planning'));
      expect(fixture.ops, isEmpty);
      expect(fixture.memberships, [isEmpty]);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('only a shared folder shows the shared mark', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            spaceFoldersProvider(_workspaceId).overrideWithValue([
              _folder('one', 'Planning', const [], shared: true),
              _folder('two', 'Delivery', const []),
            ]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      expect(
        _folderMark('Planning', l10n.spaceFolderSharedTooltip),
        findsOneWidget,
      );
      expect(
        _folderMark('Delivery', l10n.spaceFolderSharedTooltip),
        findsNothing,
      );
      await tester.pumpWidget(Container());
    });

    testWidgets('pinning a folder from its menu marks it and draws it first', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', const []),
        _folder('two', 'Delivery', const []),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      double top(String name) => tester.getTopLeft(find.text(name)).dy;
      expect(top('Planning'), lessThan(top('Delivery')));
      expect(
        _folderMark('Delivery', l10n.spaceFolderPinnedTooltip),
        findsNothing,
      );

      await _openFolderMenu(tester, 'Delivery');
      await tester.tap(find.text(l10n.spaceFolderPin));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The person's own arrangement, not the shared folder, records it.
      expect(fixture.folderOps, isEmpty);
      expect(fixture.ops.single.first, 'prefs.set');
      expect(
        (fixture.ops.single.last as Map)['key'],
        'space_sidebar.$_workspaceId',
      );
      expect(top('Delivery'), lessThan(top('Planning')));
      expect(
        _folderMark('Delivery', l10n.spaceFolderPinnedTooltip),
        findsOneWidget,
      );

      // Pinned, it can no longer move down among the unpinned folders.
      await _openFolderMenu(tester, 'Delivery');
      expect(find.text(l10n.spaceFolderUnpin), findsOneWidget);
      await tester.tap(find.text(l10n.sidebarMoveDown));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.ops, hasLength(1));
      expect(top('Delivery'), lessThan(top('Planning')));
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('right-click on the empty part of the list offers a new '
        'folder and a new space; New folder opens the customize dialog', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      addTearDown(() => tester.pumpWidget(Container()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await tester.tapAt(
        _emptyListPoint(tester),
        buttons: kSecondaryMouseButton,
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.newSpaceFolder), findsOneWidget);
      expect(find.text(l10n.newSpace), findsOneWidget);
      // The sort is the header button's alone.
      for (final label in [
        l10n.spaceSortLastUserMessage,
        l10n.spaceSortCreatedAt,
        l10n.spaceSortManual,
      ]) {
        expect(find.text(label), findsNothing, reason: label);
      }
      // Not a row's menu.
      expect(find.text(l10n.renameSpace), findsNothing);
      expect(find.text(l10n.renameSpaceFolder), findsNothing);

      await tester.tap(find.text(l10n.newSpaceFolder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(CcDialog), findsOneWidget);
      expect(_folderNameField(l10n), findsOneWidget);
      expect(find.text(l10n.spaceFolderIconKindEmoji), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(CcDialog), findsNothing);
      expect(fixture.ops, isEmpty);
    });

    testWidgets('the open space in a folder with a hue takes that hue, any '
        'hue', (tester) async {
      final picked = SpaceFolderColor.custom(0x3366CC);
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1'], color: picked),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      Color? fillOf(String spaceName) => tester
          .widget<SpaceHeightReveal>(
            find.ancestor(
              of: find.text(spaceName),
              matching: find.byType(SpaceHeightReveal),
            ),
          )
          .fillColor;
      expect(
        fillOf('Dev Team'),
        spaceFolderActiveFill(const Color(0xFF3366CC), dark: false),
      );
      // A space in no folder keeps the ordinary fill.
      expect(fillOf('Ops'), DesignSystemTokens.light().bgTertiary);
    });

    testWidgets('a folder and the spaces in it sit on one wash of its hue', (
      tester,
    ) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1'], color: SpaceFolderColor.green),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: fixture.overrides([_space, _spaceB]),
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final tint = spaceFolderTint(
        DesignSystemTokens.light(),
        SpaceFolderColor.green,
        dark: false,
      );
      final wash = find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint &&
            widget.painter is SpaceFolderWash &&
            (widget.painter! as SpaceFolderWash).color == tint,
      );
      expect(wash, findsOneWidget);
      final block = tester.getRect(wash);
      // The folder row and its space are inside; the unfiled space is not.
      expect(block.contains(tester.getCenter(find.text('Planning'))), isTrue);
      expect(block.contains(tester.getCenter(find.text('Dev Team'))), isTrue);
      expect(block.contains(tester.getCenter(find.text('Ops'))), isFalse);
      expect(
        spaceFolderTint(
          DesignSystemTokens.light(),
          SpaceFolderColor.neutral,
          dark: false,
        ),
        isNull,
        reason: 'a folder nobody coloured gets no wash',
      );
    });

    testWidgets('right-click on a row opens that row\'s own menu, never the '
        'empty-area one', (tester) async {
      final fixture = _FolderServerFixture([
        _folder('one', 'Planning', ['g-1']),
      ]);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...fixture.overrides([_space, _spaceB]),
            messagingServiceProvider.overrideWithValue(_FakeMessagingPort()),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      addTearDown(() => tester.pumpWidget(Container()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      await tester.tapAt(
        tester.getCenter(find.text('Ops')) + const Offset(12, 4),
        buttons: kSecondaryMouseButton,
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.renameSpace), findsOneWidget);
      expect(find.text(l10n.newSpace), findsNothing);
      expect(find.text(l10n.newSpaceFolder), findsNothing);
      await tester.tapAt(const Offset(700, 500));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _openFolderMenu(tester, 'Planning');
      expect(find.text(l10n.renameSpaceFolder), findsOneWidget);
      expect(find.text(l10n.newSpaceFolder), findsNothing);
      await tester.tapAt(const Offset(700, 500));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(fixture.ops, isEmpty);
    });

    testWidgets('the sort button offers the three sorts and Created at '
        'reorders the rows', (tester) async {
      final alpha = Space(
        id: 'a',
        name: 'Alpha',
        createdAt: DateTime(2025),
        updatedAt: DateTime(2025),
      );
      final beta = Space(
        id: 'b',
        name: 'Beta',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      );
      final fixture = _FolderServerFixture(const []);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...fixture.overrides([alpha, beta]),
            // Someone wrote in the older space last.
            spaceLastUserMessagesProvider(
              _workspaceId,
            ).overrideWithValue(SpaceLastUserMessages({'b': DateTime(2026)})),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      addTearDown(() => tester.pumpWidget(Container()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      double top(String name) => tester.getTopLeft(find.text(name)).dy;
      expect(top('Beta'), lessThan(top('Alpha')));

      await tester.tap(
        find.byWidgetPredicate(
          (widget) =>
              widget is CcIconButton &&
              widget.icon == AppIcons.slidersHorizontal,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      for (final label in [
        l10n.spaceSortLastUserMessage,
        l10n.spaceSortCreatedAt,
        l10n.spaceSortManual,
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
      await tester.tap(find.text(l10n.spaceSortCreatedAt));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(fixture.ops, hasLength(1));
      expect(fixture.ops.single.first, 'prefs.set');
      final args = fixture.ops.single.last as Map;
      expect(args['key'], 'space_sidebar.$_workspaceId');
      expect(
        SpaceSidebarArrangement.decode(args['value'] as String).sort,
        SpaceSidebarSort.createdAt,
      );
      expect(top('Alpha'), lessThan(top('Beta')));
    });

    for (final direction in TextDirection.values) {
      testWidgets('a folder row mirrors in ${direction.name}: glyph at the '
          'start, pin before the name, shared mark at the end', (tester) async {
        final fixture = _FolderServerFixture([
          _folder(
            'one',
            'Planning',
            ['g-1'],
            shared: true,
            icon: SpaceFolderIcon(
              kind: SpaceFolderIconKind.glyph,
              value: 'rocket',
            ),
            color: SpaceFolderColor.blue,
          ),
        ]);
        fixture.prefs[SpaceSidebarArrangement.preferenceKey(_workspaceId)] =
            SpaceSidebarArrangement(pinnedFolderIds: const {'one'}).encode();
        await tester.pumpWidget(
          ProviderScope(
            overrides: fixture.overrides([_space, _spaceB]),
            child: _wrap(
              _router(spacesRoute(_workspaceId)),
              textDirection: direction,
            ),
          ),
        );
        addTearDown(() => tester.pumpWidget(Container()));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));

        final row = find.widgetWithText(CcSidebarItem, 'Planning');
        final name = tester.getCenter(find.text('Planning')).dx;
        final glyph = tester
            .getCenter(
              find.descendant(of: row, matching: find.byType(SpaceFolderGlyph)),
            )
            .dx;
        final pinned = _folderMark('Planning', l10n.spaceFolderPinnedTooltip);
        final shared = _folderMark('Planning', l10n.spaceFolderSharedTooltip);
        expect(pinned, findsOneWidget);
        expect(shared, findsOneWidget);
        // Start is the right edge in RTL.
        final sign = direction == TextDirection.rtl ? -1 : 1;
        expect(sign * (name - glyph), greaterThan(0), reason: 'glyph at start');
        final pin = tester.getCenter(pinned).dx;
        expect(sign * (pin - glyph), greaterThan(0), reason: 'pin after glyph');
        expect(
          sign * (tester.getRect(find.text('Planning')).center.dx - pin),
          greaterThan(0),
          reason: 'pin before name',
        );
        expect(
          tester
              .getRect(pinned)
              .overlaps(tester.getRect(find.text('Planning'))),
          isFalse,
        );
        expect(
          sign * (tester.getCenter(shared).dx - name),
          greaterThan(0),
          reason: 'shared mark at end',
        );
        expect(find.text('Dev Team'), findsOneWidget);

        // With the overflow revealed, the caret is still the end-most thing
        // on the row and nothing covers a mark or the caret.
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer(location: Offset.zero);
        addTearDown(mouse.removePointer);
        await mouse.moveTo(tester.getCenter(find.text('Planning')));
        await tester.pump();
        final caret = find.descendant(
          of: row,
          matching: find.byIcon(AppIcons.chevronDown),
        );
        final dots = find.ancestor(
          of: _overflowTrigger(),
          matching: find.byType(CcTappable),
        );
        final rects = [
          for (final finder in [pinned, shared, dots.first, caret])
            tester.getRect(finder),
        ];
        // The overflow comes first, then the shared mark, then the caret.
        expect(
          sign * (rects[1].center.dx - rects[2].center.dx),
          greaterThan(0),
          reason: 'overflow before the shared mark',
        );
        for (var i = 0; i < rects.length - 1; i++) {
          expect(
            sign * (rects.last.center.dx - rects[i].center.dx),
            greaterThan(0),
            reason: 'caret at the far end',
          );
          for (var j = i + 1; j < rects.length; j++) {
            expect(rects[i].overlaps(rects[j]), isFalse, reason: '$i over $j');
          }
        }
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a folder row says open or closed, and its caret toggles it '
        'with the overflow revealed', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            spaceFoldersProvider(_workspaceId).overrideWithValue([
              _folder('one', 'Planning', ['g-1']),
              _folder('two', 'Delivery', const []),
            ]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      addTearDown(() => tester.pumpWidget(Container()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final handle = tester.ensureSemantics();
      await tester.pump();
      Tristate expandedOf(String name) => tester
          .getSemantics(
            find.descendant(
              of: find.widgetWithText(CcSidebarItem, name),
              matching: find.byType(CcTappable),
            ),
          )
          .flagsCollection
          .isExpanded;
      expect(expandedOf('Planning'), Tristate.isTrue);
      // An empty folder discloses nothing.
      expect(expandedOf('Delivery'), Tristate.none);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.text('Planning')));
      await tester.pump();
      expect(_overflowTrigger(), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.widgetWithText(CcSidebarItem, 'Planning'),
          matching: find.byIcon(AppIcons.chevronDown),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Dev Team'), findsNothing);
      expect(expandedOf('Planning'), Tristate.isFalse);
      await mouse.moveTo(Offset.zero);
      await tester.pump();

      // By keyboard: the row, then its overflow, which shows while focused
      // and carries its name.
      for (var i = 0; i < 40 && _overflowTrigger().evaluate().isEmpty; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      expect(_overflowTrigger(), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      final focused = tester.getSemantics(
        find.ancestor(
          of: _overflowTrigger(),
          matching: find.byType(CcTappable),
        ),
      );
      expect(focused.label, l10n.spaceFolderActions);
      expect(focused.flagsCollection.isFocused, Tristate.isTrue);
      handle.dispose();
    });

    testWidgets('long-press on the space row does not archive or open a menu', (
      tester,
    ) async {
      final port = _FakeMessagingPort();
      final router = _router(spaceRoute(_workspaceId, 'g-1'));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            messagingServiceProvider.overrideWithValue(port),
          ],
          child: _wrap(router),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.longPress(find.text('Dev Team'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.archiveSpace), findsNothing);
      expect(
        port.archived,
        isEmpty,
        reason: 'the long-press alone must not archive the space',
      );
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets(
      'long-press on a conversation row does not archive or open a menu',
      (tester) async {
        final conversations = _FakeConversationRepository();
        final router = _router(spaceRoute(_workspaceId, 'g-1'));

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ..._commonOverrides(spaces: [_space]),
              messagingServiceProvider.overrideWithValue(_FakeMessagingPort()),
              conversationRepositoryProvider.overrideWithValue(conversations),
              ..._listedConversationOverrides(),
            ],
            child: _wrap(router),
          ),
        );
        await _pumpOpenCard(tester);

        await tester.longPress(find.text('Design review'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(
          conversations.statusCalls,
          isEmpty,
          reason: 'the long-press alone must not archive the conversation',
        );
        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets('space row overflow offers rename, repositories and archive', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            messagingServiceProvider.overrideWithValue(_FakeMessagingPort()),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _openOverflow(tester, find.text('Dev Team'));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.renameSpace), findsOneWidget);
      expect(find.text(l10n.editSpaceRepos), findsOneWidget);
      expect(find.text(l10n.archiveSpace), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('renaming a space from the menu updates the name', (
      tester,
    ) async {
      final port = _FakeMessagingPort();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            messagingServiceProvider.overrideWithValue(port),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _openOverflow(tester, find.text('Dev Team'));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      await tester.tap(find.text(l10n.renameSpace));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.enterText(find.byType(CcTextField), 'Renamed crew');
      await tester.tap(find.text(l10n.save));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(port.renamed, [(_workspaceId, 'g-1', 'Renamed crew')]);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('editing a space\u2019s repositories saves the new selection', (
      tester,
    ) async {
      final port = _FakeMessagingPort(); // currentRepos null = all repos
      final repos = [_repo('r-1', 'o/one'), _repo('r-2', 'o/two')];
      final container = ProviderContainer(
        overrides: [
          ..._commonOverrides(spaces: [_space]),
          messagingServiceProvider.overrideWithValue(port),
          reposForWorkspaceProvider(
            _workspaceId,
          ).overrideWith((ref) => Stream.value(repos)),
        ],
      );
      addTearDown(container.dispose);
      // The dialog reads `reposForWorkspaceProvider(...).future` — without a
      // held listener the stream subscription closes before it emits (the
      // same keepAlive convention the provider tests use).
      final keepAlive = container.listen(
        reposForWorkspaceProvider(_workspaceId),
        (_, _) {},
      );
      addTearDown(keepAlive.close);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await _openOverflow(tester, find.text('Dev Team'));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      await tester.tap(find.text(l10n.editSpaceRepos));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The dialog warns that a removed repo loses its folder, and NO agent
      // picker is offered — agents are not editable here.
      expect(find.text(l10n.editSpaceReposWarning), findsOneWidget);
      expect(find.text(l10n.addAgents), findsNothing);

      // Uncheck 'o/two' (the overlay row, not the field's selected label),
      // close the dropdown (Escape hides its panel), then save: the space
      // keeps only r-1.
      await tester.tap(find.byType(CcMultiSelect<String>));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('o/two').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text(l10n.save));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(port.repoSelections, [
        ['r-1'],
      ]);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('a conversation row has no overflow menu', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            ..._listedConversationOverrides(),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await _pumpOpenCard(tester);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.text('Design review')));
      await tester.pump();

      // The conversation is not its own row menu. The space menu shows
      // because the pointer is on the card.
      expect(
        find.descendant(
          of: find.ancestor(
            of: find.text('Design review'),
            matching: find.byType(SpaceRow),
          ),
          matching: _overflowTrigger(),
        ),
        findsNothing,
      );
      expect(_overflowTrigger(), findsOneWidget);
      expect(
        tester
            .getSize(
              find.ancestor(
                of: find.text('Design review'),
                matching: find.byType(SpaceRow),
              ),
            )
            .height,
        kConversationRowExtent,
      );
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('the caret shares the overflow trigger\'s axis', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            ..._listedConversationOverrides(),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await _pumpOpenCard(tester);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.text('Dev Team')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final dots = tester.getCenter(_overflowTrigger());
      final caret = tester.getCenter(
        find.byWidgetPredicate(
          (w) => w is Icon && w.icon == AppIcons.chevronDown,
        ),
      );
      expect(caret.dx, closeTo(dots.dx, 0.5));

      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('conversations follow the tab strip as its tabs move', (
      tester,
    ) async {
      final container = ProviderContainer(
        overrides: [
          ..._commonOverrides(spaces: [_space]),
          ..._listedConversationOverrides(),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await _pumpOpenCard(tester);

      double top(String title) => tester.getTopLeft(find.text(title)).dy;
      // No tab order yet: the list's own order.
      expect(top('Main thread'), lessThan(top('Design review')));

      // The IDE publishes the tab strip with the second tab dragged first.
      container.read(spaceConversationTabOrderProvider('g-1').notifier).set(
        const ['conv-2', 'conv-1'],
      );
      await tester.pump();
      expect(top('Design review'), lessThan(top('Main thread')));

      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('the conversation count collapses and expands conversations', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            ..._listedConversationOverrides(),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await _pumpOpenCard(tester);

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      final label = l10n.conversationCount(2);
      expect(find.text(label), findsOneWidget);
      expect(find.text('Design review'), findsOneWidget);
      final openHeight = _spaceCardHeight(tester, 'Dev Team');

      await tester.tap(find.text(label));
      await _elapseReveal(tester, const Duration(milliseconds: 96));

      // Still mounted while the card clips shut.
      expect(find.text('Design review'), findsOneWidget);
      final closingHeight = _spaceCardHeight(tester, 'Dev Team');
      expect(closingHeight, lessThan(openHeight - 8));

      await _elapseReveal(tester, const Duration(milliseconds: 200));
      await tester.pump();

      expect(find.text('Design review'), findsNothing);
      final closedHeight = _spaceCardHeight(tester, 'Dev Team');
      expect(closingHeight, greaterThan(closedHeight + 8));

      await tester.tap(find.text(label));
      await _elapseReveal(tester, const Duration(milliseconds: 96));

      expect(find.text('Design review'), findsOneWidget);
      final openingHeight = _spaceCardHeight(tester, 'Dev Team');
      expect(openingHeight, greaterThan(closedHeight + 8));
      expect(openingHeight, lessThan(openHeight - 8));

      await _elapseReveal(tester, const Duration(milliseconds: 200));
      await tester.pump();

      expect(find.text('Design review'), findsOneWidget);
      expect(_spaceCardHeight(tester, 'Dev Team'), greaterThan(openingHeight));
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('switching spaces shrinks one card and grows the other', (
      tester,
    ) async {
      final opsThreads = [
        Conversation(
          id: 'conv-3',
          workspaceId: _workspaceId,
          spaceId: 'g-2',
          title: 'Ops thread',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
        Conversation(
          id: 'conv-4',
          workspaceId: _workspaceId,
          spaceId: 'g-2',
          title: 'Ops review',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      ];
      final router = _router(spaceRoute(_workspaceId, 'g-1'));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space, _spaceB]),
            ..._listedConversationOverrides(),
            spaceConversationsProvider(
              'g-2',
            ).overrideWith((ref) => Stream.value(opsThreads)),
            spaceBusyConversationIdsProvider(
              'g-2',
            ).overrideWithValue(const <String>{}),
            spaceRunStartedAtProvider(
              'g-2',
            ).overrideWithValue(const <String, DateTime>{}),
            for (final c in opsThreads)
              conversationUnreadProvider((
                spaceId: 'g-2',
                conversationId: c.id,
              )).overrideWithValue(false),
          ],
          child: _wrap(router),
        ),
      );
      await _pumpOpenCard(tester);

      final devOpen = _spaceCardHeight(tester, 'Dev Team');
      final opsClosed = _spaceCardHeight(tester, 'Ops');
      expect(devOpen, greaterThan(opsClosed + 8));

      await tester.tap(find.text('Ops'));
      await _elapseReveal(tester, const Duration(milliseconds: 70));

      final devMid = _spaceCardHeight(tester, 'Dev Team');
      final opsMid = _spaceCardHeight(tester, 'Ops');
      expect(devMid, lessThan(devOpen - 8));
      expect(devMid, greaterThan(opsClosed));
      expect(opsMid, greaterThan(opsClosed + 8));
      expect(find.text('Design review'), findsOneWidget);
      expect(find.text('Ops review'), findsOneWidget);

      await _elapseReveal(tester, const Duration(milliseconds: 250));
      await tester.pump();

      expect(find.text('Design review'), findsNothing);
      expect(find.text('Ops review'), findsOneWidget);
      expect(_spaceCardHeight(tester, 'Dev Team'), lessThan(devMid - 8));
      expect(_spaceCardHeight(tester, 'Ops'), greaterThan(opsMid + 8));
      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        spaceRoute(_workspaceId, 'g-2'),
      );
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('reduced motion snaps both cards when switching spaces', (
      tester,
    ) async {
      final opsThreads = [
        Conversation(
          id: 'conv-3',
          workspaceId: _workspaceId,
          spaceId: 'g-2',
          title: 'Ops thread',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
        Conversation(
          id: 'conv-4',
          workspaceId: _workspaceId,
          spaceId: 'g-2',
          title: 'Ops review',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      ];
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space, _spaceB]),
            ..._listedConversationOverrides(),
            spaceConversationsProvider(
              'g-2',
            ).overrideWith((ref) => Stream.value(opsThreads)),
            spaceBusyConversationIdsProvider(
              'g-2',
            ).overrideWithValue(const <String>{}),
            spaceRunStartedAtProvider(
              'g-2',
            ).overrideWithValue(const <String, DateTime>{}),
            for (final c in opsThreads)
              conversationUnreadProvider((
                spaceId: 'g-2',
                conversationId: c.id,
              )).overrideWithValue(false),
          ],
          child: _wrap(
            _router(spaceRoute(_workspaceId, 'g-1')),
            reducedMotion: true,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.text('Ops'));
      await tester.pump();
      await tester.pump();

      expect(find.text('Design review'), findsNothing);
      expect(find.text('Ops review'), findsOneWidget);

      // The title row's own inset still eases. The conversation panel must
      // already be at its snapped height, so nothing moves after that.
      await tester.pump(const Duration(milliseconds: 80));
      final dev = _spaceCardHeight(tester, 'Dev Team');
      final ops = _spaceCardHeight(tester, 'Ops');
      expect(ops, greaterThan(dev));

      await tester.pump(const Duration(milliseconds: 240));
      expect(_spaceCardHeight(tester, 'Dev Team'), dev);
      expect(_spaceCardHeight(tester, 'Ops'), ops);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('reduced motion mid-flight drops the closing conversations', (
      tester,
    ) async {
      final opsThreads = [
        Conversation(
          id: 'conv-3',
          workspaceId: _workspaceId,
          spaceId: 'g-2',
          title: 'Ops thread',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
        Conversation(
          id: 'conv-4',
          workspaceId: _workspaceId,
          spaceId: 'g-2',
          title: 'Ops review',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      ];
      final router = _router(spaceRoute(_workspaceId, 'g-1'));
      var reducedMotion = false;
      Widget host() => ProviderScope(
        overrides: [
          ..._commonOverrides(spaces: [_space, _spaceB]),
          ..._listedConversationOverrides(),
          spaceConversationsProvider(
            'g-2',
          ).overrideWith((ref) => Stream.value(opsThreads)),
          spaceBusyConversationIdsProvider(
            'g-2',
          ).overrideWithValue(const <String>{}),
          spaceRunStartedAtProvider(
            'g-2',
          ).overrideWithValue(const <String, DateTime>{}),
          for (final c in opsThreads)
            conversationUnreadProvider((
              spaceId: 'g-2',
              conversationId: c.id,
            )).overrideWithValue(false),
        ],
        child: _wrap(router, reducedMotion: reducedMotion),
      );

      await tester.pumpWidget(host());
      await _pumpOpenCard(tester);

      await tester.tap(find.text('Ops'));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      expect(find.text('Design review'), findsOneWidget);

      reducedMotion = true;
      await tester.pumpWidget(host());
      await tester.pump();

      expect(find.text('Design review'), findsNothing);
      expect(find.text('Ops review'), findsOneWidget);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('conversation rows navigate independently of the space card', (
      tester,
    ) async {
      final router = _router(spaceRoute(_workspaceId, 'g-1'));
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            ..._listedConversationOverrides(),
          ],
          child: _wrap(router),
        ),
      );
      await _pumpOpenCard(tester);

      await tester.tap(find.text('Design review'));
      await _pumpOpenCard(tester);
      expect(
        router.routeInformationProvider.value.uri.queryParameters['tab'],
        conversationTabKey('conv-2'),
      );

      final mainPress = find.byWidgetPredicate(
        (widget) =>
            widget is CcTappable && widget.semanticLabel == 'Main thread',
      );
      tester
          .widgetList<Focus>(
            find.descendant(of: mainPress, matching: find.byType(Focus)),
          )
          .firstWhere((focus) => focus.focusNode != null)
          .focusNode!
          .requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.pump();
      expect(
        router.routeInformationProvider.value.uri.queryParameters['tab'],
        conversationTabKey('conv-1'),
      );
      expect(
        router.routeInformationProvider.value.uri.path,
        '/workspaces/$_workspaceId/spaces/g-1',
      );
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('hover highlights only the pointed conversation row', (
      tester,
    ) async {
      final router = _router(spaceRoute(_workspaceId, 'g-1'));
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            ..._listedConversationOverrides(),
          ],
          child: _wrap(router),
        ),
      );
      await _pumpOpenCard(tester);
      Color wash(String label) => tester
          .widget<SpaceRowLayout>(
            find.byWidgetPredicate(
              (widget) => widget is SpaceRowLayout && widget.label == label,
            ),
          )
          .hoverColor;
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: const Offset(-20, -20));
      await mouse.moveTo(tester.getCenter(find.text('Design review')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(wash('Design review'), DesignSystemTokens.light().hover);
      expect(wash('Main thread').a, 0);

      await mouse.moveTo(tester.getCenter(find.text('Main thread')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(wash('Main thread'), DesignSystemTokens.light().hover);
      expect(wash('Design review').a, 0);
      await mouse.removePointer();
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('an inactive space hides its conversations and count', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space, _spaceB]),
            ..._listedConversationOverrides(),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-2'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text('Dev Team'), findsOneWidget);
      expect(find.text(l10n.conversationCount(2)), findsNothing);
      expect(find.text('Design review'), findsNothing);
      expect(find.text('Main thread'), findsNothing);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('one conversation adds no count label when the space opens', (
      tester,
    ) async {
      final now = DateTime(2024);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            spaceConversationsProvider('g-1').overrideWith(
              (ref) => Stream.value([
                Conversation(
                  id: 'conv-1',
                  workspaceId: _workspaceId,
                  spaceId: 'g-1',
                  title: 'Main thread',
                  createdAt: now,
                  updatedAt: now,
                ),
              ]),
            ),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text('Dev Team'), findsOneWidget);
      expect(find.text(l10n.conversationCount(1)), findsNothing);
      expect(find.text('Main thread'), findsNothing);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('a running conversation shows how long the run has lasted', (
      tester,
    ) async {
      final now = DateTime.now();
      final conversations = [
        Conversation(
          id: 'conv-1',
          workspaceId: _workspaceId,
          spaceId: 'g-1',
          title: 'Main thread',
          createdAt: now,
          updatedAt: now.subtract(const Duration(hours: 8)),
        ),
        Conversation(
          id: 'conv-2',
          workspaceId: _workspaceId,
          spaceId: 'g-1',
          title: 'Design review',
          createdAt: now,
          updatedAt: now.subtract(const Duration(hours: 8)),
        ),
      ];
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            spaceConversationsProvider(
              'g-1',
            ).overrideWith((ref) => Stream.value(conversations)),
            spaceBusyConversationIdsProvider(
              'g-1',
            ).overrideWithValue(const <String>{}),
            spaceRunStartedAtProvider('g-1').overrideWithValue({
              'conv-2': now.subtract(const Duration(hours: 6)),
            }),
            for (final c in conversations)
              conversationUnreadProvider((
                spaceId: 'g-1',
                conversationId: c.id,
              )).overrideWithValue(false),
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.sidebarAgeHours(6)), findsOneWidget);
      expect(find.text(l10n.sidebarAgeHours(8)), findsOneWidget);
      expect(
        find.descendant(
          of: find.ancestor(
            of: find.text('Design review'),
            matching: find.byType(SpaceRow),
          ),
          matching: find.byType(CcSpinner),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.ancestor(
            of: find.text('Main thread'),
            matching: find.byType(SpaceRow),
          ),
          matching: find.byType(AttentionDot),
        ),
        findsNothing,
      );
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets('a run waiting on an answer shows the dot, not the spinner', (
      tester,
    ) async {
      final now = DateTime.now();
      final conversations = [
        Conversation(
          id: 'conv-1',
          workspaceId: _workspaceId,
          spaceId: 'g-1',
          title: 'Main thread',
          createdAt: now,
          updatedAt: now,
        ),
        Conversation(
          id: 'conv-2',
          workspaceId: _workspaceId,
          spaceId: 'g-1',
          title: 'Design review',
          createdAt: now,
          updatedAt: now,
        ),
      ];
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            spaceConversationsProvider(
              'g-1',
            ).overrideWith((ref) => Stream.value(conversations)),
            spaceBusyConversationIdsProvider(
              'g-1',
            ).overrideWithValue(const <String>{}),
            spaceRunStartedAtProvider('g-1').overrideWithValue({
              'conv-1': now.subtract(const Duration(minutes: 3)),
              'conv-2': now.subtract(const Duration(minutes: 3)),
            }),
            for (final c in conversations) ...[
              conversationUnreadProvider((
                spaceId: 'g-1',
                conversationId: c.id,
              )).overrideWithValue(false),
              conversationNeedsInputProvider((
                spaceId: 'g-1',
                conversationId: c.id,
              )).overrideWithValue(c.id == 'conv-2'),
            ],
          ],
          child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      Finder on(String label, Type type) => find.descendant(
        of: find.ancestor(
          of: find.text(label),
          matching: find.byType(SpaceRow),
        ),
        matching: find.byType(type),
      );
      expect(on('Design review', AttentionDot), findsOneWidget);
      expect(on('Design review', CcSpinner), findsNothing);
      expect(on('Main thread', CcSpinner), findsOneWidget);
      expect(on('Main thread', AttentionDot), findsNothing);
      await tester.pumpWidget(Container());
      await tester.pump(const Duration(milliseconds: 100));
    });

    testWidgets(
      'unread dot sits on the conversation, not the parent space, when listed',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ..._commonOverrides(spaces: [_space], unreadSpaceIds: {'g-1'}),
              ..._listedConversationOverrides(unread: {'conv-1': true}),
            ],
            child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        Finder dotOn(String label) => find.descendant(
          of: find.ancestor(
            of: find.text(label),
            matching: find.byType(SpaceRow),
          ),
          matching: find.byType(AttentionDot),
        );

        expect(dotOn('Dev Team'), findsNothing);
        expect(dotOn('Main thread'), findsOneWidget);
        expect(dotOn('Design review'), findsNothing);
        expect(
          tester.widget<Text>(find.text('Main thread')).style?.fontSize,
          kConversationLabelFontSize,
        );
        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'unread dot stays on the space when conversations are not listed',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ..._commonOverrides(spaces: [_space], unreadSpaceIds: {'g-1'}),
            ],
            child: _wrap(_router(spaceRoute(_workspaceId, 'g-1'))),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(
          find.descendant(
            of: find.ancestor(
              of: find.text('Dev Team'),
              matching: find.byType(SpaceRow),
            ),
            matching: find.byType(AttentionDot),
          ),
          findsOneWidget,
        );
        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets('archive trigger opens the archived-spaces dialog', (
      tester,
    ) async {
      final archivedSpace = Space(
        id: 'g-2',
        name: 'Old project',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
        archivedAt: DateTime(2026, 1, 10),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            messagingServiceProvider.overrideWithValue(_FakeMessagingPort()),
            archivedSpacesProvider(
              _workspaceId,
            ).overrideWithValue([archivedSpace]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // The trigger sits left of the section's `+` and must work from the
      // sidebar's overlay-mounted dialog (no GoRouterState above it there).
      await tester.tap(find.byIcon(AppIcons.archive));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.archivedSpaces), findsOneWidget);
      expect(find.text('Old project'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('restoring an archived space reopens it', (tester) async {
      final port = _FakeMessagingPort();
      final archivedSpace = Space(
        id: 'g-2',
        name: 'Old project',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
        archivedAt: DateTime(2026, 1, 10),
      );
      final router = _router(spacesRoute(_workspaceId));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            messagingServiceProvider.overrideWithValue(port),
            archivedSpacesProvider(
              _workspaceId,
            ).overrideWithValue([archivedSpace]),
          ],
          child: _wrap(router),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.byIcon(AppIcons.archive));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.byIcon(AppIcons.archiveRestore));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(port.unarchived, [(_workspaceId, 'g-2')]);
      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        spaceRoute(_workspaceId, 'g-2'),
        reason: 'restore returns the space to the sidebar and opens it',
      );
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets('permanent delete stays available behind a confirmation', (
      tester,
    ) async {
      final port = _FakeMessagingPort();
      final archivedSpace = Space(
        id: 'g-2',
        name: 'Old project',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
        archivedAt: DateTime(2026, 1, 10),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._commonOverrides(spaces: [_space]),
            messagingServiceProvider.overrideWithValue(port),
            archivedSpacesProvider(
              _workspaceId,
            ).overrideWithValue([archivedSpace]),
          ],
          child: _wrap(_router(spacesRoute(_workspaceId))),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.byIcon(AppIcons.archive));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.byIcon(AppIcons.trash2));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.deleteSpaceConfirm), findsOneWidget);
      expect(port.deleted, isEmpty);

      await tester.tap(find.text(l10n.delete));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(port.deleted, [(_workspaceId, 'g-2')]);
      await tester.pumpWidget(Container());
      await tester.pumpAndSettle();
    });

    testWidgets(
      'selected space shows quiet archived conversations row only when archived > 0 and opens dialog',
      (tester) async {
        final now = DateTime(2024);
        final conversations = [
          Conversation(
            id: 'conv-1',
            workspaceId: _workspaceId,
            spaceId: 'g-1',
            title: 'Main thread',
            createdAt: now,
            updatedAt: now,
          ),
          Conversation(
            id: 'conv-arch',
            workspaceId: _workspaceId,
            spaceId: 'g-1',
            title: 'Closed thread',
            status: ConversationStatus.archived,
            createdAt: now,
            updatedAt: now,
          ),
        ];
        final router = _router(spaceRoute(_workspaceId, 'g-2'));
        addTearDown(router.dispose);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ..._commonOverrides(spaces: [_space, _spaceB]),
              spaceConversationsProvider(
                'g-1',
              ).overrideWith((ref) => Stream.value(conversations)),
              spaceConversationsProvider(
                'g-2',
              ).overrideWith((ref) => Stream.value(const [])),
            ],
            child: _wrap(router),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        // Unselected space never renders the archived row.
        expect(find.text(l10n.archivedConversations), findsNothing);

        router.go(spaceRoute(_workspaceId, 'g-1'));
        await _pumpOpenCard(tester);

        expect(find.text(l10n.archivedConversations), findsOneWidget);
        expect(find.text('1'), findsOneWidget);
        // Single active conversation still keeps the accordion hidden.
        expect(find.text(l10n.conversationCount(1)), findsNothing);

        await tester.tap(find.text(l10n.archivedConversations));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.byType(CcDialog), findsOneWidget);
        expect(find.text('Closed thread'), findsOneWidget);

        await tester.pumpWidget(Container());
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'messagingNewTabMenu places archived conversations under new conversation with count chip',
      (tester) async {
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        final layout = EditorLayoutController.single();
        addTearDown(layout.dispose);
        final rigs = IdeRigHost(layout: () => layout);
        var openedArchive = 0;

        final enabledItems = messagingNewTabMenu(
          l10n: l10n,
          leafId: 'leaf-0',
          spaceId: 'g-1',
          capabilities: const IdeRigCapabilities(),
          rigs: rigs,
          mounted: () => true,
          openNextFrame: (_, _) {},
          onNewConversation: () {},
          archivedConversationCount: 3,
          onArchivedConversations: () => openedArchive++,
        );
        expect(enabledItems[0].label, l10n.newConversation);
        expect(enabledItems[1].label, l10n.archivedConversations);
        expect(enabledItems[1].enabled, isTrue);
        expect(enabledItems[1].trailingChild, isA<SpaceCountChip>());
        expect((enabledItems[1].trailingChild! as SpaceCountChip).count, 3);
        enabledItems[1].onSelected();
        expect(openedArchive, 1);

        final disabledItems = messagingNewTabMenu(
          l10n: l10n,
          leafId: 'leaf-0',
          spaceId: null,
          capabilities: const IdeRigCapabilities(),
          rigs: rigs,
          mounted: () => true,
          openNextFrame: (_, _) {},
          onNewConversation: () {},
          archivedConversationCount: 0,
          onArchivedConversations: () {},
        );
        expect(disabledItems[1].label, l10n.archivedConversations);
        expect(disabledItems[1].enabled, isFalse);
        expect(disabledItems[1].trailingChild, isNull);
      },
    );

    testWidgets(
      'messagingNewTabMenu offers only the machines that are set up',
      (tester) async {
        final l10n = await appLocalizationsDelegate.load(const Locale('en'));
        final layout = EditorLayoutController.single();
        addTearDown(layout.dispose);
        final rigs = IdeRigHost(layout: () => layout);
        List<String?> labels(IdeRigCapabilities capabilities) => [
          for (final item in messagingNewTabMenu(
            l10n: l10n,
            leafId: 'leaf-0',
            spaceId: 'g-1',
            capabilities: capabilities,
            rigs: rigs,
            mounted: () => true,
            openNextFrame: (_, _) {},
            onNewConversation: () {},
            onArchivedConversations: () {},
          ))
            item.label,
        ];

        // Nothing set up: no heading over no rows.
        final none = labels(const IdeRigCapabilities());
        expect(none, isNot(contains(l10n.ideMenuSectionMachines)));
        expect(none, isNot(contains(l10n.rigMenuAndroid)));
        expect(none, isNot(contains(l10n.rigMenuComputer)));

        final some = labels(
          const IdeRigCapabilities(surfaces: {RigTabSurfaces.computer}),
        );
        expect(some, contains(l10n.ideMenuSectionMachines));
        expect(some, contains(l10n.rigMenuComputer));
        expect(some, isNot(contains(l10n.rigMenuAndroid)));
        expect(some, isNot(contains(l10n.rigMenuIosSimulator)));
      },
    );
  });
}

/// Records the space-lifecycle calls the archive surface makes; everything
/// else on the port is unreachable from these tests.
class _FakeMessagingPort implements MessagingPort {
  final List<(String, String)> archived = [];
  final List<(String, String)> unarchived = [];
  final List<(String, String)> deleted = [];
  final List<(String, String, String)> renamed = [];
  final List<List<String>?> repoSelections = [];
  void Function(String)? onArchive;
  void Function(String)? onDelete;

  /// What [getSpaceRepos] answers (null = the all-repos default).
  List<String>? currentRepos;

  @override
  Future<void> archiveSpace(String workspaceId, String spaceId) async {
    archived.add((workspaceId, spaceId));
    onArchive?.call(spaceId);
  }

  @override
  Future<void> unarchiveSpace(String workspaceId, String spaceId) async {
    unarchived.add((workspaceId, spaceId));
  }

  @override
  Future<void> deleteSpace(String workspaceId, String spaceId) async {
    deleted.add((workspaceId, spaceId));
    onDelete?.call(spaceId);
  }

  @override
  Future<void> updateSpaceName(
    String workspaceId,
    String spaceId,
    String name,
  ) async {
    renamed.add((workspaceId, spaceId, name));
  }

  @override
  Future<List<String>?> getSpaceRepos(
    String workspaceId,
    String spaceId,
  ) async => currentRepos;

  @override
  Future<void> setSpaceRepos(
    String workspaceId,
    String spaceId,
    List<String>? repoIds,
  ) async {
    repoSelections.add(repoIds);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  /// Context and branch surfaces this fake does not exercise.
  @override
  Future<ConversationShakeResult> shakeConversation({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    String target = 'tool_output',
  }) async => const ConversationShakeResult();

  @override
  Future<ConversationSideChannelResult> askAside({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required String kind,
    String input = '',
    String? requestedByUserId,
  }) async => const ConversationSideChannelResult();

  @override
  Future<GuidedGoalStepResult> guidedGoalStep({
    required String workspaceId,
    required String rough,
    List<String> transcript = const [],
    String? requestedByUserId,
  }) async => const GuidedGoalStepResult();
}

/// Records `setStatus`/`rename` calls; everything else on the repository is
/// unreachable from these tests.
class _FakeConversationRepository implements ConversationRepository {
  final List<({String workspaceId, String conversationId})> statusCalls = [];
  final List<({String workspaceId, String conversationId, String title})>
  renameCalls = [];

  @override
  Future<void> setStatus({
    required String workspaceId,
    required String conversationId,
    required ConversationStatus status,
  }) async {
    statusCalls.add((workspaceId: workspaceId, conversationId: conversationId));
  }

  @override
  Future<void> rename({
    required String workspaceId,
    required String conversationId,
    required String title,
  }) async {
    renameCalls.add((
      workspaceId: workspaceId,
      conversationId: conversationId,
      title: title,
    ));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
