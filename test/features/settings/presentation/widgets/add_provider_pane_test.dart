import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/providers/add_provider_pane.dart';
import 'package:control_center/features/settings/presentation/widgets/providers/model_edit_dialog.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('a model saved after the pane closed is dropped quietly', (
    tester,
  ) async {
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
                      ? AddProviderPane(onAdded: (_) {}, onCancel: () {})
                      : const SizedBox(),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.widgetWithText(CcButton, 'Add model'));
    await tester.pumpAndSettle();

    // The pane goes (its provider list was swapped out) while the model
    // editor is still open over it.
    shown.value = false;
    await tester.pump();

    await tester.enterText(
      find
          .descendant(
            of: find.byType(ModelEditorDialog),
            matching: find.byType(EditableText),
          )
          .first,
      'deepseek-chat',
    );
    await tester.tap(find.widgetWithText(CcButton, 'Save'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(ModelEditorDialog), findsNothing);
  });
}
