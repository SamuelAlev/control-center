import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show kReviewSecondPass;
import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_trace_sink.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_deduplicator.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_fingerprint.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_suppression_matcher.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/compute_review_verdict_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/estimate_review_effort_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_cohort.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_run_snapshot.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_walkthrough_summary.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:uuid/uuid.dart';

/// Who wrote [node], as `confirmedBy` and the review's reads name reviewers:
/// an agent's principal id (the conversation it filed in: each reviewer is
/// its own child conversation), a person's user id.
String reviewNodeAuthor(Message node) => node.senderType == SenderType.agent
    ? AgentPrincipal(conversationId: node.conversationId).id
    : node.senderId;

/// The outcome of a finalized review.
class ReviewFinalization {
  /// Creates a [ReviewFinalization].
  const ReviewFinalization({
    required this.summaryMessageId,
    required this.spaceId,
    required this.reviewId,
    required this.verdict,
    required this.consensusReadyCount,
    required this.needsAdjudicationCount,
    this.delta,
    this.nitpickMessageIds = const [],
    this.duplicateMessageIds = const [],
  });

  /// The posted `review_summary` message id.
  final String summaryMessageId;

  /// The review space the summary landed in.
  final String spaceId;

  /// The association row id.
  final String reviewId;

  /// The authoritative verdict (findings escalated by axis results).
  final ReviewVerdict verdict;

  /// Findings with ≥1 peer confirmation (author excluded).
  final int consensusReadyCount;

  /// Findings awaiting a human or peer adjudication.
  final int needsAdjudicationCount;

  /// What moved since the previous finalized pass, when there was one.
  final FindingDelta? delta;

  /// Message ids of the findings this level demoted into the nitpick group.
  ///
  /// A subset of the counted findings, not a removal from them: the publisher
  /// reads this to decide what to collapse, and a reader can always expand it.
  final List<String> nitpickMessageIds;

  /// Message ids of duplicate findings collapsed onto canonical survivors.
  final List<String> duplicateMessageIds;
}

/// Deterministic review finalization shared by the `finalize_review` MCP tool
/// and the review hub: gathers every `review_node` message in the space,
/// classifies consensus, computes the verdict (escalated by the studio axis
/// results), posts the `review_summary` message and transitions the
/// association to `awaiting_approval`.
///
/// The narrative [ReviewWalkthroughSummary], when supplied, is embedded in the
/// summary message metadata (and rendered into its markdown body) — the hub
/// flow authors it with an editorial agent pass before calling this; the MCP
/// tool path passes only the agent's free-form editorial note.
class ReviewFinalizer {
  /// Creates a [ReviewFinalizer].
  ReviewFinalizer({
    required this._messaging,
    required this._reviewSpaces,
    this._reviewAxisResults,
    this._runSnapshots,
    this._reviewCohorts,
    this._suppressionMatcher,
    this._traces,
    FindingDeduplicator? deduplicator,
    ComputeReviewVerdictUseCase? computeVerdict,
    this._fingerprinter = const FindingFingerprinter(),
    this._estimateEffort = const EstimateReviewEffortUseCase(),
  }) : _deduplicator = deduplicator ?? const FindingDeduplicator(),
       _computeVerdict = computeVerdict ?? const ComputeReviewVerdictUseCase();

  final MessagingRepository _messaging;
  final ReviewSpaceRepository _reviewSpaces;

  /// The deterministic + token axis results (contract/visual/correctness/…)
  /// that the finding-based verdict is escalated against. Null → verdict comes
  /// from findings alone (the two engines aren't unified).
  final ReviewAxisResultRepository? _reviewAxisResults;

  /// Finalized-pass records. Null → each review is independent and reports no
  /// delta (the behavior before delta-aware re-review).
  final ReviewRunSnapshotRepository? _runSnapshots;

  /// The PR's semantic cohorts, which give the walkthrough its
  /// files-by-concern table. Null → the walkthrough renders without it.
  final ReviewCohortRepository? _reviewCohorts;

  /// Matches candidate findings against what this workspace has already
  /// dismissed. Null → nothing is suppressed, which is what happened before
  /// the loop was closed.
  final ReviewSuppressionMatcher? _suppressionMatcher;

  /// Where each finalized pass is recorded for later scoring. Null → no
  /// trace is kept.
  final ReviewTraceSink? _traces;

  final FindingDeduplicator _deduplicator;
  final FindingFingerprinter _fingerprinter;
  final EstimateReviewEffortUseCase _estimateEffort;
  final ComputeReviewVerdictUseCase _computeVerdict;

  /// Finalizes the review for [spaceId]. See the class doc. Publishing to
  /// GitHub is NOT performed here — it stays a separate, deliberate step.
  ///
  /// [conversationId] is the stream the `review_summary` posts into — the
  /// pipeline's consolidate conversation, resolved by the caller by title.
  /// Null (the `finalize_review` MCP tool path, or a space the pipeline never
  /// ran in) falls back to the space's standing conversation.
  Future<ReviewFinalization> finalize({
    required String workspaceId,
    required String spaceId,
    required String finalizerId,
    String? editorialNote,
    ReviewWalkthroughSummary? walkthrough,
    String? headSha,
    Map<ReviewAxis, String> axisNotes = const {},
    ReviewLevel level = ReviewLevel.balanced,
    String? conversationId,
    List<String> incompletePasses = const [],
    Map<String, dynamic>? coverage,
  }) async {
    final association = await _reviewSpaces
        .watchBySpace(workspaceId, spaceId)
        .first;
    if (association == null) {
      throw ArgumentError('Channel $spaceId is not linked to a PR review.');
    }

    // Space-wide, not the standing conversation: each reviewer files its
    // findings in its own stream, and a verdict computed from one thread's
    // findings would silently be a verdict on one reviewer.
    final messages = await _messaging.getSpaceMessages(workspaceId, spaceId);
    final nodes = messages
        .where((m) => m.messageType == MessageType.reviewNode)
        .toList(growable: false);

    final activeOpenNodes = <_ClassifiedNode>[];
    final resolvedNodes = <_ClassifiedNode>[];
    final dismissedIds = <String>{};
    for (final node in nodes) {
      final payload = ReviewNodePayload.fromMetadata(node.metadata);
      if (payload?.status == ReviewNodeStatus.dismissed) {
        dismissedIds.add(node.id);
      }
      if (payload == null ||
          payload.status == ReviewNodeStatus.dismissed ||
          payload.isDuplicate) {
        continue;
      }
      final entry = _ClassifiedNode(message: node, payload: payload);
      if (payload.status == ReviewNodeStatus.resolved) {
        resolvedNodes.add(entry);
      } else {
        activeOpenNodes.add(entry);
      }
    }

    // Deduplicate only active open/consensus-ready findings so an already
    // resolved finding from an earlier pass never swallows a newly filed open
    // finding.
    final openById = {for (final n in activeOpenNodes) n.message.id: n};
    final dedup = await _deduplicator.deduplicate([
      for (final n in activeOpenNodes)
        DeduplicableFinding(
          id: n.message.id,
          senderId: n.message.senderId,
          content: n.message.content,
          payload: n.payload,
          createdAt: n.message.createdAt,
        ),
    ]);

    for (final cluster in dedup.clusters) {
      final canonicalNode = openById[cluster.canonical.id]!;
      final canonicalAuthor = reviewNodeAuthor(canonicalNode.message);
      final existingPeers = canonicalNode.payload.confirmedBy
          .where((id) => id != canonicalAuthor)
          .toList();
      final mergedPeers = <String>[...existingPeers];

      for (final dup in cluster.duplicates) {
        final dupNode = openById[dup.id]!;
        await _messaging.updateMessage(
          workspaceId,
          dup.id,
          metadata: dupNode.payload
              .copyWith(duplicateOf: canonicalNode.message.id)
              .toMetadata(),
        );
        final dupAuthor = reviewNodeAuthor(dupNode.message);
        if (dupAuthor != canonicalAuthor && !mergedPeers.contains(dupAuthor)) {
          mergedPeers.add(dupAuthor);
        }
        for (final peer in dupNode.payload.confirmedBy) {
          if (peer != canonicalAuthor && !mergedPeers.contains(peer)) {
            mergedPeers.add(peer);
          }
        }
      }

      final peersAdded = mergedPeers.length > existingPeers.length;
      final nextStatus =
          mergedPeers.isNotEmpty &&
              canonicalNode.payload.status == ReviewNodeStatus.open
          ? ReviewNodeStatus.consensusReady
          : canonicalNode.payload.status;
      final statusChanged = nextStatus != canonicalNode.payload.status;
      if (peersAdded || statusChanged) {
        final updatedPayload = canonicalNode.payload.copyWith(
          confirmedBy: mergedPeers,
          status: nextStatus,
        );
        await _messaging.updateMessage(
          workspaceId,
          canonicalNode.message.id,
          metadata: updatedPayload.toMetadata(),
        );
        openById[canonicalNode.message.id] = _ClassifiedNode(
          message: canonicalNode.message,
          payload: updatedPayload,
        );
      }
    }

    final survivingNodes = <_ClassifiedNode>[
      for (final survivor in dedup.survivors) openById[survivor.id]!,
      ...resolvedNodes,
    ];

    final consensusReady = <_ClassifiedNode>[];
    final needsAdjudication = <_ClassifiedNode>[];
    // Settled, and so neither waiting on anyone nor a reason to write more
    // than one line: a review whose every finding was fixed is a clean one.
    final resolved = <_ClassifiedNode>[];
    for (final entry in survivingNodes) {
      final payload = entry.payload;
      // Defensive: drop the author from confirmedBy in case a buggy caller
      // wrote it in.
      final author = reviewNodeAuthor(entry.message);
      final peers = payload.confirmedBy
          .where((id) => id != author)
          .toList(growable: false);
      final classified = _ClassifiedNode(
        message: entry.message,
        payload: payload.copyWith(confirmedBy: peers),
      );
      if (payload.status == ReviewNodeStatus.resolved) {
        resolved.add(classified);
      } else if (peers.isNotEmpty) {
        consensusReady.add(classified);
      } else {
        needsAdjudication.add(classified);
      }
    }

    final openPayloads = [
      ...consensusReady.map((c) => c.payload),
      ...needsAdjudication.map((c) => c.payload),
    ];
    var verdict = _computeVerdict.execute(openPayloads);

    // Populate the token axes (correctness/security/testGap) from the findings,
    // then fold ALL axes — these plus the deterministic contract/visual axes
    // written by `review_studio.compute` — into ONE authoritative verdict.
    // `withAxisResults` only ever escalates (a gated failing axis can't be
    // out-voted by findings), so a clean axis set leaves the finding verdict
    // untouched. Studio rows key on the PR's real GitHub node id (migration 46),
    // which is exactly `association.prExternalId`.
    await _upsertTokenAxes(association, openPayloads, axisNotes);
    final incomplete = _incompleteAxes(incompletePasses);
    final axisResults = [
      for (final a in await _loadAxisResults(association))
        if (!incomplete.any((i) => i.axis == a.axis)) a,
      ...incomplete,
    ];
    if (axisResults.isNotEmpty) {
      verdict = verdict.withAxisResults(axisResults);
    }

    // What moved since the previous pass.
    final allClassified = [
      ...consensusReady,
      ...needsAdjudication,
      ...resolved,
    ];
    final currentFingerprints = [
      for (final c in allClassified) _fingerprintOf(c),
    ];
    final previous = await _latestSnapshot(association);
    final delta = previous == null
        ? null
        : _deltaSince(
            previous,
            open: [...consensusReady, ...needsAdjudication],
            resolved: resolved,
            dismissedIds: dismissedIds,
          );

    // Demote what this level reports quietly. Demotion is a rendering
    // decision, never a deletion: the findings stay filed, stay counted and
    // stay in the verdict inputs, and the group they move into is labelled
    // with its own count so a reader can see what was set aside. Critical and
    // major are exempt at every level (see [ReviewLevelProfile.nitpickFloor]),
    // which is what keeps a reporting dial from changing whether a PR ships.
    final profile = level.profile;
    final allClassifiedNodes = [...consensusReady, ...needsAdjudication];
    final suppressedIds = await _suppressedIds(association, allClassifiedNodes);
    final nitpickIds = <String>{
      ...suppressedIds,
      for (final c in [...consensusReady, ...needsAdjudication])
        if (profile.demotes(
          c.payload.effectiveSeverity,
          confidence: c.payload.confidence,
        ))
          c.message.id,
    };

    final cohorts = await _loadCohorts(association);
    final effort = _estimateEffort(
      fileCount: cohorts.expand((c) => c.filePaths).toSet().length,
      areaCount: cohorts.length,
      findings: openPayloads,
    );

    final effectiveWalkthrough =
        (walkthrough ?? const ReviewWalkthroughSummary(headline: '', areas: []))
            .copyWith(
              effortScore: effort.score,
              effortMinutes: effort.minutes,
              areas: _mergeCohortFiles(walkthrough?.areas ?? const [], cohorts),
            );
    final summary = _renderSummary(
      verdict: verdict,
      consensusReady: consensusReady,
      needsAdjudication: needsAdjudication,
      editorialNote: editorialNote,
      walkthrough: effectiveWalkthrough.isAbsent ? null : effectiveWalkthrough,
      delta: delta,
      previousHeadSha: previous?.headSha,
      nitpickIds: nitpickIds,
      effort: effort,
      incompletePasses: incompletePasses,
    );

    final summaryId = const Uuid().v4();
    await _messaging.sendMessage(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      content: summary,
      senderId: finalizerId,
      senderType: 'agent',
      messageType: 'review_summary',
      id: summaryId,
      metadata: {
        ...verdict.toMetadata(),
        if (!effectiveWalkthrough.isAbsent)
          ...effectiveWalkthrough.copyWith(headSha: headSha).toMetadata(),
        // Stamped whether or not a narrative walkthrough was authored: the
        // estimate is computed from the diff and the findings, so it exists
        // for every review, and the summary body already prints it.
        'summaryEffortScore': effort.score,
        'summaryEffortMinutes': effort.minutes,
        // The commit this review read. Not decoration and not part of the
        // narrative: it is the review's identity, and it is the only thing
        // that lets a reader — or the UI — tell a current review from one
        // about code the author has since replaced.
        if (headSha != null && headSha.isNotEmpty) 'summaryHeadSha': headSha,
        'consensusReadyCount': consensusReady.length,
        'needsAdjudicationCount': needsAdjudication.length,
        'consensusReadyMessageIds': consensusReady
            .map((c) => c.message.id)
            .toList(),
        'needsAdjudicationMessageIds': needsAdjudication
            .map((c) => c.message.id)
            .toList(),
        // The level this pass ran at, and what it demoted. The publisher reads
        // both so the GitHub review collapses exactly what the app collapsed —
        // two surfaces disagreeing about which findings matter is worse than
        // either choice on its own.
        'reviewLevel': level.wireName,
        // What the reviewers opened, and which changed files nobody did. It
        // is what a missed problem is traced with: not read, or read and not
        // reported.
        'reviewCoverage': ?coverage,
        if (nitpickIds.isNotEmpty) 'nitpickMessageIds': nitpickIds.toList(),
        // Kept apart from the demoted set it is folded into above: a
        // publisher may pin a small finding to its line, but not one a
        // person has already dismissed the like of.
        if (suppressedIds.isNotEmpty)
          'suppressedMessageIds': suppressedIds.toList(),
        if (dedup.duplicateIds.isNotEmpty)
          'duplicateMessageIds': dedup.duplicateIds.toList(),
        if (delta != null) 'deltaSinceLast': _deltaMetadata(delta, previous),
      },
    );

    await _reviewSpaces.updateStatus(
      workspaceId,
      association.id,
      ReviewSpaceStatus.awaitingApproval,
    );

    await _recordSnapshot(
      association: association,
      spaceId: spaceId,
      headSha: headSha,
      verdict: verdict,
      fingerprints: currentFingerprints,
      classified: allClassified,
      delta: delta,
    );

    await _recordTrace(
      association: association,
      nodes: nodes,
      duplicateIds: dedup.duplicateIds.toSet(),
      nitpickIds: nitpickIds,
      headSha: headSha,
      level: level,
      verdict: verdict,
      coverage: coverage,
    );

    return ReviewFinalization(
      summaryMessageId: summaryId,
      spaceId: spaceId,
      reviewId: association.id,
      verdict: verdict,
      consensusReadyCount: consensusReady.length,
      needsAdjudicationCount: needsAdjudication.length,
      delta: delta,
      nitpickMessageIds: nitpickIds.toList(),
      duplicateMessageIds: dedup.duplicateIds.toList(),
    );
  }

  /// A gated, unfinished result for each specialist pass that started and
  /// did not finish, so its area holds the verdict instead of reading as
  /// clean. In memory only: the next pass, where the specialist runs to the
  /// end, must not inherit it.
  List<ReviewAxisResult> _incompleteAxes(List<String> passes) => [
    for (final pass in passes)
      if (_axisOfPass[pass] case final axis?)
        ReviewAxisResult(
          axis: axis,
          verdict: ReviewAxisVerdict.partial,
          findingsCount: 0,
          gated: true,
          confidence: 0,
          note: 'the $pass review did not complete',
        ),
  ];

  /// Records what this pass did: every finding with what became of it, and
  /// which changed files were read. Best-effort: a review that cannot be
  /// traced is still a review.
  Future<void> _recordTrace({
    required ReviewSpaceAssociation association,
    required List<Message> nodes,
    required Set<String> duplicateIds,
    required Set<String> nitpickIds,
    required String? headSha,
    required ReviewLevel level,
    required ReviewVerdict verdict,
    required Map<String, dynamic>? coverage,
  }) async {
    final sink = _traces;
    if (sink == null) {
      return;
    }
    try {
      final findings = <ReviewTraceFinding>[];
      for (final node in nodes) {
        final payload = ReviewNodePayload.fromMetadata(node.metadata);
        if (payload == null) {
          continue;
        }
        final outcome = payload.isDuplicate || duplicateIds.contains(node.id)
            ? ReviewTraceOutcome.duplicate
            : switch (payload.status) {
                ReviewNodeStatus.dismissed =>
                  payload.statusAutomated
                      ? ReviewTraceOutcome.dismissedByVerifier
                      : ReviewTraceOutcome.dismissedByPerson,
                ReviewNodeStatus.resolved => ReviewTraceOutcome.resolved,
                _ =>
                  nitpickIds.contains(node.id)
                      ? ReviewTraceOutcome.demoted
                      : ReviewTraceOutcome.reported,
              };
        findings.add(
          ReviewTraceFinding(
            id: node.id,
            text: node.content,
            outcome: outcome,
            severity: payload.effectiveSeverity.wireName,
            confidence: payload.confidence,
            filePath: payload.anchor.filePath,
            line: payload.anchor.lineNumber,
            lineEnd: payload.anchor.lineEnd,
            reviewer: reviewNodeAuthor(node),
          ),
        );
      }
      final unread = [
        for (final f in (coverage?['unread'] as List? ?? const []))
          if (f is String) f,
      ];
      final opened = <String>{
        if (coverage?['opened_by'] case final Map<dynamic, dynamic> by)
          for (final files in by.values)
            if (files is List)
              for (final f in files)
                if (f is String) f,
      };
      await sink.record(
        workspaceId: association.workspaceId,
        prExternalId: association.prExternalId,
        trace: ReviewTrace(
          repo: association.repoFullName,
          prNumber: association.prNumber,
          headSha: headSha,
          level: level.wireName,
          verdict: verdict.overall.name,
          finalizedAt: DateTime.now().toUtc().toIso8601String(),
          findings: findings,
          openedFiles: opened.toList()..sort(),
          unreadFiles: unread,
        ),
      );
    } on Object catch (e) {
      CcInfraLog.warning('review trace not recorded: $e');
    }
  }

  static const Map<String, ReviewAxis> _axisOfPass = {
    'security': ReviewAxis.security,
    'performance': ReviewAxis.performance,
    // A change the first reviewers filed nothing on, whose second review did
    // not finish: its correctness was vouched for once, not twice.
    kReviewSecondPass: ReviewAxis.correctness,
  };

  /// What moved since [previous].
  ///
  /// "Resolved" is read from the findings themselves, not from the earlier
  /// pass's record of them: that record is rewritten when a person settles a
  /// finding, so by the time the next pass runs it already says "resolved"
  /// and the plain comparison files the fixed finding under "new". A finding
  /// the earlier pass reported that was marked fixed after it finalized is
  /// what this pass resolved.
  FindingDelta _deltaSince(
    ReviewRunSnapshot previous, {
    required List<_ClassifiedNode> open,
    required List<_ClassifiedNode> resolved,
    required Set<String> dismissedIds,
  }) {
    final byOpen = _fingerprinter.classify(
      previous: previous.fingerprints,
      current: [for (final c in open) _fingerprintOf(c)],
    );
    final reportedBefore = {for (final f in previous.fingerprints) f.messageId};
    final already = {for (final f in byOpen.resolvedSinceLast) f.messageId};
    final fixedSince = <FindingFingerprint>[];
    for (final c in resolved) {
      final id = c.message.id;
      if (!reportedBefore.contains(id) || already.contains(id)) {
        continue;
      }
      final at = DateTime.tryParse(c.payload.statusUpdatedAt ?? '');
      if (at == null || !at.isAfter(previous.finalizedAt.toUtc())) {
        continue;
      }
      fixedSince.add(_fingerprintOf(c));
    }
    return FindingDelta(
      resolvedSinceLast: [
        // Thrown out is not fixed. A finding the verifier dismissed as wrong
        // is still open in the earlier pass's record (an agent's dismissal
        // does not rewrite it), and would otherwise be counted as addressed.
        for (final f in byOpen.resolvedSinceLast)
          if (!dismissedIds.contains(f.messageId)) f,
        ...fixedSince,
      ],
      stillOpen: byOpen.stillOpen,
      newFindings: byOpen.newFindings,
    );
  }

  /// The message ids of findings this workspace has already told us it does
  /// not want to hear again.
  ///
  /// Never throws and never blocks the review: without an embedder, without a
  /// snapshot store, or on any failure, it suppresses nothing. Degrading
  /// toward "report it" is the only safe direction — the opposite turns a
  /// missing model into a reviewer that silently finds nothing.
  Future<Set<String>> _suppressedIds(
    ReviewSpaceAssociation association,
    List<_ClassifiedNode> nodes,
  ) async {
    final matcher = _suppressionMatcher;
    final snapshots = _runSnapshots;
    if (matcher == null || snapshots == null || nodes.isEmpty) {
      return const {};
    }
    try {
      final dismissed = await snapshots.dismissedFindingTitles(
        association.workspaceId,
      );
      if (dismissed.isEmpty) {
        return const {};
      }
      final candidates = [
        for (final n in nodes)
          ReviewSuppressionCandidate(
            title: _firstLine(n.message.content),
            severity: n.payload.effectiveSeverity,
          ),
      ];
      final hits = await matcher.suppressed(
        candidates: candidates,
        dismissedTitles: dismissed,
      );
      return {for (final i in hits) nodes[i].message.id};
    } on Object catch (_) {
      return const {};
    }
  }

  /// The PR's cohorts, or empty when none are wired or computed.
  ///
  /// Never throws: the cohorts decorate the walkthrough, and losing a finalized
  /// review because a decorative lookup failed is the wrong trade.
  Future<List<ReviewCohort>> _loadCohorts(
    ReviewSpaceAssociation association,
  ) async {
    final repo = _reviewCohorts;
    final key = _studioKey(association);
    if (repo == null || key == null) {
      return const [];
    }
    try {
      return await repo.forPr(association.workspaceId, key);
    } on Object catch (_) {
      return const [];
    }
  }

  /// Attaches each cohort's changed files to the matching authored area, and
  /// keeps cohorts the narrative did not cover as file-only rows.
  ///
  /// The files are deterministic and the narrative is not, so they are joined
  /// here rather than asked of the model: a walkthrough that lists files the
  /// diff does not contain is worse than one with no file list.
  List<ReviewWalkthroughArea> _mergeCohortFiles(
    List<ReviewWalkthroughArea> authored,
    List<ReviewCohort> cohorts,
  ) {
    if (cohorts.isEmpty) {
      return authored;
    }
    final byKey = {for (final a in authored) a.cohortKey: a};
    final merged = <ReviewWalkthroughArea>[];
    final claimed = <String>{};
    for (final cohort in cohorts) {
      final area = byKey[cohort.cohortKey];
      claimed.add(cohort.cohortKey);
      merged.add(
        ReviewWalkthroughArea(
          cohortKey: cohort.cohortKey,
          title: area?.title.isNotEmpty ?? false ? area!.title : cohort.title,
          bullets: area?.bullets ?? const [],
          files: cohort.filePaths,
        ),
      );
    }
    // An authored area with no matching cohort still belongs in the
    // walkthrough — the narrative is the part a human wrote.
    for (final a in authored) {
      if (!claimed.contains(a.cohortKey)) {
        merged.add(a);
      }
    }
    return merged;
  }

  /// The fingerprint of one classified finding.
  ///
  /// The title is the message's first line: a finding's body often runs to a
  /// paragraph of explanation, and the explanation is exactly the part that
  /// gets reworded between passes.
  FindingFingerprint _fingerprintOf(_ClassifiedNode node) {
    final title = _firstLine(node.message.content);
    final payload = node.payload;
    return FindingFingerprint(
      fingerprint: _fingerprinter.fingerprintOf(
        filePath: payload.anchor.filePath,
        kind: payload.kind,
        title: title,
        ruleId: payload.ruleId ?? '',
      ),
      messageId: node.message.id,
      title: title,
      filePath: payload.anchor.filePath,
      kind: payload.kind,
      priority: payload.priority,
      status: payload.status,
      provenance: payload.provenance.wireName,
      ruleId: payload.ruleId ?? '',
    );
  }

  String _firstLine(String content) {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      return '';
    }
    final newline = trimmed.indexOf('\n');
    final line = newline < 0 ? trimmed : trimmed.substring(0, newline);
    // Findings are commonly written as a markdown heading or bullet.
    return line.replaceFirst(RegExp(r'^[#>\-*\s]+'), '').trim();
  }

  Map<String, dynamic> _deltaMetadata(
    FindingDelta delta,
    ReviewRunSnapshot? previous,
  ) => {
    if (previous?.headSha != null) 'previousHeadSha': previous!.headSha,
    'resolved': delta.resolvedSinceLast.length,
    'new': delta.newFindings.length,
    'stillOpen': delta.stillOpen.length,
    'newMessageIds': delta.newMessageIds.toList(),
    'stillOpenMessageIds': delta.stillOpenMessageIds.toList(),
  };

  Future<ReviewRunSnapshot?> _latestSnapshot(
    ReviewSpaceAssociation association,
  ) async {
    final repo = _runSnapshots;
    final key = _studioKey(association);
    if (repo == null || key == null) {
      return null;
    }
    return repo.latestForPr(association.workspaceId, key);
  }

  /// Records this pass so the NEXT one can report its delta.
  ///
  /// Failure here must not fail the review: the summary is already posted and
  /// the association already transitioned, so throwing would lose a completed
  /// review to lose a bookkeeping row.
  Future<void> _recordSnapshot({
    required ReviewSpaceAssociation association,
    required String spaceId,
    required String? headSha,
    required ReviewVerdict verdict,
    required List<FindingFingerprint> fingerprints,
    required List<_ClassifiedNode> classified,
    required FindingDelta? delta,
  }) async {
    final repo = _runSnapshots;
    final key = _studioKey(association);
    if (repo == null || key == null) {
      return;
    }
    final resolved = classified
        .where((c) => c.payload.status == ReviewNodeStatus.resolved)
        .length;
    final dismissed = classified
        .where((c) => c.payload.status == ReviewNodeStatus.dismissed)
        .length;
    try {
      await repo.record(
        association.workspaceId,
        ReviewRunSnapshot(
          id: const Uuid().v4(),
          workspaceId: association.workspaceId,
          prExternalId: key,
          spaceId: spaceId,
          finalizedAt: DateTime.now(),
          headSha: headSha,
          verdict: verdict,
          fingerprints: fingerprints,
          stats: ReviewRunStats(
            findingsTotal: fingerprints.length,
            resolved: resolved,
            dismissed: dismissed,
            stillOpen: fingerprints.where((f) => f.isOpen).length,
            newCount: delta?.newFindings.length ?? fingerprints.length,
          ),
        ),
      );
    } catch (_) {
      // Bookkeeping only — the review itself already succeeded.
    }
  }

  /// Renders what moved since the previous pass.
  ///
  /// Named findings rather than bare counts: "2 new" tells a reviewer they
  /// have work but not where, and the whole point of the delta is to send them
  /// straight to the part they have not read.
  String _renderDelta(FindingDelta delta, String? previousHeadSha) {
    final buf = StringBuffer()..writeln('## Since last review');
    final since = previousHeadSha == null || previousHeadSha.isEmpty
        ? ''
        : ' (previously reviewed at `${_shortSha(previousHeadSha)}`)';
    buf
      ..writeln()
      ..writeln(
        '${delta.resolvedSinceLast.length} resolved · '
        '${delta.newFindings.length} new · '
        '${delta.stillOpen.length} still open$since',
      );
    if (delta.newFindings.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('**New in this pass**');
      for (final f in delta.newFindings.take(10)) {
        buf.writeln('- ${_findingLine(f)}');
      }
    }
    if (delta.stillOpen.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('**Still open from the previous pass**');
      for (final m in delta.stillOpen.take(10)) {
        buf.writeln('- ${_findingLine(m.current)}');
      }
    }
    return buf.toString();
  }

  String _findingLine(FindingFingerprint f) {
    final where = f.filePath == null ? '' : ' — `${f.filePath}`';
    final title = f.title.isEmpty ? '(untitled finding)' : f.title;
    return '[${f.priority.wireName.toUpperCase()}] $title$where';
  }

  String _shortSha(String sha) => sha.length <= 7 ? sha : sha.substring(0, 7);

  /// The review-studio key for [association] — the PR's real GitHub node id,
  /// which the studio tables now key on too (migration 46), so the association's
  /// own `prExternalId` addresses its axis rows directly. Null when unset.
  String? _studioKey(ReviewSpaceAssociation association) {
    final key = association.prExternalId;
    return key.isEmpty ? null : key;
  }

  /// Loads the PR's axis results (contract/visual/correctness/security/…) from
  /// the review-studio store. Returns empty when no axis repository is wired or
  /// the key can't be derived.
  Future<List<ReviewAxisResult>> _loadAxisResults(
    ReviewSpaceAssociation association,
  ) async {
    final repo = _reviewAxisResults;
    final key = _studioKey(association);
    if (repo == null || key == null) {
      return const [];
    }
    return repo.forPr(association.workspaceId, key);
  }

  /// Derives the three token axes (correctness/security/testGap) from the open
  /// findings and upserts them so the review dashboard shows all six axes from
  /// both engines. Token axes are advisory (`gated: false`) — the finding
  /// priorities already drive the verdict, so they must not double-count.
  Future<void> _upsertTokenAxes(
    ReviewSpaceAssociation association,
    List<ReviewNodePayload> openPayloads,
    Map<ReviewAxis, String> axisNotes,
  ) async {
    final repo = _reviewAxisResults;
    final key = _studioKey(association);
    if (repo == null || key == null) {
      return;
    }
    const tokenAxes = [
      ReviewAxis.correctness,
      ReviewAxis.security,
      ReviewAxis.testGap,
    ];
    for (final axis in tokenAxes) {
      final forAxis = openPayloads
          .where((p) => p.axis == axis)
          .toList(growable: false);
      if (forAxis.isEmpty) {
        // No findings on this axis, but an external signal (a failing CI job,
        // say) may still have something to say about it. Never invent a
        // verdict here — that is the deterministic pass's job — only attach
        // the note to whatever row already exists.
        //
        // A row an EARLIER pass wrote from its findings is a different
        // matter: those findings are gone, and a `fail` left standing would
        // keep rendering under a review that found nothing on the axis.
        final note = axisNotes[axis];
        final existing = await repo.forPr(association.workspaceId, key);
        for (final row in existing) {
          if (row.axis != axis) {
            continue;
          }
          final stale = !row.gated && row.findingsCount > 0;
          if (!stale && (note == null || note.isEmpty)) {
            break;
          }
          await repo.upsert(
            association.workspaceId,
            key,
            ReviewAxisResult(
              axis: axis,
              verdict: stale ? ReviewAxisVerdict.pass : row.verdict,
              findingsCount: stale ? 0 : row.findingsCount,
              gated: row.gated,
              confidence: stale ? 1 : row.confidence,
              note: note == null || note.isEmpty
                  ? (stale ? '' : row.note)
                  : (stale ? note : _mergeNote(row.note, note)),
            ),
          );
          break;
        }
        continue;
      }
      final hasP0 = forAxis.any((p) => p.priority == ReviewNodePriority.p0);
      final hasP1 = forAxis.any((p) => p.priority == ReviewNodePriority.p1);
      final avgConfidence =
          forAxis.map((p) => p.confidence).reduce((a, b) => a + b) /
          forAxis.length;
      await repo.upsert(
        association.workspaceId,
        key,
        ReviewAxisResult(
          axis: axis,
          verdict: hasP0
              ? ReviewAxisVerdict.fail
              : (hasP1 ? ReviewAxisVerdict.warn : ReviewAxisVerdict.pass),
          findingsCount: forAxis.length,
          // Advisory: the finding priorities already drive the verdict, so
          // token axes surface in the dashboard without re-gating it.
          gated: false,
          confidence: avgConfidence,
          note: axisNotes[axis] ?? '',
        ),
      );
    }
  }

  String _mergeNote(String existing, String addition) {
    if (existing.isEmpty) {
      return addition;
    }
    if (existing.contains(addition)) {
      return existing;
    }
    return '$existing; $addition';
  }

  String _renderSummary({
    required ReviewVerdict verdict,
    required List<_ClassifiedNode> consensusReady,
    required List<_ClassifiedNode> needsAdjudication,
    String? editorialNote,
    ReviewWalkthroughSummary? walkthrough,
    FindingDelta? delta,
    String? previousHeadSha,
    Set<String> nitpickIds = const {},
    ReviewEffortEstimate? effort,
    List<String> incompletePasses = const [],
  }) {
    final incompleteNote = incompletePasses.isEmpty
        ? null
        : '**Not fully reviewed.** ${incompletePasses.map((p) => 'The $p '
                  'review did not complete').join('. ')}. That area is not '
              'covered by this verdict.';
    final demoted = <_ClassifiedNode>[];
    void split(List<_ClassifiedNode> from, List<_ClassifiedNode> into) {
      for (final c in from) {
        (nitpickIds.contains(c.message.id) ? demoted : into).add(c);
      }
    }

    final readyPromoted = <_ClassifiedNode>[];
    final adjudicationPromoted = <_ClassifiedNode>[];
    split(consensusReady, readyPromoted);
    split(needsAdjudication, adjudicationPromoted);
    final promotedCount = readyPromoted.length + adjudicationPromoted.length;

    // A clean review is one line.
    //
    // The most-read review is the one that found nothing, and a reader who has
    // to scroll a verdict banner, a walkthrough and two empty sections to learn
    // that stops opening them. Everything the review computed is still in the
    // message metadata for the app to render; the body just stops narrating it.
    if (promotedCount == 0 && demoted.isEmpty) {
      final buf = StringBuffer()
        ..writeln(
          incompleteNote == null
              ? _renderCleanLine(verdict, delta)
              : '**No issues found in the parts that were reviewed.**',
        );
      if (incompleteNote != null) {
        buf
          ..writeln()
          ..writeln(incompleteNote);
      }
      if (delta != null && !delta.isEmpty) {
        buf
          ..writeln()
          ..writeln(_renderDelta(delta, previousHeadSha));
      }
      return buf.toString();
    }

    final buf = StringBuffer();
    buf.writeln('# Review summary');
    buf
      ..writeln()
      ..writeln(_renderVerdictBanner(verdict, effort));
    if (incompleteNote != null) {
      buf
        ..writeln()
        ..writeln(incompleteNote);
    }
    if (delta != null && !delta.isEmpty) {
      buf
        ..writeln()
        ..writeln(_renderDelta(delta, previousHeadSha));
    }
    if (walkthrough != null) {
      buf
        ..writeln()
        ..writeln(_renderWalkthrough(walkthrough));
    }
    if (verdict.axisResults.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(_renderAxes(verdict));
    }
    if (editorialNote != null && editorialNote.trim().isNotEmpty) {
      buf
        ..writeln()
        ..writeln(editorialNote.trim());
    }
    buf
      ..writeln()
      ..writeln('## Consensus-ready (${readyPromoted.length})');
    if (readyPromoted.isEmpty) {
      buf.writeln('_None._');
    } else {
      for (final c in readyPromoted) {
        buf.writeln(_renderNodeLine(c));
      }
    }
    buf
      ..writeln()
      ..writeln('## Needs adjudication (${adjudicationPromoted.length})');
    if (adjudicationPromoted.isEmpty) {
      buf.writeln('_None._');
    } else {
      for (final c in adjudicationPromoted) {
        buf.writeln(_renderNodeLine(c));
      }
    }
    if (demoted.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(_renderNitpicks(demoted));
    }
    return buf.toString();
  }

  /// The whole body of a review that found nothing worth reporting.
  ///
  /// States the outcome and stops. The verdict, the axes and the counts are all
  /// still in the message metadata — this is the narration, and there is
  /// nothing to narrate.
  String _renderCleanLine(ReviewVerdict v, FindingDelta? delta) {
    final resolved = delta?.resolvedSinceLast.length ?? 0;
    if (resolved > 0 && v.overall == ReviewVerdictOverall.ship) {
      return '**All reported issues were addressed.**';
    }
    final tag = switch (v.overall) {
      ReviewVerdictOverall.ship => '',
      ReviewVerdictOverall.hold => ' Holding on a non-finding signal.',
      ReviewVerdictOverall.block => ' Blocked by a failing gate.',
    };
    return '**No issues found.**$tag';
  }

  /// The findings this level set aside, in a collapsed group.
  ///
  /// Collapsed rather than omitted, and counted in its own heading, so the
  /// reader can see there is something there and decide for themselves. Both
  /// surfaces that render this markdown expand `<details>`.
  String _renderNitpicks(List<_ClassifiedNode> demoted) {
    final buf = StringBuffer()
      ..writeln('<details>')
      ..writeln('<summary>Nitpicks (${demoted.length})</summary>')
      ..writeln();
    for (final c in demoted) {
      buf.writeln(_renderNodeLine(c));
    }
    buf
      ..writeln()
      ..writeln('</details>');
    return buf.toString().trimRight();
  }

  String _renderWalkthrough(ReviewWalkthroughSummary w) {
    final buf = StringBuffer()..writeln('## Walkthrough');
    if (w.headline.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(w.headline);
    }
    // Areas first as a table, so the change can be read as a handful of
    // concerns rather than a file list. Twelve files that moved for one reason
    // are one row.
    final withFiles = w.areas.where((a) => a.files.isNotEmpty).toList();
    if (withFiles.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('| Area | Files | Summary |')
        ..writeln('|---|---|---|');
      for (final area in withFiles) {
        buf.writeln(
          '| ${_cell(area.title)} | ${_renderFileCell(area.files)} '
          '| ${_cell(area.bullets.join(' '))} |',
        );
      }
    }
    for (final area in w.areas) {
      buf
        ..writeln()
        ..writeln('### ${area.title}');
      for (final bullet in area.bullets) {
        buf.writeln('- $bullet');
      }
    }
    if (w.riskNotes.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('### Risks');
      for (final risk in w.riskNotes) {
        buf.writeln('- $risk');
      }
    }
    return buf.toString().trimRight();
  }

  /// One table cell's worth of text: pipes escaped and newlines flattened, so
  /// a bullet containing either does not break the row it sits in.
  String _cell(String raw) =>
      raw.replaceAll('|', r'\|').replaceAll(RegExp(r'\s*\n\s*'), ' ').trim();

  /// The files for one area. Capped, because a cohort can carry hundreds and a
  /// table cell listing them all is a table nobody can read; the remainder is
  /// counted rather than silently dropped.
  String _renderFileCell(List<String> files) {
    const cap = 6;
    final shown = files.take(cap).map((f) => '`${_cell(f)}`').join('<br>');
    final rest = files.length - cap;
    return rest > 0 ? '$shown<br>_+$rest more_' : shown;
  }

  String _renderVerdictBanner(ReviewVerdict v, [ReviewEffortEstimate? effort]) {
    final pct = (v.confidence * 100).round();
    final tag = switch (v.overall) {
      ReviewVerdictOverall.ship => 'SHIP',
      ReviewVerdictOverall.hold => 'HOLD',
      ReviewVerdictOverall.block => 'BLOCK',
    };
    final effortLine = effort == null
        ? ''
        : '\n\n**Estimated review effort** — ${effort.score} '
              '(${effort.band}) · ~${effort.minutes} min';
    return '## Verdict: $tag ($pct% confidence)\n\n${v.explanation}\n\n'
        '**Counts** — P0: ${v.p0Count} · P1: ${v.p1Count} · P2: ${v.p2Count} '
        '· P3: ${v.p3Count}$effortLine';
  }

  String _renderAxes(ReviewVerdict v) {
    final buf = StringBuffer()..writeln('## Axes');
    for (final a in v.axisResults) {
      final gate = a.blocks ? ' — **blocking**' : (a.gated ? ' (gated)' : '');
      buf.writeln(
        '- **${a.axis.wireName}**: ${a.verdict.name}'
        '${a.findingsCount > 0 ? ' · ${a.findingsCount} finding(s)' : ''}'
        '$gate',
      );
    }
    return buf.toString().trimRight();
  }

  String _renderNodeLine(_ClassifiedNode c) {
    final p = c.payload;
    final anchor = p.anchor.filePath != null
        ? ' (`${p.anchor.filePath}${p.anchor.lineNumber != null ? ':${p.anchor.lineNumber}' : ''}`)'
        : '';
    final summary = c.message.content.split('\n').first;
    final conf = (p.confidence * 100).round();
    // Category and effort ride along when the reviewer supplied them. Severity
    // is already carried by the priority tag, so it is not repeated.
    final labels = <String>[
      if (p.category != null) _categoryLabel(p.category!),
      if (p.effort != null) _effortLabel(p.effort!),
    ];
    final labelPart = labels.isEmpty ? '' : ' · ${labels.join(' · ')}';
    return '- **${p.kind.name}** · ${p.priority.name.toUpperCase()}$labelPart '
        '($conf%) $summary$anchor';
  }

  static String _categoryLabel(ReviewFindingCategory c) => switch (c) {
    ReviewFindingCategory.security => 'security',
    ReviewFindingCategory.stability => 'stability',
    ReviewFindingCategory.dataIntegrity => 'data integrity',
    ReviewFindingCategory.correctness => 'correctness',
    ReviewFindingCategory.performance => 'performance',
    ReviewFindingCategory.maintainability => 'maintainability',
  };

  static String _effortLabel(ReviewFindingEffort e) => switch (e) {
    ReviewFindingEffort.quickWin => 'quick win',
    ReviewFindingEffort.moderate => 'moderate',
    ReviewFindingEffort.heavyLift => 'heavy lift',
  };
}

class _ClassifiedNode {
  _ClassifiedNode({required this.message, required this.payload});

  final Message message;
  final ReviewNodePayload payload;
}
