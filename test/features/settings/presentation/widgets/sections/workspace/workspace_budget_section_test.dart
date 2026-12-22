import 'dart:async';

import 'package:cc_data/cc_data.dart' show RpcWorkspaceBudgetRepository;
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/governance/domain/entities/workspace_budget.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart'
    show workspaceBudgetRepositoryProvider;
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/workspace_budget_section.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../helpers/test_wrap.dart';

const _ws = 'ws1';

WorkspaceBudget _budget({
  int? limit,
  int spent = 0,
  bool hardStop = true,
  bool? blocked,
}) => WorkspaceBudget(
  limitMicros: limit,
  softThresholdPercent: 80,
  hardStop: hardStop,
  spentMicros: spent,
  monthStart: DateTime.utc(2026, 12),
  blocked: blocked ?? (limit != null && hardStop && spent >= limit),
);

/// The workspace budget in memory, live, recording every write.
class _FakeBudgets implements RpcWorkspaceBudgetRepository {
  _FakeBudgets(this.current);

  WorkspaceBudget current;
  final writes = <(int?, bool?)>[];
  final _changes = StreamController<WorkspaceBudget>.broadcast();

  @override
  Stream<WorkspaceBudget> watch({required String workspaceId}) async* {
    yield current;
    yield* _changes.stream;
  }

  @override
  Future<WorkspaceBudget> set({
    required String workspaceId,
    required int? limitMicros,
    int? softThresholdPercent,
    bool? hardStop,
  }) async {
    writes.add((limitMicros, hardStop));
    current = _budget(
      limit: limitMicros,
      spent: current.spentMicros,
      hardStop: hardStop ?? current.hardStop,
    );
    _changes.add(current);
    return current;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<_FakeBudgets> pump(
    WidgetTester tester,
    WorkspaceBudget budget, {
    WorkspaceRole role = WorkspaceRole.admin,
    bool demo = false,
    TextDirection? textDirection,
  }) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final budgets = _FakeBudgets(budget);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          workspaceBudgetRepositoryProvider.overrideWithValue(budgets),
          myWorkspaceRoleProvider.overrideWith((ref, ws) => role),
        ],
        child: testWrap(
          const SingleChildScrollView(
            child: WorkspaceBudgetSection(workspaceId: _ws),
          ),
          textDirection: textDirection,
          isDemo: demo,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    return budgets;
  }

  Finder field() => find.descendant(
    of: find.byKey(const ValueKey('workspace-budget-dollars')),
    matching: find.byType(EditableText),
  );

  testWidgets('without a limit it shows the spend and sets a limit', (
    tester,
  ) async {
    final budgets = await pump(tester, _budget(spent: 1250000));
    expect(find.text(l10n.workspaceBudgetSpentNoLimit(r'$1.25')), findsOne);
    expect(find.byType(CcProgressBar), findsNothing);
    expect(find.byKey(const ValueKey('workspace-budget-remove')), findsNothing);

    await tester.enterText(field(), '50');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('workspace-budget-save')));
    await tester.pump();
    await tester.pump();

    expect(budgets.writes, [(50000000, null)]);
    expect(
      find.text(l10n.workspaceBudgetSpentOf(r'$1.25', r'$50.00', 2)),
      findsOne,
    );
    expect(find.byType(CcProgressBar), findsOne);
  });

  testWidgets('a reached limit says what stops; the limit can be removed', (
    tester,
  ) async {
    final budgets = await pump(tester, _budget(limit: 2000000, spent: 3000000));
    expect(find.byKey(const ValueKey('workspace-budget-blocked')), findsOne);
    expect(find.text(l10n.workspaceBudgetBlockedTitle), findsOne);
    expect(find.text(l10n.workspaceBudgetHardStopDescription), findsOne);
    expect(tester.widget<EditableText>(field()).controller.text, '2');

    await tester.tap(find.byKey(const ValueKey('workspace-budget-remove')));
    await tester.pump();
    await tester.pump();
    expect(budgets.writes, [(null, null)]);
    expect(
      find.byKey(const ValueKey('workspace-budget-blocked')),
      findsNothing,
    );
  });

  testWidgets('the hold at the limit is switched off with the limit kept', (
    tester,
  ) async {
    final budgets = await pump(tester, _budget(limit: 2000000));
    await tester.tap(find.text(l10n.workspaceBudgetHardStopTitle));
    await tester.pump();
    await tester.pump();
    expect(budgets.writes, [(2000000, false)]);
  });

  testWidgets('refuses a limit out of range before sending it', (tester) async {
    final budgets = await pump(tester, _budget());
    await tester.enterText(field(), '0');
    await tester.pump();
    expect(
      find.text(l10n.workspaceBudgetLimitInvalid(r'$1,000,000.00')),
      findsOne,
    );
    await tester.tap(find.byKey(const ValueKey('workspace-budget-save')));
    await tester.pump();
    expect(budgets.writes, isEmpty);
  });

  testWidgets('a member reads the budget and cannot change it', (tester) async {
    final budgets = await pump(
      tester,
      _budget(limit: 2000000),
      role: WorkspaceRole.member,
    );
    expect(find.text(l10n.settingsWorkspaceAdminOnly), findsOne);
    await tester.tap(find.byKey(const ValueKey('workspace-budget-remove')));
    await tester.pump();
    expect(budgets.writes, isEmpty);
  });

  testWidgets('on a demo the budget is read-only', (tester) async {
    final budgets = await pump(tester, _budget(limit: 2000000), demo: true);
    expect(find.text(l10n.demoReadOnlySave), findsOne);
    await tester.tap(find.byKey(const ValueKey('workspace-budget-remove')));
    await tester.pump();
    expect(budgets.writes, isEmpty);
  });

  testWidgets('lays out right to left', (tester) async {
    await pump(
      tester,
      _budget(limit: 2000000, spent: 3000000),
      textDirection: TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    expect(find.text(l10n.workspaceBudgetBlockedTitle), findsOne);
  });
}
