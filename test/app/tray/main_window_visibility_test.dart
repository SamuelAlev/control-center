import 'package:control_center/app/tray/main_window_visibility.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MainWindowVisibility hidden start', () {
    test('stays hidden for the main window of a silent launch', () {
      final visibility = MainWindowVisibility.forTesting()..startHidden();

      visibility.attach(() => null);
      visibility.noteShown();

      expect(visibility.startingHidden, isTrue);
      expect(visibility.hidden.value, isTrue);
    });

    test('ends when the setup window is put in front of the operator', () {
      final visibility = MainWindowVisibility.forTesting()
        ..startHidden()
        ..cancelStartHidden();

      expect(visibility.startingHidden, isFalse);
      expect(visibility.hidden.value, isFalse);

      // The main window created after sign-in opens like any other.
      visibility.attach(() => null);
      expect(visibility.hidden.value, isFalse);
    });

    test('cancelling leaves a window hidden in the tray alone', () {
      final visibility = MainWindowVisibility.forTesting()
        ..attach(() => null)
        ..hide();

      visibility.cancelStartHidden();

      expect(visibility.hidden.value, isTrue);
    });
  });
}
