import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_labels.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppLocalizations l10n;
  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  test('every way a run ends has its own label', () {
    final labels = {
      for (final reason in RunEndReason.values)
        reason: runEndReasonLabel(l10n, reason),
    };
    expect(labels.values.toSet(), hasLength(RunEndReason.values.length));
  });

  test('a run stopped by an archive says so, as a stop rather than a '
      'failure', () {
    expect(
      runEndReasonLabel(l10n, RunEndReason.archived),
      'Stopped: its conversation was archived',
    );
    expect(
      runEndReasonLabel(l10n, RunEndReason.archived),
      isNot(runEndReasonLabel(l10n, RunEndReason.error)),
    );
  });
}
