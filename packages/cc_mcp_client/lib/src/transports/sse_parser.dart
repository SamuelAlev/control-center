import 'dart:async';

import 'package:cc_mcp_client/src/transports/bounded_lines.dart';
import 'package:cc_mcp_client/src/transports/mcp_transport.dart';

/// One parsed Server-Sent-Event (`event:` + accumulated `data:` lines + `id:`).
class SseEvent {
  /// Creates an [SseEvent].
  const SseEvent({required this.event, required this.data, this.id});

  /// The event type (defaults to `message` when the stream omits `event:`).
  final String event;

  /// The concatenated `data:` payload (newline-joined per the SSE spec).
  final String data;

  /// The optional `id:` field (used for `Last-Event-ID` resumption).
  final String? id;
}

/// The longest SSE line kept, in characters (16 MiB). A tool result can carry
/// a base64 image of several megabytes on one `data:` line.
const int mcpMaxSseLineChars = 16 << 20;

/// The most `data:` characters one SSE event may accumulate (16 MiB).
const int mcpMaxSseEventChars = 16 << 20;

/// A `StreamTransformer` that turns a raw byte stream into [SseEvent]s,
/// following the WHATWG event-stream framing (fields separated by `\n` or
/// `\r\n`, events separated by a blank line). Comment lines (`:`-prefixed,
/// e.g. heartbeats) are ignored.
///
/// The server is untrusted, so the stream is bounded: a line longer than
/// [mcpMaxSseLineChars], or an event whose data passes [mcpMaxSseEventChars],
/// ends the stream with an [McpTransportException] instead of growing the
/// client's heap without limit. Malformed UTF-8 is replaced, not fatal.
StreamTransformer<List<int>, SseEvent> sseTransformer() {
  String eventType = 'message';
  final dataLines = <String>[];
  var dataChars = 0;
  String? lastId;

  return StreamTransformer<List<int>, SseEvent>.fromBind((byteStream) {
    final controller = StreamController<SseEvent>();
    late StreamSubscription<String> sub;
    var failed = false;

    void fail(String reason) {
      if (failed) {
        return;
      }
      failed = true;
      controller.addError(McpTransportException(reason));
      unawaited(sub.cancel());
      unawaited(controller.close());
    }

    void dispatch() {
      if (dataLines.isEmpty && eventType == 'message') {
        // Nothing buffered — a stray blank line.
        eventType = 'message';
        return;
      }
      if (dataLines.isNotEmpty || eventType != 'message') {
        controller.add(
          SseEvent(event: eventType, data: dataLines.join('\n'), id: lastId),
        );
      }
      eventType = 'message';
      dataLines.clear();
      dataChars = 0;
    }

    void onLine(String raw) {
      if (failed) {
        return;
      }
      final line = raw.endsWith('\r') ? raw.substring(0, raw.length - 1) : raw;
      if (line.isEmpty) {
        dispatch();
        return;
      }
      if (line.startsWith(':')) {
        return; // comment / heartbeat
      }
      final colon = line.indexOf(':');
      final field = colon == -1 ? line : line.substring(0, colon);
      var value = colon == -1 ? '' : line.substring(colon + 1);
      if (value.startsWith(' ')) {
        value = value.substring(1);
      }
      switch (field) {
        case 'event':
          eventType = value;
        case 'data':
          dataChars += value.length + 1;
          if (dataChars > mcpMaxSseEventChars) {
            fail('SSE event exceeds $mcpMaxSseEventChars characters');
            return;
          }
          dataLines.add(value);
        case 'id':
          lastId = value;
        case 'retry':
          break;
      }
    }

    sub =
        boundedLines(
          byteStream,
          maxLineChars: mcpMaxSseLineChars,
          onOverflow: (_) =>
              fail('SSE line exceeds $mcpMaxSseLineChars characters'),
        ).listen(
          onLine,
          onError: (Object error, StackTrace stack) {
            if (!failed) {
              controller.addError(error, stack);
            }
          },
          onDone: () {
            if (failed) {
              return;
            }
            dispatch();
            unawaited(controller.close());
          },
          cancelOnError: false,
        );
    controller.onCancel = sub.cancel;
    return controller.stream;
  });
}
