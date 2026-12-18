import 'dart:async';

import 'package:cc_data/cc_data.dart'
    show EnvironmentLogLine, EnvironmentSourceUpdate, SpaceEnvironmentsFrame;
import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/features/environments/domain/entities/environment_definition_record.dart';
import 'package:cc_domain/features/environments/domain/entities/environment_run.dart';
import 'package:cc_domain/features/environments/domain/entities/space_environment.dart';
import 'package:cc_domain/features/environments/domain/ports/environment_port.dart';
import 'package:cc_domain/features/environments/domain/value_objects/environment_definition.dart';
import 'package:cc_domain/features/environments/domain/value_objects/environment_status.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:collection/collection.dart';
import 'package:control_center/core/server/server_connection_config.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/settings/providers/server_connection_provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One space, named by its workspace: a space id alone never picks a database.
typedef EnvironmentSpaceKey = ({String workspaceId, String spaceId});

/// One definition in a workspace.
typedef EnvironmentDefinitionKey = ({String workspaceId, String definitionId});

/// One process or service's output.
typedef EnvironmentLogKey = ({
  String workspaceId,
  String spaceId,
  String target,
});

/// How many log lines a tab keeps. The server's ring holds the rest.
const int kEnvironmentLogLines = 5000;

/// The parsed definition of [record], or null for a row this client can't
/// read. A definition from a newer build must not take the sidebar down.
EnvironmentDefinition? environmentDefinitionOf(
  EnvironmentDefinitionRecord record,
) {
  try {
    return record.definition;
  } on FormatException {
    return null;
  }
}

/// Whether [record] has anything to start. Without a stack there is no Start.
bool environmentHasStack(EnvironmentDefinitionRecord record) =>
    environmentDefinitionOf(record)?.hasStack ?? false;

/// The connected server offers no environments (a demo server).
///
/// Surfaces show one plain notice for this instead of the raw `opUnknown`.
class EnvironmentsUnsupported implements Exception {
  /// Creates an [EnvironmentsUnsupported].
  const EnvironmentsUnsupported();

  @override
  String toString() => 'This server does not support environments';
}

/// [error] as [EnvironmentsUnsupported] when it is an `opUnknown`, else as is.
Object environmentError(Object error) =>
    error is RemoteRpcException && error.code == RpcErrorCodes.opUnknown
    ? const EnvironmentsUnsupported()
    : error;

/// Forwards [stream], turning a missing op into [EnvironmentsUnsupported].
///
/// A transformer, not an `await for` generator: a generator parked on its
/// source is cancelled only when the next event arrives, so an idle
/// environment kept its server subscription after the last listener left.
Stream<T> _translated<T>(Stream<T> stream) => stream.transform(
  StreamTransformer<T, T>.fromHandlers(
    handleError: (error, stack, sink) {
      sink
        ..addError(environmentError(error), stack)
        ..close();
    },
  ),
);

/// Runs [body], turning a missing op into [EnvironmentsUnsupported].
Future<T> _translatedCall<T>(Future<T> Function() body) async {
  try {
    return await body();
  } on Object catch (error) {
    final translated = environmentError(error);
    if (identical(translated, error)) {
      rethrow;
    }
    throw translated;
  }
}

/// Whether environment endpoints live on a machine this client isn't.
///
/// Loopback and `*.localhost` URLs resolve on the server host only, so a
/// remote client labels them and offers the Browser (VM) instead.
final environmentEndpointsAreRemoteProvider = Provider<bool>((ref) {
  if (kIsWeb) {
    return true;
  }
  return ref.watch(serverListProvider).mode == ServerConnectionMode.remote;
});

/// One space's `environment.watch` feed, live: its environments and whether
/// this person may operate them. Empty, and not operable, in a demo, which
/// has no execution surface.
final spaceEnvironmentsFeedProvider = StreamProvider.autoDispose
    .family<SpaceEnvironmentsFrame, EnvironmentSpaceKey>((ref, key) async* {
      if (ref.watch(isDemoServerProvider) || key.spaceId.isEmpty) {
        yield (environments: const [], canOperate: false);
        return;
      }
      yield* _translated(
        ref
            .watch(environmentRepositoryProvider)
            .watch(key.workspaceId, key.spaceId),
      );
    });

/// Follows the environments of one space as they change.
typedef SpaceEnvironmentsWatch =
    Stream<List<SpaceEnvironment>> Function(EnvironmentSpaceKey key);

/// A [SpaceEnvironmentsWatch] for code that outlives the widget that asked,
/// which a provider's own subscription would not: read once, kept, and
/// listened to for as long as the caller needs.
final spaceEnvironmentsWatchProvider = Provider<SpaceEnvironmentsWatch>((ref) {
  final repository = ref.watch(environmentRepositoryProvider);
  return (key) => repository
      .watch(key.workspaceId, key.spaceId)
      .map((frame) => frame.environments);
});

/// The environments of one space, live (see [spaceEnvironmentsFeedProvider]).
final spaceEnvironmentsProvider = Provider.autoDispose
    .family<AsyncValue<List<SpaceEnvironment>>, EnvironmentSpaceKey>(
      (ref, key) => ref
          .watch(spaceEnvironmentsFeedProvider(key))
          .whenData((frame) => frame.environments),
    );

/// Whether this person may operate the environment of one space: start,
/// stop, restart, launch and the other controls. Null until the
/// server has said; the controls stay disabled then, and only a known false
/// shows the reason.
final spaceEnvironmentCanOperateProvider = Provider.autoDispose
    .family<bool?, EnvironmentSpaceKey>(
      (ref, key) =>
          ref.watch(spaceEnvironmentsFeedProvider(key)).value?.canOperate,
    );

/// The environment a space runs, or null. Every `environment.` op derives it
/// from the space, so there is one to act on.
final spaceEnvironmentProvider = Provider.autoDispose
    .family<SpaceEnvironment?, EnvironmentSpaceKey>((ref, key) {
      final environments = ref.watch(spaceEnvironmentsProvider(key)).value;
      return environments?.firstWhereOrNull(
        (environment) => environment.status != EnvironmentStatus.gone,
      );
    });

/// Recent runs of a space, live. Feeds the step list and task rows.
final spaceEnvironmentRunsProvider = StreamProvider.autoDispose
    .family<List<EnvironmentRun>, EnvironmentSpaceKey>((ref, key) async* {
      if (ref.watch(isDemoServerProvider) || key.spaceId.isEmpty) {
        yield const [];
        return;
      }
      yield* _translated(
        ref
            .watch(environmentRepositoryProvider)
            .watchRuns(key.workspaceId, key.spaceId),
      );
    });

/// The definitions a space can start.
final eligibleDefinitionsProvider = FutureProvider.autoDispose
    .family<List<EnvironmentDefinitionRecord>, EnvironmentSpaceKey>((
      ref,
      key,
    ) async {
      if (ref.watch(isDemoServerProvider) || key.spaceId.isEmpty) {
        return const [];
      }
      final repository = ref.watch(environmentRepositoryProvider);
      return _translatedCall(
        () => repository.eligible(key.workspaceId, key.spaceId),
      );
    });

/// Every definition in a workspace.
final environmentDefinitionsProvider = FutureProvider.autoDispose
    .family<List<EnvironmentDefinitionRecord>, String>((
      ref,
      workspaceId,
    ) async {
      if (ref.watch(isDemoServerProvider)) {
        return const [];
      }
      final repository = ref.watch(environmentRepositoryProvider);
      return _translatedCall(() => repository.listDefinitions(workspaceId));
    });

/// The definition an environment was started from, or null until it loads.
final environmentDefinitionRecordProvider = Provider.autoDispose
    .family<EnvironmentDefinitionRecord?, EnvironmentDefinitionKey>((ref, key) {
      final all = ref
          .watch(environmentDefinitionsProvider(key.workspaceId))
          .value;
      return all?.firstWhereOrNull((record) => record.id == key.definitionId);
    });

/// A definition's host-readiness rows.
final environmentChecksProvider = FutureProvider.autoDispose
    .family<List<EnvironmentCheckResult>, EnvironmentDefinitionKey>(
      (ref, key) => ref
          .watch(environmentRepositoryProvider)
          .check(key.workspaceId, key.definitionId),
    );

/// What a linked definition's file holds now.
final environmentSourceUpdateProvider = FutureProvider.autoDispose
    .family<EnvironmentSourceUpdate?, EnvironmentDefinitionKey>(
      (ref, key) => ref
          .watch(environmentRepositoryProvider)
          .sourceUpdate(key.workspaceId, key.definitionId),
    );

/// A definition's recent runs, polled while something watches.
///
/// There is no subscription here: a test runs on a throwaway clone, so no space
/// exists to watch.
final environmentDefinitionRunsProvider = StreamProvider.autoDispose
    .family<List<EnvironmentRun>, EnvironmentDefinitionKey>((ref, key) async* {
      final repository = ref.watch(environmentRepositoryProvider);
      while (true) {
        yield await repository.listRuns(key.workspaceId, key.definitionId);
        await Future<void>.delayed(const Duration(seconds: 2));
      }
    });

/// What a definition still holds across the workspace, kept fresh while
/// someone is looking: other people's spaces change without a push here.
final environmentInstancesProvider = StreamProvider.autoDispose
    .family<List<EnvironmentInstance>, EnvironmentDefinitionKey>((
      ref,
      key,
    ) async* {
      final repository = ref.watch(environmentRepositoryProvider);
      while (true) {
        yield await repository.listInstances(key.workspaceId, key.definitionId);
        await Future<void>.delayed(const Duration(seconds: 3));
      }
    });

/// One target's output so far, bounded to [kEnvironmentLogLines].
///
/// Subscribing attaches to what is already running. A restored tab lands here
/// and nothing else, so it can never start anything. Lines the server numbered
/// are kept once: a reconnect replays the tail, and anything at or below the
/// highest number already shown is a repeat.
///
/// The server sends one event per line, and a busy process prints thousands a
/// second. Lines that arrive within one event-loop turn go out as a single
/// snapshot, so the copy and the rebuild are paid per batch, not per line.
///
/// A paused listener (a logs tab kept alive but hidden) pauses the server's
/// stream too, and gets the one latest snapshot when it resumes.
final environmentLogLinesProvider = StreamProvider.autoDispose
    .family<List<String>, EnvironmentLogKey>((ref, key) {
      final lines = <String>[];
      int? lastSeq;
      Timer? flush;
      var paused = false;
      var pending = false;
      late final StreamSubscription<EnvironmentLogLine> subscription;

      late final StreamController<List<String>> controller;
      void emit() {
        flush?.cancel();
        flush = null;
        if (lines.length > kEnvironmentLogLines) {
          lines.removeRange(0, lines.length - kEnvironmentLogLines);
        }
        if (paused) {
          pending = true;
          return;
        }
        pending = false;
        if (!controller.isClosed) {
          controller.add(List<String>.unmodifiable(lines));
        }
      }

      controller = StreamController<List<String>>(
        onPause: () {
          paused = true;
          subscription.pause();
        },
        onResume: () {
          paused = false;
          subscription.resume();
          if (pending) {
            emit();
          }
        },
      );
      controller.add(const []);
      final stream = ref
          .watch(environmentRepositoryProvider)
          .watchLogs(key.workspaceId, key.spaceId, target: key.target);
      subscription = _translated(stream).listen(
        (event) {
          final seq = event.seq;
          if (seq != null) {
            final last = lastSeq;
            if (last != null && seq <= last) {
              return;
            }
            lastSeq = seq;
          }
          lines.add(event.line);
          // Keeps a burst that outruns the flush bounded, at one shift per
          // cap's worth of lines.
          if (lines.length >= 2 * kEnvironmentLogLines) {
            lines.removeRange(0, lines.length - kEnvironmentLogLines);
          }
          flush ??= Timer(Duration.zero, emit);
        },
        onError: (Object error, StackTrace stackTrace) {
          if (flush != null) {
            emit();
          }
          controller.addError(error, stackTrace);
          unawaited(controller.close());
        },
        onDone: () {
          if (flush != null) {
            emit();
          }
          unawaited(controller.close());
        },
        cancelOnError: true,
      );
      ref.onDispose(() {
        flush?.cancel();
        unawaited(subscription.cancel());
        unawaited(controller.close());
      });
      return controller.stream;
    });
