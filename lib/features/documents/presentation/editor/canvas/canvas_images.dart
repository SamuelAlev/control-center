import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// The pictures a board shows, fetched as they are first asked for.
///
/// A file node names a workspace blob. Only what [urlOf] turns into an
/// address is ever fetched: a board is untrusted input, and a file value
/// that is not a blob reference stays a name on a card.
class CanvasImages extends ChangeNotifier {
  /// The address a picture is fetched from: a workspace blob for a file
  /// value, the server's media proxy for an embedded address. Null when the
  /// value is not one this board may fetch.
  String? Function(String file)? urlOf;

  /// The address a video or a PDF is played from, through the same two
  /// lanes. Null when the value is not one this board may fetch.
  String? Function(String file)? fileUrlOf;

  /// The address one page of a PDF is fetched from as a picture so many
  /// pixels on its long side: the server renders the page, so the PDF
  /// itself never comes to this device. Null when the file is not one this
  /// board may fetch.
  String? Function(String file, int page, int px)? pageUrlOf;

  /// Asks the server how many pages a PDF has.
  Future<int?> Function(String file)? pageCountOf;

  /// The widest a picture is decoded: a board shows many at once, and a
  /// photograph held at full size costs memory no zoom level shows.
  static const int maxDecodedWidth = 2048;

  /// The sizes a PDF page is asked for, long side in pixels. They match the
  /// server's, so every board asks for the same few renders.
  static const pageSizes = [512, 1024, 2048];

  /// How much decoded PDF page this board keeps before it lets the pages
  /// not asked for lately go.
  static const int pageBudgetBytes = 160 * 1024 * 1024;

  final _loaded = <String, ui.Image>{};
  final _streams = <String, (ImageStream, ImageStreamListener)>{};
  final _failed = <String>{};
  final _pageAsked = <String, DateTime>{};
  final _pageShown = <String, int>{};
  final _pageCounts = <String, int>{};
  final _pageCountAsked = <String>{};
  bool _disposed = false;

  /// The picture for [file] if it has arrived. Asking starts the fetch.
  ui.Image? of(String file) => _get(
    file,
    () => urlOf?.call(file),
    (url) => ResizeImage(
      NetworkImage(url),
      width: maxDecodedWidth,
      policy: ResizeImagePolicy.fit,
    ),
  );

  /// Page [page] of the PDF [file] for showing [wanted] pixels long, if it
  /// has arrived; until then a render of the same page at another size, if
  /// one is here. Asking starts the fetch.
  ui.Image? pageOf(String file, int page, double wanted) {
    final px = pageSizes.firstWhere(
      (s) => s >= wanted,
      orElse: () => pageSizes.last,
    );
    String key(int size) => '$file#$page@$size';
    final now = DateTime.now();
    _pageAsked[key(px)] = now;
    final exact = _get(
      key(px),
      () => pageUrlOf?.call(file, page, px),
      NetworkImage.new,
    );
    if (exact != null) {
      return exact;
    }
    for (final size in pageSizes.reversed) {
      final other = _loaded[key(size)];
      if (other != null) {
        _pageAsked[key(size)] = now;
        return other;
      }
    }
    return null;
  }

  /// The page of its PDF the node [nodeId] shows; the first until it is
  /// turned.
  int pageShown(String nodeId) => _pageShown[nodeId] ?? 1;

  /// How many pages the PDF [file] has, once [loadPageCount] has an answer.
  int? pageCount(String file) => _pageCounts[file];

  /// Turns the node [nodeId], showing the PDF [file], to [page], kept
  /// inside the PDF when its length is known.
  void showPage(String nodeId, String file, int page) {
    final count = _pageCounts[file];
    final to = page < 1
        ? 1
        : count != null && page > count
        ? count
        : page;
    if (to != pageShown(nodeId)) {
      _pageShown[nodeId] = to;
      notifyListeners();
    }
  }

  /// Finds out, once, how many pages the PDF [file] has.
  void loadPageCount(String file) {
    final ask = pageCountOf;
    if (ask == null || !_pageCountAsked.add(file)) {
      return;
    }
    unawaited(
      ask(file).then((count) {
        if (_disposed) {
          return;
        }
        if (count == null || count < 1) {
          // Asked again the next time the PDF is opened.
          _pageCountAsked.remove(file);
          return;
        }
        _pageCounts[file] = count;
        notifyListeners();
      }),
    );
  }

  ui.Image? _get(
    String key,
    String? Function() address,
    ImageProvider Function(String url) provider,
  ) {
    final loaded = _loaded[key];
    if (loaded != null || _streams.containsKey(key) || _failed.contains(key)) {
      return loaded;
    }
    final url = address();
    if (url == null) {
      return null;
    }
    final stream = provider(url).resolve(ImageConfiguration.empty);
    // A picture Flutter still holds arrives inside `addListener`, which is
    // inside the paint that asked for it: it is handed straight back, and
    // nobody is told to repaint from within a paint.
    var asking = true;
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        if (_disposed) {
          info.dispose();
          return;
        }
        _loaded[key]?.dispose();
        _loaded[key] = info.image;
        if (asking) {
          scheduleMicrotask(() {
            if (!_disposed) {
              _forgetOldPages();
            }
          });
        } else {
          _forgetOldPages();
          notifyListeners();
        }
      },
      onError: (_, _) {
        _failed.add(key);
        _streams.remove(key)?.$1.removeListener(listener);
      },
    );
    _streams[key] = (stream, listener);
    stream.addListener(listener);
    asking = false;
    return _loaded[key];
  }

  /// Lets go of the pages not asked for in a while, oldest first, once the
  /// pages held pass [pageBudgetBytes]. What the board is showing was asked
  /// for a moment ago and stays, whatever it adds up to.
  void _forgetOldPages() {
    int held() => _pageAsked.keys.fold(0, (sum, key) {
      final image = _loaded[key];
      return image == null ? sum : sum + image.width * image.height * 4;
    });
    if (held() <= pageBudgetBytes) {
      return;
    }
    final recent = DateTime.now().subtract(const Duration(seconds: 3));
    final oldest = _pageAsked.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));
    for (final MapEntry(:key, :value) in oldest) {
      if (!value.isBefore(recent) || held() <= pageBudgetBytes) {
        return;
      }
      final stream = _streams.remove(key);
      stream?.$1.removeListener(stream.$2);
      _loaded.remove(key)?.dispose();
      _pageAsked.remove(key);
    }
  }

  /// Hands over a picture already decoded here, so a picture just added
  /// shows without a trip to the server and back.
  void put(String file, ui.Image image) {
    _loaded[file]?.dispose();
    _loaded[file] = image;
    _failed.remove(file);
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final (stream, listener) in _streams.values) {
      stream.removeListener(listener);
    }
    _streams.clear();
    for (final image in _loaded.values) {
      image.dispose();
    }
    _loaded.clear();
    super.dispose();
  }
}
