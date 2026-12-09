import 'package:control_center/app/main_window_occlusion.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const channel = MethodChannel('test/window_occlusion');

  late bool nativeVisible;
  late int queries;

  setUp(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.resetInternalState();
    nativeVisible = false;
    queries = 0;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      expect(call.method, 'mainWindowVisible');
      queries++;
      return nativeVisible;
    });
    addTearDown(
      () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
  });

  /// Delivers a platform → Dart call the way the runner's bridge does.
  Future<void> pushFromPlatform(WidgetTester tester, bool visible) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      channel.name,
      channel.codec.encodeMethodCall(
        MethodCall('mainWindowVisibleChanged', visible),
      ),
      (ByteData? _) {},
    );
  }

  testWidgets('reads the platform on install and follows its reports', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final occlusion = MainWindowOcclusion(channel: channel);
    expect(
      occlusion.visible.value,
      isFalse,
      reason: 'unknown is not on screen',
    );

    nativeVisible = true;
    occlusion.install();
    await tester.pump();
    expect(occlusion.visible.value, isTrue);

    await pushFromPlatform(tester, false);
    expect(occlusion.visible.value, isFalse);
    await pushFromPlatform(tester, true);
    expect(occlusion.visible.value, isTrue);

    occlusion.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('asks again on a lifecycle change', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final occlusion = MainWindowOcclusion(channel: channel)..install();
    await tester.pump();
    expect(occlusion.visible.value, isFalse);
    final before = queries;

    // The window was untitled when its occlusion last changed, so no report
    // came; the question is asked when the answer starts to matter.
    nativeVisible = true;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(queries, greaterThan(before));
    expect(occlusion.visible.value, isTrue);

    occlusion.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('stays false without a native side', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      null,
    );
    final occlusion = MainWindowOcclusion(channel: channel)..install();
    await tester.pump();
    expect(occlusion.visible.value, isFalse);

    occlusion.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('does nothing off macOS', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    nativeVisible = true;
    final occlusion = MainWindowOcclusion(channel: channel)..install();
    await tester.pump();
    expect(queries, 0);
    expect(occlusion.visible.value, isFalse);

    occlusion.dispose();
    debugDefaultTargetPlatformOverride = null;
  });
}
