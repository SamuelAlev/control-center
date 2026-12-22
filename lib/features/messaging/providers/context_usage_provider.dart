import 'package:cc_domain/features/dispatch/domain/context/context_window_usage.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_token_totals.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The fixed system-overhead allowance `computeContextWindowUsage` adds on top
/// of the conversation — an approximation of the persistent system prompt and
/// tool schemas, kept here so the aggregate-fed meter reads identically to the
/// message-fed one it replaced.
const int _systemOverheadTokens = 2000;

/// Live size of the explicitly selected conversation, aggregated SERVER-side.
///
/// The meters need a sum over the live region and nothing else, so the sum is
/// what crosses the wire. Folding it client-side meant holding the whole
/// conversation open — an uncapped subscription re-sending every message on
/// every write — which is what made opening a long chat, or merely hovering a
/// busy space in the sidebar, cost its entire history.
///
/// Each tab supplies its conversation id. Resolving the space's standing
/// conversation here would make sibling tabs display the same reading.
final conversationTokenTotalsProvider = StreamProvider.autoDispose
    .family<ConversationTokenTotals, ({String spaceId, String conversationId})>(
      (ref, args) {
        return ref
            .watch(messagingSummariesPortProvider)
            .watchConversationTokens(
              ref.requireWorkspaceId(),
              args.spaceId,
              args.conversationId,
            );
      },
    );

/// Live context-window usage for a conversation's agent: the
/// provider-reported reading of the newest model call when a run reported one
/// (and the window it ran with), else the server-computed estimate against
/// the context window of the model the conversation runs on. Zero window when neither is known — the meter
/// then waits for the inspection.
///
/// [ContextWindowUsage.lastTurn] is always null here: the aggregate carries no
/// per-message detail, and nothing renders it — the meters read `usedTokens`,
/// `windowTokens` and the thresholds derived from them.
final conversationContextUsageProvider = Provider.autoDispose
    .family<ContextWindowUsage, ({String spaceId, String conversationId})>((
      ref,
      args,
    ) {
      final workspaceId = ref.requireWorkspaceId();
      final totals =
          ref
              .watch(
                conversationTokenTotalsProvider((
                  spaceId: args.spaceId,
                  conversationId: args.conversationId,
                )),
              )
              .value ??
          ConversationTokenTotals.empty;
      final settings = ref
          .watch(
            conversationRunSettingsProvider((
              workspaceId: workspaceId,
              spaceId: args.spaceId,
              conversationId: args.conversationId,
            )),
          )
          .effective;
      final options = ref
          .watch(runModelOptionsProvider(workspaceId))
          .asData
          ?.value;
      final window = settings == null || options == null
          ? null
          : runModelOptionFor(options, settings)?.contextWindow;
      return ContextWindowUsage(
        usedTokens:
            totals.reportedContextTokens ??
            _systemOverheadTokens + totals.tokens,
        windowTokens: totals.reportedWindowTokens ?? window ?? 0,
      );
    });
