import 'dart:async';

import 'package:cc_domain/features/pr_review/domain/entities/pr_label.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_edit_notifier.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_checklist.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// The pull request menu's Labels, Assignees and Reviewers panels. Each reads
// the same catalogs as the rail's pickers and saves through the same
// `prEditProvider` calls when it closes; only the list around them differs.

/// Saves a panel's change after the panel is gone: the notifier, the toaster
/// and the strings are captured while it is mounted, since `dispose` may not
/// read providers or context.
mixin PrMenuSaveOnClose<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  /// The pull request the panel edits.
  PrRef get prRef;

  late final PrEditNotifier _edit;
  CcToastHandle? _toaster;
  late AppLocalizations _l10n;

  @override
  void initState() {
    super.initState();
    _edit = ref.read(prEditProvider(prRef).notifier);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _toaster = CcToastScope.maybeOf(context);
    _l10n = AppLocalizations.of(context);
  }

  /// Runs [apply] on the captured notifier and toasts the error it returns.
  void save(
    Future<String?> Function(PrEditNotifier edit) apply,
    String Function(AppLocalizations l10n, String error) failed,
  ) {
    final toaster = _toaster;
    final l10n = _l10n;
    unawaited(
      apply(_edit).then((error) {
        if (error != null) {
          toaster?.show(failed(l10n, error), variant: CcToastVariant.danger);
        }
      }),
    );
  }
}

/// The case-folded key a checklist row is matched by.
String prMenuKey(String s) => s.toLowerCase();

/// A person's 16 px avatar as a checklist row's leading widget.
Widget Function(Color) prMenuAvatar(String login, String? url) =>
    (_) => GitHubUserAvatar(
      login: login,
      avatarUrl: url,
      size: 16,
      showHoverCard: false,
    );

/// The repository's labels, ticked on the pull request's.
class PrMenuLabelsPanel extends ConsumerStatefulWidget {
  /// Creates a [PrMenuLabelsPanel].
  const PrMenuLabelsPanel({
    super.key,
    required this.prRef,
    required this.current,
  });

  /// The pull request.
  final PrRef prRef;

  /// The labels on it as the menu opened.
  final List<PrLabel> current;

  @override
  ConsumerState<PrMenuLabelsPanel> createState() => _LabelsState();
}

class _LabelsState extends ConsumerState<PrMenuLabelsPanel>
    with PrMenuSaveOnClose<PrMenuLabelsPanel> {
  // What was on the pull request as the panel opened: the ticks start from
  // it and the change saved on close is measured against it, so a list that
  // refreshes while the panel is open never reads as an untick.
  late final List<PrLabel> _current = widget.current;

  @override
  PrRef get prRef => widget.prRef;

  void _done(Set<String> selected) {
    final current = {for (final l in _current) prMenuKey(l.name): l.name};
    final add = [
      for (final k in selected)
        if (!current.containsKey(k)) _names[k] ?? k,
    ];
    final remove = [
      for (final e in current.entries)
        if (!selected.contains(e.key)) e.value,
    ];
    if (add.isEmpty && remove.isEmpty) {
      return;
    }
    save(
      (edit) => edit.applyLabelChanges(add: add, remove: remove),
      (l10n, e) => l10n.failedToUpdateLabels(e),
    );
  }

  final Map<String, String> _names = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final async = ref.watch(repoLabelsProvider(widget.prRef));
    final byKey = <String, PrLabel>{
      for (final l in _current) prMenuKey(l.name): l,
      for (final l in async.value ?? const <PrLabel>[]) prMenuKey(l.name): l,
    };
    final labels = byKey.values.toList()
      ..sort((a, b) => prMenuKey(a.name).compareTo(prMenuKey(b.name)));
    for (final l in labels) {
      _names[prMenuKey(l.name)] = l.name;
    }
    return PrMenuChecklist(
      options: [
        for (final l in labels)
          PrMenuChecklistOption(
            key: prMenuKey(l.name),
            label: l.name,
            searchText: l.description,
            leading: (_) => Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: CcColorTag.parseHex(l.color) ?? t.fgQuaternary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
      ],
      initial: {for (final l in _current) prMenuKey(l.name)},
      hint: l10n.searchLabels,
      emptyLabel: l10n.noMatchingLabels,
      loading: async.isLoading && labels.isEmpty,
      onDone: _done,
    );
  }
}

/// The people the pull request can be assigned to, ticked on its assignees.
class PrMenuAssigneesPanel extends ConsumerStatefulWidget {
  /// Creates a [PrMenuAssigneesPanel].
  const PrMenuAssigneesPanel({
    super.key,
    required this.prRef,
    required this.current,
  });

  /// The pull request.
  final PrRef prRef;

  /// Its assignees as the menu opened.
  final List<PrUser> current;

  @override
  ConsumerState<PrMenuAssigneesPanel> createState() => _AssigneesState();
}

class _AssigneesState extends ConsumerState<PrMenuAssigneesPanel>
    with PrMenuSaveOnClose<PrMenuAssigneesPanel> {
  // What was on the pull request as the panel opened: the ticks start from
  // it and the change saved on close is measured against it, so a list that
  // refreshes while the panel is open never reads as an untick.
  late final List<PrUser> _current = widget.current;

  @override
  PrRef get prRef => widget.prRef;

  final Map<String, String> _logins = {};

  void _done(Set<String> selected) {
    final current = {for (final u in _current) prMenuKey(u.login): u.login};
    final add = [
      for (final k in selected)
        if (!current.containsKey(k)) _logins[k] ?? k,
    ];
    final remove = [
      for (final e in current.entries)
        if (!selected.contains(e.key)) e.value,
    ];
    if (add.isEmpty && remove.isEmpty) {
      return;
    }
    save(
      (edit) => edit.applyAssigneeChanges(add: add, remove: remove),
      (l10n, e) => l10n.failedToUpdateAssignees(e),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final async = ref.watch(assignableUsersProvider);
    final byKey = <String, PrUser>{
      for (final u in _current) prMenuKey(u.login): u,
      for (final u in async.value ?? const <PrUser>[]) prMenuKey(u.login): u,
    };
    final users = byKey.values.toList()
      ..sort((a, b) => prMenuKey(a.login).compareTo(prMenuKey(b.login)));
    for (final u in users) {
      _logins[prMenuKey(u.login)] = u.login;
    }
    return PrMenuChecklist(
      options: [
        for (final u in users)
          PrMenuChecklistOption(
            key: prMenuKey(u.login),
            label: u.displayLabel,
            searchText: u.login,
            leading: prMenuAvatar(u.login, u.avatarUrl),
          ),
      ],
      initial: {for (final u in _current) prMenuKey(u.login)},
      hint: l10n.searchUsers,
      emptyLabel: l10n.noMatchingUsers,
      loading: async.isLoading && users.isEmpty,
      onDone: _done,
    );
  }
}
