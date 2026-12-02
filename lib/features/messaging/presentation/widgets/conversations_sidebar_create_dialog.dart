part of 'conversations_sidebar_section.dart';

class _SpaceSpec {
  const _SpaceSpec({
    required this.name,
    required this.agentIds,
    required this.repoIds,
    required this.folderId,
  });

  final String name;
  final List<String> agentIds;

  /// The repos this space provisions worktrees for. Null means "all workspace
  /// repos" (the provisioner's default); an EMPTY list means the space checks
  /// out no repos at all (every repo deselected).
  final List<String>? repoIds;

  /// The personal folder to file the space under; null leaves it unfiled.
  final String? folderId;
}

class _CreateSpaceDialog extends StatefulWidget {
  const _CreateSpaceDialog({
    required this.agents,
    required this.repos,
    required this.folders,
    required this.initialFolderId,
  });

  final List<Agent> agents;
  final List<Repo> repos;

  /// The user's folders in this workspace. Empty hides the folder picker.
  final List<SpaceFolder> folders;

  /// The folder chosen last time, preselected when it still exists.
  final String? initialFolderId;

  @override
  State<_CreateSpaceDialog> createState() => _CreateSpaceDialogState();
}

class _CreateSpaceDialogState extends State<_CreateSpaceDialog> {
  final _nameController = TextEditingController();
  final Set<String> _selectedIds = {};

  /// Repos to provision. Defaults to ALL workspace repos so the space behaves
  /// like before selection existed; the user narrows it here.
  late final Set<String> _selectedRepoIds = {
    for (final r in widget.repos) r.id,
  };

  /// The picked folder id; [_noFolder] leaves the space unfiled.
  late String _folderId =
      widget.folders.any((folder) => folder.id == widget.initialFolderId)
      ? widget.initialFolderId!
      : _noFolder;

  /// Folder ids are never empty, so this cannot collide with a real one.
  static const _noFolder = '';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Offered whenever the workspace has any repo: even with a single repo
    // there is a real choice — deselecting it creates a repo-less space.
    final showRepoPicker = widget.repos.isNotEmpty;
    return CcDialog(
      title: l10n.newSpace,
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CcTextField(controller: _nameController, hintText: l10n.spaceName),
            const SizedBox(height: 12),
            CcMultiSelect<String>(
              values: _selectedIds,
              hintText: l10n.addAgents,
              options: widget.agents
                  .map(
                    (agent) =>
                        CcSelectOption(value: agent.id, label: agent.name),
                  )
                  .toList(),
              onChanged: (next) => setState(
                () => _selectedIds
                  ..clear()
                  ..addAll(next),
              ),
            ),
            if (showRepoPicker) ...[
              const SizedBox(height: 12),
              CcMultiSelect<String>(
                values: _selectedRepoIds,
                hintText: l10n.spaceReposHint,
                options: widget.repos
                    .map(
                      (repo) =>
                          CcSelectOption(value: repo.id, label: repo.fullName),
                    )
                    .toList(),
                onChanged: (next) => setState(
                  () => _selectedRepoIds
                    ..clear()
                    ..addAll(next),
                ),
              ),
            ],
            if (widget.folders.isNotEmpty) ...[
              const SizedBox(height: 12),
              CcSelect<String>(
                value: _folderId,
                semanticLabel: l10n.spaceFolderField,
                options: [
                  CcSelectOption(value: _noFolder, label: l10n.spaceFolderNone),
                  for (final folder in widget.folders)
                    CcSelectOption(value: folder.id, label: folder.name),
                ],
                onChanged: (next) => setState(() => _folderId = next),
              ),
            ],
          ],
        ),
      ),
      actions: [
        CcButton(
          onPressed: () => Navigator.of(context).pop(),
          variant: CcButtonVariant.secondary,
          child: Text(l10n.cancel),
        ),
        CcButton(
          onPressed: () {
            final name = _nameController.text.trim();
            if (name.isEmpty) {
              return;
            }
            // Persist the selection only when it's a real subset: selecting
            // all (or the no-repo workspace) means null = "all repos", which
            // also follows repos added to the workspace later. An explicitly
            // emptied selection stays an empty list — a space with nothing
            // checked out.
            final repoIds = _selectedRepoIds.length == widget.repos.length
                ? null
                : _selectedRepoIds.toList();
            Navigator.of(context).pop(
              _SpaceSpec(
                name: name,
                agentIds: _selectedIds.toList(),
                repoIds: repoIds,
                folderId: _folderId == _noFolder ? null : _folderId,
              ),
            );
          },
          child: Text(l10n.create),
        ),
      ],
    );
  }
}
