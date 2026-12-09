@TestOn('browser')
library;

import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_activity.dart';
import 'package:cc_remote/app_icons.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/l10n/phone_widgets_localizations.dart';
import 'package:cc_remote/l10n/remote_locales.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/requests_activity_providers.dart';
import 'package:cc_remote/screens/messaging_screen.dart';
import 'package:cc_remote/space_folders.dart';
import 'package:cc_remote/space_management_providers.dart';
import 'package:cc_remote/widgets/touch_target.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

const _ws = 'ws-1';
const _watchFolders = 'messaging.watchSpaceFolders';

SpaceDto _space(String id, {String workspaceId = _ws, bool archived = false}) =>
    SpaceDto(
      id: id,
      name: id,
      workspaceId: workspaceId,
      provisioningStatus: 'ready',
      kind: 'topic',
      archivedAt: archived ? DateTime.utc(2025) : null,
    );

/// A folder as the fake server stores it.
class _ServerFolder {
  _ServerFolder(this.id, this.name, List<String> spaceIds)
    : spaceIds = [...spaceIds];

  final String id;
  String name;
  final List<String> spaceIds;

  Map<String, dynamic> toJson() => SpaceFolderView(
    folder: SpaceFolder(
      id: id,
      workspaceId: _ws,
      name: name,
      createdByUserId: 'me',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ),
    spaceIds: spaceIds,
    canEdit: true,
    canShare: true,
    canDelete: true,
    shared: false,
  ).toJson();
}

class _PhoneRpcHost {
  _PhoneRpcHost() {
    final (host, channel) = InProcessRpcChannel.pair();
    server = host;
    server.incoming.listen(_handle);
    client = RemoteRpcClient(channel)..start();
  }

  late final RemoteRpcChannelPort server;
  late final RemoteRpcClient client;
  late Map<String, dynamic> Function(String, Map<String, dynamic>) onCall;

  /// The first snapshot of a served query, or null for one this host ignores.
  late Map<String, dynamic>? Function(String, Map<String, dynamic>) onSubscribe;
  final Set<String> _live = {};
  int _revision = 0;

  /// Pushes a full snapshot to [query]'s subscription, when one is open.
  void push(String query, Map<String, dynamic> data) {
    if (!_live.contains(query)) return;
    unawaited(
      server.send({
        'jsonrpc': '2.0',
        'method': RpcMethods.subSnapshot,
        'params': {
          'subscriptionId': query,
          'rev': ++_revision,
          'full': true,
          'data': data,
        },
      }),
    );
  }

  void _reply(Object id, Map<String, dynamic> result) =>
      unawaited(server.send({'jsonrpc': '2.0', 'id': id, 'result': result}));

  void _handle(Map<String, dynamic> frame) {
    final Object? id = frame['id'];
    if (id == null) return;
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (frame['method']) {
      case RpcMethods.repoCall:
        try {
          final op = params['op'] as String;
          final args = (params['args'] as Map).cast<String, dynamic>();
          final data = onCall(op, args);
          _reply(id, {'op': op, 'data': data});
        } catch (error) {
          unawaited(
            server.send({
              'jsonrpc': '2.0',
              'id': id,
              'error': {'code': -32000, 'message': '$error'},
            }),
          );
        }
        return;
      case RpcMethods.subscribe:
        final query = params['query'] as String;
        final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
        final first = onSubscribe(query, args);
        if (first != null) {
          _live.add(query);
          _reply(id, {'subscriptionId': query, 'rev': 0});
          push(query, first);
          return;
        }
      case RpcMethods.unsubscribe:
        _live.remove(params['subscriptionId']);
    }
    // Other watches the screen opens stay silent, as before folders were
    // served.
    _reply(id, {'capabilities': <String, dynamic>{}});
  }

  Future<void> close() => server.close();
}

class _PhoneHost {
  _PhoneHost({
    required this.spaces,
    List<_ServerFolder> folders = const [],
    this.locale = const Locale('en'),
    this.activities = const [],
  }) : folders = [...folders] {
    client = rpc.client;
    router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const MessagingScreen()),
        GoRoute(
          path: '/spaces/:id',
          builder: (_, state) =>
              Center(child: Text('Opened ${state.pathParameters['id']}')),
        ),
      ],
    );
    rpc.onSubscribe = (query, args) {
      if (query != _watchFolders) return null;
      if (args['workspace_id'] != _ws) throw StateError('Wrong workspace');
      return _snapshot();
    };
    rpc.onCall = (op, args) {
      if (args['workspace_id'] != _ws) throw StateError('Wrong workspace');
      switch (op) {
        case 'messaging.listSpaces':
          return {'spaces': spaces.map((s) => s.toJson()).toList()};
        case 'messaging.deleteSpace':
          deleted.add(args['space_id'] as String);
          return const {'ok': true};
        case 'messaging.createSpaceFolder':
        case 'messaging.updateSpaceFolder':
        case 'messaging.deleteSpaceFolder':
        case 'messaging.moveSpaceToFolder':
          folderCalls.add((op: op, args: args));
          if (refuse.remove(op)) throw StateError('Refused');
          final data = _applyFolderOp(op, args);
          pushFolders();
          return data;
      }
      throw StateError('Unexpected RPC: $op');
    };
  }

  final List<SpaceDto> spaces;
  final List<SpaceActivity> activities;
  final Locale locale;

  /// Server-side folder state; every folder op changes it and pushes it.
  final List<_ServerFolder> folders;
  final _PhoneRpcHost rpc = _PhoneRpcHost();
  final questions = StreamController<List<PendingQuestion>>.broadcast();
  final List<({String op, Map<String, dynamic> args})> folderCalls = [];

  /// Folder ops the server refuses the next time they arrive.
  final Set<String> refuse = {};
  final List<String> deleted = [];
  int _created = 0;
  late final RemoteRpcClient client;
  late final GoRouter router;
  late final ProviderContainer container = ProviderContainer(
    overrides: [
      activeWorkspaceIdProvider.overrideWith((ref) async* {
        yield _ws;
      }),
      rpcClientProvider.overrideWith((ref) async* {
        yield client;
      }),
      spacesProvider.overrideWith((ref) async* {
        await ref.watch(rpcClientProvider.future);
        ref.watch(activeWorkspaceIdProvider);
        yield spaces;
      }),
      remoteSpaceActivityProvider(
        _ws,
      ).overrideWith((ref) => Stream.value(activities)),
      pendingQuestionsProvider.overrideWith((ref) async* {
        yield const [];
        yield* questions.stream;
      }),
      ownServerPrefsProvider.overrideWith(
        (ref) => Stream.value(const <String, String>{}),
      ),
    ],
  );

  _ServerFolder folder(String id) => folders.singleWhere((f) => f.id == id);

  Map<String, dynamic> _snapshot() => {
    'folders': [for (final folder in folders) folder.toJson()],
  };

  /// Sends the current folders, as the server does after any change.
  void pushFolders() => rpc.push(_watchFolders, _snapshot());

  void _unfile(String spaceId) {
    for (final folder in folders) {
      folder.spaceIds.remove(spaceId);
    }
  }

  Map<String, dynamic> _applyFolderOp(String op, Map<String, dynamic> args) {
    switch (op) {
      case 'messaging.createSpaceFolder':
        final id = 'created-${++_created}';
        final spaceIds = [...?(args['space_ids'] as List?)?.cast<String>()];
        spaceIds.forEach(_unfile);
        folders.add(_ServerFolder(id, args['name'] as String, spaceIds));
        return {'folder_id': id};
      case 'messaging.updateSpaceFolder':
        folder(args['folder_id'] as String).name = args['name'] as String;
      case 'messaging.deleteSpaceFolder':
        folders.remove(folder(args['folder_id'] as String));
      case 'messaging.moveSpaceToFolder':
        final spaceId = args['space_id'] as String;
        _unfile(spaceId);
        if (args['folder_id'] case final String folderId) {
          folder(folderId).spaceIds.add(spaceId);
        }
    }
    return const {};
  }

  Future<void> mount(WidgetTester tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: WidgetsApp.router(
          color: const Color(0xFFFFFFFF),
          locale: locale,
          supportedLocales: kSupportedRemoteLocales,
          routerConfig: router,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            PhoneWidgetsLocalizationsDelegate(),
          ],
          builder: (_, child) =>
              CcTheme(data: CcThemeData.light(), child: child!),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> close() async {
    container.dispose();
    router.dispose();
    await client.close();
    await rpc.close();
    await questions.close();
  }
}

/// Matches one recorded folder op; records compare their maps by identity.
Matcher _call({required String op, required Map<String, Object?> args}) =>
    isA<({String op, Map<String, dynamic> args})>()
        .having((call) => call.op, 'op', op)
        .having((call) => call.args, 'args', equals(args));

Finder _moveButton(String id) => find.descendant(
  of: find.byKey(ValueKey('space-$id')),
  matching: find.byType(PhoneIconButton),
);

Finder _folderButton(String id) => find.descendant(
  of: find.byKey(ValueKey('folder-$id')),
  matching: find.byType(PhoneIconButton),
);

Finder _dialogField() => find.descendant(
  of: find.byType(CcDialog),
  matching: find.byType(CcTextField),
);

void main() {
  testWidgets(
    'attention follows live scoped questions, not unanswered history',
    (tester) async {
      final host = _PhoneHost(
        spaces: [_space('First'), _space('Second')],
        activities: const [
          SpaceActivity(spaceId: 'First', openQuestionCount: 1),
        ],
      );
      addTearDown(host.close);
      await host.mount(tester);
      final attention = find.byIcon(AppIcons.triangleAlert);
      expect(attention, findsNothing);

      PendingQuestion question(String workspaceId) => PendingQuestion(
        MessageDto(
          id: 'question',
          content: 'Proceed?',
          senderId: 'agent',
          senderType: 'agent',
          messageType: 'user_question',
          spaceId: 'Second',
          conversationId: 'conversation',
        ),
        workspaceId,
      );
      host.questions.add([question('ws-2')]);
      await tester.pumpAndSettle();
      expect(attention, findsNothing);

      host.questions.add([question(_ws)]);
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('space-Second')),
          matching: attention,
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('space-First')),
          matching: attention,
        ),
        findsNothing,
      );

      host.questions.add(const []);
      await tester.pumpAndSettle();
      expect(attention, findsNothing);
    },
  );

  testWidgets(
    'groups only visible workspace spaces; collapse does not unfile',
    (tester) async {
      final host = _PhoneHost(
        spaces: [
          _space('First'),
          _space('Second'),
          _space('Archived', archived: true),
          _space('Wrong', workspaceId: 'ws-2'),
        ],
        folders: [
          _ServerFolder('folder', 'Pinned', ['First', 'Archived', 'Wrong']),
        ],
      );
      addTearDown(host.close);
      await host.mount(tester);

      expect(find.text('Pinned'), findsOneWidget);
      expect(find.text('First'), findsOneWidget);
      expect(find.text('Second'), findsOneWidget);
      expect(find.text('Other spaces'), findsOneWidget);
      expect(find.byKey(const ValueKey('space-Archived')), findsNothing);
      expect(find.text('Wrong'), findsNothing);

      await tester.tap(find.text('Pinned'));
      await tester.pumpAndSettle();
      expect(find.text('First'), findsNothing);
      expect(find.text('Second'), findsOneWidget);
      expect(find.text('Other spaces'), findsOneWidget);
      await tester.tap(find.text('Pinned'));
      await tester.pumpAndSettle();
      expect(find.text('First'), findsOneWidget);
      expect(host.folderCalls, isEmpty);
    },
  );

  testWidgets('regroups when the server pushes another device\'s change', (
    tester,
  ) async {
    final host = _PhoneHost(
      spaces: [_space('First'), _space('Second')],
      folders: [
        _ServerFolder('folder', 'Pinned', ['First']),
      ],
    );
    addTearDown(host.close);
    await host.mount(tester);
    expect(find.text('Other spaces'), findsOneWidget);

    host.folder('folder').spaceIds.add('Second');
    host.folders.add(_ServerFolder('later', 'Later', const []));
    host.pushFolders();
    await tester.pumpAndSettle();
    expect(find.text('Other spaces'), findsNothing);
    expect(find.byKey(const ValueKey('folder-later')), findsOneWidget);

    host.folders.clear();
    host.pushFolders();
    await tester.pumpAndSettle();
    expect(find.text('Pinned'), findsNothing);
    expect(find.text('First'), findsOneWidget);
    expect(find.text('Second'), findsOneWidget);
    expect(host.folderCalls, isEmpty);
  });

  testWidgets('mirrors folder controls for Arabic without losing grouping', (
    tester,
  ) async {
    final host = _PhoneHost(
      spaces: [_space('First'), _space('Second')],
      folders: [
        _ServerFolder('folder', 'Pinned', ['First']),
      ],
      locale: const Locale('ar', 'SA'),
    );
    addTearDown(host.close);
    await host.mount(tester);

    final folder = find.byKey(const ValueKey('folder-folder'));
    expect(Directionality.of(tester.element(folder)), TextDirection.rtl);
    expect(find.text('First'), findsOneWidget);
    expect(find.text('Second'), findsOneWidget);
    final menu = _folderButton('folder');
    final icon = find.descendant(
      of: folder,
      matching: find.byIcon(AppIcons.folder),
    );
    expect(tester.getCenter(menu).dx, lessThan(tester.getCenter(icon).dx));
  });

  testWidgets('moves and unfiles spaces via touch picker and server calls', (
    tester,
  ) async {
    final host = _PhoneHost(
      spaces: [_space('First'), _space('Second')],
      folders: [
        _ServerFolder('folder', 'Pinned', ['First']),
      ],
    );
    addTearDown(host.close);
    await host.mount(tester);

    await tester.tap(_moveButton('Second'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pinned').last);
    await tester.pumpAndSettle();
    expect(
      host.folderCalls.single,
      _call(
        op: 'messaging.moveSpaceToFolder',
        args: {
          'workspace_id': _ws,
          'space_id': 'Second',
          'folder_id': 'folder',
        },
      ),
    );
    expect(host.folder('folder').spaceIds, ['First', 'Second']);
    expect(find.text('Other spaces'), findsNothing);

    await tester.tap(_moveButton('Second'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove from folder'));
    await tester.pumpAndSettle();
    expect(
      host.folderCalls.last,
      _call(
        op: 'messaging.moveSpaceToFolder',
        args: {'workspace_id': _ws, 'space_id': 'Second', 'folder_id': null},
      ),
    );
    expect(host.folder('folder').spaceIds, ['First']);
    expect(find.text('Other spaces'), findsOneWidget);
    expect(host.folderCalls, hasLength(2));
  });

  testWidgets('a refused move shows the failure and keeps the grouping', (
    tester,
  ) async {
    final host = _PhoneHost(
      spaces: [_space('First'), _space('Second')],
      folders: [
        _ServerFolder('folder', 'Pinned', ['First']),
      ],
    )..refuse.add('messaging.moveSpaceToFolder');
    addTearDown(host.close);
    await host.mount(tester);

    await tester.tap(_moveButton('Second'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pinned').last);
    await tester.pumpAndSettle();
    expect(host.folderCalls, hasLength(1));
    expect(find.textContaining('update folders'), findsOneWidget);
    expect(find.text('Other spaces'), findsOneWidget);
    expect(host.folder('folder').spaceIds, ['First']);

    // Retrying succeeds and clears the failure.
    await tester.tap(_moveButton('Second'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pinned').last);
    await tester.pumpAndSettle();
    expect(host.folderCalls, hasLength(2));
    expect(find.textContaining('update folders'), findsNothing);
    expect(find.text('Other spaces'), findsNothing);
  });

  testWidgets(
    'creates a folder from a space, renames it, then unfiles on delete',
    (tester) async {
      final host = _PhoneHost(spaces: [_space('First')]);
      addTearDown(host.close);
      await host.mount(tester);

      await tester.tap(_moveButton('First'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('New folder').last);
      await tester.pumpAndSettle();
      await tester.enterText(_dialogField(), '  Notes  ');
      await tester.pump();
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(find.byType(CcDialog), findsNothing);
      expect(
        host.folderCalls.single,
        _call(
          op: 'messaging.createSpaceFolder',
          args: {
            'workspace_id': _ws,
            'name': 'Notes',
            'icon': null,
            'color': 'neutral',
            'space_ids': ['First'],
          },
        ),
      );
      const folderId = 'created-1';
      expect(find.byKey(const ValueKey('folder-$folderId')), findsOneWidget);
      expect(find.text('Notes'), findsOneWidget);

      await tester.tap(_folderButton(folderId));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Rename folder'));
      await tester.pumpAndSettle();
      await tester.enterText(_dialogField(), 'Current');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(
        host.folderCalls.last,
        _call(
          op: 'messaging.updateSpaceFolder',
          args: {
            'workspace_id': _ws,
            'folder_id': folderId,
            'name': 'Current',
            'icon': null,
            'color': 'neutral',
          },
        ),
      );
      expect(find.text('Current'), findsOneWidget);

      await tester.tap(_folderButton(folderId));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete folder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(host.folderCalls, hasLength(2));
      expect(host.deleted, isEmpty);
      expect(find.text('Current'), findsOneWidget);
      await tester.tap(_folderButton(folderId));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete folder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete folder').last);
      await tester.pumpAndSettle();
      expect(
        host.folderCalls.last,
        _call(
          op: 'messaging.deleteSpaceFolder',
          args: {'workspace_id': _ws, 'folder_id': folderId},
        ),
      );
      expect(host.folders, isEmpty);
      expect(host.deleted, isEmpty);
      expect(find.text('First'), findsOneWidget);
      expect(find.text('Current'), findsNothing);
    },
  );

  testWidgets('creates an empty folder even when the workspace has no spaces', (
    tester,
  ) async {
    final host = _PhoneHost(spaces: const []);
    addTearDown(host.close);
    await host.mount(tester);

    expect(find.text('No spaces'), findsOneWidget);
    await tester.tap(find.text('New folder'));
    await tester.pumpAndSettle();
    await tester.enterText(_dialogField(), 'Planning');
    await tester.pump();
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(find.byType(CcDialog), findsNothing);
    expect(
      host.folderCalls.single,
      _call(
        op: 'messaging.createSpaceFolder',
        args: {
          'workspace_id': _ws,
          'name': 'Planning',
          'icon': null,
          'color': 'neutral',
        },
      ),
    );
    expect(find.text('Planning'), findsOneWidget);
  });

  testWidgets(
    'permanent deletion only targets actual spaces in this workspace',
    (tester) async {
      final host = _PhoneHost(
        spaces: [
          _space('First'),
          _space('Wrong', workspaceId: 'ws-2'),
        ],
        folders: [
          _ServerFolder('folder', 'Pinned', ['Wrong', 'stale', 'First']),
        ],
      );
      addTearDown(host.close);
      await host.mount(tester);

      await tester.tap(_folderButton('folder'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete folder'));
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byType(CcCheckbox)).height,
        greaterThanOrEqualTo(kMinTouchTarget),
      );
      await tester.tap(find.byType(CcCheckbox));
      await tester.pumpAndSettle();
      expect(find.textContaining('permanently removes'), findsOneWidget);
      await tester.tap(find.text('Delete folder and spaces'));
      await tester.pumpAndSettle();
      expect(find.byType(CcCheckbox), findsNothing);
      expect(find.textContaining('update folders'), findsNothing);
      expect(host.deleted, ['First']);
      expect(
        host.folderCalls.single,
        _call(
          op: 'messaging.deleteSpaceFolder',
          args: {'workspace_id': _ws, 'folder_id': 'folder'},
        ),
      );
      expect(host.folders, isEmpty);
    },
  );
}
