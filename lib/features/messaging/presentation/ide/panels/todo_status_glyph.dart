import 'package:cc_domain/features/todos/domain/value_objects/todo_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// A status glyph for a todo item — distinct shape per state (never colour
/// alone), with an accessible label.
class TodoStatusGlyph extends StatelessWidget {
  /// Creates a [TodoStatusGlyph] for [status].
  const TodoStatusGlyph({super.key, required this.status});

  /// The todo's status.
  final TodoStatus status;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final (icon, color, label) = switch (status) {
      TodoStatus.completed => (
        AppIcons.circleCheck,
        t.fgSuccessPrimary,
        l10n.todoStatusCompleted,
      ),
      TodoStatus.inProgress => (
        AppIcons.loaderCircle,
        t.fgBrandPrimary,
        l10n.todoStatusInProgress,
      ),
      TodoStatus.pending => (
        AppIcons.circle,
        t.textQuaternary,
        l10n.todoStatusPending,
      ),
    };
    return Semantics(
      label: label,
      child: Icon(icon, size: 14, color: color),
    );
  }
}
