import 'package:meta/meta.dart';

/// What each side of a meeting is saying right now: the recognizer's
/// tentative reading of the words still being spoken, before they settle
/// into a transcript segment.
///
/// It is replaced several times a second and never stored. A side's text is
/// empty between utterances, and once its words become a segment.
@immutable
class MeetingLiveText {
  /// Creates a [MeetingLiveText].
  const MeetingLiveText({this.me = '', this.them = ''});

  /// Nobody is mid-sentence.
  static const MeetingLiveText none = MeetingLiveText();

  /// The microphone side's words so far.
  final String me;

  /// The other side's (system audio) words so far.
  final String them;

  /// Whether neither side has tentative words.
  bool get isEmpty => me.isEmpty && them.isEmpty;

  @override
  bool operator ==(Object other) =>
      other is MeetingLiveText && other.me == me && other.them == them;

  @override
  int get hashCode => Object.hash(me, them);
}
