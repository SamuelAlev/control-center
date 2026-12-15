import 'package:cc_domain/features/pr_review/domain/value_objects/review_walkthrough_summary.dart';

/// Parses the consolidator's markdown walkthrough into a structured
/// [ReviewWalkthroughSummary] so the Review Hub header and living GitHub
/// summary share typed headline, per-area narratives, and cross-cutting risks.
///
/// Best-effort: returns null when [markdown] is empty or carries no recognizable
/// prose, letting callers fall back to raw markdown.
ReviewWalkthroughSummary? parseReviewWalkthrough(
  String? markdown, {
  String? headSha,
}) {
  if (markdown == null || markdown.trim().isEmpty) {
    return null;
  }

  final lines = reviewWalkthroughBody(markdown).split('\n');
  var inFence = false;
  String? headline;
  String? currentHeading;
  final currentLines = <String>[];
  final areas = <ReviewWalkthroughArea>[];
  final riskNotes = <String>[];

  void flushSection() {
    final heading = currentHeading?.trim();
    if (heading == null || heading.isEmpty) {
      currentLines.clear();
      return;
    }
    final bullets = _extractBullets(currentLines);
    final lower = heading.toLowerCase();
    if (_isRiskHeading(lower)) {
      riskNotes.addAll(bullets);
    } else if (!_isDiagramHeading(lower)) {
      final files = _extractFiles(currentLines);
      if (bullets.isNotEmpty || files.isNotEmpty) {
        areas.add(
          ReviewWalkthroughArea(
            cohortKey: _slugifyHeading(heading),
            title: heading,
            bullets: bullets,
            files: files,
          ),
        );
      }
    }
    currentLines.clear();
  }

  final introLines = <String>[];
  for (final raw in lines) {
    final trimmed = raw.trim();
    if (trimmed.startsWith('```')) {
      inFence = !inFence;
      continue;
    }
    if (inFence) {
      continue;
    }
    final h1 = RegExp(r'^#\s+(.+)$').firstMatch(trimmed);
    if (h1 != null && currentHeading == null && introLines.isEmpty) {
      // Skip top-level report title like `# Review: PR #123` when scanning for
      // the one-line narrative headline.
      final title = h1.group(1)!.trim();
      if (!title.toLowerCase().startsWith('review:') &&
          !title.toLowerCase().startsWith('walkthrough')) {
        headline ??= _stripBold(title);
      }
      continue;
    }
    final sub = RegExp(r'^#{2,3}\s+(.+)$').firstMatch(trimmed);
    if (sub != null) {
      flushSection();
      currentHeading = _stripBold(sub.group(1)!.trim());
      continue;
    }
    if (currentHeading == null) {
      if (trimmed.isNotEmpty) {
        introLines.add(trimmed);
      }
    } else {
      currentLines.add(raw);
    }
  }
  flushSection();

  if (introLines.isNotEmpty) {
    headline ??= _stripBold(introLines.first);
  }
  headline ??= areas.isNotEmpty ? areas.first.title : '';

  if (headline.isEmpty && areas.isEmpty && riskNotes.isEmpty) {
    return null;
  }

  return ReviewWalkthroughSummary(
    headline: headline,
    areas: areas,
    riskNotes: riskNotes,
    headSha: headSha,
  );
}

/// The walkthrough inside a lead reviewer's reply, without the chat around it.
///
/// A reply is the whole turn: progress notes, "here is the same text", a
/// rule, and then the walkthrough. Read from the top, the first progress note
/// becomes the review's headline. When a rule (`---`) comes before the first
/// heading and something follows it, the walkthrough is what follows. When
/// the first heading is a document title (`# …`) with prose above it, the
/// walkthrough starts at that title.
///
/// Either way, an opening paragraph that ends in a colon with something after
/// it ("The walkthrough is published. Here it is:") introduces the
/// walkthrough and is not part of it.
String reviewWalkthroughBody(String markdown) =>
    _withoutLeadIn(_walkthroughStart(markdown));

/// [body] without the opening paragraphs that only introduce what follows.
String _withoutLeadIn(String body) {
  var rest = body.trim();
  while (true) {
    final end = rest.indexOf(RegExp(r'\n[ \t]*\n'));
    if (end < 0) {
      return rest;
    }
    final first = rest.substring(0, end).trim();
    final opensBlock = RegExp(r'^(#|```|[-*+]\s|\d+\.\s|\||>)').hasMatch(first);
    if (opensBlock || !first.endsWith(':')) {
      return rest;
    }
    rest = rest.substring(end).trim();
  }
}

String _walkthroughStart(String markdown) {
  final lines = markdown.replaceAll('\r\n', '\n').split('\n');
  var inFence = false;
  for (var i = 0; i < lines.length; i++) {
    final trimmed = lines[i].trim();
    if (trimmed.startsWith('```')) {
      inFence = !inFence;
      continue;
    }
    if (inFence) {
      continue;
    }
    if (RegExp(r'^#\s').hasMatch(trimmed)) {
      // A document title after some prose: the prose was the turn's chat
      // ("checking one last point, then I'll publish") and the report starts
      // here. A lower heading does not say that: a walkthrough may open with
      // its one-line summary and go straight to `## Area`.
      final hasPreamble = lines.sublist(0, i).any((l) => l.trim().isNotEmpty);
      if (hasPreamble) {
        return lines.sublist(i).join('\n').trim();
      }
      break;
    }
    if (trimmed.startsWith('#')) {
      break;
    }
    if (RegExp(r'^(-{3,}|\*{3,}|_{3,})$').hasMatch(trimmed)) {
      final rest = lines.sublist(i + 1).join('\n').trim();
      final hasPreamble = lines.sublist(0, i).any((l) => l.trim().isNotEmpty);
      if (rest.isNotEmpty && hasPreamble) {
        return rest;
      }
      break;
    }
  }
  return lines.join('\n').trim();
}

bool _isRiskHeading(String lower) =>
    lower.contains('risk') ||
    lower.contains('concern') ||
    lower.contains('caveat') ||
    lower.contains('warning');

bool _isDiagramHeading(String lower) =>
    lower.contains('how the pieces talk') || lower.contains('sequence diagram');

List<String> _extractBullets(List<String> lines) {
  final out = <String>[];
  final para = <String>[];

  void flushPara() {
    if (para.isEmpty) {
      return;
    }
    final joined = para.join(' ').trim();
    if (joined.isNotEmpty) {
      out.add(joined);
    }
    para.clear();
  }

  for (final raw in lines) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      flushPara();
      continue;
    }
    final bullet = RegExp(r'^(?:[-*]|\d+\.)\s+(.+)$').firstMatch(trimmed);
    if (bullet != null) {
      flushPara();
      final text = bullet.group(1)!.trim();
      if (text.isNotEmpty) {
        out.add(text);
      }
    } else {
      para.add(trimmed);
    }
  }
  flushPara();
  return out;
}

List<String> _extractFiles(List<String> lines) {
  final joined = lines.join('\n');
  final found = <String>{};
  final backticked = RegExp(r'`([A-Za-z0-9_./-]+\.[A-Za-z0-9]+)`');
  for (final m in backticked.allMatches(joined)) {
    final candidate = m.group(1)!;
    if (candidate.contains('/')) {
      found.add(candidate);
    }
  }
  return found.toList(growable: false);
}

String _slugifyHeading(String heading) {
  final slug = heading
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  return slug.isEmpty ? 'area' : slug;
}

String _stripBold(String text) {
  var s = text.trim();
  if (s.startsWith('**') && s.endsWith('**') && s.length > 4) {
    s = s.substring(2, s.length - 2).trim();
  }
  return s;
}
