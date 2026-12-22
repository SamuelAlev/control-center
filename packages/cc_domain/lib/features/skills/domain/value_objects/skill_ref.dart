/// A reference to one skill a run may be offered.
///
/// Two shapes, both plain strings on the wire:
///
/// - `slug`: a workspace skill (`<workspace>/skills/<slug>`);
/// - `repo:<repoId>:<slug>`: a skill a linked repository ships
///   (`.agents/skills`, `.claude/skills`, `.opencode/skills` or `skills`).
///
/// Refs arrive from pipeline JSON and from tool arguments and end up as paths
/// in a run's overlay, so both parts are held to a strict shape: a letter or
/// digit first, then letters, digits, `_`, `.` and `-`, never `..`, at most
/// [maxPartLength] characters.
class SkillRef {
  SkillRef._(this.slug, this.repoId);

  /// A workspace skill.
  factory SkillRef.workspace(String slug) {
    _check(slug, 'slug');
    return SkillRef._(slug, null);
  }

  /// A skill of the repository [repoId].
  factory SkillRef.repo(String repoId, String slug) {
    _check(repoId, 'repoId');
    _check(slug, 'slug');
    return SkillRef._(slug, repoId);
  }

  /// Reads [raw] (see [format]). Throws [FormatException] when it is neither
  /// shape.
  factory SkillRef.parse(String raw) {
    final ref = tryParse(raw);
    if (ref == null) {
      throw FormatException('Not a skill reference', raw);
    }
    return ref;
  }

  /// Reads [raw], or null when it is neither shape.
  static SkillRef? tryParse(String raw) {
    final value = raw.trim();
    if (value.startsWith(repoPrefix)) {
      final rest = value.substring(repoPrefix.length);
      final colon = rest.indexOf(':');
      if (colon < 0) {
        return null;
      }
      final repoId = rest.substring(0, colon);
      final slug = rest.substring(colon + 1);
      if (!isValidPart(repoId) || !isValidPart(slug)) {
        return null;
      }
      return SkillRef._(slug, repoId);
    }
    return isValidPart(value) ? SkillRef._(value, null) : null;
  }

  /// The prefix of a repository skill's ref.
  static const String repoPrefix = 'repo:';

  /// The longest slug or repository id.
  static const int maxPartLength = 128;

  static final RegExp _part = RegExp(r'^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$');

  /// Whether [value] can be a slug or a repository id inside a ref.
  static bool isValidPart(String value) =>
      _part.hasMatch(value) && !value.contains('..');

  static void _check(String value, String name) {
    if (!isValidPart(value)) {
      throw ArgumentError.value(value, name, 'not a valid skill ref part');
    }
  }

  /// The skill's directory name.
  final String slug;

  /// The repository the skill belongs to; null for a workspace skill.
  final String? repoId;

  /// Whether this is a workspace skill.
  bool get isWorkspace => repoId == null;

  /// Whether this is a repository's skill.
  bool get isRepo => repoId != null;

  /// The wire form: `slug` or `repo:<repoId>:<slug>`.
  String format() {
    final repo = repoId;
    return repo == null ? slug : '$repoPrefix$repo:$slug';
  }

  @override
  String toString() => format();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkillRef && slug == other.slug && repoId == other.repoId;

  @override
  int get hashCode => Object.hash(slug, repoId);
}
