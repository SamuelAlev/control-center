import 'package:cc_domain/core/domain/value_objects/message_attachment.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/script_call_site.dart';
import 'package:collection/collection.dart';

/// Terminal status of a [ToolSegment].
enum ToolSegmentStatus {
  /// The tool is currently executing (no result yet).
  running,

  /// The tool completed successfully.
  ok,

  /// The tool returned an error.
  error,

  /// The run ended (killed / crashed) before the tool produced a result.
  interrupted,
}

ToolSegmentStatus _statusFromString(String? raw) {
  switch (raw) {
    case 'ok':
      return ToolSegmentStatus.ok;
    case 'error':
      return ToolSegmentStatus.error;
    case 'interrupted':
      return ToolSegmentStatus.interrupted;
    case 'running':
    default:
      return ToolSegmentStatus.running;
  }
}

String _statusToString(ToolSegmentStatus s) => switch (s) {
  ToolSegmentStatus.running => 'running',
  ToolSegmentStatus.ok => 'ok',
  ToolSegmentStatus.error => 'error',
  ToolSegmentStatus.interrupted => 'interrupted',
};

/// How an agent turn ended. Persisted as `metadata['outcome']`.
enum TurnOutcome {
  /// The agent finished normally (a `DoneEvent` was observed).
  completed,

  /// The run errored out before finishing.
  failed,

  /// The run ended (killed / crashed) without a `DoneEvent`.
  interrupted,

  /// The loop hit its turn ceiling (`LoopDoneReason.maxTurns`): the process
  /// exited cleanly but the task was left unfinished mid-flight. Distinct from
  /// [completed] so a space can say "stopped at the turn limit" instead of
  /// looking like the agent chose to stop.
  maxTurns,
}

/// Parses a [TurnOutcome] from its persisted string, or null when absent.
TurnOutcome? turnOutcomeFromString(String? raw) {
  switch (raw) {
    case 'completed':
      return TurnOutcome.completed;
    case 'failed':
      return TurnOutcome.failed;
    case 'interrupted':
      return TurnOutcome.interrupted;
    case 'max_turns':
      return TurnOutcome.maxTurns;
    default:
      return null;
  }
}

/// Serializes a [TurnOutcome] to its persisted string.
String turnOutcomeToString(TurnOutcome o) => switch (o) {
  TurnOutcome.completed => 'completed',
  TurnOutcome.failed => 'failed',
  TurnOutcome.interrupted => 'interrupted',
  TurnOutcome.maxTurns => 'max_turns',
};

/// A single ordered entry in an agent turn's transcript.
///
/// Segments are appended in the exact chronological order events arrive, so a
/// transcript faithfully interleaves reasoning, tool calls and text the way a
/// Codex-style UI renders them. Stored one row per segment ([toJson], keyed by
/// position), carried on a message as `Message.metadata['segments']` (a JSON
/// list discriminated by the `type` field) and streamed live via
/// `TranscriptUpdate`.
sealed class TranscriptSegment {
  /// Creates a [TranscriptSegment].
  const TranscriptSegment({required this.startedAt, this.durationMs});

  /// When the segment was first observed.
  final DateTime startedAt;

  /// Wall-clock duration of the segment in milliseconds. Null while open.
  final int? durationMs;

  /// Encodes the segment to JSON (discriminated by `type`).
  Map<String, dynamic> toJson();

  /// Decodes a segment from JSON, dispatching on the `type` discriminator.
  static TranscriptSegment fromJson(Map<String, dynamic> json) {
    final startedAt = DateTime.fromMillisecondsSinceEpoch(
      (json['ts'] as num?)?.toInt() ?? 0,
    );
    final durationMs = (json['durationMs'] as num?)?.toInt();
    switch (json['type'] as String?) {
      case 'tool':
        final prunedAtRaw = (json['prunedAt'] as num?)?.toInt();
        return ToolSegment(
          toolName: json['toolName'] as String? ?? 'tool',
          toolCallId: json['toolCallId'] as String? ?? '',
          inputs: (json['inputs'] as Map?)?.cast<String, dynamic>(),
          outputs: json['outputs'] as String? ?? '',
          status: _statusFromString(json['status'] as String?),
          startedAt: startedAt,
          durationMs: durationMs,
          prunedAt: prunedAtRaw == null
              ? null
              : DateTime.fromMillisecondsSinceEpoch(prunedAtRaw),
          images: [
            for (final raw in (json['images'] as List?) ?? const [])
              if (raw is Map)
                ?ToolImageRef.fromJson(raw.cast<String, dynamic>()),
          ],
          attachments: MessageAttachment.attachmentsFromMetadata(json),
          parentToolCallId: json['parentToolCallId'] as String?,
          callSite: ScriptCallSite.tryParse(json['callSite']),
          outcome: json['outcome'] as String?,
          progress: json['progress'] as String? ?? '',
        );
      case 'text':
        return TextSegment(
          text: json['text'] as String? ?? '',
          startedAt: startedAt,
          durationMs: durationMs,
        );
      case 'error':
        return ErrorSegment(
          message: json['message'] as String? ?? '',
          code: json['code'] as String?,
          source: json['source'] as String?,
          startedAt: startedAt,
          durationMs: durationMs,
        );
      case 'violation':
        return ViolationSegment(
          message: json['message'] as String? ?? '',
          action: json['action'] as String?,
          target: json['target'] as String?,
          startedAt: startedAt,
          durationMs: durationMs,
        );
      case 'reasoning':
      default:
        return ReasoningSegment(
          text: json['text'] as String? ?? '',
          startedAt: startedAt,
          durationMs: durationMs,
        );
    }
  }
}

/// Free-form reasoning prose from the agent ("extended thinking").
class ReasoningSegment extends TranscriptSegment {
  /// Creates a [ReasoningSegment].
  const ReasoningSegment({
    required this.text,
    required super.startedAt,
    super.durationMs,
  });

  /// The reasoning markdown.
  final String text;

  /// Returns a copy with selected fields overridden.
  ReasoningSegment copyWith({String? text, int? durationMs}) =>
      ReasoningSegment(
        text: text ?? this.text,
        startedAt: startedAt,
        durationMs: durationMs ?? this.durationMs,
      );

  @override
  Map<String, dynamic> toJson() => {
    'type': 'reasoning',
    'ts': startedAt.millisecondsSinceEpoch,
    if (text.isNotEmpty) 'text': text,
    if (durationMs != null) 'durationMs': durationMs,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReasoningSegment &&
          text == other.text &&
          startedAt == other.startedAt &&
          durationMs == other.durationMs;

  @override
  int get hashCode => Object.hash(text, startedAt, durationMs);
}

/// Visible answer text from the agent.
class TextSegment extends TranscriptSegment {
  /// Creates a [TextSegment].
  const TextSegment({
    required this.text,
    required super.startedAt,
    super.durationMs,
  });

  /// The answer markdown.
  final String text;

  /// Returns a copy with selected fields overridden.
  TextSegment copyWith({String? text, int? durationMs}) => TextSegment(
    text: text ?? this.text,
    startedAt: startedAt,
    durationMs: durationMs ?? this.durationMs,
  );

  @override
  Map<String, dynamic> toJson() => {
    'type': 'text',
    'ts': startedAt.millisecondsSinceEpoch,
    if (text.isNotEmpty) 'text': text,
    if (durationMs != null) 'durationMs': durationMs,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TextSegment &&
          text == other.text &&
          startedAt == other.startedAt &&
          durationMs == other.durationMs;

  @override
  int get hashCode => Object.hash(text, startedAt, durationMs);
}

/// A tool / MCP invocation, with its result merged into the same segment.
class ToolSegment extends TranscriptSegment {
  /// Creates a [ToolSegment].
  const ToolSegment({
    required this.toolName,
    required this.toolCallId,
    this.inputs,
    this.outputs = '',
    this.status = ToolSegmentStatus.running,
    required super.startedAt,
    super.durationMs,
    this.prunedAt,
    this.images = const [],
    this.attachments = const [],
    this.parentToolCallId,
    this.callSite,
    this.outcome,
    this.progress = '',
  });

  /// Name of the tool (e.g. `Read`, `Edit`, `mcp__cc__create_ticket`).
  final String toolName;

  /// Id pairing the call with its result. May be `''` when the producer
  /// supplied none.
  final String toolCallId;

  /// Parsed JSON tool arguments (e.g. `{file_path, old_string, new_string}`).
  final Map<String, dynamic>? inputs;

  /// Stringified tool output (accumulates partials; final result replaces it).
  final String outputs;

  /// Lifecycle status.
  final ToolSegmentStatus status;

  /// When this tool's output was pruned/elided to reclaim context, or null if
  /// it still carries its full result. When set, [outputs] has been replaced by
  /// a short marker (see the context-pruning utilities) — the segment is kept
  /// so the call/result pairing and the transcript order stay intact, but the
  /// fat body no longer consumes context.
  final DateTime? prunedAt;

  /// Images this tool returned alongside [outputs] — a `browser_use` /
  /// `computer_use` / `mobile_use` / `ios_use` screenshot, a rendered chart,
  /// or a visual diff.
  ///
  /// Stored as blob REFERENCES, never inline bytes: the model already received
  /// the image, and putting its base64 in the transcript would drag megabytes
  /// through every message query and into the FTS index for content no search
  /// ever matches. The reference resolves through the host's blob endpoint.
  ///
  /// Empty for the overwhelming majority of tool calls, so it serializes only
  /// when non-empty and costs an existing transcript nothing.
  final List<ToolImageRef> images;

  /// Original media files read by the tool, stored in the workspace blob store.
  final List<MessageAttachment> attachments;

  /// The `repl` call whose script made this call, or null for a call the
  /// model made directly.
  ///
  /// A nested segment is folded under its parent when a transcript is shown,
  /// so a script's tool calls render as child rows of the `repl` row with the
  /// same renderer a direct call gets. Like [toolCallId] it never changes
  /// after the call starts, so [copyWith] carries it unchanged.
  final String? parentToolCallId;

  /// Where in the parent's script this call was made, or null when the
  /// runner reported no position (and always for a direct call). Meaningful
  /// only on a nested segment ([parentToolCallId] set).
  ///
  /// A display hint from an untrusted process (the runner executes
  /// model-written code): it places the row in the script's structure and
  /// nothing that decides reads it. Like [parentToolCallId] it never changes
  /// after the call starts, so [copyWith] carries it unchanged.
  final ScriptCallSite? callSite;

  /// How the call ended when that is finer than [status] says, as the
  /// result's short lower-snake word: `denied`, `cancelled` or `timed_out`
  /// from the gate, or a script's execution status on a `repl` call. Null
  /// when the producer said nothing finer (and always for an external
  /// adapter's transcript).
  ///
  /// What a client reads to tell a refusal from a failure, instead of
  /// parsing [outputs].
  final String? outcome;

  /// What the running call last said it is doing ("Pushing feature (2 of
  /// 8)"), or `''`. Only a running call has one: the folder clears it when
  /// the call ends or is interrupted.
  final String progress;

  /// Whether this call was made from a code mode script.
  bool get isNested => parentToolCallId != null;

  /// Whether this tool's output has been pruned/elided.
  bool get isPruned => prunedAt != null;

  /// Whether the tool errored.
  bool get isError => status == ToolSegmentStatus.error;

  /// Returns a copy with selected fields overridden.
  ToolSegment copyWith({
    String? toolName,
    Map<String, dynamic>? inputs,
    String? outputs,
    ToolSegmentStatus? status,
    int? durationMs,
    DateTime? prunedAt,
    List<ToolImageRef>? images,
    List<MessageAttachment>? attachments,
    String? outcome,
    String? progress,
  }) => ToolSegment(
    toolName: toolName ?? this.toolName,
    toolCallId: toolCallId,
    inputs: inputs ?? this.inputs,
    outputs: outputs ?? this.outputs,
    status: status ?? this.status,
    startedAt: startedAt,
    durationMs: durationMs ?? this.durationMs,
    prunedAt: prunedAt ?? this.prunedAt,
    images: images ?? this.images,
    attachments: attachments ?? this.attachments,
    parentToolCallId: parentToolCallId,
    callSite: callSite,
    outcome: outcome ?? this.outcome,
    progress: progress ?? this.progress,
  );

  @override
  Map<String, dynamic> toJson() => {
    'type': 'tool',
    'ts': startedAt.millisecondsSinceEpoch,
    'toolName': toolName,
    if (toolCallId.isNotEmpty) 'toolCallId': toolCallId,
    if (inputs != null) 'inputs': inputs,
    if (outputs.isNotEmpty) 'outputs': outputs,
    'status': _statusToString(status),
    if (durationMs != null) 'durationMs': durationMs,
    if (prunedAt != null) 'prunedAt': prunedAt!.millisecondsSinceEpoch,
    if (images.isNotEmpty) 'images': [for (final i in images) i.toJson()],
    if (attachments.isNotEmpty)
      'attachments': [
        for (final attachment in attachments) attachment.toJson(),
      ],
    'parentToolCallId': ?parentToolCallId,
    'callSite': ?callSite?.toJson(),
    'outcome': ?outcome,
    if (progress.isNotEmpty) 'progress': progress,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ToolSegment &&
          toolName == other.toolName &&
          toolCallId == other.toolCallId &&
          const DeepCollectionEquality().equals(inputs, other.inputs) &&
          outputs == other.outputs &&
          status == other.status &&
          startedAt == other.startedAt &&
          durationMs == other.durationMs &&
          prunedAt == other.prunedAt &&
          const DeepCollectionEquality().equals(images, other.images) &&
          const DeepCollectionEquality().equals(
            attachments,
            other.attachments,
          ) &&
          parentToolCallId == other.parentToolCallId &&
          callSite == other.callSite &&
          outcome == other.outcome &&
          progress == other.progress;

  @override
  int get hashCode => Object.hash(
    toolName,
    toolCallId,
    const DeepCollectionEquality().hash(inputs),
    outputs,
    status,
    startedAt,
    durationMs,
    prunedAt,
    const DeepCollectionEquality().hash(images),
    const DeepCollectionEquality().hash(attachments),
    parentToolCallId,
    callSite,
    outcome,
    progress,
  );
}

/// A reference to one image a tool returned, resolved through the host's blob
/// endpoint rather than carried inline.
class ToolImageRef {
  /// Creates a [ToolImageRef].
  const ToolImageRef({
    required this.ref,
    this.mediaType = 'image/png',
    this.bytes,
    this.width,
    this.height,
  });

  /// Parses one entry produced by [toJson]. Returns null for a malformed entry
  /// so one bad image cannot cost the whole transcript segment.
  static ToolImageRef? fromJson(Map<String, dynamic> json) {
    final ref = json['ref'];
    if (ref is! String || ref.isEmpty) {
      return null;
    }
    int? size(Object? raw) => raw is num ? raw.toInt() : null;
    return ToolImageRef(
      ref: ref,
      mediaType: switch (json['mediaType']) {
        final String mediaType => mediaType,
        _ => 'image/png',
      },
      bytes: size(json['bytes']),
      width: size(json['width']),
      height: size(json['height']),
    );
  }

  /// `blob:sha256:<hex>` — the stored content's address.
  final String ref;

  /// MIME type of the stored bytes.
  final String mediaType;

  /// Size in bytes, when known. Shown in the UI so a large frame is legible as
  /// a cost rather than a mystery.
  final int? bytes;

  /// Pixel width, when the producer reported it.
  final int? width;

  /// Pixel height, when the producer reported it.
  final int? height;

  /// Serializes for transcript persistence.
  Map<String, dynamic> toJson() => {
    'ref': ref,
    'mediaType': mediaType,
    if (bytes != null) 'bytes': bytes,
    if (width != null) 'width': width,
    if (height != null) 'height': height,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ToolImageRef &&
          ref == other.ref &&
          mediaType == other.mediaType &&
          bytes == other.bytes &&
          width == other.width &&
          height == other.height;

  @override
  int get hashCode => Object.hash(ref, mediaType, bytes, width, height);
}

/// An error emitted by the agent process.
class ErrorSegment extends TranscriptSegment {
  /// Creates an [ErrorSegment].
  const ErrorSegment({
    required this.message,
    this.code,
    this.source,
    required super.startedAt,
    super.durationMs,
  });

  /// Human-readable error message.
  final String message;

  /// Machine-readable error code from the adapter, when reported.
  final String? code;

  /// Where the code came from (e.g. `anthropic`, `relay`).
  final String? source;

  /// [code] for a credential that no longer authenticates: the Anthropic API's
  /// own error type, reported by the built-in harness and the Claude Code lane
  /// alike.
  static const authenticationErrorCode = 'authentication_error';

  /// [source] of an error reported by the Claude Code CLI lane, whose fix is
  /// signing one of its account directories in again.
  static const claudeCodeSource = 'claude';

  /// Whether the run failed because its credential stopped authenticating.
  bool get isAuthentication => code == authenticationErrorCode;

  /// [code] for a run the server refused before it started: the server has no
  /// sandbox, and only work its owner is accountable for may run unsandboxed
  /// (`HostSandboxUnavailableException`). Also the run log's `errorCode`.
  static const sandboxUnavailableCode = 'sandbox_unavailable';

  /// Whether the run was refused because the server has no sandbox.
  bool get isSandboxUnavailable => code == sandboxUnavailableCode;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'error',
    'ts': startedAt.millisecondsSinceEpoch,
    'message': message,
    if (code != null) 'code': code,
    if (source != null) 'source': source,
    if (durationMs != null) 'durationMs': durationMs,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ErrorSegment &&
          message == other.message &&
          code == other.code &&
          source == other.source &&
          startedAt == other.startedAt;

  @override
  int get hashCode => Object.hash(message, code, source, startedAt);
}

/// The sandbox blocked a syscall (file read, network connect, …).
class ViolationSegment extends TranscriptSegment {
  /// Creates a [ViolationSegment].
  const ViolationSegment({
    required this.message,
    this.action,
    this.target,
    required super.startedAt,
    super.durationMs,
  });

  /// Human-readable description of the denied action.
  final String message;

  /// Denied action (e.g. "file-read", "network-connect").
  final String? action;

  /// Target of the denied action.
  final String? target;

  @override
  Map<String, dynamic> toJson() => {
    'type': 'violation',
    'ts': startedAt.millisecondsSinceEpoch,
    'message': message,
    if (action != null) 'action': action,
    if (target != null) 'target': target,
    if (durationMs != null) 'durationMs': durationMs,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ViolationSegment &&
          message == other.message &&
          action == other.action &&
          target == other.target &&
          startedAt == other.startedAt;

  @override
  int get hashCode => Object.hash(message, action, target, startedAt);
}

/// Decodes a transcript from a `metadata['segments']` or wire `segments` value.
///
/// Tolerant: non-list inputs yield an empty list and non-map entries are
/// skipped rather than throwing.
List<TranscriptSegment> decodeTranscript(Object? raw) {
  if (raw is! List) {
    return const [];
  }
  return [
    for (final e in raw)
      if (e is Map) TranscriptSegment.fromJson(e.cast<String, dynamic>()),
  ];
}

/// Encodes a transcript to a JSON list, the `metadata['segments']` and wire
/// shape.
List<Map<String, dynamic>> encodeTranscript(List<TranscriptSegment> segments) =>
    segments.map((s) => s.toJson()).toList();
