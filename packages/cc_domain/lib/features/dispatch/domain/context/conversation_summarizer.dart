import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';

/// Input to a conversation summarizer: the span of messages to fold, plus the
/// prior anchored summary to update (preserve still-true, drop stale, merge new).
class CompactionInput {
  /// Creates a [CompactionInput].
  const CompactionInput({
    required this.messages,
    this.previousSummary,
    this.selfAgentName = 'assistant',
  });

  /// The messages (ascending) being compacted.
  final List<Message> messages;

  /// The prior anchored summary text, if this conversation was compacted before.
  final String? previousSummary;

  /// Display name used to label the agent's turns in the rendered history.
  final String selfAgentName;
}

/// Produces an anchored summary that stands in for a span of older messages.
///
/// Implementations may call an LLM (true abstraction + merge) or fall back to a
/// deterministic structural digest. Either way the result REPLACES the lossy
/// 120-char-excerpt compactor: tool noise and reasoning are dropped (the
/// reclaim), while user requests and agent decisions are preserved.
abstract interface class ConversationSummarizerPort {
  /// Returns the anchored summary text for [input].
  Future<String> summarize(CompactionInput input);
}

String _agentAnswerText(Message m) {
  final segments = m.transcript;
  if (segments.isEmpty) {
    return m.content.trim();
  }
  final parts = <String>[];
  for (final s in segments) {
    if (s is TextSegment && s.text.trim().isNotEmpty) {
      parts.add(s.text.trim());
    }
  }
  return parts.isEmpty ? m.content.trim() : parts.join('\n\n');
}

List<String> _toolActions(Message m) {
  final names = <String>[];
  for (final s in m.transcript) {
    if (s is ToolSegment) {
      final name = s.toolName;
      if (!names.contains(name)) {
        names.add(name);
      }
    }
  }
  // Cap the trail so it stays a summary, not a log.
  return names.take(12).toList();
}

/// A deterministic, LLM-free summarizer. It cannot truly abstract or merge, so
/// it carries the prior summary forward unchanged and appends a structured
/// digest of the newly-compacted turns (user requests + agent answers + a thin
/// action trail). Reclaim comes from dropping reasoning and fat tool outputs.
///
/// This is the default backend so compaction works out of the box; wire a
/// [ConversationSummarizerPort] backed by an LLM (or vision frames) to upgrade
/// to true anchored summaries.
class StructuralConversationSummarizer implements ConversationSummarizerPort {
  /// Creates a [StructuralConversationSummarizer].
  const StructuralConversationSummarizer();

  static final RegExp _whitespace = RegExp(r'\s+');

  @override
  Future<String> summarize(CompactionInput input) async {
    final buf = StringBuffer('## Conversation summary (compacted)\n');

    final prev = input.previousSummary?.trim();
    if (prev != null && prev.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('### Established context')
        ..writeln(_stripHeading(prev));
    }

    buf
      ..writeln()
      ..writeln('### Newly compacted');
    for (final m in input.messages) {
      if (m.isUser) {
        buf.writeln('- **User:** ${_oneLine(m.content)}');
      } else if (m.isAgentTurn) {
        final answer = _agentAnswerText(m);
        if (answer.isNotEmpty) {
          buf.writeln('- **${input.selfAgentName}:** ${_oneLine(answer)}');
        }
        final actions = _toolActions(m);
        if (actions.isNotEmpty) {
          buf.writeln('  - actions: ${actions.join(', ')}');
        }
      } else if (m.content.trim().isNotEmpty && !m.isCompaction) {
        buf.writeln('- ${_oneLine(m.content)}');
      }
    }
    return buf.toString().trimRight();
  }

  String _oneLine(String text) {
    final collapsed = text.trim().replaceAll(_whitespace, ' ');
    const cap = 600;
    if (collapsed.length <= cap) {
      return collapsed;
    }
    return '${collapsed.substring(0, cap)}…';
  }

  String _stripHeading(String summary) {
    // Drop a leading "## ..." heading so nested summaries don't stack headings.
    final lines = summary.split('\n');
    if (lines.isNotEmpty && lines.first.trimLeft().startsWith('## ')) {
      return lines.skip(1).join('\n').trim();
    }
    return summary;
  }
}
