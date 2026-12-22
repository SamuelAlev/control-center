import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The adapter a conversation's agent will actually run on, plus what
/// Control Center can enforce for it.
class SpaceAdapterEnforcement {
  /// Creates a [SpaceAdapterEnforcement].
  const SpaceAdapterEnforcement({
    required this.adapter,
    required this.enforcement,
  });

  /// The resolved adapter; see [conversationAdapterEnforcementProvider].
  final Adapter adapter;

  /// What Control Center enforces on [adapter]'s transport.
  final AdapterEnforcement enforcement;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpaceAdapterEnforcement &&
          adapter == other.adapter &&
          enforcement == other.enforcement;

  @override
  int get hashCode => Object.hash(adapter, enforcement);
}

/// The adapter enforcement in force for a conversation, or null while its
/// run settings are still unknown (no model chosen anywhere: no run starts).
///
/// A conversation has one agent, so its guarantee is its own adapter's. A
/// child conversation is a conversation of its own and reports its own.
final conversationAdapterEnforcementProvider = Provider.autoDispose
    .family<SpaceAdapterEnforcement?, ConversationRunSettingsKey>((ref, key) {
      final settings = ref.watch(conversationRunSettingsProvider(key)).effective;
      if (settings == null) {
        return null;
      }
      // An adapter id the client does not know runs on the server's own
      // lanes; its enforcement is the built-in loop's.
      final adapter =
          predefinedAdapters.where((a) => a.id == settings.adapterId).firstOrNull ??
          builtInAdapter;
      return SpaceAdapterEnforcement(
        adapter: adapter,
        enforcement: enforcementForAdapter(adapter),
      );
    });
