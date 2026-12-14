import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_checklist.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_edit_panels.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/github_team_avatar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Requestable people and teams, the pull request's reviewers ticked first,
/// then the forge's suggestions, then everyone else. Code owners the forge
/// requested stay ticked.
class PrMenuReviewersPanel extends ConsumerStatefulWidget {
  /// Creates a [PrMenuReviewersPanel].
  const PrMenuReviewersPanel({
    super.key,
    required this.prRef,
    required this.current,
  });

  /// The pull request.
  final PrRef prRef;

  /// Its reviewers as the menu opened.
  final List<PrReviewer> current;

  @override
  ConsumerState<PrMenuReviewersPanel> createState() => _ReviewersState();
}

class _ReviewersState extends ConsumerState<PrMenuReviewersPanel>
    with PrMenuSaveOnClose<PrMenuReviewersPanel> {
  // What was on the pull request as the panel opened: the ticks start from
  // it and the change saved on close is measured against it, so a list that
  // refreshes while the panel is open never reads as an untick.
  late final List<PrReviewer> _current = widget.current;

  @override
  PrRef get prRef => widget.prRef;

  final Map<String, PrReviewerCandidate> _candidates = {};

  void _done(Set<String> selected) {
    final addUsers = <String>[];
    final addTeams = <String>[];
    final current = {for (final r in _current) r.identity};
    for (final k in selected.difference(current)) {
      final c = _candidates[k];
      if (c != null) {
        (c.kind == ReviewerKind.user ? addUsers : addTeams).add(c.key);
      }
    }
    final removeUsers = <String>[];
    final removeTeams = <String>[];
    for (final r in _current) {
      if (selected.contains(r.identity) || r.isCodeOwner) {
        continue;
      }
      switch (r) {
        case PrUserReviewer():
          removeUsers.add(r.user.login);
        case PrTeamReviewer():
          removeTeams.add(r.slug);
      }
    }
    if (addUsers.isEmpty &&
        addTeams.isEmpty &&
        removeUsers.isEmpty &&
        removeTeams.isEmpty) {
      return;
    }
    save(
      (edit) => edit.applyReviewerChanges(
        addUsers: addUsers,
        addTeams: addTeams,
        removeUsers: removeUsers,
        removeTeams: removeTeams,
      ),
      (l10n, e) => l10n.failedToUpdateReviewers(e),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final async = ref.watch(requestableReviewersProvider);
    final me = ref.watch(currentUserLoginProvider);
    final suggested = {
      for (final u
          in ref.watch(suggestedReviewersProvider(widget.prRef)).value ??
              const <PrUser>[])
        if (prMenuKey(u.login) != me.toLowerCase())
          'user:${prMenuKey(u.login)}': u,
    };
    _candidates.clear();
    for (final r in _current) {
      _candidates[r.identity] = switch (r) {
        PrUserReviewer() => PrReviewerCandidate.user(r.user),
        PrTeamReviewer() => PrReviewerCandidate(
          kind: ReviewerKind.team,
          key: r.slug,
          label: r.name,
          avatarUrl: r.avatarUrl,
        ),
      };
    }
    for (final c in async.value ?? const <PrReviewerCandidate>[]) {
      _candidates.putIfAbsent(c.selectionKey, () => c);
    }
    for (final e in suggested.entries) {
      _candidates.putIfAbsent(e.key, () => PrReviewerCandidate.user(e.value));
    }
    final locked = {
      for (final r in _current)
        if (r.isCodeOwner) r.identity,
    };
    final options = [
      for (final c in _candidates.values)
        PrMenuChecklistOption(
          key: c.selectionKey,
          label: c.label,
          searchText: c.key,
          locked: locked.contains(c.selectionKey),
          group: suggested.containsKey(c.selectionKey)
              ? l10n.suggestedReviewers
              : c.kind == ReviewerKind.team
              ? l10n.teamsSectionLabel
              : l10n.usersSectionLabel,
          leading: c.kind == ReviewerKind.team
              ? (_) => GitHubTeamAvatar(
                  name: c.label,
                  avatarUrl: c.avatarUrl ?? '',
                  size: 16,
                )
              : prMenuAvatar(c.key, c.avatarUrl),
        ),
    ]..sort((a, b) => prMenuKey(a.label).compareTo(prMenuKey(b.label)));
    return PrMenuChecklist(
      options: options,
      initial: {for (final r in _current) r.identity},
      hint: l10n.searchReviewers,
      emptyLabel: l10n.noMatchingReviewers,
      groupOrder: [
        l10n.suggestedReviewers,
        l10n.teamsSectionLabel,
        l10n.usersSectionLabel,
      ],
      loading: async.isLoading && _candidates.isEmpty,
      onDone: _done,
    );
  }
}
