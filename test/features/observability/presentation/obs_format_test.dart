import 'package:cc_ui/cc_ui.dart' show CcStatusTone;
import 'package:control_center/features/observability/presentation/obs_format.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  test('an eval run status reads by its domain value', () {
    expect(evalRunStatusLabel(l10n, 'queued'), l10n.evalsStatusQueued);
    expect(evalRunStatusLabel(l10n, 'running'), l10n.evalsStatusRunning);
    expect(evalRunStatusLabel(l10n, 'done'), l10n.evalsStatusPassed);
    expect(evalRunStatusLabel(l10n, 'failed'), l10n.evalsStatusFailed);
    expect(evalRunStatusTone('running'), CcStatusTone.info);
    expect(evalRunStatusTone('done'), CcStatusTone.positive);
    expect(evalRunStatusTone('failed'), CcStatusTone.negative);
    expect(evalRunStatusTone('queued'), CcStatusTone.neutral);
  });

  test('a status this build does not know is shown as sent', () {
    expect(evalRunStatusLabel(l10n, 'cancelled'), 'cancelled');
    expect(evalRunStatusLabel(l10n, 'paused'), 'paused');
    expect(evalRunStatusTone('paused'), CcStatusTone.neutral);
  });
}
