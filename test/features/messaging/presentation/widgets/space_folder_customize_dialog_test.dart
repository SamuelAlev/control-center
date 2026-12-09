import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart'
    show documentIconLabel;
import 'package:control_center/features/messaging/presentation/widgets/space_folder_customize_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_color_picker.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_emoji_grid.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_icon_picker.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/emoji_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

SpaceFolder _folder({SpaceFolderIcon? icon, SpaceFolderColor? color}) =>
    SpaceFolder(
      id: 'f-1',
      workspaceId: 'ws-1',
      name: 'Planning',
      icon: icon,
      color: color ?? SpaceFolderColor.neutral,
      createdByUserId: 'user-1',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

/// Opens the dialog from a button and records what it returns.
class _Harness {
  SpaceFolderStyle? result;
  bool closed = false;
  late AppLocalizations l10n;

  Future<void> open(
    WidgetTester tester, {
    SpaceFolder? folder,
    TextDirection? textDirection,
  }) async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
    final opener = Builder(
      builder: (context) => GestureDetector(
        onTap: () async {
          result = await showSpaceFolderStyleDialog(context, folder: folder);
          closed = true;
        },
        child: const Text('open'),
      ),
    );
    await tester.pumpWidget(
      textDirection == null
          ? CcTheme(
              data: CcThemeData.light(),
              child: MaterialApp(
                localizationsDelegates: appLocalizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: Scaffold(body: opener),
              ),
            )
          // The direction wraps the navigator, so the dialog inherits it.
          : testWrapWithToastOverlay(opener, textDirection: textDirection),
    );
    await tester.tap(find.text('open'));
    await _settle(tester);
  }

  Finder field(String hint) => find.byWidgetPredicate(
    (widget) => widget is CcTextField && widget.hintText == hint,
  );

  Finder get nameField => field(l10n.folderName);

  String text(WidgetTester tester, Finder field) => tester
      .widget<EditableText>(
        find.descendant(of: field, matching: find.byType(EditableText)),
      )
      .controller
      .text;

  CcButton button(WidgetTester tester, String label) => tester.widget<CcButton>(
    find.ancestor(of: find.text(label), matching: find.byType(CcButton)),
  );

  Future<void> tab(WidgetTester tester, String label) async {
    // Inside the toggle: the icon field's label reads the same as a tab.
    await tester.tap(
      find.descendant(
        of: find.byType(CcSegmentedToggle<SpaceFolderIconKind>),
        matching: find.text(label),
      ),
    );
    await _settle(tester);
  }

  Future<void> tapColor(WidgetTester tester, SpaceFolderColor color) async {
    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is CcTappable &&
            widget.semanticLabel == spaceFolderColorLabel(l10n, color),
      ),
    );
    await _settle(tester);
  }

  Future<void> tapGlyph(WidgetTester tester, String key) async {
    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is SpaceFolderPickerCell &&
            widget.label == documentIconLabel(l10n, key),
      ),
    );
    await _settle(tester);
  }

  Future<void> press(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await _settle(tester);
  }
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  testWidgets('a new folder returns its trimmed name, glyph and hue', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(tester);
    expect(find.text(h.l10n.newSpaceFolder), findsOneWidget);

    await tester.enterText(h.nameField, '  Launch  ');
    await _settle(tester);
    await h.tapGlyph(tester, 'rocket');
    await h.tapColor(tester, SpaceFolderColor.blue);
    await h.press(tester, h.l10n.create);

    expect(h.closed, isTrue);
    expect(h.result?.name, 'Launch');
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.glyph, value: 'rocket'),
    );
    expect(h.result?.color, SpaceFolderColor.blue);
  });

  testWidgets('customizing starts from the folder and saves the change', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(
      tester,
      folder: _folder(
        icon: SpaceFolderIcon(kind: SpaceFolderIconKind.monogram, value: 'PL'),
        color: SpaceFolderColor.teal,
      ),
    );
    expect(find.text(h.l10n.spaceFolderCustomizeTitle), findsOneWidget);
    expect(h.text(tester, h.nameField), 'Planning');
    // Opens on the folder's own kind of glyph.
    expect(h.text(tester, h.field(h.l10n.spaceFolderMonogramHint)), 'PL');

    await tester.enterText(h.nameField, 'Roadmap');
    await _settle(tester);
    await h.press(tester, h.l10n.save);

    expect(h.result?.name, 'Roadmap');
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.monogram, value: 'PL'),
    );
    expect(h.result?.color, SpaceFolderColor.teal);
  });

  testWidgets('cancel returns nothing', (tester) async {
    final h = _Harness();
    await h.open(tester, folder: _folder());
    await h.press(tester, h.l10n.cancel);
    expect(h.closed, isTrue);
    expect(h.result, isNull);
  });

  testWidgets('save is disabled while the name is blank', (tester) async {
    final h = _Harness();
    await h.open(tester);
    expect(h.button(tester, h.l10n.create).onPressed, isNull);

    await tester.enterText(h.nameField, '   ');
    await _settle(tester);
    expect(h.button(tester, h.l10n.create).onPressed, isNull);
    // Submitting from the keyboard does not get around it.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settle(tester);
    expect(h.closed, isFalse);

    await tester.enterText(h.nameField, 'Ops');
    await _settle(tester);
    expect(h.button(tester, h.l10n.create).onPressed, isNotNull);

    await tester.enterText(h.nameField, '');
    await _settle(tester);
    expect(h.button(tester, h.l10n.create).onPressed, isNull);
  });

  testWidgets('the emoji field keeps one emoji, the last one typed', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(tester);
    await tester.enterText(h.nameField, 'Family');
    await h.tab(tester, h.l10n.spaceFolderIconKindEmoji);

    final emoji = h.field(h.l10n.spaceFolderEmojiHint);
    // A family sequence is one emoji made of several code points.
    const family = '\u{1F468}‍\u{1F469}‍\u{1F467}';
    await tester.enterText(emoji, '\u{1F680}$family');
    await _settle(tester);
    expect(h.text(tester, emoji), family);

    await tester.enterText(emoji, '\u{1F9EA}');
    await _settle(tester);
    expect(h.text(tester, emoji), '\u{1F9EA}');

    await h.press(tester, h.l10n.create);
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.emoji, value: '\u{1F9EA}'),
    );
  });

  testWidgets('a monogram holds at most three characters', (tester) async {
    final h = _Harness();
    await h.open(tester);
    await tester.enterText(h.nameField, 'Platform');
    await h.tab(tester, h.l10n.spaceFolderIconKindMonogram);

    final monogram = h.field(h.l10n.spaceFolderMonogramHint);
    await tester.enterText(monogram, 'PLTX');
    await _settle(tester);
    expect(h.text(tester, monogram), 'PLT');

    await h.press(tester, h.l10n.create);
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.monogram, value: 'PLT'),
    );
  });

  testWidgets('remove icon clears the glyph back to the plain folder', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(
      tester,
      folder: _folder(
        icon: SpaceFolderIcon(kind: SpaceFolderIconKind.glyph, value: 'bug'),
        color: SpaceFolderColor.red,
      ),
    );
    expect(find.text(h.l10n.spaceFolderRemoveIcon), findsOneWidget);

    await h.press(tester, h.l10n.spaceFolderRemoveIcon);
    expect(find.text(h.l10n.spaceFolderRemoveIcon), findsNothing);

    await h.press(tester, h.l10n.save);
    expect(h.result?.name, 'Planning');
    expect(h.result?.icon, isNull);
    // Only the glyph goes; the hue stays.
    expect(h.result?.color, SpaceFolderColor.red);
  });

  testWidgets('remove icon also empties the emoji and monogram fields', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(
      tester,
      folder: _folder(
        icon: SpaceFolderIcon(kind: SpaceFolderIconKind.emoji, value: '🚀'),
      ),
    );
    await h.press(tester, h.l10n.spaceFolderRemoveIcon);
    expect(h.text(tester, h.field(h.l10n.spaceFolderEmojiHint)), isEmpty);
    await h.tab(tester, h.l10n.spaceFolderIconKindMonogram);
    expect(h.text(tester, h.field(h.l10n.spaceFolderMonogramHint)), isEmpty);
    expect(find.text(h.l10n.spaceFolderRemoveIcon), findsNothing);
  });

  testWidgets('each field carries its label and the colour stays on every '
      'tab', (tester) async {
    final h = _Harness();
    await h.open(tester);
    expect(find.text(h.l10n.nameLabel), findsOneWidget);
    expect(find.text(h.l10n.spaceFolderColor), findsOneWidget);

    for (final tab in [
      h.l10n.spaceFolderIconKindEmoji,
      h.l10n.spaceFolderIconKindMonogram,
      h.l10n.spaceFolderIconKindIcon,
    ]) {
      await h.tab(tester, tab);
      expect(find.byType(SpaceFolderColorRow), findsOneWidget, reason: tab);
    }
  });

  testWidgets('the emoji tab offers every emoji, not a short list', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(tester);
    await tester.enterText(h.nameField, 'Launch');
    await h.tab(tester, h.l10n.spaceFolderIconKindEmoji);

    final grid = find.byType(SpaceFolderEmojiGrid);
    expect(grid, findsOneWidget);
    // The first group is on screen; the rest scroll in.
    final first = emojiGroups.first.emojis.first;
    await tester.tap(find.descendant(of: grid, matching: find.text(first)));
    await _settle(tester);
    await h.press(tester, h.l10n.create);
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.emoji, value: first),
    );
  });

  testWidgets('a typed hex code picks any colour, and a preset takes over '
      'again', (tester) async {
    final h = _Harness();
    await h.open(tester);
    await tester.enterText(h.nameField, 'Launch');
    final hex = h.field('#RRGGBB');

    await tester.enterText(hex, '#3366CC');
    await _settle(tester);
    // No preset is the chosen one now.
    expect(
      tester
          .widgetList<CcTappable>(
            find.descendant(
              of: find.byType(SpaceFolderColorRow),
              matching: find.byType(CcTappable),
            ),
          )
          .where((swatch) => swatch.semanticSelected ?? false),
      isEmpty,
    );
    // Half-typed codes change nothing.
    await tester.enterText(hex, '#33');
    await _settle(tester);
    await h.press(tester, h.l10n.create);
    expect(h.result?.color, SpaceFolderColor.custom(0x3366CC));
    expect(h.result?.color.name, '#3366cc');
  });

  testWidgets('dragging the colour field picks a colour of its own', (
    tester,
  ) async {
    final h = _Harness();
    await h.open(tester, folder: _folder(color: SpaceFolderColor.red));
    final areas = find.descendant(
      of: find.byType(SpaceFolderColorPicker),
      matching: find.byType(CustomPaint),
    );
    // The fields scroll in a window this short.
    await tester.ensureVisible(areas.first);
    await _settle(tester);
    await tester.tapAt(tester.getCenter(areas.first));
    await _settle(tester);
    final code = h.text(tester, h.field('#RRGGBB'));
    await h.press(tester, h.l10n.save);
    // The field shows the colour that is saved.
    expect(h.result?.color.rgb, isNotNull);
    expect(h.result?.color.name, code.toLowerCase());
  });

  testWidgets('save stays enabled on the emoji and monogram tabs with a '
      'valid name', (tester) async {
    final h = _Harness();
    await h.open(tester);
    await tester.enterText(h.nameField, 'Ops');
    await _settle(tester);

    await h.tab(tester, h.l10n.spaceFolderIconKindEmoji);
    expect(h.button(tester, h.l10n.create).onPressed, isNotNull);
    await tester.enterText(h.field(h.l10n.spaceFolderEmojiHint), '\u{1F680}');
    await _settle(tester);
    expect(h.button(tester, h.l10n.create).onPressed, isNotNull);

    await h.tab(tester, h.l10n.spaceFolderIconKindMonogram);
    await tester.enterText(h.field(h.l10n.spaceFolderMonogramHint), 'R4');
    await _settle(tester);
    expect(h.button(tester, h.l10n.create).onPressed, isNotNull);

    await h.press(tester, h.l10n.create);
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.monogram, value: 'R4'),
    );
  });

  testWidgets('in RTL the preview sits at the start and save still returns '
      'the style', (tester) async {
    final h = _Harness();
    await h.open(tester, textDirection: TextDirection.rtl);
    expect(tester.takeException(), isNull);
    expect(
      Directionality.of(tester.element(find.byType(CcDialog))),
      TextDirection.rtl,
    );

    await tester.enterText(h.nameField, 'Launch');
    await _settle(tester);
    // The preview is the row's first child: the right edge in RTL.
    final preview = tester.getRect(find.byType(SpaceFolderGlyph));
    final name = tester.getRect(h.nameField);
    expect(preview.left, greaterThanOrEqualTo(name.right));

    await h.tapGlyph(tester, 'rocket');
    await h.tapColor(tester, SpaceFolderColor.green);
    for (final tab in [
      h.l10n.spaceFolderIconKindEmoji,
      h.l10n.spaceFolderIconKindMonogram,
      h.l10n.spaceFolderIconKindIcon,
    ]) {
      await h.tab(tester, tab);
      expect(tester.takeException(), isNull, reason: tab);
    }
    await h.press(tester, h.l10n.create);
    expect(h.result?.name, 'Launch');
    expect(
      h.result?.icon,
      SpaceFolderIcon(kind: SpaceFolderIconKind.glyph, value: 'rocket'),
    );
    expect(h.result?.color, SpaceFolderColor.green);
  });
}
