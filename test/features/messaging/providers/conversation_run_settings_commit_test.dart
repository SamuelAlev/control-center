import 'dart:async';

import 'package:cc_data/cc_data.dart' show RunModelListing;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _key = (workspaceId: 'ws-1', spaceId: 'sp-1', conversationId: 'c-1');

final _stale = RunSettings(adapterId: 'anthropic', modelId: 'gone');

RunModelOption _option(String adapterId, String modelId) => RunModelOption(
  adapterId: adapterId,
  adapterName: adapterId,
  modelId: modelId,
  name: modelId,
);

/// A container whose person last picked [_stale] in the workspace, with the
/// model list answering [listing] (the wire's `{models, failed_lanes}`).
({ProviderContainer container, AppPreferences prefs, List<RunSettings?> writes})
_setUp(
  Future<RunModelListing> listing,
) {
  final prefs = AppPreferences.inMemory({});
  unawaited(rememberRunSettingsPick(prefs, 'ws-1', _stale));
  final writes = <RunSettings?>[];
  final container = ProviderContainer(
    overrides: [
      appPreferencesProvider.overrideWithValue(prefs),
      runModelListingProvider('ws-1').overrideWith((ref) => listing),
      spaceConversationsProvider(
        'sp-1',
      ).overrideWith((ref) => Stream.value(const <Conversation>[])),
      workspaceDefaultRunSettingsProvider(
        'ws-1',
      ).overrideWith((ref) => Stream.value(null)),
      conversationRunSettingsWriteProvider.overrideWithValue(({
        required workspaceId,
        required conversationId,
        runSettings,
      }) async {
        writes.add(runSettings);
        return false;
      }),
    ],
  );
  addTearDown(container.dispose);
  return (container: container, prefs: prefs, writes: writes);
}

void main() {
  test('a remembered pick the list no longer has is forgotten, never '
      'sent', () async {
    final listing =
        Completer<RunModelListing>();
    final t = _setUp(listing.future);
    final sub = t.container.listen(
      conversationRunSettingsProvider(_key),
      (_, _) {},
    );
    addTearDown(sub.close);
    // While the list loads the pick is offered: nothing says it is gone.
    expect(sub.read().pending, _stale);

    final committing = t.container
        .read(conversationRunSettingsProvider(_key).notifier)
        .commitPending();
    listing.complete((
      models: [_option('anthropic', 'claude-x')],
      failedLanes: const <String, String>{},
    ));

    expect(await committing, isFalse);
    expect(t.writes, isEmpty, reason: 'the server would refuse it');
    expect(readLastRunSettingsPick(t.prefs, 'ws-1'), isNull);
    expect(
      t.container.read(conversationRunSettingsProvider(_key)).pending,
      isNull,
    );
  });

  test('a pick on a lane whose list failed is kept and sent: the list cannot '
      'say it is gone', () async {
    final t = _setUp(
      Future.value((
        models: [_option('codex', 'gpt-x')],
        failedLanes: {'anthropic': 'Anthropic'},
      )),
    );
    final sub = t.container.listen(
      conversationRunSettingsProvider(_key),
      (_, _) {},
    );
    addTearDown(sub.close);
    await t.container.read(runModelListingProvider('ws-1').future);

    expect(sub.read().pending, _stale);
    await t.container
        .read(conversationRunSettingsProvider(_key).notifier)
        .commitPending();
    expect(t.writes, [_stale]);
    expect(readLastRunSettingsPick(t.prefs, 'ws-1'), _stale);
  });

  test('a pick the list still has is written before the send', () async {
    final t = _setUp(
      Future.value((
        models: [_option('anthropic', 'gone')],
        failedLanes: const <String, String>{},
      )),
    );
    final sub = t.container.listen(
      conversationRunSettingsProvider(_key),
      (_, _) {},
    );
    addTearDown(sub.close);
    await t.container.read(runModelListingProvider('ws-1').future);

    await t.container
        .read(conversationRunSettingsProvider(_key).notifier)
        .commitPending();
    expect(t.writes, [_stale]);
  });
}
