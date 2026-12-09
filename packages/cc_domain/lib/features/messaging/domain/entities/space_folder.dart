import 'package:meta/meta.dart';

/// What a folder's glyph is made of.
enum SpaceFolderIconKind {
  /// A drawn icon, named by a key of [SpaceFolderGlyphs.keys].
  glyph,

  /// One emoji.
  emoji,

  /// One or two letters.
  monogram;

  /// Parses a stored value, or null when unknown.
  static SpaceFolderIconKind? fromStorage(String? value) =>
      SpaceFolderIconKind.values.where((k) => k.name == value).firstOrNull;
}

/// The drawn icons a folder can carry.
///
/// The keys are the contract between clients, agents and the store: a client
/// maps each to a bundled glyph, and the server refuses a key outside the set
/// so no client is handed one it cannot draw.
abstract final class SpaceFolderGlyphs {
  /// Every accepted glyph key.
  static const Set<String> keys = {
    'fileText',
    'workflow',
    'rocket',
    'layers',
    'code',
    'terminal',
    'cpu',
    'network',
    'bug',
    'shield',
    'keyRound',
    'compass',
    'bookMarked',
    'notebookText',
    'lightbulb',
    'sparkles',
    'bot',
    'target',
    'flag',
    'flame',
    'trophy',
    'users',
    'folder',
    'globe',
  };
}

/// A folder's own glyph, shown in place of the plain folder icon.
@immutable
class SpaceFolderIcon {
  /// Creates a validated icon.
  ///
  /// Throws [ArgumentError] for an unknown glyph key, an emoji longer than
  /// [maxEmojiUnits] or a monogram that is not one to
  /// [maxMonogramLetters] characters.
  SpaceFolderIcon({required this.kind, required String value})
    : value = value.trim() {
    final text = this.value;
    switch (kind) {
      case SpaceFolderIconKind.glyph:
        if (!SpaceFolderGlyphs.keys.contains(text)) {
          throw ArgumentError.value(value, 'value', 'Unknown folder icon');
        }
      case SpaceFolderIconKind.emoji:
        if (text.isEmpty || text.length > maxEmojiUnits) {
          throw ArgumentError.value(value, 'value', 'Not a single emoji');
        }
      case SpaceFolderIconKind.monogram:
        final letters = text.runes.length;
        if (letters < 1 || letters > maxMonogramLetters) {
          throw ArgumentError.value(
            value,
            'value',
            'A monogram is one to three characters',
          );
        }
    }
  }

  /// Longest emoji accepted, in UTF-16 units: a family sequence with skin
  /// tones fits, a sentence does not.
  static const int maxEmojiUnits = 32;

  /// Most letters a monogram holds.
  static const int maxMonogramLetters = 3;

  /// What [value] names.
  final SpaceFolderIconKind kind;

  /// A glyph key, an emoji or the monogram's letters.
  final String value;

  /// Decodes `{kind, value}`, or null when absent or invalid.
  static SpaceFolderIcon? tryParse(Object? kind, Object? value) {
    final parsed = SpaceFolderIconKind.fromStorage(
      kind is String ? kind : null,
    );
    if (parsed == null || value is! String) {
      return null;
    }
    try {
      return SpaceFolderIcon(kind: parsed, value: value);
    } on ArgumentError {
      return null;
    }
  }

  /// Wire and tool shape.
  Map<String, dynamic> toJson() => {'kind': kind.name, 'value': value};

  @override
  bool operator ==(Object other) =>
      other is SpaceFolderIcon && other.kind == kind && other.value == value;

  @override
  int get hashCode => Object.hash(kind, value);
}

/// The hue of a folder: one of the named [presets], which each client draws
/// from its own theme, or any colour a person picked, written `#rrggbb`.
/// Always shown with the folder's name, never as the only signal.
@immutable
final class SpaceFolderColor {
  const SpaceFolderColor._(this.name);

  /// A colour a person picked. Only the low 24 bits of [rgb] are kept.
  factory SpaceFolderColor.custom(int rgb) => SpaceFolderColor._(
    '#${(rgb & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}',
  );

  /// The row's ordinary ink (default).
  static const neutral = SpaceFolderColor._('neutral');

  /// Red.
  static const red = SpaceFolderColor._('red');

  /// Orange.
  static const orange = SpaceFolderColor._('orange');

  /// Amber.
  static const amber = SpaceFolderColor._('amber');

  /// Green.
  static const green = SpaceFolderColor._('green');

  /// Teal.
  static const teal = SpaceFolderColor._('teal');

  /// Blue.
  static const blue = SpaceFolderColor._('blue');

  /// Purple.
  static const purple = SpaceFolderColor._('purple');

  /// Pink.
  static const pink = SpaceFolderColor._('pink');

  /// The named hues, [neutral] first.
  static const presets = [
    neutral,
    red,
    orange,
    amber,
    green,
    teal,
    blue,
    purple,
    pink,
  ];

  static final _hex = RegExp(r'^#[0-9a-f]{6}$');

  /// The stored and wire form: a preset's name, or `#rrggbb` in lower case.
  final String name;

  /// The picked colour as 24-bit RGB, or null for a preset.
  int? get rgb =>
      name.startsWith('#') ? int.parse(name.substring(1), radix: 16) : null;

  /// Parses a stored or wire value (a preset name, or `#rrggbb` in either
  /// case), or null when it is neither.
  static SpaceFolderColor? tryParse(Object? value) {
    if (value is! String) {
      return null;
    }
    final lower = value.toLowerCase();
    if (_hex.hasMatch(lower)) {
      return SpaceFolderColor._(lower);
    }
    return presets.where((preset) => preset.name == value).firstOrNull;
  }

  @override
  bool operator ==(Object other) =>
      other is SpaceFolderColor && other.name == name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => 'SpaceFolderColor($name)';
}

/// A named group of spaces in a workspace's sidebar.
///
/// A folder is a workspace object with its own grants: it is private to the
/// person who made it until they share it, and whoever it is shared with
/// reaches the spaces filed in it. Which spaces it holds is recorded as each
/// space's `folder` relation, not here.
@immutable
class SpaceFolder {
  /// Creates a validated folder.
  ///
  /// Throws [ArgumentError] when [name] is blank or longer than
  /// [maxNameLength].
  SpaceFolder({
    required this.id,
    required this.workspaceId,
    required String name,
    this.icon,
    this.color = SpaceFolderColor.neutral,
    required this.createdByUserId,
    required this.createdAt,
    required this.updatedAt,
  }) : name = name.trim() {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (this.name.isEmpty || this.name.length > maxNameLength) {
      throw ArgumentError.value(
        name,
        'name',
        'A folder name is 1 to $maxNameLength characters',
      );
    }
  }

  /// Longest accepted name.
  static const int maxNameLength = 80;

  /// Stable identifier.
  final String id;

  /// The workspace the folder belongs to.
  final String workspaceId;

  /// Display name.
  final String name;

  /// The folder's own glyph, or null for the plain folder icon.
  final SpaceFolderIcon? icon;

  /// Hue of the glyph.
  final SpaceFolderColor color;

  /// Who created it. Its first owner; ownership itself is a grant.
  final String createdByUserId;

  /// Creation time.
  final DateTime createdAt;

  /// Last change to the name or appearance.
  final DateTime updatedAt;

  /// A copy with a new name and appearance, stamped [at].
  SpaceFolder restyled({
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
    required DateTime at,
  }) => SpaceFolder(
    id: id,
    workspaceId: workspaceId,
    name: name,
    icon: icon,
    color: color,
    createdByUserId: createdByUserId,
    createdAt: createdAt,
    updatedAt: at,
  );

  @override
  bool operator ==(Object other) =>
      other is SpaceFolder &&
      other.id == id &&
      other.workspaceId == workspaceId &&
      other.name == name &&
      other.icon == icon &&
      other.color == color &&
      other.createdByUserId == createdByUserId &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt;

  @override
  int get hashCode => Object.hash(
    id,
    workspaceId,
    name,
    icon,
    color,
    createdByUserId,
    createdAt,
    updatedAt,
  );
}

/// A folder as one person sees it: the spaces inside that they can read and
/// what they may do with the folder.
@immutable
class SpaceFolderView {
  /// Creates a [SpaceFolderView].
  SpaceFolderView({
    required this.folder,
    required List<String> spaceIds,
    required this.canEdit,
    required this.canShare,
    required this.canDelete,
    required this.shared,
  }) : spaceIds = List.unmodifiable(spaceIds);

  /// The folder.
  final SpaceFolder folder;

  /// The filed spaces this person can read, oldest filing first.
  final List<String> spaceIds;

  /// Whether they may rename, restyle and file spaces.
  final bool canEdit;

  /// Whether they may change who the folder is shared with.
  final bool canShare;

  /// Whether they may delete it.
  final bool canDelete;

  /// Whether anyone besides its owners holds a grant on it.
  final bool shared;

  /// Wire shape of `messaging.watchSpaceFolders` and the agent tools.
  Map<String, dynamic> toJson() => {
    'id': folder.id,
    'workspace_id': folder.workspaceId,
    'name': folder.name,
    'icon': ?folder.icon?.toJson(),
    'color': folder.color.name,
    'created_by': folder.createdByUserId,
    'created_at': folder.createdAt.toUtc().toIso8601String(),
    'updated_at': folder.updatedAt.toUtc().toIso8601String(),
    'space_ids': spaceIds,
    'can_edit': canEdit,
    'can_share': canShare,
    'can_delete': canDelete,
    'shared': shared,
  };

  /// Decodes the wire shape; null when malformed.
  static SpaceFolderView? fromJson(Object? raw) {
    if (raw is! Map) {
      return null;
    }
    final id = raw['id'];
    final workspaceId = raw['workspace_id'];
    final name = raw['name'];
    final createdBy = raw['created_by'];
    final createdAt = DateTime.tryParse(raw['created_at'] as String? ?? '');
    final updatedAt = DateTime.tryParse(raw['updated_at'] as String? ?? '');
    final spaceIds = raw['space_ids'];
    if (id is! String ||
        workspaceId is! String ||
        name is! String ||
        createdBy is! String ||
        createdAt == null ||
        updatedAt == null ||
        spaceIds is! List) {
      return null;
    }
    final icon = raw['icon'];
    try {
      return SpaceFolderView(
        folder: SpaceFolder(
          id: id,
          workspaceId: workspaceId,
          name: name,
          icon: icon is Map
              ? SpaceFolderIcon.tryParse(icon['kind'], icon['value'])
              : null,
          color:
              SpaceFolderColor.tryParse(raw['color']) ??
              SpaceFolderColor.neutral,
          createdByUserId: createdBy,
          createdAt: createdAt,
          updatedAt: updatedAt,
        ),
        spaceIds: [
          for (final spaceId in spaceIds)
            if (spaceId is String) spaceId,
        ],
        canEdit: raw['can_edit'] == true,
        canShare: raw['can_share'] == true,
        canDelete: raw['can_delete'] == true,
        shared: raw['shared'] == true,
      );
    } on ArgumentError {
      return null;
    }
  }

  @override
  bool operator ==(Object other) {
    if (other is! SpaceFolderView ||
        other.folder != folder ||
        other.canEdit != canEdit ||
        other.canShare != canShare ||
        other.canDelete != canDelete ||
        other.shared != shared ||
        other.spaceIds.length != spaceIds.length) {
      return false;
    }
    for (var i = 0; i < spaceIds.length; i++) {
      if (other.spaceIds[i] != spaceIds[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
    folder,
    Object.hashAll(spaceIds),
    canEdit,
    canShare,
    canDelete,
    shared,
  );
}
