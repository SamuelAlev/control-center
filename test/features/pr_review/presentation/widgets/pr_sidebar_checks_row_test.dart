import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/space_composer_draft_provider.dart';
import 'package:control_center/features/messaging/providers/space_message_send_provider.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_checks_rail_parts.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_failed_check_row.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_checks_row.dart';
import 'package:control_center/features/pr_review/providers/pr_check_rerun_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/pr_review/providers/send_comment_to_agent.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'owner/repo',
  number: 42,
  forge: null,
);

final _pr = PullRequest(
  id: 42,
  number: 42,
  title: 'Test PR',
  body: '',
  state: PrState.open,
  isDraft: false,
  author: null,
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
  repoFullName: 'owner/repo',
  htmlUrl: '',
);

CheckRun _check(
  String name, {
  CheckRunStatus status = CheckRunStatus.completed,
  CheckRunConclusion? conclusion = CheckRunConclusion.success,
  String? workflow,
  int? jobId,
  int? runId,
  String htmlUrl = '',
}) => CheckRun(
  name: name,
  status: status,
  conclusion: status == CheckRunStatus.completed ? conclusion : null,
  workflowName: workflow,
  jobId: jobId,
  workflowRunId: runId,
  htmlUrl: htmlUrl,
);

/// Records re-run requests instead of calling the server.
class _RecordingRerun extends PrCheckRerunNotifier {
  _RecordingRerun(super.prRef, {this.inFlight = const {}});

  final Set<int> inFlight;
  static final List<CheckRun> requested = [];

  @override
  Set<int> build() => inFlight;

  @override
  Future<void> rerun(CheckRun check) async => requested.add(check);
}

/// The PR chat space has one empty conversation, in review mode, so the fix
/// prompt lands in a new agent-mode one.
class _RecordingConversations implements ConversationRepository {
  final List<({String spaceId, Mode mode})> created = [];

  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
    String? anchorMessageId,
    String? createdByPrincipalId,
  }) async {
    created.add((spaceId: spaceId, mode: mode));
    return Conversation(
      id: 'conv-fix',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      createdAt: DateTime(2025),
      updatedAt: DateTime(2025),
    );
  }

  @override
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  }) => Stream.value([
    Conversation(
      id: 'conv-review',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: 'Review',
      mode: Mode.review,
      createdAt: DateTime(2025),
      updatedAt: DateTime(2025),
    ),
  ]);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Records every message sent: the fix must only draft, never send.
class _RecordingSend extends SpaceMessageSendNotifier {
  static final List<String> sent = [];

  @override
  Future<void> send({
    required String content,
    required String spaceId,
    required String workspaceId,
    String? conversationId,
    List<EntityRef>? entityRefs,
    List<ComposerAttachment> attachments = const [],
  }) async => sent.add(content);
}

/// Any message the fix would SEND fails the test: it must only draft.
class _NoSends implements MessagingRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('messaging touched: ${invocation.memberName}');
}

class _NoFilesystem implements WorkspaceFilesystemPort {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

List<Override> _overrides({
  bool rerunAvailable = true,
  Set<int> inFlight = const {},
  ConversationRepository? conversations,
}) => [
  prCheckRerunAvailableProvider(_prRef).overrideWith((ref) => rerunAvailable),
  prCheckRerunProvider(
    _prRef,
  ).overrideWith(() => _RecordingRerun(_prRef, inFlight: inFlight)),
  prSpaceProvider(PrSpaceKey.of(_pr)).overrideWith((ref) async => 'space-1'),
  activeWorkspaceProvider.overrideWithValue(
    Workspace(
      id: 'ws',
      name: 'Workspace',
      createdAt: DateTime(2025),
      updatedAt: DateTime(2025),
    ),
  ),
  workspaceFilesystemPortProvider.overrideWithValue(_NoFilesystem()),
  messagingRepositoryProvider.overrideWithValue(_NoSends()),
  spaceMessageSendProvider.overrideWith(_RecordingSend.new),
  if (conversations != null)
    conversationRepositoryProvider.overrideWithValue(conversations),
];

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  List<CheckRun> checks = const [],
  bool pending = false,
  VoidCallback? onOpenActions,
  ValueChanged<String>? onOpenWorkflow,
  List<Override> overrides = const [],
  TextDirection direction = TextDirection.ltr,
  bool dark = false,
}) async {
  final container = ProviderContainer(
    overrides: overrides.isEmpty ? _overrides() : overrides,
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: [
          ...appLocalizationsDelegates,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: CcTheme(
          data: dark ? CcThemeData.dark() : CcThemeData.light(),
          child: CcToastScope(
            child: Scaffold(
              body: Directionality(
                textDirection: direction,
                child: Align(
                  alignment: AlignmentDirectional.topStart,
                  child: SizedBox(
                    width: 320,
                    child: PrSidebarChecksRow(
                      pr: _pr,
                      prRef: _prRef,
                      checks: checks,
                      pending: pending,
                      onOpenActions: onOpenActions,
                      onOpenWorkflow: onOpenWorkflow,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return container;
}

/// The failing workflow of the fixtures: one failed job beside passing ones.
List<CheckRun> _mixed() => [
  _check(
    'NPM packages',
    workflow: 'Security audit',
    conclusion: CheckRunConclusion.failure,
    jobId: 11,
    runId: 1,
    htmlUrl: 'https://forge.test/runs/11',
  ),
  _check('Licenses', workflow: 'Security audit', jobId: 12, runId: 1),
  _check(
    'Docs',
    workflow: 'Build',
    conclusion: CheckRunConclusion.skipped,
    jobId: 21,
    runId: 2,
  ),
  _check(
    'Lint',
    workflow: 'Build',
    conclusion: CheckRunConclusion.skipped,
    jobId: 22,
    runId: 2,
  ),
  for (var i = 0; i < 11; i++)
    _check('Unit $i', workflow: 'Build', jobId: 30 + i, runId: 2),
];

Finder _segments() => find.descendant(
  of: find.byType(PrChecksProportionBar),
  matching: find.byWidgetPredicate(
    (w) => w is Container && w.decoration is BoxDecoration,
  ),
);

void main() {
  tearDown(() {
    PrFailedCheckRow.debugForgetMouse();
    _RecordingRerun.requested.clear();
    _RecordingSend.sent.clear();
  });

  group('roll-up', () {
    testWidgets('unknown shows a skeleton, not a verdict', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, pending: true);
      // A bar where the header's proportion bar goes, and a skeleton row
      // where the roll-up goes: no words either side.
      expect(find.byType(PrSidebarSectionSkeleton), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(PrSidebarSectionSkeleton),
          matching: find.byType(PrSkeletonBar),
        ),
        findsOneWidget,
      );
      expect(find.byType(PrSkeletonBar), findsNWidgets(2));
      expect(find.byType(PrChecksProportionBar), findsNothing);
      expect(find.text('No checks have run yet'), findsNothing);
      // The header names the section; the skeleton says what it stands for.
      expect(find.bySemanticsLabel('Checks'), findsOneWidget);
      expect(find.bySemanticsLabel('Loading checks…'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('none says so and opens nothing', (tester) async {
      var opened = 0;
      await _pump(tester, onOpenActions: () => opened++);
      expect(find.text('No checks have run yet'), findsOneWidget);
      expect(find.byType(PrChecksProportionBar), findsNothing);
      expect(find.byIcon(AppIcons.listChecks), findsNothing);
      await tester.tap(find.text('Checks'));
      await tester.pump();
      expect(opened, 0);
    });

    testWidgets('passed: green badge, bar, no fix action; opens the tab', (
      tester,
    ) async {
      var opened = 0;
      await _pump(
        tester,
        checks: [_check('build'), _check('test')],
        onOpenActions: () => opened++,
      );
      expect(
        find.descendant(
          of: find.byType(PrChecksStatusBadge),
          matching: find.byIcon(AppIcons.check),
        ),
        findsOneWidget,
      );
      expect(find.byType(PrChecksProportionBar), findsOneWidget);
      expect(find.byIcon(AppIcons.bot), findsNothing);
      expect(find.byType(PrFailedCheckRow), findsNothing);
      // The header only folds; the Actions tab has its own button.
      await tester.tap(find.text('Checks'));
      await tester.pump();
      expect(opened, 0);
      await tester.tap(find.byIcon(AppIcons.listChecks));
      await tester.pump();
      expect(opened, 1);
    });

    testWidgets('running reads as running', (tester) async {
      await _pump(
        tester,
        checks: [
          _check('build'),
          _check('deploy', status: CheckRunStatus.inProgress),
        ],
      );
      expect(
        find.descendant(
          of: find.byType(PrChecksStatusBadge),
          matching: find.byType(CcSpinner),
        ),
        findsOneWidget,
      );
    });

    testWidgets('a failed job outranks its still-running workflow', (
      tester,
    ) async {
      await _pump(
        tester,
        checks: [
          _check(
            'lint',
            workflow: 'CI',
            conclusion: CheckRunConclusion.failure,
            runId: 1,
          ),
          _check(
            'test',
            workflow: 'CI',
            status: CheckRunStatus.queued,
            runId: 1,
          ),
        ],
      );
      expect(
        find.descendant(
          of: find.byType(PrChecksStatusBadge),
          matching: find.byIcon(AppIcons.x),
        ),
        findsOneWidget,
      );
      expect(find.text('lint'), findsOneWidget);
    });
  });

  group('failed checks', () {
    testWidgets('lists each failed job with its full name in the tooltip', (
      tester,
    ) async {
      await _pump(tester, checks: _mixed());
      expect(find.byType(PrFailedCheckRow), findsOneWidget);
      expect(find.text('NPM packages'), findsOneWidget);
      final tooltip = tester.widget<CcTooltip>(
        find
            .descendant(
              of: find.byType(PrFailedCheckRow),
              matching: find.byType(CcTooltip),
            )
            .first,
      );
      expect(tooltip.message, 'Security audit / NPM packages');
    });

    testWidgets('names a conclusion that says more than failed', (
      tester,
    ) async {
      await _pump(
        tester,
        checks: [
          _check(
            'e2e',
            workflow: 'CI',
            conclusion: CheckRunConclusion.timedOut,
          ),
        ],
      );
      final tooltip = tester.widget<CcTooltip>(
        find
            .descendant(
              of: find.byType(PrFailedCheckRow),
              matching: find.byType(CcTooltip),
            )
            .first,
      );
      expect(tooltip.message, 'CI / e2e\nTimed out');
    });

    testWidgets('tapping a failed row opens its workflow; the header only '
        'folds', (tester) async {
      final opened = <String>[];
      var openedTab = 0;
      await _pump(
        tester,
        checks: _mixed(),
        onOpenWorkflow: opened.add,
        onOpenActions: () => openedTab++,
      );
      await tester.tap(find.text('NPM packages'));
      await tester.pump();
      await tester.tap(find.text('Checks'));
      await tester.pump();
      expect(opened, ['Security audit@1']);
      expect(openedTab, 0);
    });

    testWidgets('caps a long failure list with a row that opens the tab', (
      tester,
    ) async {
      var opened = 0;
      await _pump(
        tester,
        checks: [
          for (var i = 0; i < 7; i++)
            _check(
              'job $i',
              workflow: 'CI',
              conclusion: CheckRunConclusion.failure,
              jobId: i,
            ),
        ],
        onOpenActions: () => opened++,
      );
      expect(
        find.byType(PrFailedCheckRow),
        findsNWidgets(PrSidebarChecksRow.maxFailedRows),
      );
      await tester.tap(find.text('2 more failed checks'));
      await tester.pump();
      expect(opened, 1);
    });
  });

  group('proportion bar', () {
    testWidgets('segments follow the counts, failed first', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, checks: _mixed());
      final boxes = _segments();
      expect(boxes, findsNWidgets(3));
      final widths = [
        for (var i = 0; i < 3; i++) tester.getSize(boxes.at(i)).width,
      ];
      // 1 failed, 2 skipped, 12 passed.
      expect(widths[0], lessThan(widths[1]));
      expect(widths[1], lessThan(widths[2]));
      expect(
        tester.getTopLeft(boxes.at(0)).dx,
        lessThan(tester.getTopLeft(boxes.at(2)).dx),
      );
      final tooltip = tester.widget<CcTooltip>(
        find.ancestor(
          of: find.byType(PrChecksProportionBar),
          matching: find.byType(CcTooltip),
        ),
      );
      expect(tooltip.message, '1 failed, 2 skipped, 12 passed');
      // The header reads the section and its failed count; the roll-up row
      // reads the verdict the bar draws.
      expect(find.bySemanticsLabel('Checks, 1'), findsOneWidget);
      expect(
        find.bySemanticsLabel('1 failed, 2 skipped, 12 passed'),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('a single failure among many stays visible', (tester) async {
      await _pump(
        tester,
        checks: [
          _check('bad', conclusion: CheckRunConclusion.failure),
          for (var i = 0; i < 200; i++) _check('ok $i'),
        ],
      );
      expect(tester.getSize(_segments().first).width, greaterThanOrEqualTo(4));
    });

    testWidgets('mirrors under RTL', (tester) async {
      await _pump(
        tester,
        checks: _mixed(),
        direction: TextDirection.rtl,
        dark: true,
      );
      expect(tester.takeException(), isNull);
      final boxes = _segments();
      // Failed leads from the inline start, which is the right under RTL.
      expect(
        tester.getTopLeft(boxes.at(0)).dx,
        greaterThan(tester.getTopLeft(boxes.at(2)).dx),
      );
      expect(find.text('NPM packages'), findsOneWidget);
    });
  });

  group('fix with agent', () {
    testWidgets('drafts the prompt into the PR chat and sends nothing', (
      tester,
    ) async {
      final conversations = _RecordingConversations();
      final container = await _pump(
        tester,
        checks: _mixed(),
        overrides: _overrides(conversations: conversations),
      );
      // The detail screen listens to the chat focus; stand in for it so the
      // autoDispose request survives to be read.
      container.listen(prChatFocusProvider(_prRef), (_, _) {});
      await tester.tap(find.byIcon(AppIcons.bot));
      for (var i = 0; i < 6; i++) {
        await tester.pump();
      }

      expect(conversations.created.single.spaceId, 'space-1');
      expect(conversations.created.single.mode, Mode.chat);
      final draft = container.read(
        spaceComposerDraftProvider((
          workspaceId: 'ws',
          spaceId: 'space-1',
          conversationId: 'conv-fix',
        )),
      );
      expect(
        draft.controller.text,
        contains('- Security audit / NPM packages: https://forge.test/runs/11'),
      );
      expect(draft.controller.text, isNot(contains('Licenses')));
      expect(_RecordingSend.sent, isEmpty);
      // The chat is focused on the drafted conversation; the person sends it.
      expect(
        container.read(prChatFocusProvider(_prRef))?.conversationId,
        'conv-fix',
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('re-run', () {
    testWidgets('revealed on hover and calls the re-run seam', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await _pump(tester, checks: _mixed());
      final retry = find.byIcon(AppIcons.refreshCw);
      expect(retry, findsOneWidget);
      double opacity() => tester
          .widget<Opacity>(
            find.ancestor(of: retry, matching: find.byType(Opacity)).first,
          )
          .opacity;
      expect(opacity(), 0);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(tester.getCenter(find.text('NPM packages')));
      await tester.pump();
      expect(opacity(), 1);

      await tester.tap(retry);
      await tester.pump();
      expect(_RecordingRerun.requested.single.jobId, 11);
    });

    testWidgets('revealed by keyboard focus', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await _pump(tester, checks: _mixed());
      final retry = find.byIcon(AppIcons.refreshCw);
      double opacity() => tester
          .widget<Opacity>(
            find.ancestor(of: retry, matching: find.byType(Opacity)).first,
          )
          .opacity;
      expect(opacity(), 0);
      final button = find.ancestor(
        of: retry,
        matching: find.byType(CcIconButton),
      );
      bool retryFocused() {
        final focused = FocusManager.instance.primaryFocus?.context;
        return focused != null &&
            find
                .descendant(of: button, matching: find.byWidget(focused.widget))
                .evaluate()
                .isNotEmpty;
      }

      // Tab through the rail until focus lands on the re-run button.
      for (var i = 0; i < 8 && !retryFocused(); i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      expect(retryFocused(), isTrue);
      expect(opacity(), 1);
    });

    testWidgets('shown at rest on a client without hover', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await _pump(tester, checks: _mixed());
      final retry = find.byIcon(AppIcons.refreshCw);
      expect(retry, findsOneWidget);
      expect(
        find.ancestor(
          of: retry,
          matching: find.byWidgetPredicate(
            (w) => w is Opacity && w.opacity == 0,
          ),
        ),
        findsNothing,
      );
    });

    testWidgets('spins while a re-run is in flight', (tester) async {
      await _pump(
        tester,
        checks: _mixed(),
        overrides: _overrides(inFlight: {11}),
      );
      final button = tester.widget<CcIconButton>(
        find.ancestor(
          of: find.byIcon(AppIcons.refreshCw),
          matching: find.byType(CcIconButton),
        ),
      );
      expect(button.loading, isTrue);
    });

    testWidgets('not offered when the forge or the check cannot re-run', (
      tester,
    ) async {
      await _pump(
        tester,
        checks: _mixed(),
        overrides: _overrides(rerunAvailable: false),
      );
      expect(find.byIcon(AppIcons.refreshCw), findsNothing);

      // An external check (no Actions job behind it) never re-runs.
      await _pump(
        tester,
        checks: [_check('external', conclusion: CheckRunConclusion.failure)],
      );
      expect(find.text('external'), findsOneWidget);
      expect(find.byIcon(AppIcons.refreshCw), findsNothing);
    });
  });
}
