import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_server_core/src/pr_review/review_axis_service.dart';
import 'package:test/test.dart';

void main() {
  group('ReviewAxisService.visualAxisResult', () {
    test('a check that cannot run is reported but does not gate', () {
      // A repository with nothing to render used to hold every review of it:
      // the row was gated, and nothing the author does clears "unavailable".
      final result = ReviewAxisService.visualAxisResult(
        VisualDiffOutcome.unavailable('no Widgetbook app in repo'),
      );
      expect(result.verdict, ReviewAxisVerdict.unavailable);
      expect(result.gated, isFalse);
      expect(result.note, 'unavailable — no Widgetbook app in repo');

      const clean = ReviewVerdict(
        overall: ReviewVerdictOverall.ship,
        confidence: 1,
        explanation: '',
        counts: {},
      );
      expect(
        clean.withAxisResults([result]).overall,
        ReviewVerdictOverall.ship,
      );
    });

    test('a check that ran stays a gate', () {
      final result = ReviewAxisService.visualAxisResult(
        const VisualDiffOutcome(available: true, reason: ''),
      );
      expect(result.verdict, ReviewAxisVerdict.pass);
      expect(result.gated, isTrue);
    });
  });
}
