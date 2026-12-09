import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/environments/presentation/settings/environment_advanced.dart';
import 'package:control_center/features/environments/presentation/settings/environment_form_fields.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

const SizedBox _gap = environmentFieldGap;

/// The verbs a tool must map, then the ones it may.
const List<String> _requiredVerbs = ['create', 'status', 'destroy'];
const List<String> _optionalVerbs = ['start', 'stop', 'reset', 'logs', 'exec'];

/// A tool's mapped verb, named as the tool names it.
Widget _verb(EnvironmentForm form, List<Object> path, String name) =>
    EnvironmentCommandField(
      form: form,
      path: [...path, 'verbs', name],
      // The verbs are the tool's vocabulary, so they keep their names.
      label: name,
      showHelp: false,
    );

/// The verbs a tool may map. Rare, so they go in the component's Advanced
/// rather than a second disclosure of their own.
List<Widget> environmentCliOptionalVerbFields(
  EnvironmentForm form,
  List<Object> path,
) => [for (final name in _optionalVerbs) _verb(form, path, name)];

/// What [environmentCliOptionalVerbFields] edits: a verb is unmapped by
/// default.
List<EnvironmentAdvancedValue> environmentCliOptionalVerbValues(
  List<Object> path,
) => [
  for (final name in _optionalVerbs) ([...path, 'verbs', name], null),
];

/// A tool's required verbs and whether it keeps its data when stopped. The
/// optional verbs live in the component's Advanced.
class EnvironmentCliForm extends StatelessWidget {
  /// Creates an [EnvironmentCliForm].
  const EnvironmentCliForm({super.key, required this.form, required this.path});

  /// The draft.
  final EnvironmentForm form;

  /// Where this component lives.
  final List<Object> path;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final name in _requiredVerbs) ...[_verb(form, path, name), _gap],
        EnvironmentCheckField(
          form: form,
          path: [...path, 'keepsDataOnStop'],
          label: l10n.environmentsKeepsData,
          fallback: true,
        ),
      ],
    );
  }
}

/// A desktop app.
class EnvironmentAppForm extends StatelessWidget {
  /// Creates an [EnvironmentAppForm].
  const EnvironmentAppForm({super.key, required this.form, required this.path});

  /// The draft.
  final EnvironmentForm form;

  /// Where this component lives.
  final List<Object> path;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tasks = [
      for (final component in form.list(const ['components']))
        if (component is Map && component['kind'] == 'task')
          '${component['id']}',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EnvironmentCommandField(
          form: form,
          path: [...path, 'command'],
          label: l10n.shellCommand,
        ),
        _gap,
        EnvironmentSelectField(
          form: form,
          path: [...path, 'prepare'],
          label: l10n.environmentsPrepareTask,
          options: [
            for (final task in tasks) CcSelectOption(value: task, label: task),
          ],
        ),
        _gap,
        EnvironmentSwitchRow(
          label: l10n.environmentsIsolateHome,
          value: form.value([...path, 'isolate']) == 'home',
          onChanged: form.enabled
              ? (value) => form.notifier.set([
                  ...path,
                  'isolate',
                ], value ? 'home' : null)
              : null,
        ),
      ],
    );
  }
}
