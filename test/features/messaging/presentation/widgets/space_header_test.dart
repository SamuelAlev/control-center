import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show UserDto;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/manage_space_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_header.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod/misc.dart' show Override;

import '../../../../helpers/active_workspace.dart';

final testSpace = Space(
  id: 'ch-1',
  name: 'General',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

final unnamedSpace = Space(
  id: 'ch-unnamed',
  name: '',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

final workspaceSpace = Space(
  id: 'ch-1',
  workspaceId: 'ws-1',
  name: 'General',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

final openConversation = Conversation(
  id: 'conv-1',
  workspaceId: 'ws-1',
  spaceId: 'ch-1',
  title: 'Release notes',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

final person = SpaceParticipant(
  id: 'p-1',
  spaceId: 'ch-1',
  userId: 'u-1',
  role: 'member',
  joinedAt: DateTime(2024),
);

final person2 = SpaceParticipant(
  id: 'p-2',
  spaceId: 'ch-1',
  userId: 'u-2',
  role: 'member',
  joinedAt: DateTime(2024),
);

/// The model sources the header's subtitle reads: the workspace default is
/// [workspaceDefault], and Claude X is the only model the lanes list.
List<Override> _models({RunSettings? workspaceDefault}) => [
  appPreferencesProvider.overrideWithValue(AppPreferences.inMemory({})),
  runModelOptionsProvider('ws-1').overrideWith(
    (ref) async => [
      RunModelOption(
        adapterId: 'anthropic',
        adapterName: 'Anthropic',
        modelId: 'claude-x',
        name: 'Claude X',
      ),
    ],
  ),
  spaceConversationsProvider(
    'ch-1',
  ).overrideWith((ref) => Stream.value(const <Conversation>[])),
  workspaceDefaultRunSettingsProvider(
    'ws-1',
  ).overrideWith((ref) => Stream.value(workspaceDefault)),
];

void main() {
  setUp(TestWidgetsFlutterBinding.ensureInitialized);

  group('SpaceHeader space', () {
    testWidgets('renders space name', (tester) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(space: testSpace, onManage: () {}),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('General'), findsOneWidget);
    });

    Future<void> pumpOpen(
      WidgetTester tester, {
      RunSettings? workspaceDefault,
    }) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(workspaceDefault: workspaceDefault),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(
                  space: workspaceSpace,
                  conversation: openConversation,
                  onManage: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('names the model the next run starts on', (tester) async {
      await pumpOpen(
        tester,
        workspaceDefault: RunSettings(
          adapterId: 'anthropic',
          modelId: 'claude-x',
        ),
      );

      expect(find.text('Claude X'), findsOneWidget);
    });

    testWidgets('asks for a model when none is set anywhere', (tester) async {
      await pumpOpen(tester);
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      expect(find.text(l10n.runSettingsChoose), findsOneWidget);
    });

    testWidgets('renders unnamed space as Space', (tester) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-unnamed',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(space: unnamedSpace, onManage: () {}),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Space'), findsOneWidget);
    });

    testWidgets('has a manage button and no archive button', (tester) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(space: testSpace, onManage: () {}),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // The header carries a manage (users) action, plus other context
      // actions depending on participants. Archiving lives in the sidebar.
      expect(find.widgetWithIcon(CcIconButton, AppIcons.users), findsWidgets);
      expect(find.widgetWithIcon(CcIconButton, AppIcons.archive), findsNothing);
    });

    testWidgets('has manage participants tooltip', (tester) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value(const [])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(space: testSpace, onManage: () {}),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // present-toggle + take-over + search + manage (no undoable revert in
      // this fixture; the who's-here strip renders nothing with no active
      // workspace).
      expect(find.byType(CcIconButton), findsNWidgets(4));
    });
  });

  group('SpaceHeader long title', () {
    // The header is a fixed 56px band. A long name used to wrap to two
    // lines, pushing the model subtitle 2px past the bottom edge (a
    // RenderFlex overflow with debug stripes over the subtitle).
    const longName =
        'AI-Generated PR Summaries — Automated summaries from diff + conversation';

    final longSpace = Space(
      id: 'ch-1',
      workspaceId: 'ws-1',
      name: 'General',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );
    final longConversation = Conversation(
      id: 'conv-1',
      workspaceId: 'ws-1',
      spaceId: 'ch-1',
      title: longName,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    Future<void> pumpLongHeader(WidgetTester tester) async {
      // Narrow enough that the name cannot fit on one line.
      tester.view.physicalSize = const Size(520, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(
              workspaceDefault: RunSettings(
                adapterId: 'anthropic',
                modelId: 'claude-x',
              ),
            ),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(
                  space: longSpace,
                  conversation: longConversation,
                  onManage: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('truncates to one line instead of overflowing the 56px band', (
      tester,
    ) async {
      await pumpLongHeader(tester);

      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(SpaceHeader)).height, 56);
      // One line of titleSmall — not two. The subtitle still has room below it.
      expect(tester.getSize(find.text(longName)).height, lessThan(28));
      expect(find.text('Claude X'), findsOneWidget);
    });

    testWidgets('discloses the full name on hover', (tester) async {
      await pumpLongHeader(tester);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text(longName)));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      // Twice: the ellipsized header label and the tooltip panel.
      expect(find.text(longName), findsNWidgets(2));
    });

    testWidgets('a short name gets no tooltip machinery', (tester) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value(const [])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(space: testSpace, onManage: () {}),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // "General" fits, so the title is a plain Text — no hover affordance
      // promising information the operator can already read.
      expect(
        find.descendant(
          of: find.byType(CcTruncatedText),
          matching: find.byType(CcTooltip),
        ),
        findsNothing,
      );
    });
  });

  group('SpaceHeader conversation title', () {
    // The pane passes the open conversation so the header names the stream
    // being read, not the space that hosts it. Null (still resolving) keeps
    // the space name so the header never blinks.
    final conversation = Conversation(
      id: 'conv-1',
      workspaceId: 'ws-1',
      spaceId: 'ch-1',
      title: 'Git rebase question',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    final untitledConversation = Conversation(
      id: 'conv-2',
      workspaceId: 'ws-1',
      spaceId: 'ch-1',
      title: '',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    Future<void> pumpWith(
      WidgetTester tester,
      Space space,
      Conversation? conv,
    ) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(
                  space: space,
                  conversation: conv,
                  onManage: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('shows the conversation title, not the space name', (
      tester,
    ) async {
      await pumpWith(tester, testSpace, conversation);

      expect(find.text('Git rebase question'), findsOneWidget);
      expect(find.text('General'), findsNothing);
    });

    testWidgets('null conversation keeps the space name (still resolving)', (
      tester,
    ) async {
      await pumpWith(tester, testSpace, null);

      expect(find.text('General'), findsOneWidget);
    });

    testWidgets('empty conversation title shows the untitled placeholder', (
      tester,
    ) async {
      await pumpWith(tester, testSpace, untitledConversation);

      expect(find.text('Untitled conversation'), findsOneWidget);
      expect(find.text('General'), findsNothing);
    });
  });

  group('SpaceHeader callbacks', () {
    testWidgets('calls onManage when manage button tapped', (tester) async {
      tester.view.physicalSize = const Size(800, 100);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      var managed = false;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([person])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(
                  space: testSpace,
                  onManage: () => managed = true,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.tap(find.widgetWithIcon(CcIconButton, AppIcons.users));
      await tester.pumpAndSettle();
      expect(managed, isTrue);
    });
  });

  group('SpaceHeader narrow pane', () {
    // CcIconButton paints its glyph through CcIcon, so match the button's own
    // icon rather than an Icon descendant.
    Finder button(IconData icon) =>
        find.byWidgetPredicate((w) => w is CcIconButton && w.icon == icon);

    Future<void> pumpAt(
      WidgetTester tester,
      double width, {
      VoidCallback? onManage,
      List<SpaceParticipant> participants = const [],
    }) async {
      // Tall enough for the More menu to open below the band.
      tester.view.physicalSize = Size(width, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value(participants)),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceHeader(
                  space: testSpace,
                  conversation: Conversation(
                    id: 'conv-narrow',
                    workspaceId: 'ws-1',
                    spaceId: testSpace.id,
                    title: 'Conversation',
                    createdAt: DateTime(2024),
                    updatedAt: DateTime(2024),
                  ),
                  onManage: onManage ?? () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    // 390 is the reported overflow (a 358px row once the band's padding is
    // paid); 300 and 160 are a split editor and a pane dragged nearly shut.
    for (final width in [390.0, 300.0, 160.0]) {
      for (final people in [
        [person],
        [person, person2],
      ]) {
        testWidgets('${width.toInt()}px, ${people.length} participant(s): '
            'no overflow', (tester) async {
          await pumpAt(tester, width, participants: people);

          expect(tester.takeException(), isNull);
          expect(button(AppIcons.moreHorizontal), findsOneWidget);
        });
      }
    }

    testWidgets('a wide pane keeps every action inline', (tester) async {
      await pumpAt(tester, 800, participants: [person]);

      expect(button(AppIcons.moreHorizontal), findsNothing);
      expect(button(AppIcons.users), findsOneWidget);
    });

    testWidgets('search stays inline and take-over folds first', (
      tester,
    ) async {
      await pumpAt(tester, 390, participants: [person]);

      expect(button(AppIcons.search), findsOne);
      expect(button(AppIcons.userCheck), findsNothing);
    });

    testWidgets('a folded action runs from the More menu', (tester) async {
      var managed = false;
      await pumpAt(
        tester,
        160,
        participants: [person],
        onManage: () => managed = true,
      );

      await tester.tap(button(AppIcons.moreHorizontal));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage participants'));
      await tester.pumpAndSettle();

      expect(managed, isTrue);
    });
  });

  group('ManageSpaceDialog', () {
    Future<void> pumpDialog(
      WidgetTester tester,
      List<SpaceParticipant> participants,
    ) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride('ws-1'),
            ..._models(),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value(participants)),
            usersByIdProvider.overrideWith(
              (ref) => Stream.value({
                'u-1': UserDto(
                  id: 'u-1',
                  handle: 'grace',
                  displayName: 'Grace',
                ),
              }),
            ),
            workspacesProvider.overrideWith((ref) => Stream.value(const [])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(body: ManageSpaceDialog(spaceId: 'ch-1')),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('lists the people in the space, and invites no agent', (
      tester,
    ) async {
      await pumpDialog(tester, [person]);

      expect(find.text('Manage participants'), findsOneWidget);
      expect(find.text('Current participants'), findsOneWidget);
      expect(find.text('Grace'), findsOneWidget);
      expect(find.text('Invite agent'), findsNothing);
    });

    testWidgets('a participant row offers remove', (tester) async {
      await pumpDialog(tester, [person]);

      expect(
        find.byWidgetPredicate(
          (w) => w is CcIconButton && w.tooltip == 'Remove',
        ),
        findsOneWidget,
      );
    });

    testWidgets('close button present', (tester) async {
      await pumpDialog(tester, [person]);

      expect(find.text('Close'), findsOneWidget);
    });

    testWidgets('no current participants section when empty', (tester) async {
      await pumpDialog(tester, const []);

      expect(find.text('Current participants'), findsNothing);
    });
  });
}
