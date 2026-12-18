import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Viewed toggles the viewer made on a pull request that the forge's file
/// index has not reported back yet, by path.
///
/// The diff flips its own header at once; the file tree is a sibling and
/// reads the same answer here. A new index emission is the forge's word, so
/// it drops every pending toggle, as the diff does when its files change.
class PrViewedOverridesNotifier extends Notifier<Map<String, bool>> {
  /// Creates the notifier for [pr].
  PrViewedOverridesNotifier(this.pr);

  /// The pull request the toggles belong to.
  final PrRef pr;

  @override
  Map<String, bool> build() {
    ref.listen(prFileIndexProvider(pr), (previous, next) {
      if (next.hasValue && state.isNotEmpty) {
        state = const {};
      }
    });
    return const {};
  }

  /// Records that the viewer marked [path] viewed or not viewed.
  ///
  /// Does nothing once the notifier is gone: the diff may still hold the
  /// callback while its pull request is being left.
  void set(String path, {required bool viewed}) {
    if (!ref.mounted) {
      return;
    }
    state = {...state, path: viewed};
  }
}

/// Pending viewed toggles per pull request.
///
/// Auto-disposed: it follows the file index, and a provider that outlived
/// the pull request's page kept that server subscription open for every pull
/// request ever visited.
final prViewedOverridesProvider = NotifierProvider.family
    .autoDispose<PrViewedOverridesNotifier, Map<String, bool>, PrRef>(
      PrViewedOverridesNotifier.new,
    );

/// Paths the viewer has marked viewed: the forge's state for [files] with the
/// pending [overrides] applied on top.
Set<String> viewedPathsOf(List<PrFile> files, Map<String, bool> overrides) {
  return {
    for (final f in files)
      if (overrides[f.filename] ?? f.viewerViewedState.isViewed) f.filename,
  };
}
