import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/test_wrap.dart';

/// Renders [child] at a fixed logical size so the width-dependent branches
/// (`SettingsFieldLayout.auto`) are exercised deterministically rather than at
/// whatever the default test surface happens to be.
Future<void> _pumpAt(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(900, 700),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  await tester.pumpWidget(testWrap(SingleChildScrollView(child: child)));
  await tester.pump();
}

/// A short control pinned to the row end, as the MCP token row uses it.
class _TrailingField extends StatelessWidget {
  const _TrailingField({this.hint});

  final String? hint;

  @override
  Widget build(BuildContext context) => SettingsField(
    label: 'Authentication token',
    description: 'No token set',
    hint: hint,
    controlWidth: 200,
    trailingControl: true,
    child: const SizedBox(key: Key('control'), width: 60, height: 32),
  );
}

void main() {
  group('SettingsField', () {
    testWidgets('renders label, description, control and hint', (tester) async {
      await _pumpAt(
        tester,
        const SettingsField(
          label: 'Issuer URL',
          description: 'Where discovery lives',
          hint: 'https://idp.example.com',
          child: SizedBox(height: 40),
        ),
      );

      expect(find.text('Issuer URL'), findsOneWidget);
      expect(find.text('Where discovery lives'), findsOneWidget);
      expect(find.text('https://idp.example.com'), findsOneWidget);
    });

    testWidgets('an error replaces the hint rather than stacking with it', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsField(
          label: 'Issuer URL',
          hint: 'a hint',
          error: 'must be an absolute URL',
          child: SizedBox(height: 40),
        ),
      );

      expect(find.text('must be an absolute URL'), findsOneWidget);
      expect(find.text('a hint'), findsNothing);
    });

    testWidgets('optional fields say so', (tester) async {
      await _pumpAt(
        tester,
        const SettingsField(
          label: 'Client secret',
          optional: true,
          child: SizedBox(height: 40),
        ),
      );

      expect(find.text('Optional'), findsOneWidget);
    });

    testWidgets('auto layout goes inline when there is room and stacks when '
        'there is not', (tester) async {
      // Wide: the label sits in the fixed left column, so the control's left
      // edge is pushed past it.
      await _pumpAt(
        tester,
        const SettingsField(
          label: 'Default role',
          child: SizedBox(key: Key('control'), height: 40),
        ),
      );
      final wideControlLeft = tester.getTopLeft(
        find.byKey(const Key('control')),
      );
      final wideLabelLeft = tester.getTopLeft(find.text('Default role'));
      expect(wideControlLeft.dx, greaterThan(wideLabelLeft.dx + 100));

      // Narrow (the phone remote): label above, control below at full width.
      await _pumpAt(
        tester,
        const SettingsField(
          label: 'Default role',
          child: SizedBox(key: Key('control'), height: 40),
        ),
        size: const Size(420, 700),
      );
      final narrowControl = tester.getTopLeft(find.byKey(const Key('control')));
      final narrowLabel = tester.getTopLeft(find.text('Default role'));
      expect(narrowControl.dx, equals(narrowLabel.dx));
      expect(narrowControl.dy, greaterThan(narrowLabel.dy));
    });

    testWidgets('a trailing control hugs the row end and the label keeps the '
        'rest', (tester) async {
      await _pumpAt(tester, const _TrailingField());

      final row = tester.getRect(find.byType(_TrailingField));
      final control = tester.getRect(find.byKey(const Key('control')));
      final label = tester.getRect(find.text('Authentication token'));

      expect(control.right, equals(row.right));
      expect(control.width, equals(60));
      expect(label.left, equals(row.left));
      expect(control.center.dy, equals(row.center.dy));
    });

    testWidgets('a trailing control mirrors under RTL', (tester) async {
      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        testWrap(
          const SingleChildScrollView(child: _TrailingField()),
          textDirection: TextDirection.rtl,
        ),
      );

      final row = tester.getRect(find.byType(_TrailingField));
      final control = tester.getRect(find.byKey(const Key('control')));
      expect(control.left, equals(row.left));
    });

    testWidgets('a trailing control keeps its note under the control', (
      tester,
    ) async {
      await _pumpAt(tester, const _TrailingField(hint: 'Rotates on save'));

      final row = tester.getRect(find.byType(_TrailingField));
      final note = tester.getTopLeft(find.text('Rotates on save'));
      expect(note.dx, equals(row.right - 200));
      // Straight under it, not below the whole row.
      final control = tester.getRect(find.byKey(const Key('control')));
      expect(control.right, equals(row.right));
      expect(note.dy - control.bottom, equals(AppSpacing.xs));
    });

    testWidgets('a capped control without the flag stays by the label', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsField(
          label: 'Port',
          controlWidth: 120,
          child: SizedBox(key: Key('control'), height: 40),
        ),
      );

      expect(
        tester.getTopLeft(find.byKey(const Key('control'))).dx,
        equals(kSettingsFieldLabelWidth + AppSpacing.lg),
      );
    });

    for (final direction in TextDirection.values) {
      testWidgets('an inline note sits straight under its control, not under '
          'a taller label block, in ${direction.name}', (tester) async {
        tester.view.physicalSize = const Size(900, 700);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          testWrap(
            const SingleChildScrollView(
              child: SettingsField(
                label: 'Time per script',
                // Long enough to wrap the label column past the control.
                description:
                    'Time spent waiting for a person does not count, and '
                    'neither does time spent queued behind other scripts.',
                hint: 'Default 300. From 1 to 1,500.',
                controlWidth: 200,
                child: SizedBox(key: Key('control'), height: 40),
              ),
            ),
            textDirection: direction,
          ),
        );

        final control = tester.getRect(find.byKey(const Key('control')));
        final note = tester.getRect(find.text('Default 300. From 1 to 1,500.'));
        final description = tester.getRect(
          find.textContaining('Time spent waiting'),
        );
        expect(description.bottom, greaterThan(control.bottom + AppSpacing.sm));
        expect(note.top, equals(control.bottom + AppSpacing.xs));
        if (direction == TextDirection.ltr) {
          expect(note.left, equals(control.left));
        } else {
          expect(note.right, equals(control.right));
        }
      });
    }
  });

  group('SettingsToggle', () {
    testWidgets('tapping anywhere on the row flips the switch', (tester) async {
      var value = false;
      await _pumpAt(
        tester,
        StatefulBuilder(
          builder: (context, setState) => SettingsToggle(
            title: 'Provision unknown users',
            description: 'Turn off to reject users without an account',
            value: value,
            onChanged: (v) => setState(() => value = v),
          ),
        ),
      );

      // The description is nowhere near the switch — the point of the test.
      await tester.tap(
        find.text('Turn off to reject users without an account'),
      );
      await tester.pump();
      expect(value, isTrue);
    });

    testWidgets('a null handler disables the row', (tester) async {
      await _pumpAt(
        tester,
        const SettingsToggle(
          title: 'Provision unknown users',
          value: false,
          onChanged: null,
        ),
      );

      await tester.tap(find.text('Provision unknown users'));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(tester.widget<CcSwitch>(find.byType(CcSwitch)).onChanged, isNull);
    });

    testWidgets('shares its edges with the field rows around it', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsToggle(
              title: 'Start on app launch',
              value: true,
              onChanged: (_) {},
            ),
            const _TrailingField(),
          ],
        ),
      );

      expect(
        tester.getTopLeft(find.text('Start on app launch')).dx,
        equals(tester.getTopLeft(find.text('Authentication token')).dx),
      );
      expect(
        tester.getTopRight(find.byType(CcSwitch)).dx,
        equals(tester.getTopRight(find.byKey(const Key('control'))).dx),
      );
    });

    testWidgets('paints no hover wash', (tester) async {
      await _pumpAt(
        tester,
        SettingsToggle(
          title: 'Start on app launch',
          value: true,
          onChanged: (_) {},
        ),
      );
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await gesture.moveTo(tester.getCenter(find.text('Start on app launch')));
      await tester.pumpAndSettle();

      final context = tester.element(find.byType(SettingsToggle));
      final hover = (context.designSystem ?? DesignSystemTokens.light()).hover;
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is DecoratedBox && w.decoration == BoxDecoration(color: hover),
        ),
        findsNothing,
      );
    });
  });

  group('SettingsDisclosure', () {
    testWidgets('hides its child until opened, and states what is inside', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsDisclosure(
          title: 'Advanced',
          summary: 'Clock skew, signature policy',
          child: Text('the detail'),
        ),
      );

      expect(find.text('Advanced'), findsOneWidget);
      expect(find.text('Clock skew, signature policy'), findsOneWidget);
      expect(find.text('the detail'), findsNothing);

      await tester.tap(find.text('Advanced'));
      await tester.pumpAndSettle();
      expect(find.text('the detail'), findsOneWidget);
    });

    testWidgets('a collapsed section still reports a non-default value', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsDisclosure(
          title: 'Generation defaults',
          badge: SettingsModifiedBadge(label: 'Overridden'),
          child: Text('the detail'),
        ),
      );

      expect(find.text('Overridden'), findsOneWidget);
      expect(find.text('the detail'), findsNothing);
    });

    for (final direction in TextDirection.values) {
      testWidgets('the summary sits at the row end in ${direction.name}', (
        tester,
      ) async {
        const summary = 'Clock skew, signature policy';
        tester.view.physicalSize = const Size(900, 700);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          testWrap(
            const SettingsDisclosure(
              title: 'Advanced',
              summary: summary,
              badge: SettingsModifiedBadge(label: 'Changed'),
              child: Text('the detail'),
            ),
            textDirection: direction,
          ),
        );
        await tester.pump();

        // The painted glyphs, not the Text box: the box spans its whole slot
        // whether or not the text inside it reaches the end.
        final paragraph = tester.renderObject<RenderParagraph>(
          find.text(summary),
        );
        final glyphs = paragraph.getBoxesForSelection(
          const TextSelection(baseOffset: 0, extentOffset: summary.length),
        );
        final header = find.byType(CcTappable).first;
        final rtl = direction == TextDirection.rtl;
        final glyphEdge = paragraph
            .localToGlobal(
              Offset(rtl ? glyphs.first.left : glyphs.last.right, 0),
            )
            .dx;
        final rowEnd = rtl
            ? tester.getTopLeft(header).dx + AppSpacing.sm
            : tester.getTopRight(header).dx - AppSpacing.sm;
        expect(glyphEdge, moreOrLessEquals(rowEnd, epsilon: 1));

        // The badge stays beside the title rather than following the summary.
        final gap = rtl
            ? tester.getTopLeft(find.text('Advanced')).dx -
                  tester.getTopRight(find.text('Changed')).dx
            : tester.getTopLeft(find.text('Changed')).dx -
                  tester.getTopRight(find.text('Advanced')).dx;
        expect(gap, lessThan(40));
      });
    }
  });

  group('SettingsEntityRow', () {
    testWidgets('collapsed row carries name, status, subtitle and meta', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsEntityRow(
          title: 'Anthropic',
          tone: CcStatusTone.positive,
          statusLabel: 'Connected',
          icon: AppIcons.circleCheck,
          subtitle: 'sam@example.com',
          meta: [SettingsMetaFact(label: 'Models', value: '12')],
          detail: Text('the detail'),
        ),
      );

      expect(find.text('Anthropic'), findsOneWidget);
      expect(find.text('Connected'), findsOneWidget);
      expect(find.text('sam@example.com'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
    });

    testWidgets('detail stays unbuilt until the row is expanded', (
      tester,
    ) async {
      var expanded = false;
      await _pumpAt(
        tester,
        StatefulBuilder(
          builder: (context, setState) => SettingsEntityRow(
            title: 'Anthropic',
            expanded: expanded,
            onExpandedChanged: (v) => setState(() => expanded = v),
            detail: const Text('the detail'),
          ),
        ),
      );

      expect(find.text('the detail'), findsNothing);
      await tester.tap(find.text('Anthropic'));
      await tester.pumpAndSettle();
      expect(find.text('the detail'), findsOneWidget);
    });

    testWidgets('a row with no detail is not a button', (tester) async {
      await _pumpAt(
        tester,
        const SettingsEntityRow(title: 'Anthropic', subtitle: 'no detail'),
      );

      // No chevron: nothing to open, so nothing that looks openable.
      expect(find.byIcon(AppIcons.chevronRight), findsNothing);
    });

    testWidgets('a row that opens has no chevron beside its actions', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        Column(
          children: [
            SettingsEntityRow(title: 'Link', onPressed: () {}),
            SettingsEntityRow(
              title: 'Expands',
              detail: const Text('the detail'),
              onExpandedChanged: (_) {},
            ),
          ],
        ),
      );

      expect(find.byIcon(AppIcons.chevronRight), findsNothing);
    });
  });

  group('SettingsSummary', () {
    testWidgets('renders each fact as a label over its value', (tester) async {
      await _pumpAt(
        tester,
        const SettingsSummary(
          facts: [
            SettingsFact(
              label: 'Connected',
              value: '2 of 18',
              tone: CcStatusTone.positive,
            ),
            SettingsFact(label: 'Models', value: '214'),
          ],
          note: 'agents fall back to the workspace default',
        ),
      );

      expect(find.text('Connected'), findsOneWidget);
      expect(find.text('2 of 18'), findsOneWidget);
      expect(find.text('214'), findsOneWidget);
      expect(
        find.text('agents fall back to the workspace default'),
        findsOneWidget,
      );
      final label = tester.getTopLeft(find.text('Connected'));
      final value = tester.getTopLeft(find.text('2 of 18'));
      expect(value.dy, greaterThan(label.dy));
      expect(value.dx, greaterThanOrEqualTo(label.dx));
    });
  });

  group('SettingsSaveBar', () {
    testWidgets('is invisible with nothing to commit', (tester) async {
      await _pumpAt(tester, SettingsSaveBar(dirty: false, onSave: () {}));

      expect(find.text('Save'), findsNothing);
      expect(find.text('Discard'), findsNothing);
    });

    testWidgets('appears when dirty and says so', (tester) async {
      var saved = false;
      await _pumpAt(
        tester,
        SettingsSaveBar(dirty: true, onSave: () => saved = true),
      );

      expect(find.textContaining('Unsaved'), findsOneWidget);
      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(saved, isTrue);
    });

    testWidgets('secondary actions stay available while clean', (tester) async {
      await _pumpAt(
        tester,
        SettingsSaveBar(
          dirty: false,
          onSave: () {},
          secondaryActions: [
            CcButton(onPressed: () {}, child: const Text('Test connection')),
          ],
        ),
      );

      expect(find.text('Test connection'), findsOneWidget);
      expect(find.text('Save'), findsNothing);
    });
  });

  group('SettingsKeyValueEditor', () {
    testWidgets('emits pairs and drops rows with an empty key', (tester) async {
      List<SettingsKeyValuePair>? emitted;
      await _pumpAt(
        tester,
        SettingsKeyValueEditor(
          entries: const [SettingsKeyValuePair('platform-leads', 'admin')],
          addLabel: 'Add mapping',
          onChanged: (v) => emitted = v,
        ),
      );

      expect(find.text('platform-leads'), findsOneWidget);

      // A freshly added, still-blank row must not turn into a `"": ""` entry.
      await tester.tap(find.text('Add mapping'));
      await tester.pump();
      final keyFields = find.byType(CcTextField);
      await tester.enterText(keyFields.at(2), 'designers');
      await tester.pump();

      expect(emitted, isNotNull);
      expect(emitted!.map((e) => e.key), contains('designers'));
      expect(emitted!.map((e) => e.key), isNot(contains('')));
    });

    testWidgets('says so when there is nothing mapped', (tester) async {
      await _pumpAt(
        tester,
        SettingsKeyValueEditor(
          entries: const [],
          emptyLabel: 'No mappings yet',
          onChanged: (_) {},
        ),
      );

      expect(find.text('No mappings yet'), findsOneWidget);
    });
  });

  group('SettingsFilterBar', () {
    testWidgets('reports the query, the facets and the live count', (
      tester,
    ) async {
      String? query;
      String? facet;
      await _pumpAt(
        tester,
        SettingsFilterBar<String>(
          query: '',
          onQueryChanged: (q) => query = q,
          searchHint: 'Filter providers',
          selectedFacet: 'all',
          onFacetChanged: (f) => facet = f,
          resultLabel: '6 of 18',
          facets: const [
            SettingsFacet(value: 'all', label: 'All', count: 18),
            SettingsFacet(value: 'connected', label: 'Connected', count: 6),
          ],
        ),
      );

      expect(find.text('6 of 18'), findsOneWidget);
      expect(find.text('All  18'), findsOneWidget);

      await tester.enterText(find.byType(CcTextField), 'ollama');
      await tester.pump();
      expect(query, 'ollama');

      await tester.tap(find.text('Connected  6'));
      await tester.pump();
      expect(facet, 'connected');
    });
  });

  group('SettingsGroup', () {
    testWidgets('renders its heading and children without nesting a card', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsGroup(
          title: 'Attribute mapping',
          description: 'Which claim carries each field',
          children: [Text('one'), Text('two')],
        ),
      );

      expect(find.text('Attribute mapping'), findsOneWidget);
      expect(find.text('Which claim carries each field'), findsOneWidget);
      expect(find.text('one'), findsOneWidget);
      expect(find.text('two'), findsOneWidget);
    });
  });

  group('SettingsCopyField', () {
    testWidgets('shows the value and an explanation when there is none', (
      tester,
    ) async {
      await _pumpAt(
        tester,
        const SettingsCopyField(value: 'https://cc.example.com/saml/acs'),
      );
      expect(find.text('https://cc.example.com/saml/acs'), findsOneWidget);

      await _pumpAt(
        tester,
        const SettingsCopyField(
          value: null,
          emptyLabel: 'Set a public URL first',
        ),
      );
      expect(find.text('Set a public URL first'), findsOneWidget);
    });
  });
}
