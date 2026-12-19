import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The process's [SystemDictationHost]: the system-wide dictation shortcut
/// and pasting into whichever app is in front.
///
/// [UnsupportedSystemDictationHost] unless the desktop bootstrap overrides it
/// with the native host.
final systemDictationHostProvider = Provider<SystemDictationHost>(
  (ref) => const UnsupportedSystemDictationHost(),
);
