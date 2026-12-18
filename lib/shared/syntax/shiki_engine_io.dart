// Native regex engine. See shiki_engine.dart.

import 'package:shiki_flutter/engine.dart';
import 'package:shiki_flutter_native_engine/shiki_flutter_native_engine.dart';

/// The engine for highlighters on this platform.
const ShikiHighlighterEngine ccShikiEngine = ShikiHighlighterNativeEngine();
