import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// The prompts kept aside for the server and the token that binds them to
/// one database file (`WorkspaceDatabase.readAgentPromptsToConvert`): the
/// token is stored in that database and written into the prompts file, so a
/// file left beside another database is told apart and dropped. Empty
/// prompts carry an empty token.
typedef AgentPromptsToConvert = ({
  String token,
  List<AgentPromptToConvert> prompts,
});

/// The prompt text of an agent record of a workspace file from before schema
/// 57, kept aside by the upgrade so the server can turn it into a workspace
/// skill (`WorkspaceDatabase.readAgentPromptsToConvert`).
///
/// Only agents with a persona or a system prompt are kept: the rest carried
/// nothing a skill could hold.
final class AgentPromptToConvert {
  /// Creates the record of one agent.
  AgentPromptToConvert({
    required this.id,
    required this.name,
    required this.title,
    required this.persona,
    required this.systemPrompt,
    required List<String> skills,
    required this.settings,
    required this.createdAt,
  }) : skills = List.unmodifiable(skills) {
    if (id.isEmpty) {
      throw ArgumentError('AgentPromptToConvert.id must not be empty');
    }
    if (persona == null && systemPrompt == null) {
      throw ArgumentError(
        'AgentPromptToConvert needs a persona or a system prompt',
      );
    }
  }

  /// Reads the form [toJson] writes; null for an entry that is not one.
  static AgentPromptToConvert? tryFromJson(Object? json) {
    if (json is! Map<String, dynamic>) {
      return null;
    }
    final id = json['id'];
    final name = json['name'];
    final persona = json['persona'];
    final systemPrompt = json['system_prompt'];
    final skills = json['skills'];
    final settings = json['settings'];
    final createdAt = json['created_at'];
    if (id is! String ||
        id.isEmpty ||
        name is! String ||
        (persona is! String && systemPrompt is! String)) {
      return null;
    }
    return AgentPromptToConvert(
      id: id,
      name: name,
      title: json['title'] as String?,
      persona: persona as String?,
      systemPrompt: systemPrompt as String?,
      skills: skills is List ? skills.whereType<String>().toList() : const [],
      settings: settings is Map<String, dynamic>
          ? RunSettings.tryFromJson(settings)
          : null,
      createdAt: createdAt is String ? DateTime.tryParse(createdAt) : null,
    );
  }

  /// The agent's id.
  final String id;

  /// The agent's name; the skill is named after it.
  final String name;

  /// The agent's title, when it had one.
  final String? title;

  /// The persona text, when it had one.
  final String? persona;

  /// The system prompt, when it had one.
  final String? systemPrompt;

  /// The skill refs the agent loaded.
  final List<String> skills;

  /// The model the agent ran on, when it named one.
  final RunSettings? settings;

  /// When the agent was created, when known.
  final DateTime? createdAt;

  /// The stored form.
  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'title': ?title,
    'persona': ?persona,
    'system_prompt': ?systemPrompt,
    'skills': skills,
    'settings': ?settings?.toJson(),
    'created_at': ?createdAt?.toUtc().toIso8601String(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AgentPromptToConvert &&
          id == other.id &&
          name == other.name &&
          title == other.title &&
          persona == other.persona &&
          systemPrompt == other.systemPrompt &&
          _sameList(skills, other.skills) &&
          settings == other.settings &&
          createdAt == other.createdAt;

  @override
  int get hashCode => Object.hash(
    id,
    name,
    title,
    persona,
    systemPrompt,
    Object.hashAll(skills),
    settings,
    createdAt,
  );

  static bool _sameList(List<String> a, List<String> b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }
}
