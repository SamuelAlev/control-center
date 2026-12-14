import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_reminder_repository.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_remind_panel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/test_wrap.dart';

const _prRef = (
  workspaceId: 'ws-1',
  repoFullName: 'acme/shop-ui',
  number: 42,
  forge: ForgeHost.github,
);

/// Monday 14 December 2026, 10:00 local.
final _now = DateTime(2026, 12, 14, 10);

class _Reminders implements PrReminderRepository {
  _Reminders([this.pending]);

  PrReminder? pending;
  final sets = <(DateTime, String)>[];
  int cancels = 0;

  @override
  Future<PrReminder?> get({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async => pending;

  @override
  Future<PrReminder> set({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
    required String prTitle,
    required DateTime remindAt,
  }) async {
    sets.add((remindAt, prTitle));
    return pending = PrReminder(
      id: 'r-1',
      workspaceId: workspaceId,
      userId: 'u-1',
      forge: forge,
      repoFullName: repoFullName,
      prNumber: prNumber,
      prTitle: prTitle,
      remindAt: remindAt.toUtc(),
      createdAt: _now.toUtc(),
    );
  }

  @override
  Future<void> cancel({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async {
    cancels++;
    pending = null;
  }
}

String _time(DateTime at) => DateFormat.jm('en').format(at);

Future<int Function()> _pump(WidgetTester tester, _Reminders repo) async {
  var closes = 0;
  // The overrides go in a scope above testWrap's: a provider without
  // declared dependencies lives in the root container.
  await tester.pumpWidget(
    ProviderScope(
      overrides: [prReminderRepositoryProvider.overrideWithValue(repo)],
      child: testWrap(
        Align(
          alignment: AlignmentDirectional.topStart,
          child: SizedBox(
            width: 320,
            child: PrRemindPanel(
              prRef: _prRef,
              prTitle: 'Add the cart drawer',
              close: () => closes++,
              clock: () => _now,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return () => closes;
}

void main() {
  testWidgets('each preset shows the time it resolves to', (tester) async {
    await _pump(tester, _Reminders());
    expect(find.text('In 3 hours'), findsOneWidget);
    expect(find.text(_time(DateTime(2026, 12, 14, 13))), findsOneWidget);
    // Tomorrow and next week name the day as well.
    expect(
      find.text(
        '${DateFormat.MMMEd('en').format(DateTime(2026, 12, 15))} '
        '${_time(DateTime(2026, 12, 15, 9))}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a preset sets the reminder and closes the menu', (tester) async {
    final repo = _Reminders();
    final closes = await _pump(tester, repo);
    await tester.tap(find.text('An hour from now'));
    await tester.pump();
    expect(closes(), 1);
    expect(repo.sets, [(DateTime(2026, 12, 14, 11), 'Add the cart drawer')]);
  });

  testWidgets('a typed time offers itself and Enter sets it', (tester) async {
    final repo = _Reminders();
    final closes = await _pump(tester, repo);
    await tester.enterText(find.byType(EditableText), '4 pm');
    await tester.pump();
    expect(
      find.text('Remind me ${_time(DateTime(2026, 12, 14, 16))}'),
      findsOneWidget,
    );
    expect(find.text('In 3 hours'), findsNothing);

    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(closes(), 1);
    expect(repo.sets.single.$1, DateTime(2026, 12, 14, 16));
  });

  testWidgets('text it cannot read says how to write one', (tester) async {
    final repo = _Reminders();
    final closes = await _pump(tester, repo);
    await tester.enterText(find.byType(EditableText), 'whenever');
    await tester.pump();
    expect(find.text('Type a time like 4 pm or 2 days'), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(closes(), 0);
    expect(repo.sets, isEmpty);
  });

  testWidgets('a pending reminder shows its time and cancels', (tester) async {
    final at = DateTime(2026, 12, 15, 9);
    final repo = _Reminders(
      PrReminder(
        id: 'r-1',
        workspaceId: 'ws-1',
        userId: 'u-1',
        forge: ForgeHost.github,
        repoFullName: 'acme/shop-ui',
        prNumber: 42,
        prTitle: 'Add the cart drawer',
        remindAt: at.toUtc(),
        createdAt: _now.toUtc(),
      ),
    );
    final closes = await _pump(tester, repo);
    await tester.pump();
    expect(find.textContaining('Reminder set for'), findsOneWidget);
    await tester.tap(find.text('Cancel reminder'));
    await tester.pump();
    expect(closes(), 1);
    expect(repo.cancels, 1);
  });
}
