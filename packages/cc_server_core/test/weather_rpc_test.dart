import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/features/weather/domain/repositories/weather_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/weather/weather_rpc.dart';
import 'package:test/test.dart';

void main() {
  late _Weather weather;
  late RepoOp setManual;

  setUp(() {
    weather = _Weather();
    setManual = buildWeatherOps(
      weather,
    ).firstWhere((op) => op.name == 'weather.setManualLocation');
  });

  RepoOpContext ctx(Map<String, dynamic> args) => RepoOpContext(
    args: args,
    workspaceId: 'ws-1',
    deviceId: 'device-1',
    userId: 'user-1',
  );

  test('a manual location inside the coordinate ranges is stored', () async {
    await setManual.handler(
      ctx({'latitude': 46.2, 'longitude': 6.1, 'label': 'Geneva'}),
    );

    expect(weather.manual, [(46.2, 6.1, 'Geneva')]);
  });

  test('a manual location outside the coordinate ranges is refused', () async {
    for (final args in <Map<String, dynamic>>[
      {'latitude': 91, 'longitude': 0},
      {'latitude': 0, 'longitude': -180.5},
      {'latitude': double.nan, 'longitude': 0},
      {'latitude': '46.2', 'longitude': 6.1},
    ]) {
      await expectLater(
        setManual.handler(ctx(args)),
        throwsA(isA<ValidationException>()),
        reason: '$args',
      );
    }
    expect(weather.manual, isEmpty);
  });

  test('the refusal keeps its message', () async {
    await expectLater(
      setManual.handler(ctx({'latitude': 91, 'longitude': 0})),
      throwsA(
        isA<ValidationException>().having(
          (e) => e.message,
          'message',
          'latitude must be between -90.0 and 90.0.',
        ),
      ),
    );
  });
}

class _Weather implements WeatherRepository {
  final manual = <(double, double, String?)>[];

  @override
  Future<void> setManualLocation(
    String workspaceId, {
    required double latitude,
    required double longitude,
    String? label,
  }) async => manual.add((latitude, longitude, label));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
