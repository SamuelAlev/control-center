import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event_codec.dart';

/// The fleet wire-protocol version (PRD 20 Clarifications).
///
/// Worker and server exchange this at pairing and on every reconnect; a
/// mismatch marks the worker `incompatible` and withholds leases — never a
/// wire-format guess. Workers version with the server release (no compat
/// window, per the pre-1.0 no-compat rule).
const int kFleetProtocolVersion = 1;

/// A worker's self-description sent at registration and heartbeat (PRD 20 §1).
class WorkerRegistration {
  /// Creates a [WorkerRegistration].
  const WorkerRegistration({
    required this.name,
    required this.capsJson,
    required this.protocolVersion,
    this.platform = 'unknown',
  });

  /// Parses from a wire map.
  factory WorkerRegistration.fromJson(Map<String, dynamic> json) =>
      WorkerRegistration(
        name: _string(json['name']) ?? 'worker',
        capsJson: _string(json['capsJson']) ?? '{}',
        protocolVersion: _int(json['protocolVersion']) ?? 0,
        platform: _string(json['platform']) ?? 'unknown',
      );

  /// Operator-facing worker name.
  final String name;

  /// JSON-encoded `WorkerCapabilities`.
  final String capsJson;

  /// The worker's wire protocol version.
  final int protocolVersion;

  /// Coarse platform string.
  final String platform;

  /// Serializes to a wire map.
  Map<String, dynamic> toJson() => {
    'name': name,
    'capsJson': capsJson,
    'protocolVersion': protocolVersion,
    'platform': platform,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkerRegistration &&
          name == other.name &&
          capsJson == other.capsJson &&
          protocolVersion == other.protocolVersion &&
          platform == other.platform;

  @override
  int get hashCode => Object.hash(name, capsJson, protocolVersion, platform);
}

/// A lease handed to a worker: everything it needs to run one job (PRD 20 §2).
///
/// Secrets are the job-scoped, short-lived credentials in [env] (never the
/// owner's PAT) — held in memory, expired at job end (PRD 20 §5).
class LeaseOffer {
  /// Creates a [LeaseOffer].
  const LeaseOffer({
    required this.jobId,
    required this.workspaceId,
    required this.kind,
    required this.specJson,
    required this.leaseExpiresAtIso,
    this.env = const {},
    this.repoRemote,
    this.headSha,
    this.branch,
  });

  /// Parses from a wire map.
  factory LeaseOffer.fromJson(Map<String, dynamic> json) => LeaseOffer(
    jobId: json['jobId'] as String? ?? '',
    workspaceId: json['workspaceId'] as String? ?? '',
    kind: json['kind'] as String? ?? 'agentRun',
    specJson: json['specJson'] as String? ?? '{}',
    leaseExpiresAtIso: json['leaseExpiresAt'] as String? ?? '',
    env: ((json['env'] as Map?) ?? const {}).map(
      (k, v) => MapEntry(k.toString(), v.toString()),
    ),
    repoRemote: json['repoRemote'] as String?,
    headSha: json['headSha'] as String?,
    branch: json['branch'] as String?,
  );

  /// The job id.
  final String jobId;

  /// The owning workspace.
  final String workspaceId;

  /// The job kind wire string.
  final String kind;

  /// The kind-specific spec payload JSON.
  final String specJson;

  /// Lease expiry (server clock, ISO-8601). The worker keeps executing until
  /// this instant if it loses contact (short TTL; cheap renewal).
  final String leaseExpiresAtIso;

  /// Job-scoped credential env to inject (held in memory only).
  final Map<String, String> env;

  /// Canonical remote to materialize the worktree from.
  final String? repoRemote;

  /// Pinned SHA to materialize at.
  final String? headSha;

  /// Branch to check the worktree out on.
  final String? branch;

  /// Serializes to a wire map.
  Map<String, dynamic> toJson() => {
    'jobId': jobId,
    'workspaceId': workspaceId,
    'kind': kind,
    'specJson': specJson,
    'leaseExpiresAt': leaseExpiresAtIso,
    if (env.isNotEmpty) 'env': env,
    if (repoRemote != null) 'repoRemote': repoRemote,
    if (headSha != null) 'headSha': headSha,
    if (branch != null) 'branch': branch,
  };
}

/// A sequenced event a worker streams back for a running job (PRD 20 §3, §4).
///
/// The [seq] is monotonic per job so the server acks a high-water mark and the
/// worker replays from `lastAckedSeq` on reconnect (bounded ring buffer).
class WorkerEventFrame {
  /// Creates a [WorkerEventFrame].
  const WorkerEventFrame({
    required this.jobId,
    required this.seq,
    required this.event,
  });

  /// Parses from a wire map (reconstructs the typed event).
  ///
  /// Throws [FormatException] when the frame carries no event map: there is
  /// nothing to reconstruct.
  factory WorkerEventFrame.fromJson(Map<String, dynamic> json) {
    final event = json['event'];
    if (event is! Map) {
      throw const FormatException('Worker event frame has no event.');
    }
    return WorkerEventFrame(
      jobId: _string(json['jobId']) ?? '',
      seq: _int(json['seq']) ?? 0,
      event: AgentProcessEventCodec.fromWire(event.cast<String, dynamic>()),
    );
  }

  /// The job the event belongs to.
  final String jobId;

  /// Monotonic per-job sequence number.
  final int seq;

  /// The typed process event.
  final AgentProcessEvent event;

  /// Serializes to a wire map.
  Map<String, dynamic> toJson() => {
    'jobId': jobId,
    'seq': seq,
    'event': AgentProcessEventCodec.toWire(event),
  };
}

/// A worker's terminal report for a job (PRD 20 §8).
class JobCompletionReport {
  /// Creates a [JobCompletionReport].
  const JobCompletionReport({
    required this.jobId,
    required this.success,
    this.resultJson,
    this.error,
    this.costMicros = 0,
    this.eventsLost = 0,
    this.lastSeq = 0,
  });

  /// Parses from a wire map.
  factory JobCompletionReport.fromJson(Map<String, dynamic> json) =>
      JobCompletionReport(
        jobId: _string(json['jobId']) ?? '',
        success: json['success'] == true,
        resultJson: _string(json['resultJson']),
        error: _string(json['error']),
        costMicros: _int(json['costMicros']) ?? 0,
        eventsLost: _int(json['eventsLost']) ?? 0,
        lastSeq: _int(json['lastSeq']) ?? 0,
      );

  /// The job id.
  final String jobId;

  /// Whether the job succeeded.
  final bool success;

  /// Result payload JSON on success.
  final String? resultJson;

  /// Failure reason on failure.
  final String? error;

  /// Metered cost in micro-dollars.
  final int costMicros;

  /// Events dropped during a disconnect (surfaced, never silent).
  final int eventsLost;

  /// The last event sequence emitted (final ack point).
  final int lastSeq;

  /// Serializes to a wire map.
  Map<String, dynamic> toJson() => {
    'jobId': jobId,
    'success': success,
    if (resultJson != null) 'resultJson': resultJson,
    if (error != null) 'error': error,
    'costMicros': costMicros,
    'eventsLost': eventsLost,
    'lastSeq': lastSeq,
  };
}

/// [raw] when a worker sent a string; any other type reads as absent.
String? _string(Object? raw) => raw is String ? raw : null;

/// [raw] as an int when a worker sent a number; any other type reads as absent.
int? _int(Object? raw) => raw is num ? raw.toInt() : null;
