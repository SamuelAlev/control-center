import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_icon_picker.dart';
import 'package:control_center/shared/emoji_data.dart';
import 'package:control_center/shared/emoji_parser.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_emoji/flutter_emoji.dart' show Emoji;

/// Every emoji the app offers, group after group, in a scrolling grid. Each
/// is named by its shortcode on hover and to assistive tech.
class SpaceFolderEmojiGrid extends StatelessWidget {
  /// Creates a [SpaceFolderEmojiGrid].
  const SpaceFolderEmojiGrid({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// The chosen emoji, or empty.
  final String value;

  /// Called with the emoji the person picks.
  final ValueChanged<String> onChanged;

  static String _name(String emoji) {
    final match = emojiParser.getEmoji(emoji);
    return match == Emoji.None ? emoji : match.full;
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 152,
    // Built group by group as it scrolls: there are several hundred cells.
    child: ListView.separated(
      itemCount: emojiGroups.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) => Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          for (final emoji in emojiGroups[index].emojis)
            SpaceFolderPickerCell(
              label: _name(emoji),
              selected: emoji == value,
              onPressed: () => onChanged(emoji),
              child: Text(
                emoji,
                textScaler: TextScaler.noScaling,
                style: const TextStyle(fontSize: 18, height: 1),
              ),
            ),
        ],
      ),
    ),
  );
}
