part of 'ticket_detail_screen.dart';

/// The workspace's members, one row each, to assign the ticket to; the
/// current assignee can be cleared.
class _AssigneeChooser extends StatelessWidget {
  const _AssigneeChooser({
    required this.assignees,
    required this.current,
    required this.onPick,
    required this.onCancel,
    required this.acting,
    this.error,
  });

  final List<TicketAssignee> assignees;
  final String? current;
  final ValueChanged<String?> onPick;
  final VoidCallback onCancel;
  final bool acting;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    Widget row(String label, IconData icon, VoidCallback onPressed) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: CcCard(
        interactive: true,
        semanticLabel: label,
        onPressed: acting ? null : onPressed,
        child: Row(
          children: [
            Icon(icon, size: 18, color: t.fgSecondary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(fontSize: 15, color: t.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (assignees.isEmpty)
          CcEmptyState(
            icon: AppIcons.user,
            message: l10n.mobileTicketNoAssignees,
          ),
        if (current != null)
          row(l10n.mobileTicketUnassign, AppIcons.x, () => onPick(null)),
        for (final person in assignees)
          if (person.userId != current)
            row(person.name, AppIcons.user, () => onPick(person.userId)),
        if (error != null) ...[
          Text(error!, style: TextStyle(color: t.textErrorPrimary)),
          const SizedBox(height: 12),
        ],
        CcButton(
          size: CcButtonSize.lg,
          variant: CcButtonVariant.secondary,
          onPressed: onCancel,
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
