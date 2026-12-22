import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_conversation_tree_rows.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

const _spaceId = 'sp-1';
final _t0 = DateTime.now().subtract(const Duration(hours: 1));

Conversation _c(
  String id,
  String title, {
  String? parent,
  int depth = 0,
  SubAgentState state = SubAgentState.idle,
  int minute = 0,
}) => Conversation(
  id: id,
  workspaceId: 'ws-1',
  spaceId: _spaceId,
  title: title,
  parentConversationId: parent,
  spawnDepth: parent == null ? 0 : depth,
  subAgentState: parent == null ? null : state,
  task: parent == null ? null : 'Do $title',
  createdAt: _t0.add(Duration(minutes: minute)),
  updatedAt: _t0,
);

final _roots = [_c('a', 'Release prep'), _c('b', 'Bug bash')];
final _children = [
  _c(
    'a1',
    'Scout the API',
    parent: 'a',
    depth: 1,
    state: SubAgentState.running,
    minute: 1,
  ),
  _c('a1x', 'Read the docs', parent: 'a1', depth: 2, minute: 2),
  _c(
    'a2',
    'Write tests',
    parent: 'a',
    depth: 1,
    state: SubAgentState.stopped,
    minute: 3,
  ),
];

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<ProviderContainer> pump(
    WidgetTester tester, {
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    final container = ProviderContainer(
      overrides: [
        spaceRunStartedAtProvider(
          _spaceId,
        ).overrideWithValue(const <String, DateTime>{}),
        conversationUnreadProvider.overrideWith((ref, key) => false),
        conversationNeedsInputProvider.overrideWith((ref, key) => false),
        conversationTitleGeneratingProvider.overrideWith((ref, key) => false),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: testWrap(
          SizedBox(
            width: 320,
            child: SpaceConversationTreeRows(
              spaceId: _spaceId,
              roots: _roots,
              children: _children,
            ),
          ),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pump();
    return container;
  }

  SpaceRow row(WidgetTester tester, String label) => tester.widget<SpaceRow>(
    find.ancestor(of: find.text(label), matching: find.byType(SpaceRow)),
  );

  for (final direction in TextDirection.values) {
    testWidgets('each tree sits under its root, one indent per level '
        '($direction)', (tester) async {
      await pump(tester, textDirection: direction);

      final order = [
        'Release prep',
        'Scout the API',
        'Read the docs',
        'Write tests',
        'Bug bash',
      ];
      final tops = [for (final t in order) tester.getTopLeft(find.text(t)).dy];
      expect(tops, orderedEquals([...tops]..sort()));

      double start(String label) {
        final rect = tester.getRect(find.text(label));
        return direction == TextDirection.ltr ? rect.left : -rect.right;
      }

      const step = SpaceConversationTreeRows.indentPerLevel;
      for (final (label, depth) in [
        ('Release prep', 0),
        ('Scout the API', 1),
        ('Read the docs', 2),
        ('Write tests', 1),
        ('Bug bash', 0),
      ]) {
        expect(row(tester, label).indent, depth * step, reason: label);
      }
      // The indent moves the label in from the start edge, mirrored.
      expect(start('Read the docs') - start('Write tests'), step);
      expect(start('Write tests'), greaterThan(start('Release prep')));
      expect(start('Bug bash'), start('Release prep'));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a stopped child is dimmed; the others are not', (tester) async {
    await pump(tester);

    expect(row(tester, 'Write tests').muted, isTrue);
    expect(row(tester, 'Scout the API').muted, isFalse);
    expect(row(tester, 'Release prep').muted, isFalse);
  });

  testWidgets('only a root with children offers to fold them', (tester) async {
    await pump(tester);

    expect(
      row(tester, 'Release prep').menuItems?.single.label,
      l10n.conversationHideChildren,
    );
    expect(row(tester, 'Bug bash').menuItems, isNull);
    expect(row(tester, 'Scout the API').menuItems, isNull);
  });

  testWidgets('a folded root hides its tree and counts its working '
      'children', (tester) async {
    final container = await pump(tester);

    container.read(collapsedConversationTreesProvider.notifier).toggle('a');
    await tester.pump();

    for (final hidden in ['Scout the API', 'Read the docs', 'Write tests']) {
      expect(find.text(hidden), findsNothing);
    }
    expect(find.text('Bug bash'), findsOneWidget);
    expect(
      row(tester, 'Release prep').trailingLabel,
      l10n.conversationChildrenRunning(1),
    );
    expect(
      row(tester, 'Release prep').menuItems?.single.label,
      l10n.conversationShowChildren,
    );
  });
}
