import 'dart:async';

import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/run_settings_field.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/workspace/run_model_section.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../helpers/test_wrap.dart';

const _ws = 'ws1';

/// Workspace settings in memory, live, recording every write.
class _FakeSettings implements WorkspaceSettingsRepository {
  _FakeSettings([Map<String, String>? initial]) : values = {...?initial};

  final Map<String, String> values;
  final writes = <(String, String?)>[];
  final _changes = StreamController<Map<String, String>>.broadcast();

  @override
  Future<String?> get(String workspaceId, String key) async => values[key];

  @override
  Future<Map<String, String>> getAll(String workspaceId) async => {...values};

  @override
  Stream<Map<String, String>> watchAll(String workspaceId) async* {
    yield {...values};
    yield* _changes.stream;
  }

  @override
  Future<void> set(String workspaceId, String key, String? value) async {
    writes.add((key, value));
    if (value == null) {
      values.remove(key);
    } else {
      values[key] = value;
    }
    _changes.add({...values});
  }
}

final _options = [
  RunModelOption(
    adapterId: 'claude-code',
    adapterName: 'Claude Code',
    modelId: 'sonnet',
    name: 'Sonnet',
    effortLevels: const [
      ThinkingLevel(id: 'low', label: 'Low'),
      ThinkingLevel(id: 'high', label: 'High'),
    ],
    defaultEffort: 'low',
  ),
  RunModelOption(
    adapterId: 'builtin',
    adapterName: 'Harness',
    modelId: 'gpt-mini',
    name: 'GPT mini',
  ),
];

Future<_FakeSettings> _pump(
  WidgetTester tester, {
  required RunModelSlot slot,
  WorkspaceRole role = WorkspaceRole.admin,
  Map<String, String>? stored,
  TextDirection? textDirection,
}) async {
  final settings = _FakeSettings(stored);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        workspaceSettingsRepositoryProvider.overrideWithValue(settings),
        runModelOptionsProvider.overrideWith((ref, ws) async => _options),
        myWorkspaceRoleProvider.overrideWith((ref, ws) => role),
      ],
      child: testWrap(
        SingleChildScrollView(
          child: RunModelSection(workspaceId: _ws, slot: slot),
        ),
        textDirection: textDirection,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return settings;
}

Future<void> _pick(WidgetTester tester, String label) async {
  await tester.tap(find.byType(CcSelect<String>));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('an unset default says so and why it matters', (tester) async {
    await _pump(tester, slot: RunModelSlot.standard);

    expect(find.text('Default model'), findsOneWidget);
    expect(find.text('Not set'), findsOneWidget);
    expect(
      find.text(
        'With no default, a run that names no model is refused until someone '
        'picks one.',
      ),
      findsOneWidget,
    );
    expect(find.byType(RunEffortSlider), findsNothing);
  });

  testWidgets('picking a model stores it as the workspace default', (
    tester,
  ) async {
    final settings = await _pump(tester, slot: RunModelSlot.standard);

    await _pick(tester, 'Sonnet · Claude Code');

    expect(settings.writes.single.$1, defaultRunSettingsSettingKey);
    final saved = decodeRunSettingsSetting(settings.writes.single.$2);
    expect(saved?.adapterId, 'claude-code');
    expect(saved?.modelId, 'sonnet');
    // The model takes effort levels, so the slider appears under it.
    expect(find.byType(RunEffortSlider), findsOneWidget);
  });

  testWidgets('a model without effort levels shows no slider', (tester) async {
    await _pump(
      tester,
      slot: RunModelSlot.standard,
      stored: {
        defaultRunSettingsSettingKey: encodeRunSettingsSetting(
          RunSettings(adapterId: 'builtin', modelId: 'gpt-mini'),
        ),
      },
    );

    expect(find.text('GPT mini · Harness'), findsOneWidget);
    expect(find.byType(RunEffortSlider), findsNothing);
  });

  testWidgets('a stored model the server no longer offers stays visible', (
    tester,
  ) async {
    await _pump(
      tester,
      slot: RunModelSlot.standard,
      stored: {
        defaultRunSettingsSettingKey: encodeRunSettingsSetting(
          RunSettings(adapterId: 'codex', modelId: 'gone'),
        ),
      },
    );

    expect(find.text('codex/gone (unavailable)'), findsOneWidget);
  });

  testWidgets('the short-task model is automatic until set and clears back', (
    tester,
  ) async {
    final settings = await _pump(
      tester,
      slot: RunModelSlot.smallTask,
      stored: {
        smallTaskRunSettingsSettingKey: encodeRunSettingsSetting(
          RunSettings(adapterId: 'builtin', modelId: 'gpt-mini'),
        ),
      },
    );
    expect(find.text('Model for short tasks'), findsOneWidget);

    await _pick(tester, 'Automatic');

    expect(settings.writes.single, (smallTaskRunSettingsSettingKey, null));
    expect(find.text('Automatic'), findsOneWidget);
  });

  testWidgets('a member sees the models but cannot change them', (
    tester,
  ) async {
    await _pump(
      tester,
      slot: RunModelSlot.standard,
      role: WorkspaceRole.member,
    );

    final select = tester.widget<CcSelect<String>>(
      find.byType(CcSelect<String>),
    );
    expect(select.enabled, isFalse);
    expect(
      find.text('Only workspace admins can change these.'),
      findsOneWidget,
    );
  });

  testWidgets('lays out right to left', (tester) async {
    await _pump(
      tester,
      slot: RunModelSlot.standard,
      textDirection: TextDirection.rtl,
      stored: {
        defaultRunSettingsSettingKey: encodeRunSettingsSetting(
          RunSettings(adapterId: 'claude-code', modelId: 'sonnet'),
        ),
      },
    );

    expect(tester.takeException(), isNull);
    final title = tester.getRect(find.text('Default model'));
    final card = tester.getRect(find.byType(RunModelSection));
    // The card's heading starts at the right edge in RTL.
    expect(card.right - title.right, lessThan(title.left - card.left));
  });
}
