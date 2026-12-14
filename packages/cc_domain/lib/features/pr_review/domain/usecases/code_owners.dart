/// Where GitHub looks for a CODEOWNERS file, in the order it looks. The first
/// one that exists is the only one used.
const List<String> kGitHubCodeOwnersPaths = [
  '.github/CODEOWNERS',
  'CODEOWNERS',
  'docs/CODEOWNERS',
];

/// One CODEOWNERS line: a path pattern and the owners it names.
class CodeOwnersRule {
  CodeOwnersRule._(this.pattern, this.owners, this._matcher);

  /// The pattern as written in the file.
  final String pattern;

  /// Owners as written, without the leading `@` and lower-cased: a login
  /// (`octocat`), a team (`org/team`) or an email address. Empty when the line
  /// names none, which leaves the files it matches unowned.
  final Set<String> owners;

  final RegExp _matcher;

  /// Whether this rule's pattern matches the repo-relative [path].
  bool matches(String path) => _matcher.hasMatch(path);
}

/// A parsed GitHub CODEOWNERS file.
///
/// Follows GitHub's rules: the LAST matching pattern decides a file's owners,
/// a pattern without owners un-owns what it matches, patterns are
/// case-sensitive, and a line GitHub cannot use (`!` negation, `[ ]` ranges,
/// an empty pattern) is skipped.
class CodeOwners {
  CodeOwners._(this.rules);

  /// Parses the text of a CODEOWNERS file. Never throws: an unusable line is
  /// skipped, the way GitHub skips it.
  factory CodeOwners.parse(String content) {
    final rules = <CodeOwnersRule>[];
    for (final rawLine in content.split('\n')) {
      final tokens = _tokens(rawLine);
      if (tokens.isEmpty) {
        continue;
      }
      final pattern = tokens.first;
      final matcher = _patternToRegExp(pattern);
      if (matcher == null) {
        continue;
      }
      rules.add(
        CodeOwnersRule._(pattern, {
          for (final owner in tokens.skip(1))
            (owner.startsWith('@') ? owner.substring(1) : owner).toLowerCase(),
        }, matcher),
      );
    }
    return CodeOwners._(List.unmodifiable(rules));
  }

  /// The usable rules, in file order.
  final List<CodeOwnersRule> rules;

  /// The owners of the repo-relative [path]: those of the last rule that
  /// matches it. Empty when no rule matches or the deciding rule names none.
  Set<String> ownersOf(String path) {
    for (var i = rules.length - 1; i >= 0; i--) {
      if (rules[i].matches(path)) {
        return rules[i].owners;
      }
    }
    return const {};
  }

  /// Whom the forge requests a review from for a pull request that changes
  /// [paths]: every owner of a changed file, as lower-case logins and team
  /// slugs in the order the files name them.
  ///
  /// The author is never asked to review their own pull request. A team
  /// counts only when it belongs to [organization], the repository's owner
  /// (another organization's team cannot own code here), and an owner given
  /// as an email address is left out: the login behind it is not known here.
  ({Set<String> logins, Set<String> teamSlugs}) requestedFor(
    Iterable<String> paths, {
    required String organization,
    required String authorLogin,
  }) {
    final org = organization.toLowerCase();
    final author = authorLogin.toLowerCase();
    final logins = <String>{};
    final teamSlugs = <String>{};
    for (final path in paths) {
      for (final owner in ownersOf(path)) {
        if (owner.contains('@')) {
          continue;
        }
        final slash = owner.indexOf('/');
        if (slash < 0) {
          if (owner.isNotEmpty && owner != author) {
            logins.add(owner);
          }
        } else if (owner.substring(0, slash) == org &&
            slash + 1 < owner.length) {
          teamSlugs.add(owner.substring(slash + 1));
        }
      }
    }
    return (logins: logins, teamSlugs: teamSlugs);
  }

  /// Whether [viewerLogin] owns [path], named directly or through one of
  /// their teams. [viewerTeamsByOrg] maps a lower-case org login to the
  /// lower-case team slugs the viewer belongs to. An owner given as an email
  /// address is never matched: the address behind a login is not known here.
  bool isOwnedBy(
    String path, {
    required String viewerLogin,
    Map<String, Set<String>> viewerTeamsByOrg = const {},
  }) {
    final me = viewerLogin.toLowerCase();
    if (me.isEmpty) {
      return false;
    }
    for (final owner in ownersOf(path)) {
      final slash = owner.indexOf('/');
      if (slash < 0) {
        if (owner == me) {
          return true;
        }
        continue;
      }
      final teams = viewerTeamsByOrg[owner.substring(0, slash)];
      if (teams != null && teams.contains(owner.substring(slash + 1))) {
        return true;
      }
    }
    return false;
  }
}

/// Splits a line on whitespace, dropping a `#` comment. A backslash keeps the
/// next character (so `\ ` is a space inside a pattern) and stays in the token
/// for the pattern compiler to unescape.
List<String> _tokens(String line) {
  final tokens = <String>[];
  final current = StringBuffer();
  void flush() {
    if (current.isNotEmpty) {
      tokens.add(current.toString());
      current.clear();
    }
  }

  for (var i = 0; i < line.length; i++) {
    final ch = line[i];
    if (ch == r'\' && i + 1 < line.length) {
      current
        ..write(ch)
        ..write(line[i + 1]);
      i++;
    } else if (ch == '#') {
      break;
    } else if (ch == ' ' || ch == '\t' || ch == '\r') {
      flush();
    } else {
      current.write(ch);
    }
  }
  flush();
  return tokens;
}

/// Compiles a CODEOWNERS pattern to a whole-path matcher, or null for a
/// pattern GitHub does not support.
RegExp? _patternToRegExp(String pattern) {
  if (pattern.isEmpty ||
      pattern == '/' ||
      pattern.startsWith('!') ||
      pattern.contains('[') ||
      pattern.contains('***')) {
    return null;
  }
  var segments = pattern.split('/');
  if (segments.first.isEmpty) {
    // A leading slash anchors the pattern at the repository root.
    segments = segments.sublist(1);
  } else if (segments.length == 1 ||
      (segments.length == 2 && segments[1].isEmpty)) {
    // A bare name (`*.js`, `docs/`) matches at any depth.
    if (segments.first != '**') {
      segments = ['**', ...segments];
    }
  }
  if (segments.length > 1 && segments.last.isEmpty) {
    // A trailing slash owns everything under the directory.
    segments[segments.length - 1] = '**';
  }

  final last = segments.length - 1;
  final out = StringBuffer('^');
  var needSlash = false;
  for (var i = 0; i < segments.length; i++) {
    final segment = segments[i];
    if (segment == '**') {
      if (i == 0 && i == last) {
        out.write('.+');
      } else if (i == 0) {
        out.write('(?:.+/)?');
        needSlash = false;
      } else if (i == last) {
        out.write('/.*');
      } else {
        out.write('(?:/.+)?');
        needSlash = true;
      }
      continue;
    }
    if (needSlash) {
      out.write('/');
    }
    if (segment == '*') {
      out.write('[^/]+');
    } else {
      var escaped = false;
      for (var c = 0; c < segment.length; c++) {
        final ch = segment[c];
        if (escaped) {
          escaped = false;
          out.write(RegExp.escape(ch));
        } else if (ch == r'\') {
          escaped = true;
        } else if (ch == '*') {
          out.write('[^/]*');
        } else if (ch == '?') {
          out.write('[^/]');
        } else {
          out.write(RegExp.escape(ch));
        }
      }
      if (i == last) {
        // No trailing slash: the name may be a directory, which owns its
        // contents too.
        out.write('(?:/.*)?');
      }
    }
    needSlash = true;
  }
  out.write(r'$');
  return RegExp(out.toString());
}
