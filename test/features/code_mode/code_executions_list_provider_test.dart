import 'dart:async';

import 'package:cc_domain/features/code_mode/domain/ports/code_execution_repository.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/code_mode/providers/code_executions_list_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'code_mode_fakes.dart';

void main() {
  late FakeCodeModeRepository repo;
  late ProviderContainer container;
  late Completer<CodeExecutionPage> olderPage;
  Completer<void>? firstPageGate;
  var firstPages = 0;

  const filter = CodeExecutionsFilter(workspaceId: 'ws1');
  final provider = codeExecutionsListProvider(filter);

  setUp(() {
    firstPages = 0;
    firstPageGate = null;
    olderPage = Completer<CodeExecutionPage>();
    repo = FakeCodeModeRepository()
      ..onList = (query) async {
        if (query.cursor != null) {
          return olderPage.future;
        }
        final page = ++firstPages;
        await firstPageGate?.future;
        return CodeExecutionPage(
          items: [codeExecution(id: 'first-$page')],
          nextCursor: 'older',
        );
      };
    container = ProviderContainer(
      overrides: [codeModeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
  });

  test('a page that lands after the list was disposed is dropped', () async {
    final subscription = container.listen(provider, (_, _) {});
    await container.read(provider.future);
    final pending = container.read(provider.notifier).loadMore();

    subscription.close();
    await Future<void>.delayed(Duration.zero);
    olderPage.complete(
      CodeExecutionPage(items: [codeExecution(id: 'older-1')]),
    );

    await expectLater(pending, completes);
  });

  test(
    'a page from before a rebuild does not land on the fresh list',
    () async {
      final subscription = container.listen(provider, (_, _) {});
      addTearDown(subscription.close);
      await container.read(provider.future);
      final pending = container.read(provider.notifier).loadMore();

      container.invalidate(provider);
      await container.read(provider.future);
      olderPage.complete(
        CodeExecutionPage(items: [codeExecution(id: 'older-1')]),
      );
      await pending;

      final items = container.read(provider).value!.items;
      expect([for (final e in items) e.id], ['first-2']);
    },
  );

  test('a page asked for while the list reloads does not land on it', () async {
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    await container.read(provider.future);

    firstPageGate = Completer<void>();
    container.invalidate(provider);
    container.read(provider);
    final pending = container.read(provider.notifier).loadMore();

    firstPageGate!.complete();
    await container.read(provider.future);
    olderPage.complete(
      CodeExecutionPage(items: [codeExecution(id: 'older-1')]),
    );
    await pending;

    final items = container.read(provider).value!.items;
    expect([for (final e in items) e.id], ['first-2']);
  });
}
