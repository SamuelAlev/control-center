part of 'dispatch_session.dart';

String _stripFrontmatter(String md) =>
    MarkdownFrontmatter.parse(md).body.trim();

/// Slash commands, skill bodies and effort: what a harness run resolves
/// from the person's message and its actor before its loop starts.
extension _DispatchSessionCommands on DispatchSession {
  String _spliceUserText(String? replacement) {
    if (replacement == null) {
      return prompt;
    }
    final raw = userText;
    if (raw == null || raw.isEmpty) {
      return replacement;
    }
    if (!prompt.endsWith(raw)) {
      return prompt == raw ? replacement : prompt;
    }
    return prompt.substring(0, prompt.length - raw.length) + replacement;
  }

  Future<
    ({
      Mode? mode,
      String? userTextOverride,
      int? maxTurns,
      String? directive,
      String? notice,
    })
  >
  _applySlashCommand(ParsedSlashCommand cmd) async {
    final name = cmd.command!;
    final String? body = cmd.args.isEmpty ? null : cmd.args;
    switch (name) {
      // A child conversation always works in Agent mode (its run carries
      // the child's brief): `/plan` there is plain text.
      case 'plan' when actor.task == null:
        return (
          mode: Mode.plan,
          userTextOverride: body,
          maxTurns: null,
          directive: null,
          notice: 'plan mode',
        );
      default:
        final command = await _loadUserCommand(name);
        if (command != null) {
          return (
            mode: null,
            userTextOverride: command.render(cmd.args),
            maxTurns: null,
            directive: null,
            notice: 'command: $name',
          );
        }
        final skillName = skillNameFor(name);
        final skill = skillName == null
            ? null
            : await _loadSkillBody(skillName);
        if (skill != null) {
          return (
            mode: null,
            userTextOverride: body ?? 'Apply the "$skillName" skill.',
            maxTurns: null,
            directive:
                'The user invoked the "$skillName" skill. Follow these '
                'instructions:\n\n$skill',
            notice: 'skill: $skillName',
          );
        }
        return (
          mode: null,
          userTextOverride: null,
          maxTurns: null,
          directive: null,
          notice: null,
        );
    }
  }

  Future<HarnessCommandInfo?> _loadUserCommand(String name) async {
    try {
      final commands = await const HarnessCommandScanner().scan([
        agentDirHostPath,
      ]);
      for (final command in commands) {
        if (command.name == name.toLowerCase()) {
          return command;
        }
      }
    } on Object catch (e) {
      CcInfraLog.warning('Failed to scan slash commands: $e');
    }
    return null;
  }

  Future<String?> _loadSkillBody(String name) async {
    try {
      final checkouts = await _skillCheckouts();
      final picks = SkillSelection(actor.skills).picks(checkouts);
      final catalog = _repoProjector?.catalog;
      if (catalog != null) {
        // A bare name that two repos ship must not fall through to the
        // overlay scan: both copies are linked there, and the scanner keeps
        // whichever it sees first.
        if (await catalog.isAmbiguous(name)) {
          CcInfraLog.warning(
            'DispatchSession: skill "$name" is shipped by more than one '
            'repo; invoke it as <repo>:$name',
          );
          return null;
        }
        final entry = await catalog.resolve(name);
        if (entry != null &&
            (picks == null ||
                picks.any(
                  (pick) =>
                      pick.slug == entry.slug &&
                      pick.base != null &&
                      p.isWithin(pick.base!, entry.dir),
                ))) {
          return _stripFrontmatter(await File(entry.path).readAsString());
        }
      }
      final skills = await HarnessSkillScanner(only: picks).scan([
        agentDirHostPath,
        ...checkouts.values,
      ], permittedLinkRoots: _permittedLinkRoots());
      for (final s in skills) {
        if (s.name == name) {
          return _stripFrontmatter(await File(s.path).readAsString());
        }
      }
    } on Object catch (e) {
      CcInfraLog.warning('DispatchSession: skill load failed: $e');
    }
    return null;
  }

  ReasoningEffort? _resolveHarnessEffort(ModelInfo? info, {String? override}) {
    final requested =
        ReasoningEffort.fromId(override ?? effortLevel) ??
        ReasoningEffort.medium;
    if (info == null) {
      return requested;
    }
    final thinking = info.thinking;
    if (thinking == null) {
      return null;
    }
    return thinking.resolve(requested);
  }
}
