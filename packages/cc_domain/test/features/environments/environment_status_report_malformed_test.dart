import 'dart:convert';

import 'package:cc_domain/features/environments/domain/value_objects/environment_status.dart';
import 'package:test/test.dart';

/// A repo's status command is untrusted output: a wrong-typed `state` degrades
/// the report like any other junk, it never throws.
void main() {
  test('a non-string state degrades instead of throwing', () {
    for (final state in <Object?>[1, true, <Object?>[], <String, Object?>{}]) {
      final report = EnvironmentStatusReport.parse(
        jsonEncode({'state': state, 'detail': 'up'}),
      );
      expect(report.state, EnvironmentReportedState.degraded, reason: '$state');
      expect(report.detail, 'up');
    }
  });

  test('a string state still parses', () {
    final report = EnvironmentStatusReport.parse(
      jsonEncode({'state': 'ready', 'endpoints': 'x'}),
    );
    expect(report.state, EnvironmentReportedState.ready);
    expect(report.endpoints, isEmpty);
  });
}
