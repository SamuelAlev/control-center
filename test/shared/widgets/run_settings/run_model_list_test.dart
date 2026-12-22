import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:control_center/shared/widgets/run_settings/run_model_list.dart';
import 'package:flutter_test/flutter_test.dart';

RunModelOption _model(String lane, String id) =>
    RunModelOption(adapterId: lane, adapterName: lane, modelId: id, name: id);

List<RunModelListEntry> _entries(List<RunModelOption> options) =>
    runModelListEntries(options: options, query: '', offerDefault: true);

/// The picker's highlight when its list is read again while it is open.
void main() {
  // Claude Code's family names after a failed check, then its real list.
  final before = _entries([
    _model('claude-code', 'opus'),
    _model('claude-code', 'sonnet'),
    _model('harness', 'gpt-5'),
  ]);
  final after = _entries([
    _model('claude-code', 'claude-opus-4-5'),
    _model('claude-code', 'claude-sonnet-4-5'),
    _model('claude-code', 'opus'),
    _model('harness', 'gpt-5'),
  ]);

  test('stays on the same model when rows are added before it', () {
    // Selectable: default, opus, sonnet, gpt-5.
    expect(rehomeRunModelHighlight(before, 3, after), 4);
    expect(rehomeRunModelHighlight(before, 1, after), 3);
    expect(rehomeRunModelHighlight(before, 0, after), 0);
  });

  test('a model the new list does not have leaves no highlight', () {
    expect(rehomeRunModelHighlight(before, 2, after), isNull);
    expect(rehomeRunModelHighlight(before, null, after), isNull);
  });
}
