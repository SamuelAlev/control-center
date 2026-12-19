import 'package:control_center/features/documents/presentation/editor/canvas/canvas_images.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('a page Flutter still holds is handed back at once, and '
      'nobody is told to repaint from inside the paint that asked', (
    tester,
  ) async {
    final picture = (await tester.runAsync(
      () => createTestImage(width: 8, height: 8),
    ))!;
    addTearDown(picture.dispose);
    const url = 'https://board.test/blob?page=2&px=512';
    // What a board opened a second time finds: the page still in Flutter's
    // image cache, which answers inside `addListener`.
    imageCache.putIfAbsent(
      const NetworkImage(url),
      () => OneFrameImageStreamCompleter(
        SynchronousFuture(ImageInfo(image: picture.clone())),
      ),
    );
    addTearDown(imageCache.clear);

    var told = 0;
    final images = CanvasImages()
      ..pageUrlOf = ((file, page, px) => px == 512 ? url : null)
      ..addListener(() => told++);
    addTearDown(images.dispose);

    final page = images.pageOf('blob:sha256:abc', 2, 300);
    expect(page, isNotNull);
    expect(page!.width, 8);
    expect(told, 0);
    // Asked again, it is the same picture, with nothing fetched anew.
    expect(images.pageOf('blob:sha256:abc', 2, 300), same(page));
    await tester.pump();
    expect(told, 0);
  });
}
