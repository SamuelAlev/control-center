import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/sso/sso_provisioning_cards.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('confirming after the card closed regenerates nothing', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(900, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final shown = ValueNotifier<bool>(true);
    addTearDown(shown.dispose);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: CcTheme(
            data: CcThemeData.light(),
            child: Scaffold(
              body: SingleChildScrollView(
                child: ValueListenableBuilder<bool>(
                  valueListenable: shown,
                  builder: (context, show, _) => show
                      ? SsoScimCard(
                          status: const {
                            'scim': {'token_present': true},
                          },
                          origin: null,
                          onChanged: () {},
                        )
                      : const SizedBox(),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.widgetWithText(CcButton, 'Regenerate token'));
    await tester.pumpAndSettle();

    // The card goes (SSO was switched off elsewhere) while the confirmation
    // is still open over it.
    shown.value = false;
    await tester.pump();

    await tester.tap(find.widgetWithText(CcButton, 'Regenerate token').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
