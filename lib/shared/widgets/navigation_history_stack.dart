import 'dart:ui' as ui;
import 'dart:ui' show Size;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show AxisDirection;

/// A page as it looked when it was left, drawn under the fingers while a
/// two-finger swipe steps back or forward to it.
@immutable
class NavigationPagePicture {
  /// Wraps [image], which this picture owns from here on.
  const NavigationPagePicture({
    required this.image,
    required this.size,
    required this.appearance,
  });

  /// The page's pixels, at the display's pixel ratio.
  final ui.Image image;

  /// The logical size of the pane the page filled.
  final Size size;

  /// The theme the page was drawn in. A picture drawn in another theme is not
  /// shown.
  final Object? appearance;

  /// What the picture costs to keep.
  int get bytes => image.width * image.height * 4;

  /// Whether the picture was drawn in [paneAppearance]. A pane that changed
  /// size still shows it, at its own size from the leading top corner: the
  /// page reflows from there, so most of it is where it was.
  bool drawnIn(Object? paneAppearance) => appearance == paneAppearance;

  /// A second handle on the same pixels, for a holder with its own lifetime.
  NavigationPagePicture share() => NavigationPagePicture(
    image: image.clone(),
    size: size,
    appearance: appearance,
  );
}

/// Where one scrollable of a page was when the page was left.
@immutable
class SavedScrollOffset {
  /// Records [pixels] for the scrollable identified by [signature].
  const SavedScrollOffset({
    required this.signature,
    required this.axisDirection,
    required this.pixels,
  });

  /// Identifies the scrollable by where it sits in the page.
  final int signature;

  /// The scrollable's direction, so a list is never given a row's offset.
  final AxisDirection axisDirection;

  /// The offset to return to.
  final double pixels;
}

/// What a page leaves behind for the way back to it.
@immutable
class NavigationPageMemento {
  /// Creates a memento.
  const NavigationPageMemento({this.picture, this.scrollOffsets = const []});

  /// The page's picture, when one could be taken.
  final NavigationPagePicture? picture;

  /// The page's scroll offsets.
  final List<SavedScrollOffset> scrollOffsets;
}

/// One stop in the back/forward history.
class NavigationEntry {
  /// An entry for [location] (path and query).
  NavigationEntry(this.location);

  /// The full URI of the page.
  final String location;

  /// The page's picture from when it was last left.
  NavigationPagePicture? picture;

  /// The page's scroll offsets from when it was last left.
  List<SavedScrollOffset> scrollOffsets = const [];

  /// Stores what the page left behind, replacing an older memento.
  void remember(NavigationPageMemento memento) {
    dropPicture();
    picture = memento.picture;
    scrollOffsets = memento.scrollOffsets;
  }

  /// Hands the picture to the caller, who disposes it.
  NavigationPagePicture? takePicture() {
    final taken = picture;
    picture = null;
    return taken;
  }

  /// Frees the picture.
  void dropPicture() {
    picture?.image.dispose();
    picture = null;
  }
}

/// Browser-style back/forward history: the page on screen, the pages behind it
/// and the pages a Back stepped away from.
class NavigationHistoryStack {
  /// Creates a stack whose pictures stay within [pictureBudgetBytes].
  NavigationHistoryStack({this.pictureBudgetBytes = defaultPictureBudgetBytes});

  /// How many entries Back can reach. The stack grew with every navigation of
  /// a session that never restarts (a desktop app left open for days).
  static const int maxBackEntries = 200;

  /// The memory all pictures may hold together. The pages one step back and
  /// one step forward always keep theirs (a full pane on a high-density
  /// display is 15 to 20 MB); pages further away keep theirs while the total
  /// stays under this.
  static const int defaultPictureBudgetBytes = 48 * 1024 * 1024;

  /// See [defaultPictureBudgetBytes].
  final int pictureBudgetBytes;

  final List<NavigationEntry> _back = [];
  final List<NavigationEntry> _forward = [];
  NavigationEntry? _current;

  /// The page on screen.
  NavigationEntry? get current => _current;

  /// Whether a page lies behind the current one.
  bool get canGoBack => _back.isNotEmpty;

  /// Whether a Back stepped away from a page.
  bool get canGoForward => _forward.isNotEmpty;

  /// The page a Back lands on.
  NavigationEntry? get backTarget => _back.lastOrNull;

  /// The page a Forward lands on.
  NavigationEntry? get forwardTarget => _forward.lastOrNull;

  /// An ordinary navigation to [location]: the current page joins the back
  /// stack and the forward stack is forgotten.
  void visit(String location) {
    final leaving = _current;
    if (leaving != null) {
      _pushBack(leaving);
    }
    for (final entry in _forward) {
      entry.dropPicture();
    }
    _forward.clear();
    _current = NavigationEntry(location);
    _enforcePictureBudget();
  }

  /// Steps back: the current page joins the forward stack. Returns the entry
  /// now current, or null with nothing behind.
  NavigationEntry? stepBack() {
    if (_back.isEmpty) {
      return null;
    }
    final leaving = _current;
    if (leaving != null) {
      _forward.add(leaving);
    }
    _current = _back.removeLast();
    _enforcePictureBudget();
    return _current;
  }

  /// Steps forward again. Returns the entry now current, or null when no Back
  /// came before.
  NavigationEntry? stepForward() {
    if (_forward.isEmpty) {
      return null;
    }
    final leaving = _current;
    if (leaving != null) {
      _pushBack(leaving);
    }
    _current = _forward.removeLast();
    _enforcePictureBudget();
    return _current;
  }

  /// The router landed on [location] after a step or a replace. A redirect can
  /// land elsewhere than the entry stepped to; the entry then follows.
  ///
  /// With [replaced], the page left is dropped instead of kept behind, and a
  /// back entry for the same location is folded into it.
  void land(String location, {required bool replaced}) {
    if (replaced && _back.isNotEmpty && _back.last.location == location) {
      _back.removeLast().dropPicture();
    }
    if (_current?.location != location) {
      _current?.dropPicture();
      _current = NavigationEntry(location);
    }
  }

  /// Frees every picture: the pane changed size or theme.
  void dropPictures() {
    for (final entry in _back.followedBy(_forward)) {
      entry.dropPicture();
    }
    _current?.dropPicture();
  }

  /// Frees everything the stack holds.
  void dispose() {
    dropPictures();
    _back.clear();
    _forward.clear();
    _current = null;
  }

  void _pushBack(NavigationEntry entry) {
    _back.add(entry);
    if (_back.length > maxBackEntries) {
      _back.removeAt(0).dropPicture();
    }
  }

  /// Keeps the pictures nearest the current page, alternating back and
  /// forward, and frees the rest once the budget is spent. The two adjacent
  /// pages are what a swipe shows, so they are kept whatever they cost.
  void _enforcePictureBudget() {
    var spent = 0;
    final reach = _back.length > _forward.length
        ? _back.length
        : _forward.length;
    for (var distance = 1; distance <= reach; distance++) {
      for (final stack in [_back, _forward]) {
        if (distance > stack.length) {
          continue;
        }
        final entry = stack[stack.length - distance];
        final picture = entry.picture;
        if (picture == null) {
          continue;
        }
        if (distance > 1 && spent + picture.bytes > pictureBudgetBytes) {
          entry.dropPicture();
        } else {
          spent += picture.bytes;
        }
      }
    }
  }
}
