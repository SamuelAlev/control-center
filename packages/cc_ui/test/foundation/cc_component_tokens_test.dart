import 'package:cc_ui/src/foundation/cc_component_tokens.dart';
import 'package:cc_ui/src/tokens/design_system_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pure-logic coverage for the resolved component token sets. Each factory is a
/// pure function of [DesignSystemTokens], so we assert they run for both light
/// and dark palettes and that every produced color is opaque where the design
/// spec requires a solid surface.
void main() {
  group('CcButtonTokens', () {
    test('every variant resolves for light + dark palettes', () {
      for (final t in [DesignSystemTokens.light(), DesignSystemTokens.dark()]) {
        // Just call every factory — coverage is the point and any token
        // wired to a null palette field would throw here.
        final primary = CcButtonTokens.primary(t);
        final secondary = CcButtonTokens.secondary(t);
        final line = CcButtonTokens.line(t);
        final ghost = CcButtonTokens.ghost(t);
        final destructive = CcButtonTokens.destructive(t);

        // fg is always resolved (opaque on solid surfaces); just assert the
        // fields are non-null Color instances produced by the factory.
        for (final tk in [
          primary,
          secondary,
          line,
          ghost,
          destructive,
        ]) {
          expect(tk.fg, isA<Color>());
          expect(tk.bg, isA<Color>());
          expect(tk.bgPressed, isA<Color>());
          expect(tk.bgHover, isA<Color>());
          expect(tk.border, isA<Color>());
          expect(tk.borderHover, isA<Color>());
        }
      }
    });

    test('primary is ink in light and the solid brand fill in dark', () {
      final dark = DesignSystemTokens.dark();
      final light = DesignSystemTokens.light();
      final darkPrimary = CcButtonTokens.primary(dark);
      final lightPrimary = CcButtonTokens.primary(light);
      // Light rests in ink and warms to the accessible solid brand fill.
      expect(lightPrimary.bg, light.fg);
      expect(lightPrimary.bgHover, light.bgBrandSolid);
      expect(lightPrimary.bgPressed, light.bgBrandSolidHover);
      // Dark rests on the selected sidebar row's fill, and each state is
      // derived from the one before it.
      expect(darkPrimary.bg, dark.bgBrandSolid);
      expect(darkPrimary.bgHover, dark.bgBrandSolidHover);
      expect(darkPrimary.bgPressed, isNot(darkPrimary.bgHover));
      expect(darkPrimary.bgPressed.a, 1);
      expect(darkPrimary.fg, dark.accentOn);
      // The label is readable at rest and only gains contrast under the
      // pointer.
      double ratio(Color bg) =>
          (darkPrimary.fg.computeLuminance() + 0.05) /
          (bg.computeLuminance() + 0.05);
      expect(ratio(darkPrimary.bg), greaterThanOrEqualTo(4.5));
      expect(ratio(darkPrimary.bgHover), greaterThan(ratio(darkPrimary.bg)));
      expect(
        ratio(darkPrimary.bgPressed),
        greaterThan(ratio(darkPrimary.bgHover)),
      );
    });

    test('line + destructive + surface card token fields', () {
      final t = DesignSystemTokens.light();
      final line = CcButtonTokens.line(t);
      expect(line.bg, t.panel);
      expect(line.bgHover, Color.alphaBlend(t.hover, t.panel));
      expect(line.bgPressed, Color.alphaBlend(t.hoverStrong, t.panel));
      expect(line.border, t.borderPrimary);
      expect(line.borderHover, t.fg);

      final destructive = CcButtonTokens.destructive(t);
      expect(destructive.bg, t.bgErrorSolid);
      expect(destructive.bgHover, t.bgErrorSolidHover);
      expect(destructive.bgPressed, t.bgErrorSolidHover);
      expect(destructive.fg, t.textWhite);
    });
  });

  group('CcInputTokens', () {
    test('.resolve maps every design-system field', () {
      final t = DesignSystemTokens.dark();
      final i = CcInputTokens.resolve(t);
      expect(i.bg, t.surface);
      expect(i.border, t.textPlaceholder);
      expect(i.borderFocused, t.accent);
      expect(i.text, t.textPrimary);
      expect(i.placeholder, t.textPlaceholder);
      expect(i.cursor, t.accent);
      expect(i.selection, t.accentSoft);
      expect(i.borderError, t.danger);
      expect(i.bgError, t.dangerSoft);
    });
  });

  group('CcCardTokens', () {
    test('.panel vs .surface pick the right fills', () {
      final t = DesignSystemTokens.light();
      final panel = CcCardTokens.panel(t);
      final surface = CcCardTokens.surface(t);
      expect(panel.bg, t.panel);
      expect(surface.bg, t.surface);
      expect(panel.border, t.borderPrimary);
      expect(surface.border, t.borderPrimary);
      expect(panel.hoverBg, t.hover);
      expect(surface.hoverBg, t.hover);
    });
  });
}
