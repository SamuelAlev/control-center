import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pr diff scope state.
class PrDiffScopeState {
  /// PrDiffScopeState({.
  const PrDiffScopeState({this.selectedShas = const {}});

  /// SHAs of commits selected for scoped diff view.
  final Set<String> selectedShas;

  /// Whether any commits are selected for scoping.
  bool get isScoped => selectedShas.isNotEmpty;

  /// Copy with.
  PrDiffScopeState copyWith({Set<String>? selectedShas}) {
    return PrDiffScopeState(selectedShas: selectedShas ?? this.selectedShas);
  }
}

/// Pr diff scope notifier.
class PrDiffScopeNotifier extends Notifier<PrDiffScopeState> {
  @override
  PrDiffScopeState build() => const PrDiffScopeState();

  /// Replace the set of selected commit SHAs.
  void updateSelection(Set<String> shas) {
    if (setEquals(state.selectedShas, shas)) {
      return;
    }
    state = state.copyWith(selectedShas: Set<String>.of(shas));
  }
}

/// Notifier provider for the diff commit-scope state.
final prDiffScopeProvider =
    NotifierProvider<PrDiffScopeNotifier, PrDiffScopeState>(
      PrDiffScopeNotifier.new,
    );
