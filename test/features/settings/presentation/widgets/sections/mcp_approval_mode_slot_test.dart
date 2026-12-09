import 'package:cc_domain/features/mcp/domain/value_objects/capability_tier.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/mcp/providers/mcp_approval_mode_provider.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_approval_mode_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_approval_mode_slot.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/test_wrap.dart';

/// The host's approval posture: the owner sets it; everyone else sees it
/// exist, disabled, with who can, and never its value.
Future<int> _pump(
  WidgetTester tester, {
  required bool owner,
  bool demo = false,
}) async {
  var reads = 0;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        canUseHostProvider.overrideWithValue(owner),
        mcpApprovalModeProvider.overrideWith((ref) async {
          reads++;
          return ApprovalMode.yolo;
        }),
      ],
      // The demo flag goes through testWrap: its own scope overrides it.
      child: testWrap(
        const Scaffold(
          body: SingleChildScrollView(child: McpApprovalModeSlot()),
        ),
        isDemo: demo,
      ),
    ),
  );
  await tester.pump();
  return reads;
}

void main() {
  testWidgets('the server owner gets the live setting', (tester) async {
    final reads = await _pump(tester, owner: true);

    expect(find.byType(McpApprovalModeSection), findsOneWidget);
    expect(find.byType(SettingsReason), findsNothing);
    expect(reads, 1);
  });

  testWidgets('anyone else sees it disabled, with who can, and no value', (
    tester,
  ) async {
    final reads = await _pump(tester, owner: false);

    expect(find.byType(McpApprovalModeSection), findsNothing);
    expect(find.text('Tool approval'), findsOneWidget);
    expect(find.text('Only the server owner can do this'), findsOneWidget);
    expect(find.text('Not available'), findsOneWidget);
    expect(reads, 0);
  });

  testWidgets('the demo says it is server administration', (tester) async {
    final reads = await _pump(tester, owner: true, demo: true);

    expect(find.byType(McpApprovalModeSection), findsNothing);
    expect(
      find.text(
        'This is server administration. The demo gives every visitor their '
        'own throwaway workspace and nothing beyond it.',
      ),
      findsOneWidget,
    );
    expect(reads, 0);
  });
}
