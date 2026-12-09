import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_mention_sources.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_source.dart';
import 'package:control_center/shared/widgets/composer/mention/sources/space_mention_source.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/active_workspace.dart';

const _workspaceId = 'ws-1';

Space _space(String id, String name, DateTime updatedAt) => Space(
  id: id,
  name: name,
  workspaceId: _workspaceId,
  createdAt: DateTime.utc(2026),
  updatedAt: updatedAt,
);

void main() {
  testWidgets('a message in some space does not rebuild the composer\'s '
      'mention sources; a rename does', (tester) async {
    final spaces = StreamController<List<Space>>();
    addTearDown(spaces.close);
    var builds = 0;
    List<MentionSource> sources = const [];

    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          activeWorkspaceIdOverride(null),
          workspaceSpacesProvider(
            _workspaceId,
          ).overrideWith((ref) => spaces.stream),
          workspaceAgentsProvider(
            _workspaceId,
          ).overrideWith((ref) => Stream.value(const [])),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            builds++;
            sources = buildMessagingMentionSources(
              ref,
              _workspaceId,
              commandHints: const {},
            );
            return const SizedBox();
          },
        ),
      ),
    );
    spaces.add([_space('s1', 'Billing', DateTime.utc(2026, 1, 1))]);
    await tester.pump();
    await tester.pump();
    final settled = builds;
    expect(sources.whereType<SpaceMentionSource>(), hasLength(1));

    // Every message bumps its space's `updatedAt`, re-emitting the list.
    spaces.add([_space('s1', 'Billing', DateTime.utc(2026, 1, 2))]);
    await tester.pump();
    await tester.pump();
    expect(builds, settled);

    spaces.add([_space('s1', 'Invoices', DateTime.utc(2026, 1, 3))]);
    await tester.pump();
    await tester.pump();
    expect(builds, settled + 1);
  });

  test('entity tokens prefer the key, then a slug, then a short id', () {
    expect(entityMentionToken(' ENG 12 ', 'x', 'id'), 'ENG-12');
    expect(
      entityMentionToken(null, '  Fix the -- login flow!  ', 'id'),
      'fix-the-login-flow',
    );
    expect(entityMentionToken(null, '!!!', 'abcdefghijk'), 'abcdefgh');
  });
}
