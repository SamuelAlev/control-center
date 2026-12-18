import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/environments/presentation/widgets/environment_start_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';
import 'environment_test_support.dart';

const _options = [
  {
    'key': 'backend',
    'label': 'Backend',
    'type': 'enum',
    'values': ['local', 'remote'],
    'default': 'local',
  },
  {
    'key': 'services',
    'label': 'Optional services',
    'type': 'multi',
    'values': ['worker', 'ws'],
    'default': ['ws'],
    'visibleWhen': 'opt.backend == local',
  },
  {
    'key': 'two_factor',
    'label': 'Two-factor',
    'type': 'bool',
    'default': false,
    'visibleWhen': 'opt.backend == local',
  },
  {'key': 'pull', 'label': 'Pull images', 'type': 'bool', 'default': false},
];

void main() {
  Future<ValueGetter<EnvironmentStartChoice?>> open(
    WidgetTester tester, {
    Map<String, dynamic> initialOptions = const {},
    TextDirection? textDirection,
  }) async {
    EnvironmentStartChoice? choice;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          environmentRepositoryProvider.overrideWithValue(
            FakeEnvironmentRepository(),
          ),
        ],
        child: testWrap(
          Builder(
            builder: (context) => CcButton(
              onPressed: () async => choice = await showEnvironmentStartDialog(
                context,
                workspaceId: kWorkspace,
                definitions: [definitionRecord(options: _options)],
                initialOptions: initialOptions,
              ),
              child: const Text('open'),
            ),
          ),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return () => choice;
  }

  testWidgets('shows every option while each visibleWhen holds', (
    tester,
  ) async {
    final choice = await open(tester);

    expect(find.text('Optional services'), findsOneWidget);
    expect(find.text('Two-factor'), findsOneWidget);

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(choice()?.options, {
      'backend': 'local',
      'services': ['ws'],
      'two_factor': false,
      'pull': false,
    });
  });

  testWidgets('hides the options whose visibleWhen fails and leaves them out '
      'of the start', (tester) async {
    final choice = await open(
      tester,
      initialOptions: {
        'backend': 'remote',
        'services': ['worker'],
        'two_factor': true,
      },
      textDirection: TextDirection.rtl,
    );

    expect(find.text('Optional services'), findsNothing);
    expect(find.text('Two-factor'), findsNothing);
    expect(find.text('Pull images'), findsOneWidget);

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(choice()?.options, {'backend': 'remote', 'pull': false});
  });

  testWidgets('shows a hidden option again once the option it reads changes', (
    tester,
  ) async {
    await open(tester, initialOptions: {'backend': 'remote'});
    expect(find.text('Optional services'), findsNothing);

    await tester.tap(find.text('remote'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('local').last);
    await tester.pumpAndSettle();

    expect(find.text('Optional services'), findsOneWidget);
    expect(find.text('Two-factor'), findsOneWidget);
  });
}
