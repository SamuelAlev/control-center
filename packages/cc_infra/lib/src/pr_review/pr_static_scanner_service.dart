import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/diff_static_rule_engine.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_fingerprint.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';

/// Deterministic pre-reviewer scanner for PR diffs.
///
/// Runs [DiffStaticRuleEngine] over added diff hunks, deduplicates against any
/// already-recorded `review_node` findings in `spaceId`, and files new findings
/// with [ReviewFindingProvenance.staticRule] so LLM reviewers do not waste
/// turns reporting deterministic checks.
class PrStaticScannerService {
  /// Creates a [PrStaticScannerService].
  const PrStaticScannerService({
    required MessagingRepository messaging,
    DiffStaticRuleEngine? engine,
    FindingFingerprinter? fingerprinter,
  }) : _messaging = messaging,
       _engine = engine ?? const DiffStaticRuleEngine(),
       _fingerprinter = fingerprinter ?? const FindingFingerprinter();

  final MessagingRepository _messaging;
  final DiffStaticRuleEngine _engine;
  final FindingFingerprinter _fingerprinter;

  /// Scans [patchByFile], records newly discovered deterministic findings in
  /// [spaceId], and returns their headlines.
  Future<List<String>> scanAndRecord({
    required String workspaceId,
    required String spaceId,
    required Map<String, String> patchByFile,
    String? conversationId,
  }) async {
    final detected = _engine.scan(patchByFile: patchByFile);
    if (detected.isEmpty) {
      return const [];
    }

    final existing = await _messaging.getSpaceMessages(workspaceId, spaceId);
    final seenFingerprints = <String>{};
    for (final m in existing) {
      if (m.messageType != MessageType.reviewNode) {
        continue;
      }
      final payload = ReviewNodePayload.fromMetadata(m.metadata);
      if (payload == null) {
        continue;
      }
      final headline = m.content.trim().split('\n').first;
      seenFingerprints.add(
        _fingerprinter.fingerprintOf(
          filePath: payload.anchor.filePath,
          kind: payload.kind,
          title: headline,
          ruleId: payload.ruleId ?? '',
        ),
      );
    }

    final filedHeadlines = <String>[];
    for (final f in detected) {
      final fp = _fingerprinter.fingerprintOf(
        filePath: f.filePath,
        kind: f.kind,
        title: f.headline,
        ruleId: f.ruleId,
      );
      if (!seenFingerprints.add(fp)) {
        continue;
      }
      await _messaging.sendMessage(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        content: f.formattedContent,
        senderId: 'static_analyzer',
        senderType: SenderType.system.wireName,
        messageType: MessageType.reviewNode.wire,
        metadata: f.toPayload().toMetadata(),
      );
      filedHeadlines.add('${f.filePath}:${f.lineNumber} — ${f.headline}');
    }
    return filedHeadlines;
  }
}
