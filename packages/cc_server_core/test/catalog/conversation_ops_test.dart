import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show AuthException, ValidationException;
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/entities/user_activity_entry.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/repositories/user_activity_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show WorkspaceDefaultRunSettings;
import 'package:cc_server_core/src/catalog/conversation_ops.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/catalog/pr_repo_visibility.dart';
import 'package:cc_server_core/src/spaces/space_control_service.dart';
import 'package:test/test.dart';

/// The conversation ops of a space: the watch of its conversations asks the
/// space's read gate again when access moves (a frame carries titles and
/// each child's task), `conversation.list` honours `roots_only`, and
/// `conversation.create` stores a person's runnable pick, which sets a
/// workspace's first default by the rule of `conversation.setRunSettings`.
void main() {
  Conversation conversation(String id, {String? parent}) => Conversation(
    id: id,
    workspaceId: 'ws-1',
    spaceId: 'sp-1',
    title: id,
    parentConversationId: parent,
    spawnDepth: parent == null ? 0 : 1,
    subAgentState: parent == null ? null : SubAgentState.idle,
    task: parent == null ? null : 'Look.',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );

  group('conversation.watchForSpace', () {
    late _Gate access;
    late StreamController<void> grants;
    late StreamController<List<Conversation>> rows;
    late WatchQuery watch;

    setUp(() {
      access = _Gate();
      grants = StreamController.broadcast();
      rows = StreamController.broadcast();
      final gate = PrDataGate(
        reviewSpaces: const _NoReviewSpaces(),
        resolve: (_, _) async => RepoVisibility.empty,
        watch: (_, _) => const Stream.empty(),
        spaceRead: access,
        // As the tuple store's watch does: an event as it opens, then one
        // per change.
        rebacChanges: (_) async* {
          yield null;
          yield* grants.stream;
        },
      );
      watch = conversationsForSpaceWatch(
        watch: (_, _) => rows.stream,
        assertSpaceOwned: (ws, space, user) => access.require(ws, user, space),
        guardSpace: gate.guardSpace,
      );
    });

    tearDown(() async {
      await grants.close();
      await rows.close();
    });

    Future<void> settle() async {
      for (var i = 0; i < 5; i++) {
        await Future<void>.delayed(Duration.zero);
      }
    }

    test('a person who loses the space gets no further frame', () async {
      final frames = <Object?>[];
      final errors = <Object>[];
      final done = Completer<void>();
      watch
          .handler(
            const WatchQueryContext(
              args: {'space_id': 'sp-1'},
              workspaceId: 'ws-1',
              deviceId: 'device-1',
              userId: 'ada',
            ),
          )
          .listen(frames.add, onError: errors.add, onDone: done.complete);
      await settle();
      rows.add([conversation('root'), conversation('kid', parent: 'root')]);
      await settle();
      expect(frames, hasLength(1));

      access.readable = false;
      grants.add(null);
      await settle();
      rows.add([conversation('root'), conversation('secret', parent: 'root')]);
      await settle();

      expect(frames, hasLength(1));
      expect(errors.single, isA<AuthException>());
      await done.future;
    });
  });

  group('conversation.list', () {
    late _Spaces spaces;
    late RepoOp list;

    setUp(() {
      spaces = _Spaces();
      list = buildConversationOps(
        conversations: _NoConversations(),
        spaces: spaces,
        modelAvailable: (_, _) async => false,
        defaults: WorkspaceDefaultRunSettings(store: _FirstWrite()),
        assertSpaceOwned: (_, _, _) async {},
      ).singleWhere((o) => o.name == 'conversation.list');
    });

    Future<Object?> call(Map<String, dynamic> args) => list.handler(
      RepoOpContext(
        args: args,
        workspaceId: 'ws-1',
        deviceId: 'device-1',
        userId: 'ada',
      ),
    );

    test('roots_only reaches the service; left out, every conversation is '
        'listed', () async {
      await call({'space_id': 'sp-1', 'roots_only': true});
      await call({'space_id': 'sp-1'});
      expect(spaces.rootsOnly, [true, false]);
    });

    test('a roots_only that is not a boolean is refused', () async {
      await expectLater(
        call({'space_id': 'sp-1', 'roots_only': 'yes'}),
        throwsA(isA<ValidationException>()),
      );
      expect(spaces.rootsOnly, isEmpty);
    });
  });

  group('conversation.create', () {
    late _Spaces spaces;
    late _FirstWrite store;
    late _Activity activity;
    late RepoOp create;
    final opus = RunSettings(adapterId: 'claude-code', modelId: 'opus');
    final sonnet = RunSettings(adapterId: 'claude-code', modelId: 'sonnet');

    setUp(() {
      spaces = _Spaces();
      store = _FirstWrite();
      activity = _Activity();
      create = buildConversationOps(
        conversations: _NoConversations(),
        spaces: spaces,
        modelAvailable: (_, settings) async => settings.modelId != 'gone',
        defaults: WorkspaceDefaultRunSettings(
          store: store,
          activity: activity,
          listed: (_, _) async => true,
        ),
        assertSpaceOwned: (_, _, _) async {},
      ).singleWhere((o) => o.name == 'conversation.create');
    });

    Future<Map<String, Object?>> call(
      RunSettings? settings, {
      String workspaceId = 'ws-1',
      String? anchorMessageId,
    }) async =>
        (await create.handler(
              RepoOpContext(
                args: {
                  'space_id': 'sp-1',
                  'title': 'New',
                  'run_settings': settings?.toJson(),
                  'anchor_message_id': ?anchorMessageId,
                },
                workspaceId: workspaceId,
                deviceId: 'device-1',
                userId: 'ada',
              ),
            ))
            as Map<String, Object?>;

    test("a root created with a person's runnable pick keeps it, and it "
        "becomes a workspace's first default, audited as that person's "
        'adoption, not an admin write', () async {
      final result = await call(opus);

      expect(spaces.created.single, opus);
      expect(result['workspace_default_set'], isTrue);
      expect(decodeRunSettingsSetting(store.values['ws-1']), opus);
      final row = activity.rows.single;
      expect(row.action, 'workspace_settings.adoptFirstPick');
      expect(row.action, isNot('workspace_settings.set'));
      expect(row.userId, 'ada');
      expect(row.deviceId, 'device-1');
      expect(row.targetId, defaultRunSettingsSettingKey);
      expect(row.details!['via'], 'conversation.create');
      expect(row.details!['conversation_id'], 'c-1');
    });

    test('a thread keeps its pick but sets no default, and a later root '
        'still does', () async {
      final thread = await call(opus, anchorMessageId: 'm-1');
      expect(spaces.created.single, opus);
      expect(thread['workspace_default_set'], isFalse);
      expect(store.values, isEmpty);
      expect(activity.rows, isEmpty);

      expect((await call(sonnet))['workspace_default_set'], isTrue);
      expect(decodeRunSettingsSetting(store.values['ws-1']), sonnet);
    });

    test('a member who may open conversations but not post in the space '
        'sets no default', () async {
      spaces.mayPostInSpace = false;
      final result = await call(opus);
      expect(spaces.created.single, opus);
      expect(result['workspace_default_set'], isFalse);
      expect(store.values, isEmpty);
      expect(activity.rows, isEmpty);
    });

    test('a later pick, here or in another op, never replaces the default; '
        'another workspace gets its own', () async {
      await call(opus);
      final second = await call(sonnet);
      final other = await call(sonnet, workspaceId: 'ws-2');

      expect(second['workspace_default_set'], isFalse);
      expect(decodeRunSettingsSetting(store.values['ws-1']), opus);
      expect(other['workspace_default_set'], isTrue);
      expect(decodeRunSettingsSetting(store.values['ws-2']), sonnet);
      expect(activity.rows, hasLength(2));
    });

    test('settings the workspace cannot run are refused before anything is '
        'created; none store none and set no default', () async {
      await expectLater(
        call(RunSettings(adapterId: 'claude-code', modelId: 'gone')),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.code,
            'code',
            'run_settings_unavailable',
          ),
        ),
      );
      expect(spaces.created, isEmpty);

      final result = await call(null);
      expect(spaces.created.single, isNull);
      expect(result['workspace_default_set'], isFalse);
      expect(store.values, isEmpty);
      expect(activity.rows, isEmpty);
    });
  });
}

/// A space read gate whose answer the test moves.
class _Gate implements SpaceReadGate {
  bool readable = true;

  @override
  Future<void> require(String workspaceId, String userId, String spaceId) =>
      readable
      ? Future.value()
      : Future.error(const AuthException('You cannot read this space.'));

  @override
  Future<Set<String>> unreadable(String workspaceId, String userId) async =>
      readable ? const {} : const {'sp-1'};

  @override
  Future<List<String>> exposedBy(String workspaceId, String? spaceId) async =>
      const [];

  @override
  Future<Set<String>> hiddenFromBot(String workspaceId) async => const {};
}

class _NoReviewSpaces implements ReviewSpaceRepository {
  const _NoReviewSpaces();

  @override
  Stream<List<ReviewSpaceAssociation>> watchAllBySpace(
    String workspaceId,
    String spaceId,
  ) => Stream.value(const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The space service the op calls, recording what it was asked: the op's
/// own parsing is under test.
class _Spaces implements SpaceControlService {
  final rootsOnly = <bool>[];
  final created = <RunSettings?>[];
  bool mayPostInSpace = true;

  @override
  Future<bool> mayPost(
    String workspaceId,
    String spaceId,
    String userId,
  ) async => mayPostInSpace;

  @override
  Future<Conversation> createConversation({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String title,
    required RunSettings? runSettings,
    Mode? mode,
    String? anchorMessageId,
  }) async {
    created.add(runSettings);
    return Conversation(
      id: 'c-${created.length}',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      anchorMessageId: anchorMessageId,
      mode: mode ?? Mode.chat,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
  }

  @override
  Future<List<Conversation>> listConversations({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required bool rootsOnly,
  }) async {
    this.rootsOnly.add(rootsOnly);
    return const [];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The first-write-wins store of the default, one value per workspace.
class _FirstWrite implements WorkspaceSettingFirstWrite {
  final values = <String, String>{};

  @override
  Future<bool> setIfAbsent(String workspaceId, String key, String value) async {
    expect(key, defaultRunSettingsSettingKey);
    if (values.containsKey(workspaceId)) {
      return false;
    }
    values[workspaceId] = value;
    return true;
  }
}

class _Activity implements UserActivityRepository {
  final rows = <UserActivityEntry>[];

  @override
  Future<void> append(UserActivityEntry entry) async => rows.add(entry);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoConversations implements ConversationRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
