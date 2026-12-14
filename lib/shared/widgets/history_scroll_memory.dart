import 'dart:async';

import 'package:control_center/shared/widgets/navigation_history_stack.dart';
import 'package:flutter/widgets.dart';

/// Records where a page's scrollables are, and puts them back when Back or
/// Forward returns to it.
///
/// A page reached through history is rebuilt from nothing, so without this a
/// list that was scrolled is at its top again. Scrollables are matched by
/// where they sit in the page (the widget types above them and their order),
/// and an offset is only applied once the content is long enough to hold it:
/// a list that loads late is caught when it arrives, within [patience].
class HistoryScrollMemory {
  /// Creates a memory for the page under [root].
  HistoryScrollMemory(this.root);

  /// The element the page hangs from.
  final Element? Function() root;

  /// How long a page gets to grow long enough for its saved offsets.
  static const Duration patience = Duration(milliseconds: 1500);

  static const Duration _interval = Duration(milliseconds: 50);
  static const int _maxSaved = 32;

  Timer? _timer;
  List<SavedScrollOffset> _pending = const [];
  DateTime? _deadline;

  /// The offsets of every scrolled scrollable on the page.
  List<SavedScrollOffset> capture() {
    final saved = <SavedScrollOffset>[];
    _visit((signature, position) {
      if (saved.length < _maxSaved &&
          position.hasPixels &&
          position.pixels.abs() > 1) {
        saved.add(
          SavedScrollOffset(
            signature: signature,
            axisDirection: position.axisDirection,
            pixels: position.pixels,
          ),
        );
      }
    });
    return saved;
  }

  /// Returns the page's scrollables to [offsets] as they become able to hold
  /// them.
  void restore(List<SavedScrollOffset> offsets) {
    cancel();
    if (offsets.isEmpty) {
      return;
    }
    _pending = List.of(offsets);
    _deadline = DateTime.now().add(patience);
    _timer = Timer.periodic(_interval, (_) => _apply());
    WidgetsBinding.instance.addPostFrameCallback((_) => _apply());
  }

  /// Stops restoring: the person scrolled, or the page changed again.
  void cancel() {
    _timer?.cancel();
    _timer = null;
    _pending = const [];
    _deadline = null;
  }

  void _apply() {
    final deadline = _deadline;
    if (_pending.isEmpty || deadline == null) {
      cancel();
      return;
    }
    final bySignature = {for (final saved in _pending) saved.signature: saved};
    _visit((signature, position) {
      final saved = bySignature[signature];
      if (saved == null ||
          saved.axisDirection != position.axisDirection ||
          !position.hasContentDimensions) {
        return;
      }
      if (saved.pixels > position.maxScrollExtent + 1 ||
          saved.pixels < position.minScrollExtent - 1) {
        return;
      }
      position.jumpTo(saved.pixels);
      _pending.remove(saved);
    });
    if (_pending.isEmpty || DateTime.now().isAfter(deadline)) {
      cancel();
    }
  }

  /// Walks the page, reporting each scrollable with its signature.
  void _visit(void Function(int signature, ScrollPosition position) report) {
    final start = root();
    if (start == null || !start.mounted) {
      return;
    }
    final seen = <int, int>{};
    void walk(Element element, int path) {
      final here = Object.hash(path, element.widget.runtimeType);
      if (element is StatefulElement && element.state is ScrollableState) {
        final position = (element.state as ScrollableState).position;
        final ordinal = seen.update(here, (n) => n + 1, ifAbsent: () => 0);
        report(Object.hash(here, ordinal), position);
      }
      element.visitChildren((child) => walk(child, here));
    }

    start.visitChildren((child) => walk(child, 0));
  }
}
