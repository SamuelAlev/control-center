import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show UserDto, WorkspaceMemberDto;
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_mention_sources.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_slash_commands.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_source.dart';
import 'package:control_center/shared/widgets/composer/mention/sources/slash_command_source.dart';
import 'package:control_center/shared/widgets/composer/mention/sources/space_mention_source.dart';
import 'package:control_center/shared/widgets/composer/mention/sources/user_mention_source.dart';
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
        ],
        child: Consumer(
          builder: (context, ref, _) {
            builds++;
            sources = buildMessagingMentionSources(
              ref,
              _workspaceId,
              commandHints: const {},
              omitCommands: const {},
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

  testWidgets('the only people an @ offers are workspace members', (
    tester,
  ) async {
    List<MentionSource> sources = const [];
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          activeWorkspaceIdOverride(null),
          workspaceSpacesProvider(
            _workspaceId,
          ).overrideWith((ref) => Stream.value(const [])),
          workspaceMembersProvider(_workspaceId).overrideWith(
            (ref) => Stream.value([
              WorkspaceMemberDto(
                id: 'm-1',
                workspaceId: _workspaceId,
                userId: 'u-1',
                role: 'member',
              ),
            ]),
          ),
          usersByIdProvider.overrideWith(
            (ref) => Stream.value({
              'u-1': UserDto(id: 'u-1', handle: 'grace', displayName: 'Grace'),
            }),
          ),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            sources = buildMessagingMentionSources(
              ref,
              _workspaceId,
              commandHints: const {},
              omitCommands: childOmittedCommands,
            );
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    final people = sources.whereType<UserMentionSource>().single;
    final offered = people.suggestSync(
      const MentionQuery(
        trigger: MentionTrigger.at,
        partial: '',
        start: 0,
        end: 1,
      ),
    );
    expect(offered.map((s) => s.label), ['grace']);
    // A child conversation's composer does not offer `/plan`: a child keeps
    // the mode its parent started it in.
    final commands = sources.whereType<SlashCommandSource>().single;
    final names = commands
        .suggestSync(
          const MentionQuery(
            trigger: MentionTrigger.slash,
            partial: '',
            start: 0,
            end: 1,
          ),
        )
        .map((s) => s.label);
    expect(names, isNot(contains('/plan')));
    expect(names, contains('/goal'));
    // Nothing else answers an `@` with someone to address.
    expect(
      sources.map((s) => s.kind).toSet(),
      isNot(contains(anyOf('agent', 'handle'))),
    );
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
