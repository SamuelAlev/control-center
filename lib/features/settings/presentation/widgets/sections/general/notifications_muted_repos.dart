part of 'notifications_section.dart';

/// Per-repository mute, the undo surface for the in-flow "mute this
/// repository" action on a notification.
///
/// A mute you cannot find is a bug, so the same list that the bell's menu
/// writes to is editable here — and the count is on the collapsed row so a
/// forgotten mute is visible without expanding anything.
class _MutedReposRow extends ConsumerStatefulWidget {
  const _MutedReposRow();

  @override
  ConsumerState<_MutedReposRow> createState() => _MutedReposRowState();
}

class _MutedReposRowState extends ConsumerState<_MutedReposRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final muted =
        ref.watch(mutedReposProvider).asData?.value ?? const <String>{};
    // Read from the provider, not `context.currentWorkspaceId`: that getter
    // calls `GoRouterState.of`, which THROWS rather than returning null when
    // there is no route above — and this card is rendered directly in widget
    // tests and previews as well as under the settings route.
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final repos = workspaceId == null
        ? const <Repo>[]
        : (ref.watch(reposForWorkspaceProvider(workspaceId)).asData?.value ??
              const <Repo>[]);
    final forgeRepos = repos.where((r) => r.hasForgeRemote).toList()
      ..sort(
        (a, b) => a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()),
      );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsRow(
          icon: AppIcons.bellOff,
          title: l10n.notificationsMutedRepos,
          subtitle: _summary(l10n, muted, forgeRepos),
          trailing: CcButton(
            variant: CcButtonVariant.ghost,
            // Icon-only: the chevron needs the row's name.
            semanticLabel: l10n.notificationsMutedRepos,
            onPressed: forgeRepos.isEmpty
                ? null
                : () => setState(() => _expanded = !_expanded),
            child: Icon(
              _expanded ? AppIcons.chevronUp : AppIcons.chevronDown,
              size: 16,
            ),
          ),
        ),
        CcCollapsible(
          expanded: _expanded,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final repo in forgeRepos) ...[
                const SizedBox(height: 8),
                _MutedRepoToggle(
                  repoFullName: repo.fullName,
                  muted: muted.contains(repo.fullName.toLowerCase()),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// "3 of 14 muted" once this workspace's repositories are known: the same
  /// repositories the list below toggles, so the two numbers always agree.
  /// Before that (or with none to list) the plain count of every mute.
  String _summary(
    AppLocalizations l10n,
    Set<String> muted,
    List<Repo> forgeRepos,
  ) {
    if (forgeRepos.isEmpty) {
      return l10n.notificationsMutedReposCount(muted.length);
    }
    final mutedHere = forgeRepos
        .where((r) => muted.contains(r.fullName.toLowerCase()))
        .length;
    return l10n.notificationsMutedReposOfTotal(mutedHere, forgeRepos.length);
  }
}

class _MutedRepoToggle extends ConsumerWidget {
  const _MutedRepoToggle({required this.repoFullName, required this.muted});

  final String repoFullName;
  final bool muted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 24),
      child: SettingsRow(
        icon: AppIcons.gitBranch,
        title: repoFullName,
        subtitle: '',
        trailing: CcSwitch(
          value: muted,
          semanticLabel: repoFullName,
          onChanged: (v) async {
            await ref
                .read(notificationPreferencesProvider)
                .setRepoMuted(repoFullName, muted: v);
            if (!context.mounted) {
              return;
            }
            ref.invalidate(mutedReposProvider);
          },
        ),
      ),
    );
  }
}
