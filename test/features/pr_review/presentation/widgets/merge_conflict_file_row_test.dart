import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_conflict_file_row.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

const _path =
    'src/modules/AssetChooser/repositories/guidelines/'
    'useGuidelineLibraryPages.spec.tsx';

void main() {
  testWidgets('a long path wraps whole instead of losing its file name', (
    tester,
  ) async {
    await tester.pumpWidget(
      testWrap(
        const Align(
          alignment: AlignmentDirectional.topStart,
          child: SizedBox(width: 320, child: MergeConflictFileRow(path: _path)),
        ),
      ),
    );
    final text = tester.widget<Text>(find.text(_path));
    expect(text.maxLines, isNull);
    expect(text.overflow, isNull);
    // More than one line of the caption style: the path wrapped.
    final paragraph = tester.renderObject<RenderParagraph>(
      find.descendant(of: find.text(_path), matching: find.byType(RichText)),
    );
    expect(paragraph.didExceedMaxLines, isFalse);
    expect(
      paragraph.size.height,
      greaterThan(
        paragraph.getFullHeightForCaret(const TextPosition(offset: 0)),
      ),
    );
  });

  testWidgets('the copy button puts the whole path on the clipboard', (
    tester,
  ) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      testWrap(
        const Align(
          alignment: AlignmentDirectional.topStart,
          child: SizedBox(width: 320, child: MergeConflictFileRow(path: _path)),
        ),
      ),
    );
    await tester.tap(find.byType(CcIconButton));
    await tester.pump();
    expect(copied, _path);
    // The confirmation clears itself.
    await tester.pump(const Duration(seconds: 3));
  });
}
