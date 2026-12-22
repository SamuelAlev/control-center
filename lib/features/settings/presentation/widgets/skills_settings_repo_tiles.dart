part of 'skills_settings.dart';

class _RailHeading extends StatelessWidget {
  const _RailHeading({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.md,
        bottom: AppSpacing.xs,
      ),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: CcTypography.label.copyWith(color: tokens.textTertiary),
        ),
      ),
    );
  }
}

/// A repository skill in the rail: its name, the repository it ships in and
/// its description.
class _RepoSkillTile extends StatelessWidget {
  const _RepoSkillTile({
    required this.skill,
    required this.selected,
    required this.onTap,
  });

  final ListedSkill skill;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final repoName = switch (skill.scope) {
      RepositorySkillScope(:final repoName) => repoName,
      WorkspaceSkillScope() => '',
    };
    return CcTappable(
      onPressed: onTap,
      semanticLabel: '${skill.name}, $repoName',
      builder: (context, states) => Container(
        decoration: BoxDecoration(
          color: selected || states.contains(WidgetState.pressed)
              ? tokens.hoverStrong
              : states.contains(WidgetState.hovered)
              ? tokens.hover
              : null,
          border: BorderDirectional(
            start: BorderSide(
              color: selected ? tokens.textPrimary : const Color(0x00000000),
              width: 2,
            ),
          ),
        ),
        padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(
              skill.name,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: tokens.textPrimary,
              ),
            ),
            Text(
              repoName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10, color: tokens.textTertiary),
            ),
            if (skill.description.isNotEmpty)
              Text(
                skill.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.45,
                  color: tokens.textTertiary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
