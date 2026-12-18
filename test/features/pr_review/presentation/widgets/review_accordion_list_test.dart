import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_thread_replies.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_composer_draft_provider.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_accordion_list.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Helpers
// -----------------------------------------------------------------------------

const PrRef _prRef = (
  workspaceId: 'ws',
  repoFullName: 'test/repo',
  number: 42,
  forge: null,
);

PullRequest _pr() => PullRequest(
  id: 1,
  number: 42,
  title: 'Test PR',
  body: '',
  state: PrState.open,
  isDraft: false,
  author: const PrUser(login: 'tester', avatarUrl: ''),
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
  repoFullName: 'test/repo',
  htmlUrl: 'https://example.com',
);

Message _makeMessage({
  String id = 'msg-1',
  String spaceId = 'ch-1',
  String senderId = 'agent-1',
  String nodeType = 'bug',
  String priority = 'p0',
  double confidence = 0.9,
  String? filePath = 'lib/foo.dart',
  int? lineNumber = 42,
  int? lineEnd,
  String status = 'open',
  String content = 'This is a bug',
  DateTime? createdAt,
}) {
  return Message(
    id: id,
    spaceId: spaceId,
    conversationId: spaceId,
    senderId: senderId,
    senderType: SenderType.agent,
    content: content,
    messageType: MessageType.reviewNode,
    metadata: {
      'nodeType': nodeType,
      'priority': priority,
      'confidence': confidence,
      if (status != 'open') 'status': status,
      'filePath': ?filePath,
      'lineNumber': ?lineNumber,
      'lineEnd': ?lineEnd,
    },
    createdAt: createdAt ?? _defaultCreatedAt,
  );
}

final _defaultCreatedAt = DateTime(2025, 1, 1);

class _ReviewWorkspaceId extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws';
}

/// Records the conversations the list opens.
class _RecordingConversations implements ConversationRepository {
  final List<({String spaceId, String title, Mode mode})> created = [];

  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    String? anchorMessageId,
    String? createdByPrincipalId,
  }) async {
    created.add((spaceId: spaceId, title: title, mode: mode));
    final now = DateTime(2025);
    return Conversation(
      id: 'conv-fix',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      createdAt: now,
      updatedAt: now,
    );
  }

  /// The space already holds an empty conversation, in review mode.
  @override
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  }) => Stream.value([
    Conversation(
      id: 'conv-review',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: 'Consolidate findings',
      mode: Mode.review,
      createdAt: DateTime(2025),
      updatedAt: DateTime(2025),
    ),
  ]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoFilesystem implements WorkspaceFilesystemPort {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

/// Builds a test app wrapping [child] in ProviderScope with overrides that
/// supply [messages] (or a never-emitting stream for loading / an error stream
/// for errors) to [spaceWideMessagesProvider].
Widget _buildTestApp(
  Widget child, {
  Stream<List<Message>>? messages,
  Object? error,
  List<Override> overrides = const [],
  Map<String, Agent> agents = const {},
  List<PrCodeReviewComment> githubComments = const [],
}) {
  final streamOverride = error != null
      ? Stream<List<Message>>.error(error)
      : messages ?? const Stream<List<Message>>.empty();

  return ProviderScope(
    overrides: [
      activeWorkspaceIdProvider.overrideWith(_ReviewWorkspaceId.new),
      agentDetailProvider.overrideWith((ref, id) async => agents[id]),
      workspacesProvider.overrideWith(
        (ref) => const Stream<List<Workspace>>.empty(),
      ),
      spaceWideMessagesProvider.overrideWith((ref, spaceId) => streamOverride),
      prReviewCommentIndexProvider.overrideWith(
        (ref, pr) => Stream.value(githubComments),
      ),
      ...overrides,
    ],
    child: MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          CcTheme(data: CcThemeData.light(), child: child!),
      home: CcTheme(
        data: CcThemeData.light(),
        child: Scaffold(body: child),
      ),
    ),
  );
}

/// Builds a [ReviewAccordionList] with the default PR, given space and
/// optional stream overrides.
ReviewAccordionList _buildWidget({
  String spaceId = 'ch-1',
  PullRequest? pr,
  ReviewAccordionController? controller,
  ValueChanged<String>? onFixConversation,
}) {
  return ReviewAccordionList(
    spaceId: spaceId,
    pr: pr ?? _pr(),
    prRef: _prRef,
    onFixConversation: onFixConversation ?? (_) {},
    controller: controller,
  );
}

void main() {
  // ---------------------------------------------------------------------------
  // 1. Loading state
  // ---------------------------------------------------------------------------
  testWidgets('renders loading state when stream has not emitted', (
    tester,
  ) async {
    // Use a StreamController that never emits → `when(loading: …)`.
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: const Stream<List<Message>>.empty(),
      ),
    );
    await tester.pump();
    expect(find.byType(CcSpinner), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // 2. Error state
  // ---------------------------------------------------------------------------
  testWidgets('renders error state when stream errors', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(), error: Exception('network down')),
    );
    await tester.pumpAndSettle();
    // Error state renders a description that includes the error text.
    expect(find.textContaining('Failed'), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // 3. Empty state
  // ---------------------------------------------------------------------------
  testWidgets('renders empty state when no review findings', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(), messages: Stream.value([])),
    );
    await tester.pump();
    expect(find.byType(CcEmptyState), findsOneWidget);
    expect(find.text('No review findings yet'), findsOneWidget);
    expect(
      find.text('Findings appear here as agents post them.'),
      findsOneWidget,
    );
  });

  // ---------------------------------------------------------------------------
  // 4. Selection: always-on checkboxes feeding the shared controller
  // ---------------------------------------------------------------------------
  // There is no selection mode any more: the checkboxes are on every row by
  // default, an empty selection means the bulk verbs act on every open P0–P2
  // finding, and ticking one narrows them to exactly that subset. The
  // controller holds the set so the artifact's action bar and the rows can
  // never disagree about the scope.
  testWidgets('checkboxes are on every row by default', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: Stream.value([
          _makeMessage(id: 'msg-1'),
          _makeMessage(id: 'msg-2', lineNumber: 43),
        ]),
      ),
    );
    await tester.pump();
    expect(find.byType(CcCheckbox), findsNWidgets(2));
  });

  testWidgets('a reply on the pull request shows on the finding it answers, '
      'and nowhere else', (tester) async {
    final answered = _makeMessage(id: 'msg-1', content: 'Validate the id');
    final other = _makeMessage(
      id: 'msg-2',
      content: 'Close the stream',
      lineNumber: 43,
    );
    final fingerprint = findingNodeFingerprint(
      content: answered.content,
      payload: ReviewNodePayload.fromMetadata(answered.metadata)!,
    );
    PrCodeReviewComment comment(int id, String body, {int? replyTo}) =>
        PrCodeReviewComment(
          id: id,
          body: body,
          user: const PrUser(login: 'dana', avatarUrl: ''),
          path: 'lib/foo.dart',
          position: null,
          createdAt: DateTime(2025, 1, id),
          inReplyToId: replyTo,
        );
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: Stream.value([answered, other]),
        githubComments: [
          comment(
            1,
            'Validate the id\n<!-- cc-review: confidence=0.90 '
            'fingerprint=${encodeReviewCommentFingerprint(fingerprint)} -->',
          ),
          comment(2, 'The caller validates it.', replyTo: 1),
        ],
      ),
    );
    await tester.pumpAndSettle();
    final reply = find.textContaining(
      'The caller validates it.',
      findRichText: true,
    );
    expect(reply, findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('msg-1')),
        matching: reply,
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('msg-2')),
        matching: find.text('Discussion'),
      ),
      findsNothing,
    );
  });

  testWidgets('tapping a checkbox ticks the finding in the controller', (
    tester,
  ) async {
    final controller = ReviewAccordionController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(controller: controller),
        messages: Stream.value([_makeMessage()]),
      ),
    );
    await tester.pump();
    expect(controller.selectedIds, isEmpty);

    await tester.tap(find.byType(CcCheckbox));
    await tester.pump();
    expect(controller.selectedIds, {'msg-1'});

    await tester.tap(find.byType(CcCheckbox));
    await tester.pump();
    expect(controller.selectedIds, isEmpty);
  });

  testWidgets('Fix drafts its prompt into an agent-mode conversation and '
      'sends nothing', (tester) async {
    // A pull request's review conversations are read-only. The fix edits the
    // worktree, commits and pushes: opened in review mode it could do none of
    // that and the run ended on a push it was never allowed to make.
    final conversations = _RecordingConversations();
    final controller = ReviewAccordionController();
    addTearDown(controller.dispose);
    final shown = <String>[];
    await tester.pumpWidget(
      _buildTestApp(
        CcToastScope(
          child: _buildWidget(
            controller: controller,
            onFixConversation: shown.add,
          ),
        ),
        messages: Stream.value([_makeMessage()]),
        overrides: [
          activeWorkspaceProvider.overrideWithValue(
            Workspace(
              id: 'ws',
              name: 'Workspace',
              createdAt: DateTime(2025),
              updatedAt: DateTime(2025),
            ),
          ),
          workspaceFilesystemPortProvider.overrideWithValue(_NoFilesystem()),
          conversationRepositoryProvider.overrideWithValue(conversations),
        ],
      ),
    );
    await tester.pump();

    controller.fixFindings(['msg-1']);
    for (var i = 0; i < 6; i++) {
      await tester.pump();
    }

    expect(conversations.created.single.spaceId, 'ch-1');
    expect(conversations.created.single.mode, Mode.chat);
    // The host is handed the conversation to open, and its composer already
    // holds the prompt: the reader checks it and presses enter. Nothing was
    // dispatched behind a toast.
    expect(shown, ['conv-fix']);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ReviewAccordionList)),
    );
    final draft = container.read(
      spaceComposerDraftProvider((
        workspaceId: 'ws',
        spaceId: 'ch-1',
        conversationId: 'conv-fix',
      )),
    );
    expect(draft.controller.text, contains('finding id: msg-1'));
    expect(draft.controller.text, contains('resolve_review_node'));
  });

  testWidgets('clearSelection returns the verbs to their default scope', (
    tester,
  ) async {
    final controller = ReviewAccordionController()
      ..toggleSelected('msg-1', true);
    addTearDown(controller.dispose);
    expect(controller.selectedIds, {'msg-1'});
    controller.clearSelection();
    expect(controller.selectedIds, isEmpty);
  });

  // ---------------------------------------------------------------------------
  // 7. Dismissed toggle
  // ---------------------------------------------------------------------------
  testWidgets('dismissed toggle appears when dismissed findings exist', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: Stream.value([_makeMessage(status: 'dismissed')]),
      ),
    );
    await tester.pump();
    // Dismissed items are hidden by default, but the toggle shows.
    expect(find.text('Show 1 dismissed'), findsOneWidget);
  });

  testWidgets('dismissed toggle absent when no dismissed findings', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(), messages: Stream.value([_makeMessage()])),
    );
    await tester.pump();
    expect(find.textContaining('dismissed'), findsNothing);
  });

  testWidgets('tapping dismissed toggle shows dismissed items', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: Stream.value([
          _makeMessage(id: 'msg-open', status: 'open'),
          _makeMessage(
            id: 'msg-dismissed',
            status: 'dismissed',
            nodeType: 'suggestion',
            content: 'Dismissed finding',
          ),
        ]),
      ),
    );
    await tester.pump();
    // Only the open item is visible initially — one BUG badge.
    expect(find.text('Bug'), findsOneWidget);
    expect(find.text('Suggest'), findsNothing);

    // Tap toggle
    await tester.tap(find.textContaining('Show'));
    await tester.pumpAndSettle();
    // Now the dismissed suggestion item is visible.
    expect(find.text('Suggest'), findsOneWidget);
    expect(find.textContaining('Hide'), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // 8. Disagreements panel
  // ---------------------------------------------------------------------------
  testWidgets('disagreements panel appears when disagreements exist', (
    tester,
  ) async {
    // Two messages from different agents, same file+line, priority gap ≥2.
    final messages = [
      _makeMessage(
        id: 'msg-a',
        senderId: 'agent-alpha',
        priority: 'p0',
        lineNumber: 42,
      ),
      _makeMessage(
        id: 'msg-b',
        senderId: 'agent-beta',
        priority: 'p2',
        lineNumber: 42,
      ),
    ];
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(), messages: Stream.value(messages)),
    );
    await tester.pump();
    expect(find.textContaining('reviewer disagreement'), findsOneWidget);
    // The description should mention severity
    expect(
      find.textContaining('reviewers disagree on severity'),
      findsOneWidget,
    );
  });

  testWidgets('a disagreement names each reviewer and what they called it', (
    tester,
  ) async {
    final messages = [
      _makeMessage(
        id: 'msg-a',
        senderId: 'agent-alpha',
        priority: 'p0',
        lineNumber: 42,
      ),
      _makeMessage(
        id: 'msg-b',
        senderId: 'agent-beta',
        priority: 'p2',
        lineNumber: 42,
      ),
    ];
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: Stream.value(messages),
        // Only one reviewer still exists; the other's record is gone.
        agents: {
          'agent-alpha': Agent(
            id: 'agent-alpha',
            name: 'Security reviewer',
            title: 'Reviewer',
            agentMdPath: '/a/agent-alpha.md',
            workspaceId: 'ws-1',
            skills: AgentSkills(const []),
            createdAt: DateTime(2025),
          ),
        },
      ),
    );
    await tester.pump();
    await tester.pump();
    // The finding's own body names its reviewer too, hence "at least one".
    expect(find.text('Security reviewer'), findsWidgets);
    expect(find.text('Unknown agent'), findsWidgets);
    expect(find.text('Bug · P0'), findsOneWidget);
    expect(find.text('Bug · P2'), findsOneWidget);
    // The sender id is an internal UUID and never reaches the reader.
    expect(find.textContaining('agent-alpha'), findsNothing);
    expect(find.textContaining('agent-beta'), findsNothing);
  });

  testWidgets('disagreements panel absent when no conflicts', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(), messages: Stream.value([_makeMessage()])),
    );
    await tester.pump();
    expect(find.textContaining('disagreement'), findsNothing);
  });

  testWidgets('excludes findings marked duplicateOf from the list', (
    tester,
  ) async {
    final canonical = _makeMessage(
      id: 'msg-canonical',
      content: 'Canonical finding',
    );
    final duplicate = Message(
      id: 'msg-dup',
      spaceId: 'ch-1',
      conversationId: 'ch-1',
      senderId: 'agent-2',
      senderType: SenderType.agent,
      content: 'Duplicate finding',
      messageType: MessageType.reviewNode,
      metadata: {
        'nodeType': 'bug',
        'priority': 'p1',
        'confidence': 0.8,
        'filePath': 'lib/foo.dart',
        'lineNumber': 42,
        'duplicateOf': 'msg-canonical',
      },
      createdAt: _defaultCreatedAt,
    );
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(),
        messages: Stream.value([canonical, duplicate]),
      ),
    );
    await tester.pump();
    expect(find.text('Canonical finding'), findsAtLeastNWidgets(1));
    expect(find.text('Duplicate finding'), findsNothing);
    expect(find.byType(CcCheckbox), findsOneWidget);
  });
}
