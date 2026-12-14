import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/pr_events.dart';
import 'package:cc_domain/core/domain/services/cache_stats.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/commit_status.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/job_run_detail.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_label.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_thread_state.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_stack.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_timeline_event.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/entities/reaction_group.dart';
import 'package:cc_domain/features/pr_review/domain/entities/workflow_graph.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_state_repositories.dart';
import 'package:cc_domain/features/pr_review/domain/services/diff_parser.dart';
import 'package:cc_domain/features/pr_review/domain/services/pr_change_signals.dart';
import 'package:cc_domain/features/pr_review/domain/sources/pr_diff_source.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/image_diff_resolution.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pr_review_cache_kinds.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_persistence/database/cache/cache_database.dart';
import 'package:cc_persistence/database/daos/cache_dao.dart';
import 'package:cc_persistence/database/daos/review_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_server_core/src/pr_review/pr_cache_codec.dart';
import 'package:rhttp/rhttp.dart';

part 'pr_review/cached_pr_review_helpers.dart';
part 'pr_review/pr_cache_state.dart';
part 'pr_review/withheld_patches.dart';

/// SWR-cached [PrReviewRepository] for one fixed `(workspace, owner, repo)`.
///
/// It outlives an idle close of the workspace's files (the RPC catalog keeps
/// one per member and repository), so it holds no database: each call asks
/// for the open one.
///
/// Forge-agnostic over [ForgePrClient] + [PrCacheCodec]; missing capabilities throw [ForgeUnsupportedError].
class CachedPrReviewRepository implements PrReviewRepository {
  /// Creates a new `CachedPrReviewRepository` over one workspace's database.
  CachedPrReviewRepository({
    required this._workspaceId,
    required WorkspaceDatabase Function() db,
    required CacheDatabase Function() cacheDb,
    required this._cacheMemberId,
    required this._draftUserId,
    required this._codeOwners,
    required ForgePrClient forgeClient,
    required this._owner,
    required this._repo,
    required this._apiDiffSource,
    required this._localDiffSource,
    this._localCheckoutPath,
    this._eventBus,
    this._blobStore,
    ImageDiffer? imageDiffer,
    PrChangeSignals? changeSignals,
  }) : _openDb = db,
       _openCacheDb = cacheDb,
       _client = forgeClient,
       _signals = changeSignals,
       _imageDiffer = imageDiffer ?? const ImageDiffer();

  final String _workspaceId;
  final WorkspaceDatabase Function() _openDb;
  final CacheDatabase Function() _openCacheDb;

  /// The member whose review drafts this repository reads and writes, or null
  /// when it acts for no person (automation): there is then no draft.
  final String? _draftUserId;

  CacheDao get _cache => _openCacheDb().cacheDao;

  /// Reviewers a forge once flagged as code owners: state the forge forgets,
  /// so it is kept in a table of its own rather than in the cache.
  final PrCodeOwnerRepository _codeOwners;

  ReviewDao get _draft => _openDb().reviewDao;

  final ForgePrClient _client;
  final String _owner;
  final String _repo;
  final PrDiffSource _apiDiffSource;
  final PrDiffSource _localDiffSource;
  final String? _localCheckoutPath;
  final DomainEventBus? _eventBus;
  final BlobStore? _blobStore;
  final ImageDiffer _imageDiffer;

  /// Live-update bus: when present, every `watch*` stream stays open after its
  /// initial SWR pass and re-validates whenever a [PrChangeSignal] for its PR
  /// arrives (from the open-PR poller, the notifications poller, or a local
  /// mutation). When null (tests, token-less hosts) the streams are one-shot:
  /// cache, then fetch, then complete.
  final PrChangeSignals? _signals;

  String get _repoFullName => '$_owner/$_repo';

  /// Null when the repo is linked to the workspace: its cached rows are shared
  /// by every member (each call is still gated by the member's repo grant).
  /// Otherwise the member these rows belong to — a private PR one member's
  /// credential fetched is never served to another member.
  final String? _cacheMemberId;

  /// The repo part of every cache key: `owner/repo`, or `u:<member>|owner/repo`
  /// when the rows are one member's ([_cacheMemberId]).
  String get _cacheRepo => switch (_cacheMemberId) {
    null => _repoFullName,
    final member => 'u:$member|$_repoFullName',
  };

  /// Cache key for PR-scoped kinds. Carries the repo so two linked repos with
  /// the same PR number can never collide inside one workspace's cache (the
  /// caches table is keyed `(workspaceId, kind, key)` with no repo dimension).
  String _prKey(int prNumber) => '$_cacheRepo#$prNumber';

  /// Cache key for SHA-scoped kinds (check runs, commit files), repo-prefixed
  /// for the same collision-safety reason as [_prKey].
  String _shaKey(String sha) => '$_cacheRepo|$sha';

  /// Publishes a change signal for [prNumber] so every open watch stream for
  /// it (this or any other subscriber's) re-runs its SWR pass.
  void _notifyPrChanged(int prNumber) {
    _signals?.notify(
      workspaceId: _workspaceId,
      repoFullName: _repoFullName,
      prNumber: prNumber,
    );
  }

  /// Wraps a token-driven stream so that cancelling the subscription — e.g. a
  /// Riverpod `autoDispose` provider tearing down when the user navigates away
  /// from a PR — immediately cancels the [ForgeCancelToken], aborting any in-flight
  /// GitHub request.
  ///
  /// An `async*` `finally` can't achieve this: while the generator is suspended
  /// at an `await`, its `finally` only runs once that await completes — so the
  /// request would finish (defeating the point) before being "cancelled". A
  /// [StreamController]'s `onCancel` fires as soon as the consumer unsubscribes,
  /// so the token is cancelled right away and rhttp aborts the request.
  Stream<T> _cancellable<T>(
    Stream<T> Function(ForgeCancelToken cancelToken) build,
  ) {
    final cancelToken = ForgeCancelToken();
    final controller = StreamController<T>();
    StreamSubscription<T>? sub;
    controller
      ..onListen = () {
        sub = build(cancelToken).listen(
          controller.add,
          onError: controller.addError,
          onDone: controller.close,
        );
      }
      ..onCancel = () async {
        // Returns at once: the token's `whenCancelRequested` (raced in
        // [_nextSignal]) is what unblocks a suspended generator, and the
        // adapters abort their in-flight requests off the same signal.
        cancelToken.cancel();
        await sub?.cancel();
      };
    return controller.stream;
  }

  /// Whether [error] is an rhttp request cancellation — the benign signal that
  /// a subscriber unsubscribed (e.g. an `autoDispose` provider tearing down
  /// when the user navigates away from, or presses back on, a PR), which fires
  /// the [ForgeCancelToken] via [_cancellable]'s `onCancel`.
  ///
  /// A cancellation must NEVER propagate as a stream error. The subscription is
  /// already gone, so it would surface as an unhandled error in the server's
  /// root isolate — which is fatal — and the abrupt VM teardown then races the
  /// drift background isolate's sqlite finalizers into a `sqlite3_finalize`
  /// segfault. Every `await` on a [ForgeCancelToken]-driven call inside these
  /// generators is guarded with this check and a quiet `return`.
  static bool _isCancellation(Object error) => error is RhttpCancelException;

  Stream<T> _swr<T>({
    required String kind,
    required String key,
    required FutureOr<T> Function(String cached) decode,
    required Future<T> Function(ForgeCancelToken? cancelToken) fetch,
    required FutureOr<String> Function(T fresh) encode,
    Future<bool> Function(T cached, ForgeCancelToken cancelToken)?
    skipRevalidate,
    Future<void> Function(T? previous, T fresh)? onBeforeStore,
    int? reactToPr,
    bool reactToChecks = false,
  }) {
    return _cancellable(
      (cancelToken) => _swrInner(
        cancelToken,
        kind: kind,
        key: key,
        decode: decode,
        fetch: fetch,
        encode: encode,
        skipRevalidate: skipRevalidate,
        onBeforeStore: onBeforeStore,
        reactToPr: reactToPr,
        reactToChecks: reactToChecks,
      ),
    );
  }

  Stream<T> _swrInner<T>(
    ForgeCancelToken cancelToken, {
    required String kind,
    required String key,
    required FutureOr<T> Function(String cached) decode,
    required Future<T> Function(ForgeCancelToken? cancelToken) fetch,
    required FutureOr<String> Function(T fresh) encode,
    Future<bool> Function(T cached, ForgeCancelToken cancelToken)?
    skipRevalidate,
    Future<void> Function(T? previous, T fresh)? onBeforeStore,
    int? reactToPr,
    bool reactToChecks = false,
  }) async* {
    final state = _SwrState();
    yield* _swrPass(
      cancelToken,
      state,
      kind: kind,
      key: key,
      decode: decode,
      fetch: fetch,
      encode: encode,
      skipRevalidate: skipRevalidate,
      onBeforeStore: onBeforeStore,
      isFirstPass: true,
    );
    if (state.cancelled || cancelToken.isCancelled) {
      return;
    }

    // Reactive phase: stay subscribed and re-validate on every change signal
    // for this PR. Without a signals bus (or for kinds that don't react) the
    // stream completes after the first pass.
    final signals = _signals;
    if (signals == null || reactToPr == null) {
      return;
    }
    final iterator = StreamIterator(
      signals.watch(
        workspaceId: _workspaceId,
        repoFullName: _repoFullName,
        prNumber: reactToPr,
      ),
    );
    try {
      while (true) {
        final signal = await _nextSignal(iterator, cancelToken);
        if (signal == null) {
          return;
        }
        if (signal.checksOnly && !reactToChecks) {
          continue;
        }
        yield* _swrPass(
          cancelToken,
          state,
          kind: kind,
          key: key,
          decode: decode,
          fetch: fetch,
          encode: encode,
          skipRevalidate: skipRevalidate,
          onBeforeStore: onBeforeStore,
          isFirstPass: false,
        );
        if (state.cancelled || cancelToken.isCancelled) {
          return;
        }
      }
    } finally {
      unawaited(iterator.cancel());
    }
  }

  /// Waits for the next change signal, returning null when the signal stream
  /// closes OR the subscriber cancels.
  ///
  /// The race against the token's cancellation is load-bearing: an `async*`
  /// generator only honors cancellation at a `yield`, so a bare
  /// `iterator.moveNext()` on a quiet signal stream would suspend the
  /// generator indefinitely and deadlock [_cancellable]'s `onCancel` (which
  /// awaits the generator's teardown). `ForgeCancelToken.whenCancelRequested`
  /// completes the moment `cancel()` is called, before the native-ref wait, so
  /// racing it releases the generator immediately.
  static Future<PrChangeSignal?> _nextSignal(
    StreamIterator<PrChangeSignal> iterator,
    ForgeCancelToken cancelToken,
  ) async {
    final hasNext = await Future.any<bool>([
      iterator.moveNext(),
      cancelToken.whenCancelRequested.then((_) => false),
    ]);
    if (!hasNext || cancelToken.isCancelled) {
      return null;
    }
    return iterator.current;
  }

  /// One stale-while-revalidate pass over `(kind, key)`:
  ///
  ///  1. yield the cached value if it differs from the last emission (a signal
  ///     may follow another writer's fresh cache write — serve it with no
  ///     network call);
  ///  2. honor [skipRevalidate] (the cheap freshness probe);
  ///  3. fetch, persist and yield when the payload actually changed.
  ///
  /// [state] carries the dedupe fingerprint across passes so a re-validation
  /// that finds nothing new emits nothing. Errors follow the original SWR
  /// contract: cancellations end the stream quietly, a first-pass fetch
  /// failure with no cache rethrows and any later failure is swallowed so a
  /// transient GitHub hiccup can't kill a long-lived subscription.
  Stream<T> _swrPass<T>(
    ForgeCancelToken cancelToken,
    _SwrState state, {
    required String kind,
    required String key,
    required FutureOr<T> Function(String cached) decode,
    required Future<T> Function(ForgeCancelToken? cancelToken) fetch,
    required FutureOr<String> Function(T fresh) encode,
    Future<bool> Function(T cached, ForgeCancelToken cancelToken)?
    skipRevalidate,
    Future<void> Function(T? previous, T fresh)? onBeforeStore,
    required bool isFirstPass,
  }) async* {
    final cached = await _cache.read(_workspaceId, kind, key);
    final hadCache = cached != null;
    // SWR: a "hit" here means the pass could serve something immediately. That
    // is the number worth watching for this cache: it is what decides whether a
    // PR page paints instantly or waits on the forge. It no longer implies the
    // network ran — a first pass inside the freshness window below serves the
    // hit and stops.
    if (hadCache) {
      _swrStats.hit();
    } else {
      _swrStats.miss();
    }
    T? cachedModel;
    if (cached != null) {
      try {
        final decoded = await decode(cached);
        // Encode once and reuse: emission dedupe and the post-fetch comparison
        // share the normalized form (and, via the isolate helpers, heavy
        // payloads serialize off the main thread).
        final encoded = await encode(decoded);
        cachedModel = decoded;
        if (encoded != state.lastEncoded) {
          yield decoded;
          state.lastEncoded = encoded;
        }
      } catch (_) {}
    }

    // A subscription that mounts moments after the last successful
    // revalidation serves the cache and stops there. The stream still enters
    // its reactive phase below, so a real change still arrives — this only
    // suppresses the redundant ask, and only on the first pass.
    if (cachedModel != null &&
        isFirstPass &&
        _isRevalidatedRecently(kind, key)) {
      return;
    }

    if (cachedModel != null && skipRevalidate != null) {
      try {
        if (await skipRevalidate(cachedModel, cancelToken)) {
          return;
        }
      } on Object catch (error) {
        // The freshness probe makes its own network call (e.g. the diff path
        // fetches the PR to compare head/base SHAs). If the subscriber went
        // away mid-probe that surfaces as a cancellation — stop quietly rather
        // than let it escape this already-cancelled generator as a fatal
        // unhandled error. A non-cancel probe failure (transient hiccup) just
        // falls through to a full revalidation below.
        if (_isCancellation(error)) {
          state.cancelled = true;
          return;
        }
      }
    }

    try {
      final fresh = await _singleFlightFetch<T>(kind, key, fetch, cancelToken);
      final freshEncoded = await encode(fresh);
      if (onBeforeStore != null) {
        await onBeforeStore(cachedModel, fresh);
      }
      // Stamped only when the row was actually rewritten. An oversized payload
      // is refused by [_putBounded] and the OLD row survives; stamping there
      // would vouch for a row nobody refreshed and let the next subscriber
      // serve it while skipping the fetch that would have replaced it.
      if (await _putBounded(kind, key, freshEncoded)) {
        _stampRevalidated(kind, key);
      }
      if (freshEncoded != state.lastEncoded) {
        yield fresh;
        state.lastEncoded = freshEncoded;
      }
    } on Object catch (error) {
      // A cancellation means the subscriber unsubscribed; never resurface it as
      // a stream error (it would be unhandled and abort the process), even when
      // there is no cache to fall back on. Only a genuine first-pass fetch
      // failure with no cached value is worth surfacing.
      if (_isCancellation(error)) {
        state.cancelled = true;
        return;
      }
      if (isFirstPass && !hadCache) {
        rethrow;
      }
    }
  }

  /// Per-entry ceiling for a cached PR payload.
  ///
  /// The `caches` table has no size cap between the daily retention sweeps and
  /// a PR diff "can run to megabytes per row" (its own comment), so one
  /// session browsing large PRs could add hundreds of MB to a workspace file
  /// before anything reclaimed it. 8 MB is generous next to a normal PR and
  /// still bounds the pathological one.
  static const int _maxCachedEntryChars = 8 * 1024 * 1024;

  /// Writes [encoded] unless it exceeds [_maxCachedEntryChars].
  ///
  /// A refused entry is LOGGED, not silent: skipping the store means that PR
  /// re-fetches on every visit, which is a real behaviour change and should be
  /// visible to whoever wonders why one PR is always slow.
  Future<bool> _putBounded(String kind, String key, String encoded) async {
    if (encoded.length > _maxCachedEntryChars) {
      CcInfraLog.warning(
        'PR cache: refusing to store $kind/$key '
        '(${encoded.length ~/ (1024 * 1024)}MB exceeds the '
        '${_maxCachedEntryChars ~/ (1024 * 1024)}MB per-entry cap) — this '
        'payload will be re-fetched on every visit',
      );
      _swrStats.evicted();
      return false;
    }
    await _cache.put(_workspaceId, kind, key, encoded);
    return true;
  }

  /// Hit/miss counters for the PR stale-while-revalidate layer.
  static final CacheStats _swrStats = CacheStatsRegistry.instance.of('pr_swr');

  /// In-flight upstream fetches, keyed by `(kind, key, T)`.
  ///
  /// A PR page opens ~6 watch streams at once (detail, diff, files, reviews,
  /// comments, timeline) and a change signal fans out to all of them; any two
  /// subscribers on the same kind+key would otherwise each issue their own
  /// forge request for identical bytes. `MediaCache._inflight` is the in-repo
  /// template for this.
  final Map<String, _InflightFetch> _inflightFetches = {};

  /// How long a freshly-revalidated cache entry is trusted before a new background revalidation.
  ///
  /// Shorter than the disk TTL: SWR serves stale while refreshing; this soft TTL starts the refresh
  /// early enough that a viewer rarely waits on the forge. Keyed per `(kind, key)`.
  static const Map<String, Duration> _revalidateWindows = {
    _Kind.prDetail: Duration(seconds: 20),
    _Kind.prReviews: Duration(seconds: 20),
    _Kind.prReviewComments: Duration(seconds: 20),
    _Kind.prIssueComments: Duration(seconds: 20),
    _Kind.prTimelineEvents: Duration(seconds: 30),
    _Kind.prReviewerState: Duration(seconds: 20),
    // Checks move fastest of anything here and are the one surface an operator
    // stares at waiting for a change, so the window is short enough to feel
    // live even if a signal is missed.
    _Kind.prCheckRuns: Duration(seconds: 10),
    _Kind.prCommitStatuses: Duration(seconds: 10),
    // A commit list only changes on a push, which always signals.
    _Kind.prCommits: Duration(seconds: 120),
    // Keyed by an immutable SHA — the content cannot change under the key.
    _Kind.prCommitFiles: Duration(minutes: 30),
  };

  /// When each `(kind, key)` last completed a successful revalidation.
  ///
  /// In-process and per-repository-instance, deliberately: it is a de-duplication
  /// window, not a durability claim, and the repository instances are already
  /// cached per (workspace, repo, acting user). A restart simply revalidates
  /// once more.
  final Map<String, DateTime> _lastRevalidated = {};

  bool _isRevalidatedRecently(String kind, String key) {
    final window = _revalidateWindows[kind];
    if (window == null) {
      return false;
    }
    final at = _lastRevalidated['$kind|$key'];
    if (at == null) {
      return false;
    }
    return DateTime.now().difference(at) < window;
  }

  /// Stamps `(kind, key)` as just revalidated.
  ///
  /// Called ONLY where the cache row was actually rewritten. Stamping anywhere
  /// else would let a probe's in-memory success vouch for a cache row nobody
  /// refreshed, and the next subscriber would serve that stale row and skip the
  /// fetch that would have fixed it.
  void _stampRevalidated(String kind, String key) {
    if (!_revalidateWindows.containsKey(kind)) {
      return;
    }
    _lastRevalidated['$kind|$key'] = DateTime.now();
  }

  /// Drops the freshness stamps for [key] across every PR-scoped kind.
  ///
  /// An explicit invalidation must be authoritative: the caller deleted the
  /// cache rows precisely because it wants the network hit, and a surviving
  /// stamp would let the next subscriber skip it.
  void _clearRevalidateStamps(String key) {
    _lastRevalidated.removeWhere((k, _) => k.endsWith('|$key'));
  }

  /// Runs [fetch] once per `(kind, key)`, sharing the result with concurrent
  /// callers.
  ///
  /// A waiter whose leader was CANCELLED (the leading subscriber unsubscribed
  /// mid-flight) re-issues the fetch itself rather than inheriting a
  /// cancellation it never asked for — the same waiter-re-initiation the media
  /// cache documents.
  Future<T> _singleFlightFetch<T>(
    String kind,
    String key,
    Future<T> Function(ForgeCancelToken? cancelToken) fetch,
    ForgeCancelToken cancelToken,
  ) async {
    final id = '$kind|$key|$T';
    final existing = _inflightFetches[id];
    if (existing != null) {
      try {
        return await existing.future as T;
      } on Object catch (error) {
        if (!_isCancellation(error)) {
          rethrow;
        }
        // Fall through and lead the next attempt ourselves.
      }
    }
    final entry = _InflightFetch(fetch(cancelToken));
    _inflightFetches[id] = entry;
    try {
      return await entry.future as T;
    } finally {
      // Only the leader clears its OWN entry — a waiter that re-led after a
      // cancellation may have replaced it.
      if (identical(_inflightFetches[id], entry)) {
        _inflightFetches.remove(id);
      }
    }
  }

  // JSON (de)serialization for the on-disk cache runs through the isolate
  // helpers so a large blob (a PR file list with patches, a long comment
  // thread) is parsed/serialized off the UI thread. Small blobs stay inline —
  // the helpers are threshold-guarded. Pass `large: true` when encoding a
  // collection that can grow big; single-object writes stay on the main isolate
  // where the isolate hand-off would cost more than the encode.
  Future<String> _encodeJson(Object? value, {bool large = false}) =>
      encodeJsonInIsolate(value, large: large);

  Future<List<Map<String, dynamic>>> _decodeJsonList(String raw) =>
      decodeJsonListInIsolate(raw);

  Future<Map<String, dynamic>?> _decodeJsonMap(String raw) =>
      decodeJsonMapInIsolate(raw);

  /// Watches the full pull request detail, served from cache with SWR
  /// revalidation, then kept live via change signals.
  @override
  Stream<PullRequest?> watchPullRequest(int prNumber) {
    return _swr<PullRequest?>(
      kind: _Kind.prDetail,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async =>
          PrCacheCodec.pullRequestFromCache(await _decodeJsonMap(raw)),
      fetch: (token) => _fetchPrDetail(prNumber, token),
      encode: (fresh) async => fresh == null
          ? 'null'
          : await _encodeJson(PrCacheCodec.pullRequestToCache(fresh)),
      onBeforeStore: (previous, fresh) async {
        if (previous != null &&
            fresh != null &&
            (previous.headSha != fresh.headSha ||
                previous.baseSha != fresh.baseSha)) {
          final key = _prKey(prNumber);
          await _cache.deleteEntry(_workspaceId, _Kind.prDiff, key);
          await _cache.deleteEntry(_workspaceId, _Kind.prFiles, key);
        }
      },
    );
  }

  /// The canonical `GET /pulls/{n}` (plus reaction enrichment).
  ///
  /// A named method rather than a closure inside [watchPullRequest] because
  /// [_probePrDetail] runs it through the SAME single-flight lane. Sharing the
  /// lane is only safe if both callers produce the identical, fully-enriched
  /// value — whoever leads writes what every waiter (including the detail SWR,
  /// which caches it) receives. A probe leading with a cheaper un-enriched
  /// fetch would poison the cached row with empty reactions.
  Future<PullRequest?> _fetchPrDetail(
    int prNumber,
    ForgeCancelToken? cancelToken,
  ) async {
    final pr = await _client.getPullRequest(prNumber, cancelToken: cancelToken);
    if (pr == null) {
      return null;
    }
    if (!_client.capabilities.reactions) {
      return pr;
    }
    try {
      return pr.copyWith(
        reactions: await _reactionGroupsWithUser(
          pr.reactions,
          target: ForgeReactionTarget.pullRequest,
          targetId: '$prNumber',
          prNumber: prNumber,
          cancelToken: cancelToken,
        ),
      );
    } catch (e) {
      CcInfraLog.error('PR Reactions: enrichment failed for #$prNumber: $e', e);
      return pr;
    }
  }

  /// Live PR detail, shared with any in-flight fetch (single-flight).
  ///
  /// Cache hit within soft TTL returns immediately; otherwise revalidates and updates the SWR entry.
  /// Cancellations are benign; other errors propagate.
  Future<PullRequest?> _probePrDetail(
    int prNumber,
    ForgeCancelToken cancelToken,
  ) async {
    return _singleFlightFetch<PullRequest?>(
      _Kind.prDetail,
      _prKey(prNumber),
      (token) => _fetchPrDetail(prNumber, token),
      cancelToken,
    );
  }

  /// The viewer's account name on this forge, resolved once and reused.
  ///
  /// Reaction enrichment needs it on every comment, and it is per-forge: the
  /// same operator is a different login on GitHub than on GitLab, so it is
  /// asked of the client that answered rather than read from a global setting.
  Future<String?> _currentLogin(ForgeCancelToken? token) async {
    if (_cachedLogin != null) {
      return _cachedLogin;
    }
    try {
      final user = await _client.getAuthenticatedUser(cancelToken: token);
      return _cachedLogin = user?.login;
    } catch (_) {
      return null;
    }
  }

  String? _cachedLogin;

  /// Marks which of [base]'s reactions belong to the viewer, and attaches the
  /// full reactor list for the hover card.
  ///
  /// Returns [base] unchanged on any failure: a missing "you reacted" highlight
  /// is a cosmetic loss, while a thrown error here would take down the whole
  /// comment stream.
  Future<List<ReactionGroup>> _reactionGroupsWithUser(
    List<ReactionGroup> base, {
    required ForgeReactionTarget target,
    required String targetId,
    required int prNumber,
    ForgeCancelToken? cancelToken,
  }) async {
    if (base.isEmpty || !_client.capabilities.reactions) {
      return base;
    }
    final currentUserLogin = await _currentLogin(cancelToken);
    if (currentUserLogin == null) {
      return base;
    }
    // One forge round trip PER REACTED COMMENT, and it ran again on every
    // revalidation pass — a PR with 30 reacted comments paid 30 requests each
    // time. The counts in [base] come from the comment payload itself, so they
    // are a free change detector for the thing this call resolves (who reacted,
    // and whether one of them is me): a toggle by anyone moves a count.
    final memoKey = '${target.name}|$targetId';
    final signature = [
      for (final g in base) '${g.content}:${g.count}',
    ].join(',');
    final memo = _reactorMemo[memoKey];
    if (memo != null &&
        memo.signature == signature &&
        DateTime.now().difference(memo.at) < _reactorMemoTtl) {
      return memo.groups;
    }
    try {
      final all = await _client.listReactions(
        target: target,
        targetId: targetId,
        prNumber: prNumber,
        cancelToken: cancelToken,
      );
      final myContents = <String>{};
      final byContent = <String, List<String>>{};
      for (final r in all) {
        if (r.login.isNotEmpty) {
          (byContent[r.content] ??= []).add(r.login);
        }
        if (r.login == currentUserLogin) {
          myContents.add(r.content);
        }
      }
      final resolved = [
        for (final g in base)
          g.copyWith(
            userReacted: myContents.contains(g.content),
            usernames: byContent[g.content] ?? const [],
          ),
      ];
      _rememberReactors(memoKey, signature, resolved);
      return resolved;
    } catch (e) {
      CcInfraLog.error('ReactionGroupsWithUser: failed: $e', e);
      return base;
    }
  }

  /// Resolved reactor lists, keyed by target and invalidated by the reaction
  /// COUNTS the comment payload already carries.
  ///
  /// TTL-bounded on top of the signature check because two opposite toggles
  /// between passes (one person adds 👍 while another removes one) leave the
  /// count unchanged, which would otherwise pin a stale hover-card roster for
  /// as long as the repository instance lived.
  static const Duration _reactorMemoTtl = Duration(minutes: 5);
  static const int _maxReactorMemoEntries = 512;
  final Map<
    String,
    ({String signature, DateTime at, List<ReactionGroup> groups})
  >
  _reactorMemo = {};

  void _rememberReactors(
    String key,
    String signature,
    List<ReactionGroup> groups,
  ) {
    _reactorMemo
      ..remove(key)
      ..[key] = (signature: signature, at: DateTime.now(), groups: groups);
    while (_reactorMemo.length > _maxReactorMemoEntries) {
      _reactorMemo.remove(_reactorMemo.keys.first);
    }
  }

  /// Reads and decodes the cached PR-detail blob ONCE.
  ///
  /// `_cachedHeadSha` / `_cachedBaseSha` / `_cachedChangedFiles` each used to
  /// do their own `_cache.read` plus a full `jsonDecode` of the whole detail
  /// payload; the files pass calls all three, so one pass decoded the same
  /// blob up to three times to pull three scalars out of it.
  Future<Map<String, dynamic>?> _cachedPrDetailMap(int prNumber) async {
    final raw = await _cache.read(
      _workspaceId,
      _Kind.prDetail,
      _prKey(prNumber),
    );
    if (raw == null) {
      return null;
    }
    return _decodeJsonMap(raw);
  }

  Future<String?> _cachedHeadSha(int prNumber) async =>
      (await _cachedPrDetailMap(prNumber))?['head_sha'] as String?;

  /// Watches the unified diff for a PR, revalidating only when head or base SHA changes.
  @override
  Stream<String> watchDiff(int prNumber) {
    return _swr<String>(
      kind: _Kind.prDiff,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) => raw,
      fetch: (token) =>
          _client.getPullRequestDiff(prNumber, cancelToken: token),
      encode: (fresh) => fresh,
      skipRevalidate: (_, cancelToken) async {
        // One read+decode of the cached detail for both SHAs.
        final detail = await _cachedPrDetailMap(prNumber);
        final cachedHead = detail?['head_sha'] as String?;
        if (cachedHead == null || cachedHead.isEmpty) {
          return false;
        }
        // A cache entry written before base SHA was tracked can't prove the
        // base branch hasn't moved — revalidate so it's rewritten with a base
        // SHA we can trust next time.
        final cachedBase = detail?['base_sha'] as String?;
        if (cachedBase == null || cachedBase.isEmpty) {
          return false;
        }

        final currentPr = await _probePrDetail(prNumber, cancelToken);
        // Forges render a three-dot diff (merge-base(base, head)…head): the
        // diff changes when EITHER the head advances or the base branch moves.
        // Only skip the refetch when both are unchanged.
        return currentPr?.headSha == cachedHead &&
            currentPr?.baseSha == cachedBase;
      },
    );
  }

  /// Watches the list of changed files for a PR.
  @override
  Stream<List<PrFile>> watchFiles(
    int prNumber, {
    bool includePatches = true,
  }) async* {
    await for (final load in watchFilesLoad(prNumber)) {
      if (load.files.isEmpty) {
        continue;
      }
      yield includePatches
          ? load.files
          : [for (final f in load.files) f.copyWith(patch: '')];
    }
  }

  /// Like [watchFiles] but also carries clone-progress information and
  /// whether the forge capped the list.
  @override
  Stream<PrFilesLoad> watchFilesLoad(int prNumber) {
    return _cancellable(
      (cancelToken) => _watchFilesLoad(prNumber, cancelToken),
    );
  }

  Stream<PrFilesLoad> _watchFilesLoad(
    int prNumber,
    ForgeCancelToken cancelToken,
  ) async* {
    final signals = _signals;
    final signalIterator = signals == null
        ? null
        : StreamIterator(
            signals.watch(
              workspaceId: _workspaceId,
              repoFullName: _repoFullName,
              prNumber: prNumber,
            ),
          );
    try {
      var isFirstPass = true;
      while (true) {
        yield* _filesLoadPass(
          prNumber,
          cancelToken,
          serveCachedFirst: isFirstPass,
        );
        if (cancelToken.isCancelled || signalIterator == null) {
          return;
        }
        isFirstPass = false;
        // Wait for the next relevant change signal; a checks-only tick can't
        // move the file set, so it never re-runs the (live-PR-probing) pass.
        var relevant = false;
        while (!relevant) {
          final signal = await _nextSignal(signalIterator, cancelToken);
          if (signal == null) {
            return;
          }
          relevant = !signal.checksOnly;
        }
      }
    } finally {
      unawaited(signalIterator?.cancel());
    }
  }

  Stream<PrFilesLoad> _filesLoadPass(
    int prNumber,
    ForgeCancelToken cancelToken, {
    required bool serveCachedFirst,
  }) async* {
    // Snapshot the cached detail BEFORE probing the live PR: `_probePrDetail`
    // shares the single-flight lane with `watchPullRequest`, which overwrites
    // `_Kind.prDetail` with the new head/base SHAs as soon as it resolves.
    // Reading after the probe would compare the new SHA against itself and
    // falsely reuse the stale cached file list.
    final cachedDetail = await _cachedPrDetailMap(prNumber);

    // Fetch the live PR first — we need changedFiles to decide the source and
    // to know whether to serve the file cache. One call covers both the SWR
    // check and the changedFiles routing decision.
    PullRequest? currentPr;
    try {
      currentPr = await _probePrDetail(prNumber, cancelToken);
    } catch (e) {
      CcInfraLog.error(
        'PR Files: getPullRequest failed while routing #$prNumber: $e',
        e,
      );
    }

    // Determine the changed-file count robustly. A transient failure of the
    // call above must NOT silently fall back to 0 — that would route a large
    // (>3000-file) PR to the API source, which is capped at 3000 files and
    // never clones, leaving the diff incomplete and pr_clones empty. Fall back
    // to the cached PR detail (populated by watchPullRequest) so the routing
    // decision survives a hiccup.
    var changedFiles = currentPr?.changedFiles ?? 0;
    if (changedFiles == 0) {
      final cachedCount = cachedDetail?['changed_files'];
      changedFiles = cachedCount is num ? cachedCount.toInt() : 0;
    }
    final useLocalGit = changedFiles > _githubFilesApiLimit;
    CcInfraLog.info(
      'PR Files: routing #$prNumber: changedFiles=$changedFiles useLocalGit=$useLocalGit',
    );

    // Read the cached file list.
    final cached = await _cache.read(
      _workspaceId,
      _Kind.prFiles,
      _prKey(prNumber),
    );
    List<PrFile>? cachedModel;
    if (cached != null) {
      try {
        cachedModel = (await _decodeJsonList(
          cached,
        )).map(PrCacheCodec.fileFromCache).toList(growable: false);
      } catch (_) {}
    }

    if (!useLocalGit) {
      // For API-backed (small) PRs: yield the cached list immediately so the
      // UI renders while we check freshness. Only on the first pass — a
      // signal-driven revalidation would re-emit data the subscriber already
      // holds.
      if (serveCachedFirst && cachedModel != null && cachedModel.isNotEmpty) {
        yield PrFilesLoad(files: cachedModel);
      }

      // SWR fast path: the file list is still current only when BOTH the head
      // and the base SHA are unchanged. GitHub's three-dot diff (and thus the
      // changed-file set) shifts when the base branch moves even if the head
      // is untouched, so head-SHA alone is not enough. A pre-base-sha cache
      // entry (cachedBase null/empty) falls through and re-fetches.
      //
      // A cache entry still holding a withheld patch also falls through, so an
      // entry written before the raw-diff backfill existed (or one whose
      // backfill could not complete) gets another attempt instead of serving
      // an empty body for as long as the PR head sits still.
      //
      // So does one whose line counts fall short of the PR's own totals: the
      // listing zeroed some files and their counts were never restored (the
      // per-file state call failed, or the entry predates it).
      if (cachedModel != null &&
          cachedModel.isNotEmpty &&
          !cachedModel.any(_isPatchWithheld) &&
          !_fallsShortOfPrTotals(cachedModel, currentPr)) {
        final cachedSha = cachedDetail?['head_sha'] as String?;
        final cachedBase = cachedDetail?['base_sha'] as String?;
        if (cachedSha != null &&
            cachedSha.isNotEmpty &&
            cachedBase != null &&
            cachedBase.isNotEmpty &&
            currentPr?.headSha == cachedSha &&
            currentPr?.baseSha == cachedBase) {
          return;
        }
      }
    }
    // For large PRs (useLocalGit == true) we intentionally skip the cache
    // yield — the cached list contains at most 3 000 files and is incomplete.
    // The UI will show the clone-progress card instead.

    final req = PrSourceRequest(
      prNumber: prNumber,
      owner: _owner,
      repo: _repo,
      baseRef: currentPr?.baseRef ?? 'main',
      headRef: currentPr?.headRef ?? '',
      headSha: currentPr?.headSha ?? '',
      changedFiles: changedFiles,
      workspaceId: _workspaceId,
      localCheckoutPath: _localCheckoutPath,
    );

    final source = useLocalGit ? _localDiffSource : _apiDiffSource;
    List<PrFile> lastFiles = const [];
    // Whether the forge capped the list; every later emission of this pass
    // carries it, so enrichment never makes a partial list read as whole.
    var truncated = false;

    try {
      await for (final load in source.watchFiles(req)) {
        lastFiles = load.files;
        truncated = load.truncated;
        yield load;
      }
    } on Object catch (error) {
      // The subscriber went away mid-clone/-fetch — stop without emitting a
      // spurious error load to a stream nobody is listening to.
      if (_isCancellation(error)) {
        return;
      }
      if (cachedModel == null || cachedModel.isEmpty) {
        yield PrFilesLoad(files: lastFiles, error: error, isComplete: true);
        return;
      }
      return;
    }

    // Enrich with what the forge keeps per file, where it keeps any: the
    // viewer's viewed state, and the line counts the listing dropped. GitHub's
    // files endpoint stops reporting counts and patches once a large PR
    // exhausts its diff budget, so such a file arrives as `+0 −0` with no
    // body; restoring its counts here is also what marks its patch as
    // withheld for the refill below. Skipped for the local-git source (it has
    // no forge coordinate) and for forges without the capability, whose
    // viewed state is local-only.
    if (!useLocalGit &&
        lastFiles.isNotEmpty &&
        _client.capabilities.viewedStateSync) {
      Map<String, PrFileForgeState> fileStates = const {};
      try {
        fileStates = await _client.getFileStates(
          prNumber,
          cancelToken: cancelToken,
        );
      } catch (e) {
        CcInfraLog.error(
          'PR Files: fetching per-file state failed for #$prNumber: $e',
          e,
        );
      }

      if (fileStates.isNotEmpty) {
        lastFiles = _applyForgeFileStates(lastFiles, fileStates);
        yield PrFilesLoad(
          files: lastFiles,
          isComplete: true,
          truncated: truncated,
        );
      }
    }

    // A forge drops a file's `patch` once that file's diff outgrows its
    // per-file response cap (GitHub withholds it somewhere north of ~100 KB),
    // so the file arrives with real +/- counts and an empty body — the viewer
    // then renders an expanded accordion with nothing inside it. The PR's raw
    // unified diff carries no such per-file cap, so fetch it once and splice
    // the withheld sections back in. When that diff itself is over GitHub's
    // 20 000-line cap the call 406s, and we fill from a local clone of the
    // PR ref instead — the same pipeline used for >3 000-file PRs. Done last
    // so the file tree and every normal patch have already reached the UI;
    // the oversized bodies fill in a beat later. Pure renames carry no patch
    // legitimately and are skipped, which is also what keeps the extra
    // request off the common path.
    if (!useLocalGit && lastFiles.any(_isPatchWithheld)) {
      await for (final load in _fillWithheldPatches(
        prNumber: prNumber,
        req: req,
        files: lastFiles,
        cancelToken: cancelToken,
      )) {
        lastFiles = load.files;
        yield PrFilesLoad(
          files: load.files,
          isComplete: load.isComplete,
          truncated: truncated,
          clonePhase: load.clonePhase,
          cloneMessage: load.cloneMessage,
          error: load.error,
        );
      }
    }

    // A capped list is never cached: served from the cache it would lose the
    // flag and read as the whole change on the next visit.
    if (lastFiles.isNotEmpty && !truncated) {
      final encoded = await _encodeJson(
        lastFiles.map(PrCacheCodec.fileToCache).toList(growable: false),
        large: true,
      );
      await _putBounded(_Kind.prFiles, _prKey(prNumber), encoded);
    }
  }

  /// Fills withheld patches from the PR's raw unified diff, then from a
  /// local clone of the PR ref when that diff is unavailable (GitHub 406s
  /// past 20 000 lines). Keeps the API file tree on screen while the clone
  /// runs so the UI does not flash empty.
  Stream<PrFilesLoad> _fillWithheldPatches({
    required int prNumber,
    required PrSourceRequest req,
    required List<PrFile> files,
    required ForgeCancelToken cancelToken,
  }) async* {
    var current = files;
    List<PrFile>? backfilled;
    final churn = _totalChurn(current);
    if (churn <= _githubDiffLineLimit) {
      backfilled = await _backfillWithheldPatches(
        prNumber,
        current,
        cancelToken,
      );
    } else {
      CcInfraLog.info(
        'PR Files: skipping raw-diff backfill for #$prNumber '
        '($churn changed lines exceed the forge '
        '$_githubDiffLineLimit-line cap)',
      );
    }
    if (backfilled != null) {
      yield PrFilesLoad(files: backfilled, isComplete: true);
      return;
    }

    CcInfraLog.info(
      'PR Files: filling withheld patches for #$prNumber from a local clone',
    );
    try {
      await for (final load in _localDiffSource.watchFiles(req)) {
        if (load.error != null) {
          CcInfraLog.error(
            'PR Files: local-git fallback failed for #$prNumber: '
            '${load.error}',
            load.error,
          );
          yield PrFilesLoad(files: current, isComplete: true);
          return;
        }
        final spliced = _spliceWithheldPatches(current, load.files);
        if (spliced != null) {
          current = spliced;
          yield PrFilesLoad(
            files: current,
            isComplete: load.isComplete,
            clonePhase: load.clonePhase,
            cloneMessage: load.cloneMessage,
          );
        } else if (load.isCloning) {
          yield PrFilesLoad(
            files: current,
            clonePhase: load.clonePhase,
            cloneMessage: load.cloneMessage,
          );
        }
      }
    } on Object catch (e) {
      if (_isCancellation(e)) {
        return;
      }
      CcInfraLog.error(
        'PR Files: local-git fallback failed for #$prNumber: $e',
        e,
      );
    }
  }

  /// Refills the patches the forge withheld from [files], reading them out of
  /// the PR's raw unified diff.
  ///
  /// Returns null when nothing could be filled — the forge cannot serve a raw
  /// diff, the call failed, or the raw diff was itself truncated — so the
  /// caller keeps the list it already has instead of re-emitting it unchanged.
  Future<List<PrFile>?> _backfillWithheldPatches(
    int prNumber,
    List<PrFile> files,
    ForgeCancelToken cancelToken,
  ) async {
    String fullDiff;
    try {
      fullDiff = await _client.getPullRequestDiff(
        prNumber,
        cancelToken: cancelToken,
      );
    } on Object catch (e) {
      if (!_isCancellation(e)) {
        CcInfraLog.warning(
          'PR Files: raw-diff backfill failed for #$prNumber: $e',
        );
      }
      return null;
    }
    if (fullDiff.isEmpty) {
      return null;
    }

    // One pass over the raw diff rather than a scan per withheld file — the
    // diff is large by definition here, so N scans would be O(N × diffLength).
    final filled = _applyWithheldPatches(
      files,
      extractAllFilePatches(fullDiff),
    );
    if (filled == null) {
      return null;
    }
    CcInfraLog.info(
      'PR Files: backfilled withheld patch(es) for #$prNumber from '
      'the raw diff',
    );
    return filled;
  }

  /// Watches the raw content of a file at a given ref, served from cache with
  /// SWR. Deliberately non-reactive: content at a resolved ref is effectively
  /// immutable, so change signals would only re-fetch identical bytes.
  @override
  Stream<String> watchFileContent(String path, String ref) {
    return _swr<String>(
      kind: _Kind.prFileContent,
      key: '$_cacheRepo|$path|$ref',
      decode: (raw) => raw,
      fetch: (token) => _client.getFileContent(path, ref, cancelToken: token),
      encode: (fresh) => fresh,
    );
  }

  @override
  Future<ImageDiffResolution> resolveImageDiff({
    required String path,
    String? previousPath,
    required String baseRef,
    required String headRef,
    required PrFileStatus status,
  }) async {
    final store = _blobStore;
    if (store == null) {
      return ImageDiffResolution.empty;
    }
    final key =
        '$_cacheRepo|$path|${previousPath ?? ''}|$baseRef|$headRef|${status.name}';
    final cached = await _cache.read(_workspaceId, _Kind.prImageDiff, key);
    if (cached != null && cached.isNotEmpty) {
      final map = await _decodeJsonMap(cached);
      if (map != null) {
        return ImageDiffResolution.fromJson(map);
      }
    }
    final result = await _resolveImageDiffUncached(
      path: path,
      previousPath: previousPath,
      baseRef: baseRef,
      headRef: headRef,
      status: status,
      store: store,
    );
    await _cache.put(
      _workspaceId,
      _Kind.prImageDiff,
      key,
      jsonEncode(result.toJson()),
    );
    return result;
  }

  Future<ImageDiffResolution> _resolveImageDiffUncached({
    required String path,
    String? previousPath,
    required String baseRef,
    required String headRef,
    required PrFileStatus status,
    required BlobStore store,
  }) async {
    final mediaType = _mediaTypeFor(path);
    final isSvg = path.toLowerCase().endsWith('.svg');
    final basePath = (previousPath != null && previousPath.isNotEmpty)
        ? previousPath
        : path;

    final baseBytes = status == PrFileStatus.added
        ? null
        : await _tryGetBytes(basePath, baseRef);
    final headBytes = status == PrFileStatus.removed
        ? null
        : await _tryGetBytes(path, headRef);

    final baseStored = baseBytes == null
        ? null
        : await store.put(
            _workspaceId,
            baseBytes,
            mediaType: mediaType,
            catalogArtifact: false,
          );
    final headStored = headBytes == null
        ? null
        : await store.put(
            _workspaceId,
            headBytes,
            mediaType: mediaType,
            catalogArtifact: false,
          );

    var overlayRef = null as String?;
    var changedPercent = 0.0;
    var isIdentical = _bothMissingOrEqual(baseBytes, headBytes);

    if (!isSvg &&
        baseBytes != null &&
        headBytes != null &&
        !_bytesEqual(baseBytes, headBytes)) {
      final diff = await _imageDiffer.compareAsync(baseBytes, headBytes);
      changedPercent = diff.changedPercent;
      isIdentical = diff.identical;
      final overlay = diff.overlayPng;
      if (overlay != null) {
        final stored = await store.put(
          _workspaceId,
          overlay,
          mediaType: 'image/png',
          catalogArtifact: false,
        );
        overlayRef = stored?.ref;
      }
    }

    return ImageDiffResolution(
      baseRef: baseStored?.ref,
      headRef: headStored?.ref,
      overlayRef: overlayRef,
      mediaType: mediaType,
      changedPercent: changedPercent,
      isIdentical: isIdentical,
    );
  }

  Future<Uint8List?> _tryGetBytes(String path, String ref) async {
    if (path.isEmpty || ref.isEmpty) {
      return null;
    }
    try {
      final bytes = await _client.getFileBytes(path, ref);
      return bytes.isEmpty ? null : bytes;
    } on Object catch (error) {
      if (_isCancellation(error)) {
        rethrow;
      }
      return null;
    }
  }

  static bool _bothMissingOrEqual(Uint8List? a, Uint8List? b) {
    if (a == null && b == null) {
      return true;
    }
    if (a == null || b == null) {
      return false;
    }
    return _bytesEqual(a, b);
  }

  static bool _bytesEqual(Uint8List a, Uint8List b) {
    if (a.length != b.length) {
      return false;
    }
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  static String _mediaTypeFor(String path) {
    final dot = path.lastIndexOf('.');
    if (dot == -1 || dot == path.length - 1) {
      return 'application/octet-stream';
    }
    return switch (path.substring(dot + 1).toLowerCase()) {
      'png' => 'image/png',
      'jpg' || 'jpeg' => 'image/jpeg',
      'gif' => 'image/gif',
      'webp' => 'image/webp',
      'svg' => 'image/svg+xml',
      'bmp' => 'image/bmp',
      'ico' => 'image/x-icon',
      _ => 'application/octet-stream',
    };
  }

  /// Watches the list of commits for a PR, served from cache with SWR revalidation.
  @override
  Stream<List<PrCommit>> watchCommits(int prNumber) {
    return _swr<List<PrCommit>>(
      kind: _Kind.prCommits,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.commitFromCache).toList(growable: false),
      fetch: (token) => _client.listCommits(prNumber, cancelToken: token),
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.commitToCache).toList(growable: false),
      ),
    );
  }

  /// Watches the list of changed files for a specific commit SHA.
  @override
  Stream<List<PrFile>> watchCommitFiles(String sha) {
    if (sha.isEmpty) {
      return Stream.value(const <PrFile>[]);
    }
    // Non-reactive: a commit's file set is immutable per SHA.
    return _swr<List<PrFile>>(
      kind: _Kind.prCommitFiles,
      key: _shaKey(sha),
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.fileFromCache).toList(growable: false),
      fetch: (token) => _client.listCommitFiles(sha, cancelToken: token),
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.fileToCache).toList(growable: false),
        large: true,
      ),
    );
  }

  /// Watches the list of review submissions for a PR.
  @override
  Stream<List<PrReviewSubmission>> watchReviews(int prNumber) {
    return _swr<List<PrReviewSubmission>>(
      kind: _Kind.prReviews,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.reviewFromCache).toList(growable: false),
      fetch: (token) async => _enrichReviewReactions(
        await _client.listReviews(prNumber, cancelToken: token),
        prNumber: prNumber,
        cancelToken: token,
      ),
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.reviewToCache).toList(growable: false),
      ),
    );
  }

  /// Stamps review-summary reactions onto the REST-sourced submissions.
  ///
  /// A separate call because REST cannot see them at all: GitHub only exposes
  /// reactions on the GraphQL review node, so without this join a 👍 left on a
  /// review summary renders nowhere in the client. One round trip per PR, and
  /// best-effort by design — on failure the reviews render without their
  /// reactions rather than the whole timeline failing.
  Future<List<PrReviewSubmission>> _enrichReviewReactions(
    List<PrReviewSubmission> reviews, {
    required int prNumber,
    ForgeCancelToken? cancelToken,
  }) async {
    if (reviews.isEmpty || !_client.capabilities.reactions) {
      return reviews;
    }
    final List<PrReviewReactions> perReview;
    try {
      perReview = await _client.listReviewReactions(
        prNumber,
        cancelToken: cancelToken,
      );
    } catch (e) {
      CcInfraLog.error(
        'Review Reactions: enrichment failed for #$prNumber: $e',
        e,
      );
      return reviews;
    }
    if (perReview.isEmpty) {
      return reviews;
    }
    final byId = <int, List<ForgeReaction>>{
      for (final r in perReview)
        if (r.reactions.isNotEmpty) r.reviewId: r.reactions,
    };
    if (byId.isEmpty) {
      return reviews;
    }
    // The viewer flag rides the same usernames the groups already carry, so
    // marking them costs no extra round trip (unlike the per-target reaction
    // listing the comment paths pay for).
    final currentUserLogin = await _currentLogin(cancelToken);
    return [
      for (final review in reviews)
        if (byId[review.id] case final reactions?)
          review.copyWith(
            reactions: [
              for (final g in reactionGroupsFromPerUser(reactions))
                if (currentUserLogin == null)
                  g
                else
                  g.copyWith(
                    userReacted: g.usernames.contains(currentUserLogin),
                  ),
            ],
          )
        else
          review,
    ];
  }

  /// Watches the conversation-timeline events (review requests / removals)
  /// for a PR.
  @override
  Stream<List<PrTimelineEvent>> watchTimelineEvents(int prNumber) {
    return _swr<List<PrTimelineEvent>>(
      kind: _Kind.prTimelineEvents,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.timelineEventFromCache).toList(growable: false),
      fetch: (token) =>
          _client.listTimelineEvents(prNumber, cancelToken: token),
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.timelineEventToCache).toList(growable: false),
      ),
    );
  }

  /// Watches review comments for a PR, enriching reactions with per-user state.
  @override
  Stream<List<PrCodeReviewComment>> watchReviewComments(
    int prNumber, {
    bool includeHunks = true,
  }) {
    final raw = _swr<List<PrCodeReviewComment>>(
      kind: _Kind.prReviewComments,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.reviewCommentFromCache).toList(growable: false),
      fetch: (token) async {
        final comments = await _client.listReviewComments(
          prNumber,
          cancelToken: token,
        );
        return _enrichCommentReactions(
          await _enrichCommentThreadState(
            comments,
            prNumber: prNumber,
            cancelToken: token,
          ),
          prNumber: prNumber,
          cancelToken: token,
        );
      },
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.reviewCommentToCache).toList(growable: false),
        large: true,
      ),
    );
    if (includeHunks) {
      return raw;
    }
    return raw.map(
      (comments) => [for (final c in comments) c.copyWith(diffHunk: '')],
    );
  }

  /// Stamps each comment with the conversation state of the thread it belongs
  /// to, so a resolved conversation renders resolved.
  ///
  /// A separate call because forges model it separately (GitHub's REST comment
  /// payload has no resolution field at all — it lives on the GraphQL thread).
  /// One extra round trip per revalidation, not one per comment: the thread
  /// query carries its comments' numeric ids, which is what keys this join.
  ///
  /// Best-effort by design: if the thread query fails the comments still render
  /// — as unresolved, which is the safe direction. Hiding a conversation
  /// because a side query succeeded-with-garbage would lose review feedback;
  /// showing an already-settled one costs a click.
  Future<List<PrCodeReviewComment>> _enrichCommentThreadState(
    List<PrCodeReviewComment> comments, {
    required int prNumber,
    ForgeCancelToken? cancelToken,
  }) async {
    if (comments.isEmpty || !_client.capabilities.commentThreadResolution) {
      return comments;
    }
    final List<PrReviewThreadState> threads;
    try {
      threads = await _client.listReviewThreadStates(
        prNumber,
        cancelToken: cancelToken,
      );
    } catch (e) {
      // Logged, not swallowed silently: a scope or schema problem here would
      // otherwise render every conversation on every PR as open, forever, with
      // nothing anywhere saying why.
      CcInfraLog.error(
        'Review threads: state lookup failed for #$prNumber: $e',
        e,
      );
      return comments;
    }
    return withReviewThreadState(comments, threads);
  }

  Future<List<PrCodeReviewComment>> _enrichCommentReactions(
    List<PrCodeReviewComment> comments, {
    required int prNumber,
    ForgeCancelToken? cancelToken,
  }) async {
    if (!_client.capabilities.reactions) {
      return comments;
    }
    // Concurrent, bounded. One forge round trip per reacted comment run
    // SEQUENTIALLY meant a PR with 30 reacted comments paid 30 serial round
    // trips on every SWR revalidation pass; the concurrency cap keeps that
    // from turning into a burst the forge rate-limits.
    return _mapBounded(comments, (c) async {
      if (c.reactions.isEmpty) {
        return c;
      }
      try {
        return c.copyWith(
          reactions: await _reactionGroupsWithUser(
            c.reactions,
            target: ForgeReactionTarget.reviewComment,
            targetId: '${c.id}',
            prNumber: prNumber,
            cancelToken: cancelToken,
          ),
        );
      } catch (e) {
        CcInfraLog.error(
          'Comment Reactions: enrichment failed for #${c.id}: $e',
          e,
        );
        return c;
      }
    });
  }

  /// How many reaction round trips may be in flight at once.
  static const int _reactionEnrichConcurrency = 6;

  /// Maps [items] through [f] with at most [_reactionEnrichConcurrency] in
  /// flight, preserving input order.
  static Future<List<T>> _mapBounded<T>(
    List<T> items,
    Future<T> Function(T item) f,
  ) async {
    final out = List<T?>.filled(items.length, null);
    var next = 0;
    Future<void> worker() async {
      while (true) {
        final i = next++;
        if (i >= items.length) {
          return;
        }
        out[i] = await f(items[i]);
      }
    }

    final lanes = items.length < _reactionEnrichConcurrency
        ? items.length
        : _reactionEnrichConcurrency;
    await Future.wait([for (var i = 0; i < lanes; i++) worker()]);
    return [for (final item in out) item as T];
  }

  /// Watches issue comments for a PR, enriching reactions with per-user state.
  @override
  Stream<List<IssueComment>> watchIssueComments(int prNumber) {
    return _swr<List<IssueComment>>(
      kind: _Kind.prIssueComments,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.issueCommentFromCache).toList(growable: false),
      fetch: (token) async {
        final comments = await _client.listIssueComments(
          prNumber,
          cancelToken: token,
        );
        return _enrichIssueCommentReactions(
          comments,
          prNumber: prNumber,
          cancelToken: token,
        );
      },
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.issueCommentToCache).toList(growable: false),
        large: true,
      ),
    );
  }

  Future<List<IssueComment>> _enrichIssueCommentReactions(
    List<IssueComment> comments, {
    required int prNumber,
    ForgeCancelToken? cancelToken,
  }) async {
    if (!_client.capabilities.reactions) {
      return comments;
    }
    return _mapBounded(comments, (c) async {
      if (c.reactions.isEmpty) {
        return c;
      }
      try {
        return c.copyWith(
          reactions: await _reactionGroupsWithUser(
            c.reactions,
            target: ForgeReactionTarget.issueComment,
            targetId: '${c.id}',
            prNumber: prNumber,
            cancelToken: cancelToken,
          ),
        );
      } catch (e) {
        CcInfraLog.error(
          'IssueComment Reactions: enrichment for #${c.id}: $e',
          e,
        );
        return c;
      }
    });
  }

  /// Watches check runs for a PR, joining workflow names from the Actions API.
  @override
  Stream<List<CheckRun>> watchCheckRuns(int prNumber) {
    return _cancellable(
      (cancelToken) => _watchCheckRuns(prNumber, cancelToken),
    );
  }

  Stream<List<CheckRun>> _watchCheckRuns(
    int prNumber,
    ForgeCancelToken cancelToken,
  ) async* {
    // The check-runs cache is keyed by head SHA, which itself moves when the
    // PR gets a new push — so the reactive loop lives out here where the SHA
    // can be re-resolved per pass, instead of inside the (fixed-key) SWR
    // helper. Reacts to checks-only signals too: that's the poll that exists
    // for this stream.
    final signals = _signals;
    final signalIterator = signals == null
        ? null
        : StreamIterator(
            signals.watch(
              workspaceId: _workspaceId,
              repoFullName: _repoFullName,
              prNumber: prNumber,
            ),
          );
    final state = _SwrState();
    try {
      var isFirstPass = true;
      while (true) {
        final sha = await _resolveHeadSha(
          prNumber,
          cancelToken,
          rethrowOnFailure: isFirstPass,
        );
        if (cancelToken.isCancelled) {
          return;
        }
        if (sha == null || sha.isEmpty) {
          if (isFirstPass) {
            yield const <CheckRun>[];
          }
        } else {
          yield* _checkRunsPass(cancelToken, state, sha, isFirstPass);
          if (state.cancelled || cancelToken.isCancelled) {
            return;
          }
        }
        if (signalIterator == null) {
          return;
        }
        isFirstPass = false;
        if (await _nextSignal(signalIterator, cancelToken) == null) {
          return;
        }
      }
    } finally {
      unawaited(signalIterator?.cancel());
    }
  }

  /// Resolves the PR's head SHA: from the cached PR detail when available,
  /// falling back to a live fetch. Cancellations return null quietly; other
  /// live-fetch failures rethrow only when [rethrowOnFailure] (the first pass
  /// keeps the original error contract; a reactive pass must not kill the
  /// long-lived stream over a transient hiccup).
  Future<String?> _resolveHeadSha(
    int prNumber,
    ForgeCancelToken cancelToken, {
    required bool rethrowOnFailure,
  }) async {
    final sha = await _cachedHeadSha(prNumber);
    if (sha != null && sha.isNotEmpty) {
      return sha;
    }
    try {
      return (await _client.getPullRequest(
        prNumber,
        cancelToken: cancelToken,
      ))?.headSha;
    } on Object catch (error) {
      // Same crash class as the diff path: navigating away while check runs
      // load cancels this in-flight request. Swallow the cancellation so it
      // can't escape as a fatal unhandled error.
      if (_isCancellation(error)) {
        return null;
      }
      if (rethrowOnFailure) {
        rethrow;
      }
      return null;
    }
  }

  Stream<List<CheckRun>> _checkRunsPass(
    ForgeCancelToken cancelToken,
    _SwrState state,
    String sha,
    bool isFirstPass,
  ) {
    return _swrPass<List<CheckRun>>(
      cancelToken,
      state,
      kind: _Kind.prCheckRuns,
      key: _shaKey(sha),
      isFirstPass: isFirstPass,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.checkRunFromCache).toList(growable: false),
      // Collapsing superseded runs and joining each check to its workflow and
      // job is forge-specific plumbing, so it lives in the adapter. What
      // arrives here is already the visible set.
      fetch: (token) => _client.listCheckRuns(sha, cancelToken: token),
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.checkRunToCache).toList(growable: false),
      ),
    );
  }

  @override
  Future<JobRunDetail?> getJobRunDetail(int jobId) {
    if (!_client.capabilities.ciJobDetail) {
      return Future.value();
    }
    return _client.getJobRunDetail(jobId);
  }

  @override
  Future<WorkflowGraph?> getWorkflowGraph(int workflowRunId) {
    if (!_client.capabilities.ciJobDetail) {
      return Future.value();
    }
    return _client.getWorkflowGraph(workflowRunId);
  }

  /// Re-runs job [jobId] on this repository's acting client, after reading
  /// the PR's CURRENT head and its checks live: the job id is the caller's,
  /// so it is honoured only as a re-runnable job of this very pull request.
  /// Then the head's cached check runs are dropped and every open checks
  /// stream re-fetches, again while GitHub mints the new attempt.
  @override
  Future<void> rerunCheck({required int prNumber, required int jobId}) async {
    final caps = _client.capabilities;
    if (!caps.ciRerun) {
      throw ForgeUnsupportedError(caps.forge, ForgeCapability.ciRerun.name);
    }
    const notRerunnable = ValidationException(
      'This check is not a failed CI job of the pull request, so it cannot '
      'be re-run.',
      code: checkNotRerunnableKind,
    );
    final sha = (await _client.getPullRequest(prNumber))?.headSha;
    if (sha == null || sha.isEmpty) {
      throw notRerunnable;
    }
    final checks = await _client.listCheckRuns(sha);
    final check = checks.where((c) => c.jobId == jobId).firstOrNull;
    if (check == null || !check.canRerun) {
      throw notRerunnable;
    }
    await _client.rerunCheckJob(jobId);
    await _invalidateCheckRuns(prNumber, sha);
    unawaited(_settleCheckRuns(prNumber, sha, jobId));
  }

  /// Drops the cached check runs of [sha] (and of the cached head, should it
  /// lag the live one) and signals every open watch of [prNumber].
  Future<void> _invalidateCheckRuns(int prNumber, String sha) async {
    String? cachedSha;
    try {
      cachedSha = await _cachedHeadSha(prNumber);
    } on Object {
      cachedSha = null;
    }
    for (final s in {sha, ?cachedSha}) {
      if (s.isEmpty) {
        continue;
      }
      final key = _shaKey(s);
      await _cache.deleteEntry(_workspaceId, _Kind.prCheckRuns, key);
      _clearRevalidateStamps(key);
    }
    _notifyPrChanged(prNumber);
  }

  @override
  Stream<List<CommitStatus>> watchCommitStatuses(int prNumber) {
    return _cancellable(
      (cancelToken) => _watchCommitStatuses(prNumber, cancelToken),
    );
  }

  Stream<List<CommitStatus>> _watchCommitStatuses(
    int prNumber,
    ForgeCancelToken cancelToken,
  ) async* {
    // Same SHA-keyed, signal-driven loop as the check-runs stream: statuses
    // hang off the head SHA, which moves on a new push.
    final signals = _signals;
    final signalIterator = signals == null
        ? null
        : StreamIterator(
            signals.watch(
              workspaceId: _workspaceId,
              repoFullName: _repoFullName,
              prNumber: prNumber,
            ),
          );
    final state = _SwrState();
    try {
      var isFirstPass = true;
      while (true) {
        final sha = await _resolveHeadSha(
          prNumber,
          cancelToken,
          rethrowOnFailure: isFirstPass,
        );
        if (cancelToken.isCancelled) {
          return;
        }
        if (sha == null || sha.isEmpty) {
          if (isFirstPass) {
            yield const <CommitStatus>[];
          }
        } else {
          yield* _commitStatusesPass(cancelToken, state, sha, isFirstPass);
          if (state.cancelled || cancelToken.isCancelled) {
            return;
          }
        }
        if (signalIterator == null) {
          return;
        }
        isFirstPass = false;
        if (await _nextSignal(signalIterator, cancelToken) == null) {
          return;
        }
      }
    } finally {
      unawaited(signalIterator?.cancel());
    }
  }

  Stream<List<CommitStatus>> _commitStatusesPass(
    ForgeCancelToken cancelToken,
    _SwrState state,
    String sha,
    bool isFirstPass,
  ) {
    return _swrPass<List<CommitStatus>>(
      cancelToken,
      state,
      kind: _Kind.prCommitStatuses,
      key: _shaKey(sha),
      isFirstPass: isFirstPass,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.commitStatusFromCache).toList(growable: false),
      fetch: (token) => _client.listCommitStatuses(sha, cancelToken: token),
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.commitStatusToCache).toList(growable: false),
      ),
    );
  }

  /// Invalidates all cached data for a PR and signals open watch streams (for
  /// every subscriber, on every connected client) to re-fetch.
  @override
  Future<void> invalidatePullRequest(int prNumber) async {
    final key = _prKey(prNumber);
    // Read the head SHA BEFORE the detail row is deleted: check runs and commit
    // statuses are keyed by SHA, not by PR number, so clearing only the
    // PR-keyed stamps would leave the one surface an operator actually watches
    // — the checks rail — serving its pre-refresh answer for the length of its
    // window, right after they pressed refresh.
    //
    // Guarded: this decodes a cache row, and invalidation is precisely the
    // operation that must still work when one is unreadable. A corrupt row
    // costs a stale stamp, never a refresh that refuses to run.
    String? headSha;
    try {
      headSha = await _cachedHeadSha(prNumber);
    } on Object {
      headSha = null;
    }
    for (final kind in _Kind.prScoped) {
      await _cache.deleteEntry(_workspaceId, kind, key);
    }
    _clearRevalidateStamps(key);
    if (headSha != null && headSha.isNotEmpty) {
      final shaKey = _shaKey(headSha);
      for (final kind in _Kind.headShaScoped) {
        await _cache.deleteEntry(_workspaceId, kind, shaKey);
      }
      _clearRevalidateStamps(shaKey);
    }
    _notifyPrChanged(prNumber);
  }

  /// Invalidates the diff and files cache for a PR and signals open watch
  /// streams to re-fetch.
  @override
  Future<void> invalidateDiff(int prNumber) async {
    final key = _prKey(prNumber);
    await _cache.deleteEntry(_workspaceId, _Kind.prDiff, key);
    await _cache.deleteEntry(_workspaceId, _Kind.prFiles, key);
    _clearRevalidateStamps(key);
    _notifyPrChanged(prNumber);
  }

  /// Marks or unmarks a file as viewed in a PR.
  @override
  Future<void> markFileAsViewed({
    required int prNumber,
    required String externalId,
    required String path,
    required bool viewed,
  }) async {
    // Forges without a viewed-state API still get the local patch below, so
    // the toggle keeps working — it just does not follow the operator to
    // another device.
    if (_client.capabilities.viewedStateSync) {
      await _client.setFileViewedState(
        prNumber: prNumber,
        prExternalId: externalId,
        path: path,
        viewed: viewed,
      );
    }
    await _patchCachedFileViewedState(
      prNumber: prNumber,
      path: path,
      viewed: viewed,
    );
  }

  /// Flips the viewed flag inside the cached prFiles entry so a reload
  /// shows the latest state without waiting for the next revalidation
  /// roundtrip.
  Future<void> _patchCachedFileViewedState({
    required int prNumber,
    required String path,
    required bool viewed,
  }) async {
    final raw = await _cache.read(
      _workspaceId,
      _Kind.prFiles,
      _prKey(prNumber),
    );
    if (raw == null) {
      return;
    }
    final list = await _decodeJsonList(raw);
    final wire = viewed
        ? PrFileViewedState.viewed.name
        : PrFileViewedState.unviewed.name;
    var dirty = false;
    final updated = <Map<String, dynamic>>[];
    for (final entry in list) {
      if (entry['filename'] == path) {
        if (entry['viewed_state'] != wire) {
          dirty = true;
        }
        updated.add({...entry, 'viewed_state': wire});
      } else {
        updated.add(entry);
      }
    }
    if (dirty) {
      await _cache.put(
        _workspaceId,
        _Kind.prFiles,
        _prKey(prNumber),
        await _encodeJson(updated, large: true),
      );
    }
  }

  /// Posts a new review comment on a PR.
  @override
  Future<Map<String, dynamic>> postReviewComment({
    required int prNumber,
    required String commitSha,
    required String path,
    required int line,
    required String side,
    required String body,
    int? startLine,
    String? startSide,
  }) async {
    final result = await _client.postReviewComment(
      prNumber: prNumber,
      commitSha: commitSha,
      path: path,
      line: line,
      side: side,
      startLine: startLine,
      startSide: startSide,
      body: body,
    );
    await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
    return {'id': result?.id ?? 0};
  }

  /// Posts a comment on a file as a whole (no diff line).
  @override
  Future<Map<String, dynamic>> postFileComment({
    required int prNumber,
    required String commitSha,
    required String path,
    required String body,
  }) async {
    final result = await _client.postFileComment(
      prNumber: prNumber,
      commitSha: commitSha,
      path: path,
      body: body,
    );
    await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
    return {'id': result?.id ?? 0};
  }

  /// Replies to an existing review comment on a PR.
  @override
  Future<void> replyToReviewComment({
    required int prNumber,
    required int parentCommentId,
    required String body,
  }) async {
    await _client.replyToReviewComment(
      prNumber: prNumber,
      parentCommentId: '$parentCommentId',
      body: body,
    );
    // Bust the comment list so the reply shows up now rather than whenever the
    // next SWR revalidation happens to run — a reply that disappears for half a
    // minute reads as a post that failed, and gets written twice.
    await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
  }

  /// The member a draft is kept for. A draft is a person's unsent text, so a
  /// repository acting for nobody refuses to keep one.
  String get _draftOwner =>
      _draftUserId ??
      (throw StateError('A review draft belongs to a person; none is acting.'));

  /// Saves the acting member's draft review message for a PR.
  @override
  Future<void> upsertDraft(int prNumber, String text) async {
    await _draft.upsertDraft(
      userId: _draftOwner,
      forge: _client.forge.wire,
      owner: _owner,
      repo: _repo,
      prNumber: prNumber,
      commentText: text,
    );
  }

  /// The acting member's saved draft review message for a PR; null when they
  /// have none, or nobody is acting.
  @override
  Future<String?> getDraft(int prNumber) async {
    final userId = _draftUserId;
    if (userId == null) {
      return null;
    }
    return _draft.getDraft(
      userId: userId,
      forge: _client.forge.wire,
      owner: _owner,
      repo: _repo,
      prNumber: prNumber,
    );
  }

  /// Clears the acting member's saved draft review message for a PR.
  @override
  Future<void> clearDraft(int prNumber) async {
    final userId = _draftUserId;
    if (userId == null) {
      return;
    }
    await _draft.clearDraft(
      userId: userId,
      forge: _client.forge.wire,
      owner: _owner,
      repo: _repo,
      prNumber: prNumber,
    );
  }

  /// Uploads base64-encoded content to a file in the repository.
  @override
  Future<String> uploadContent(
    String path,
    String base64Content,
    String message,
  ) async {
    return _client.uploadContent(
      path: path,
      base64Content: base64Content,
      message: message,
    );
  }

  /// Toggles a reaction on a review comment.
  @override
  Future<void> toggleReviewCommentReaction({
    required int commentId,
    required String content,
    required bool add,
    required int prNumber,
    String? currentUserLogin,
  }) async {
    await _toggleReaction(
      target: ForgeReactionTarget.reviewComment,
      targetId: '$commentId',
      prNumber: prNumber,
      content: content,
      add: add,
      invalidates: const [_Kind.prReviewComments],
    );
  }

  /// Toggles a reaction on an issue comment.
  @override
  Future<void> toggleIssueCommentReaction({
    required int commentId,
    required String content,
    required bool add,
    required int prNumber,
    String? currentUserLogin,
  }) async {
    await _toggleReaction(
      target: ForgeReactionTarget.issueComment,
      targetId: '$commentId',
      prNumber: prNumber,
      content: content,
      add: add,
      invalidates: const [_Kind.prIssueComments],
    );
  }

  /// Toggles a reaction on a pull request.
  @override
  Future<void> togglePullRequestReaction({
    required int prNumber,
    required String content,
    required bool add,
    String? currentUserLogin,
  }) async {
    await _toggleReaction(
      target: ForgeReactionTarget.pullRequest,
      targetId: '$prNumber',
      prNumber: prNumber,
      content: content,
      add: add,
      invalidates: const [_Kind.prDetail],
    );
  }

  /// Toggles a reaction on a review submission's summary.
  @override
  Future<void> toggleReviewReaction({
    required int reviewId,
    required String content,
    required bool add,
    required int prNumber,
    String? currentUserLogin,
  }) async {
    await _toggleReaction(
      target: ForgeReactionTarget.review,
      targetId: '$reviewId',
      prNumber: prNumber,
      content: content,
      add: add,
      invalidates: const [_Kind.prReviews],
    );
  }

  /// The one reaction write path: the three public toggles differ only in what
  /// they target and which cache kind goes stale.
  ///
  /// A no-op on forges without reactions rather than a throw — the affordance
  /// is already hidden there, so reaching this is a bug in the caller, not
  /// something worth failing the user's click over.
  Future<void> _toggleReaction({
    required ForgeReactionTarget target,
    required String targetId,
    required int prNumber,
    required String content,
    required bool add,
    required List<String> invalidates,
  }) async {
    if (!_client.capabilities.reactions) {
      return;
    }
    await _client.toggleReaction(
      target: target,
      targetId: targetId,
      prNumber: prNumber,
      content: content,
      add: add,
    );
    await _invalidatePrKinds(prNumber, invalidates);
  }

  /// Invalidates [kinds] for [prNumber] and signals open watch streams once —
  /// a mutation's targeted cache-bust, so every subscriber (this client and
  /// any other connected one) refreshes without pressing anything.
  Future<void> _invalidatePrKinds(int prNumber, List<String> kinds) async {
    for (final kind in kinds) {
      await _cache.deleteEntry(_workspaceId, kind, _prKey(prNumber));
    }
    _notifyPrChanged(prNumber);
  }

  /// Marks an inline review thread resolved (or reopens it).
  @override
  Future<void> setReviewThreadResolved({
    required int prNumber,
    required String threadId,
    required bool resolved,
  }) async {
    await _client.setReviewThreadResolved(
      prNumber: prNumber,
      threadId: threadId,
      resolved: resolved,
    );
    // Resolution rides on the comment list (it is what carries `isResolved`),
    // so bust that kind — not the whole PR — and every open viewer re-reads.
    await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
  }

  /// Submits a review (approve, request changes, or comment), carrying any
  /// queued inline comments so the whole review lands as one event.
  @override
  Future<void> submitReview({
    required int prNumber,
    required String event,
    String? body,
    List<PendingReviewComment> comments = const [],
  }) async {
    // Snapshot the reviewer rail as it stands BEFORE the write, so
    // [_settleReviewerState] can tell "the forge caught up" from "the forge
    // handed us the same pre-review state again".
    final railBefore = await _cache.read(
      _workspaceId,
      _Kind.prReviewerState,
      _prKey(prNumber),
    );
    await _client.submitReview(
      prNumber: prNumber,
      verdict: switch (event) {
        'APPROVE' => ForgeReviewVerdict.approve,
        'REQUEST_CHANGES' => ForgeReviewVerdict.requestChanges,
        _ => ForgeReviewVerdict.comment,
      },
      body: body,
      comments: comments,
    );
    if (comments.isNotEmpty) {
      await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
    }
    await invalidatePullRequest(prNumber);
    unawaited(_settleReviewerState(prNumber, railBefore));
    // A user-submitted approval ends the reviewer's involvement with this PR,
    // so surface it as a status change that cleanup triggers can react to
    // (e.g. pruning the reviewer's "open in editor" worktree). Only the
    // local user reaches this repository path; agent-published reviews go
    // through ReviewPublisherService and intentionally do not emit here.
    if (event == 'APPROVE') {
      _emitStatusChanged('approved', prNumber);
    }
  }

  /// Merges a pull request using the specified merge method.
  @override
  Future<PrMergeOutcome> mergePullRequest({
    required int prNumber,
    required String mergeMethod,
    String? commitTitle,
    String? commitMessage,
    // Ignored server-side: the dispatcher's write ledger already deduped this
    // call by key before the handler ran (PRD 19 §3), so a replay never reaches
    // GitHub here.
    String? idempotencyKey,
  }) async {
    final result = await _client.mergePullRequest(
      prNumber: prNumber,
      method: ForgeMergeMethod.fromWire(mergeMethod),
      commitTitle: commitTitle,
      commitMessage: commitMessage,
    );
    await invalidatePullRequest(prNumber);
    _emitStatusChanged('merged', prNumber);
    return result;
  }

  /// Closes a pull request.
  @override
  Future<void> closePullRequest({required int prNumber}) async {
    await _client.closePullRequest(prNumber);
    await invalidatePullRequest(prNumber);
    _emitStatusChanged('closed', prNumber);
  }

  /// Moves a pull request between draft and ready-for-review.
  ///
  /// Gated on the forge's `draftToggle` capability rather than left to the
  /// adapter: a forge without draft state has nothing to toggle, and failing
  /// here names the capability instead of surfacing a vendor API error.
  @override
  Future<void> setPullRequestDraft({
    required int prNumber,
    required bool draft,
  }) async {
    if (!_client.capabilities.draftToggle) {
      throw ForgeUnsupportedError(_client.capabilities.forge, 'draftToggle');
    }
    await _client.setPullRequestDraft(prNumber: prNumber, draft: draft);
    await invalidatePullRequest(prNumber);
    _emitStatusChanged(draft ? 'draft' : 'ready_for_review', prNumber);
  }

  // ── PR stacks ── thin delegations to the forge. Stacks are deliberately NOT
  // cached: they change on every restack/merge and the list is cheap (a single
  // endpoint), so staleness would buy nothing. Only GitHub has them; elsewhere
  // the capability is false and the UI never offers the affordance.

  /// Lists the repo's pull request stacks, optionally filtered to the stack
  /// containing [prNumber]. Empty on forges without stacks.
  @override
  Future<List<PrStack>> listStacks({int? prNumber}) {
    if (!_client.capabilities.stacks) {
      return Future.value(const <PrStack>[]);
    }
    return _client.listStacks(prNumber: prNumber);
  }

  /// Creates a stack from [prNumbers], ordered bottom to top.
  @override
  Future<PrStack> createStack({required List<int> prNumbers}) async {
    final stack = await _client.createStack(prNumbers: prNumbers);
    for (final entry in stack.pullRequests) {
      await invalidatePullRequest(entry.number);
    }
    return stack;
  }

  /// Appends [prNumbers] onto the top of the stack [stackNumber].
  @override
  Future<PrStack?> addToStack({
    required int stackNumber,
    required List<int> prNumbers,
  }) async {
    final stack = await _client.addToStack(
      stackNumber: stackNumber,
      prNumbers: prNumbers,
    );
    for (final entry in stack?.pullRequests ?? const <PrStackEntry>[]) {
      await invalidatePullRequest(entry.number);
    }
    return stack;
  }

  /// Removes the unmerged PRs from the stack [stackNumber]; null when the
  /// stack dissolved.
  @override
  Future<PrStack?> unstack({required int stackNumber}) async {
    final stack = await _client.unstack(stackNumber: stackNumber);
    if (stack == null) {
      return null;
    }
    for (final entry in stack.pullRequests) {
      await invalidatePullRequest(entry.number);
    }
    return stack;
  }

  /// Updates the title or body of a pull request.
  @override
  Future<void> updatePullRequest({
    required int prNumber,
    String? title,
    String? body,
  }) async {
    if (title == null && body == null) {
      return;
    }
    await _client.updatePullRequest(
      prNumber: prNumber,
      title: title,
      body: body,
    );
    // Targeted: only the PR detail changed — don't nuke the (expensive) diff/
    // files/commits caches the way the full invalidatePullRequest would.
    await _invalidatePrKinds(prNumber, const [_Kind.prDetail]);
  }

  /// Posts a top-level conversation comment on [prNumber].
  @override
  Future<void> postIssueComment({
    required int prNumber,
    required String body,
  }) async {
    await _client.postIssueComment(prNumber: prNumber, body: body);
    await _invalidatePrKinds(prNumber, const [
      _Kind.prIssueComments,
      _Kind.prTimelineEvents,
      _Kind.prDetail,
    ]);
  }

  /// Replaces a top-level conversation comment's markdown body.
  @override
  Future<void> updateIssueComment({
    required int prNumber,
    required int commentId,
    required String body,
  }) async {
    await _client.updateIssueComment(
      prNumber: prNumber,
      commentId: '$commentId',
      body: body,
    );
    await _invalidatePrKinds(prNumber, const [_Kind.prIssueComments]);
  }

  /// Deletes a top-level conversation comment and drops the cached list.
  @override
  Future<void> deleteIssueComment({
    required int prNumber,
    required int commentId,
  }) async {
    await _client.deleteIssueComment(
      prNumber: prNumber,
      commentId: '$commentId',
    );
    await _invalidatePrKinds(prNumber, const [_Kind.prIssueComments]);
  }

  /// Replaces one inline review comment's markdown body.
  @override
  Future<void> updateReviewComment({
    required int prNumber,
    required int commentId,
    required String body,
  }) async {
    await _client.updateReviewComment(
      prNumber: prNumber,
      commentId: '$commentId',
      body: body,
    );
    await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
  }

  /// Deletes one inline review comment and drops the cached list.
  @override
  Future<void> deleteReviewComment({
    required int prNumber,
    required int commentId,
  }) async {
    await _client.deleteReviewComment(
      prNumber: prNumber,
      commentId: '$commentId',
    );
    await _invalidatePrKinds(prNumber, const [_Kind.prReviewComments]);
  }

  /// Adds assignees to a pull request.
  @override
  Future<void> addAssignees({
    required int prNumber,
    required List<String> logins,
  }) async {
    if (logins.isEmpty) {
      return;
    }
    await _client.addAssignees(prNumber: prNumber, logins: logins);
    await _invalidatePrKinds(prNumber, const [_Kind.prDetail]);
  }

  /// Removes assignees from a pull request.
  @override
  Future<void> removeAssignees({
    required int prNumber,
    required List<String> logins,
  }) async {
    if (logins.isEmpty) {
      return;
    }
    await _client.removeAssignees(prNumber: prNumber, logins: logins);
    await _invalidatePrKinds(prNumber, const [_Kind.prDetail]);
  }

  /// Labels defined on the repository, TTL-cached like the assignee picker.
  @override
  Future<List<PrLabel>> listLabels() async {
    _requireLabels();
    final cached = await _readEnvelope(_Kind.repoLabels, _cacheRepo);
    if (cached != null) {
      return [for (final row in cached) ?PrCacheCodec.labelFromCache(row)];
    }
    final labels = await _client.listLabels();
    await _writeEnvelope(_Kind.repoLabels, _cacheRepo, [
      for (final label in labels) PrCacheCodec.labelToCache(label),
    ]);
    return labels;
  }

  /// Adds labels to a pull request.
  @override
  Future<void> addLabels({
    required int prNumber,
    required List<String> names,
  }) async {
    if (names.isEmpty) {
      return;
    }
    _requireLabels();
    await _client.addLabels(prNumber: prNumber, names: names);
    await _invalidatePrKinds(prNumber, const [_Kind.prDetail]);
  }

  /// Removes labels from a pull request.
  @override
  Future<void> removeLabels({
    required int prNumber,
    required List<String> names,
  }) async {
    if (names.isEmpty) {
      return;
    }
    _requireLabels();
    await _client.removeLabels(prNumber: prNumber, names: names);
    await _invalidatePrKinds(prNumber, const [_Kind.prDetail]);
  }

  void _requireLabels() {
    if (!_client.capabilities.labels) {
      throw ForgeUnsupportedError(_client.capabilities.forge, 'labels');
    }
  }

  /// Requests reviewers for a pull request.
  @override
  Future<void> requestReviewers({
    required int prNumber,
    List<String> userLogins = const [],
    List<String> teamSlugs = const [],
  }) async {
    if (userLogins.isEmpty && teamSlugs.isEmpty) {
      return;
    }
    final railBefore = await _cache.read(
      _workspaceId,
      _Kind.prReviewerState,
      _prKey(prNumber),
    );
    await _client.requestReviewers(
      prNumber: prNumber,
      userLogins: userLogins,
      teamSlugs: _client.capabilities.teamReviewers ? teamSlugs : const [],
    );
    await _invalidatePrKinds(prNumber, const [
      _Kind.prReviewerState,
      _Kind.prDetail,
    ]);
    unawaited(_settleReviewerState(prNumber, railBefore));
  }

  /// Removes requested reviewers from a pull request.
  @override
  Future<void> removeRequestedReviewers({
    required int prNumber,
    List<String> userLogins = const [],
    List<String> teamSlugs = const [],
  }) async {
    if (userLogins.isEmpty && teamSlugs.isEmpty) {
      return;
    }
    await _client.removeRequestedReviewers(
      prNumber: prNumber,
      userLogins: userLogins,
      teamSlugs: _client.capabilities.teamReviewers ? teamSlugs : const [],
    );
    await _invalidatePrKinds(prNumber, const [
      _Kind.prReviewerState,
      _Kind.prDetail,
    ]);
  }

  /// Watches the enriched reviewer state for a PR.
  @override
  Stream<List<PrReviewer>> watchReviewers(int prNumber) {
    return _swr<List<PrReviewer>>(
      kind: _Kind.prReviewerState,
      key: _prKey(prNumber),
      reactToPr: prNumber,
      decode: (raw) async => (await _decodeJsonList(
        raw,
      )).map(PrCacheCodec.reviewerFromCache).toList(growable: false),
      fetch: (token) async {
        final state = await _client.getReviewerState(
          prNumber,
          cancelToken: token,
        );
        // The forge reports code ownership only while the review request is
        // still outstanding, so remember every identity ever seen owning this
        // PR and re-apply the union — otherwise the code-owner shield vanishes
        // the moment the owner actually reviews.
        final known = await _mergeCodeOwnerIds(
          prNumber,
          state.codeOwnerIdentities,
        );
        if (known.isEmpty) {
          return state.reviewers;
        }
        return [
          for (final r in state.reviewers)
            known.contains(r.identity) && !r.isCodeOwner ? r.asCodeOwner() : r,
        ];
      },
      encode: (fresh) => _encodeJson(
        fresh.map(PrCacheCodec.reviewerToCache).toList(growable: false),
      ),
    );
  }

  /// Unions `newIds` into the persisted per-PR code-owner identity set and
  /// returns the updated set. Lets a code-owner shield persist after the
  /// reviewer's request is consumed by a review (a forge drops the flag
  /// once the request is satisfied).
  Future<Set<String>> _mergeCodeOwnerIds(int prNumber, Set<String> newIds) =>
      _codeOwners.addAndList(
        _workspaceId,
        repoKey: _cacheRepo,
        prNumber: prNumber,
        identities: newIds,
      );

  /// Lists users who can be assigned to PRs in this repository.
  @override
  Future<List<PrUser>> listAssignableUsers() async {
    final cached = await _readEnvelope(_Kind.assignableUsers, _cacheRepo);
    if (cached != null) {
      return cached.map(_prUserFromEnvelope).toList(growable: false);
    }
    final users = await _client.listAssignableUsers();
    final items = <Map<String, dynamic>>[
      for (final u in users) _prUserToEnvelope(u),
    ];
    await _writeEnvelope(_Kind.assignableUsers, _cacheRepo, items);
    return items.map(_prUserFromEnvelope).toList(growable: false);
  }

  /// Lists all eligible reviewer candidates (users and teams) for this
  /// repository, TTL-cached like the assignable-user list.
  @override
  Future<List<PrReviewerCandidate>> listRequestableReviewers() async {
    final cached = await _readEnvelope(_Kind.requestableTeams, _cacheRepo);
    if (cached != null) {
      return cached.map(_candidateFromEnvelope).toList(growable: false);
    }
    final candidates = await _client.listRequestableReviewers();
    final items = <Map<String, dynamic>>[
      for (final c in candidates)
        {
          'kind': c.kind.name,
          'key': c.key,
          'label': c.label,
          if (c.avatarUrl != null) 'avatar_url': c.avatarUrl,
        },
    ];
    await _writeEnvelope(_Kind.requestableTeams, _cacheRepo, items);
    return items.map(_candidateFromEnvelope).toList(growable: false);
  }

  static PrReviewerCandidate _candidateFromEnvelope(Map<String, dynamic> m) =>
      PrReviewerCandidate(
        kind: m['kind'] == 'team' ? ReviewerKind.team : ReviewerKind.user,
        key: m['key'] as String? ?? '',
        label: m['label'] as String? ?? '',
        avatarUrl: m['avatar_url'] as String?,
      );

  /// The forge's suggested reviewers for a PR. Fetched fresh: the suggestion
  /// set shifts with each push, so it is not TTL-cached like the repo-wide
  /// candidate lists. Empty on forges that make no suggestions.
  @override
  Future<List<PrUser>> listSuggestedReviewers(int prNumber) {
    if (!_client.capabilities.suggestedReviewers) {
      return Future.value(const <PrUser>[]);
    }
    return _client.listSuggestedReviewers(prNumber);
  }

  /// Soft TTL for picker candidate lists: tolerate a stale list rather than
  /// hit the network every time a picker opens.
  static const _pickerTtl = Duration(minutes: 10);

  /// Reads a `{fetchedAt, items}` envelope and returns its items if still
  /// within `_pickerTtl`, else null (caller refetches). CacheDao is TTL-less,
  /// so freshness is enforced here.
  Future<List<Map<String, dynamic>>?> _readEnvelope(
    String kind,
    String key,
  ) async {
    final raw = await _cache.read(_workspaceId, kind, key);
    if (raw == null) {
      return null;
    }
    final map = await _decodeJsonMap(raw);
    if (map == null) {
      return null;
    }
    final fetchedAt = DateTime.tryParse(map['fetchedAt'] as String? ?? '');
    if (fetchedAt == null ||
        DateTime.now().difference(fetchedAt) > _pickerTtl) {
      return null;
    }
    final items = map['items'];
    if (items is! List) {
      return null;
    }
    return items.whereType<Map<String, dynamic>>().toList(growable: false);
  }

  Future<void> _writeEnvelope(
    String kind,
    String key,
    List<Map<String, dynamic>> items,
  ) async {
    await _cache.put(
      _workspaceId,
      kind,
      key,
      await _encodeJson(<String, dynamic>{
        'fetchedAt': DateTime.now().toIso8601String(),
        'items': items,
      }, large: true),
    );
  }

  Map<String, dynamic> _prUserToEnvelope(PrUser u) => <String, dynamic>{
    'login': u.login,
    'avatar_url': u.avatarUrl,
    'name': ?u.name,
  };

  PrUser _prUserFromEnvelope(Map<String, dynamic> m) {
    final rawName = (m['name'] as String?)?.trim();
    return PrUser(
      login: m['login'] as String? ?? '',
      avatarUrl: m['avatar_url'] as String? ?? '',
      name: (rawName == null || rawName.isEmpty) ? null : rawName,
    );
  }

  /// Publishes a [PullRequestStatusChanged] so pipeline triggers (e.g. the
  /// stale-repository cleanup / release-notes pipelines) can react to merges,
  /// closes and user approvals.
  void _emitStatusChanged(String status, int prNumber) {
    _eventBus?.publish(
      PullRequestStatusChanged(
        status: status,
        workspaceId: _workspaceId,
        repoFullName: _repoFullName,
        prNumber: prNumber,
        occurredAt: DateTime.now(),
      ),
    );
  }
}

// EmptyPrReviewRepository is defined in pr_review_repository.dart (domain layer).
