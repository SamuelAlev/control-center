/// Extracts the concise first-line headline of a review finding, stripped of
/// markdown heading, list, emphasis, and inline-code syntax so rows stay
/// scannable.
String reviewFindingHeadline(String content) {
  for (final rawLine in content.split('\n')) {
    final line = _normalizeHeadline(rawLine);
    if (line.isNotEmpty) {
      return line;
    }
  }
  return '';
}

/// Removes a leading line from [content] when it duplicates [headline] and
/// additional body content follows it.
///
/// For single-line findings (where stripping the first line would leave no
/// explanation), returns [content] unchanged so the expanded view still reads
/// completely.
String reviewFindingBodyWithoutHeadline(String content, String headline) {
  final target = _normalizeHeadline(headline);
  if (target.isEmpty) {
    return content;
  }
  final lines = content.split('\n');
  var firstIdx = -1;
  for (var i = 0; i < lines.length; i++) {
    if (_normalizeHeadline(lines[i]).isNotEmpty) {
      firstIdx = i;
      break;
    }
  }
  if (firstIdx < 0 || _normalizeHeadline(lines[firstIdx]) != target) {
    return content;
  }
  var restStart = firstIdx + 1;
  while (restStart < lines.length && lines[restStart].trim().isEmpty) {
    restStart++;
  }
  if (restStart >= lines.length) {
    return content;
  }
  return lines.sublist(restStart).join('\n');
}

String _normalizeHeadline(String rawLine) => rawLine
    .replaceAll(RegExp(r'^\s*#{1,6}\s*'), '')
    .replaceAll(RegExp(r'^\s*[-*+]\s+'), '')
    .replaceAll(RegExp(r'[*_`]'), '')
    .trim();
