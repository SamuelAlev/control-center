import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/environments/presentation/settings/environment_form.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:flutter/widgets.dart';

/// One value inside an [EnvironmentAdvanced]: where it lives in the draft and
/// what an absent value means (null when absent is the only default).
typedef EnvironmentAdvancedValue = (List<Object> path, Object? fallback);

/// A form's rare fields, closed behind Advanced as its last row.
///
/// The draft is JSON where an absent key is the default, so the header can
/// count what is set without asking the server. It opens on its own once the
/// validator has something to say about a field inside: a closed row must not
/// hide the error that keeps Save from working.
class EnvironmentAdvanced extends StatelessWidget {
  /// Creates an [EnvironmentAdvanced].
  const EnvironmentAdvanced({
    super.key,
    required this.form,
    required this.values,
    required this.children,
  });

  /// The draft.
  final EnvironmentForm form;

  /// Every value the [children] edit.
  final List<EnvironmentAdvancedValue> values;

  /// The fields, in display order.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SettingsAdvanced(
      changed: environmentChangedCount(form, values),
      reveal: values.any((value) => form.hasIssueUnder(value.$1)),
      gap: AppSpacing.md,
      children: children,
    );
  }
}

/// How many of [values] hold something other than their default. Blank text
/// and empty lists or maps count as unset, the same as a missing key.
int environmentChangedCount(
  EnvironmentForm form,
  List<EnvironmentAdvancedValue> values,
) {
  var changed = 0;
  for (final (path, fallback) in values) {
    final value = form.value(path);
    final unset =
        value == null ||
        (value is String && value.trim().isEmpty) ||
        (value is List && value.isEmpty) ||
        (value is Map && value.isEmpty);
    if (!unset && value != fallback) {
      changed++;
    }
  }
  return changed;
}
