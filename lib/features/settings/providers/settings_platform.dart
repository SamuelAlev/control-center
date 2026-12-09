import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether this client runs in a browser rather than the desktop app.
///
/// Settings show desktop-only controls disabled in the browser, with a reason
/// saying where they work, instead of hiding them. They read this provider
/// rather than `kIsWeb` so a widget test can override it and see the browser
/// layout; the constant itself cannot change under a test.
final runsInBrowserProvider = Provider<bool>((_) => kIsWeb);
