import 'package:control_center/features/settings/presentation/widgets/sections/integrations/sso/sso_access_group.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../../helpers/test_wrap.dart';

/// SAML's protocol knobs close behind Advanced as the form's last row and
/// count every knob that is not the default.
void main() {
  Future<void> pump(
    WidgetTester tester,
    Map<String, dynamic> values, {
    List<String>? changes,
  }) async {
    tester.view
      ..physicalSize = const Size(900, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testWrap(
        SingleChildScrollView(
          child: SsoAdvancedGroup(
            values: values,
            onChanged: (key, _) => changes?.add(key),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('is closed and unbadged at the defaults', (tester) async {
    await pump(tester, const {});
    expect(find.text('Advanced'), findsOneWidget);
    expect(find.text('Changed'), findsNothing);
    expect(find.text('Clock skew').hitTestable(), findsNothing);
  });

  testWidgets('counts each knob that is not the default', (tester) async {
    await pump(tester, const {'clockSkewSeconds': 120});
    expect(find.text('Changed'), findsOneWidget);

    await pump(tester, const {
      'clockSkewSeconds': 120,
      'allowIdpInitiated': true,
      'wantResponseSigned': true,
    });
    expect(find.text('3 changed'), findsOneWidget);
  });

  testWidgets('opens on its header to the knobs', (tester) async {
    final changes = <String>[];
    await pump(tester, const {}, changes: changes);
    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();

    expect(find.text('Clock skew').hitTestable(), findsOneWidget);
    await tester.tap(
      find.text('Require a signed response envelope').hitTestable(),
    );
    await tester.pumpAndSettle();
    expect(changes, ['wantResponseSigned']);
  });
}
