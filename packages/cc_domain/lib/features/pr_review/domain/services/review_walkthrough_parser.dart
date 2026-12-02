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

  final lines = markdown.replaceAll('\r\n', '\n').split('\n');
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
