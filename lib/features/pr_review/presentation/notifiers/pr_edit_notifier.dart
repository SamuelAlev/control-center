import 'dart:ui' show PlatformDispatcher;

import 'package:cc_connect_core/cc_connect_core.dart' show ConnectOAuthLane;
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_markdown/cc_markdown.dart';
import 'package:control_center/core/providers/locale_provider.dart';
import 'package:control_center/features/auth/providers/oauth_providers.dart'
    show LaneSignInNeed, SignInNeed, needsSignIn;
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_locales.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// In-flight edit state for a single PR's title/body/assignees/reviewers/labels.
///
/// Keeps the "saving" flags and the optimistic in-flight sets in one place so
/// each editing widget (title field, body editor, sidebar rows/pickers) stays
/// a dumb view that just reflects this state.
class PrEditState {
  /// Creates a [PrEditState].
  const PrEditState({
    this.savingTitle = false,
    this.savingBody = false,
    this.optimisticBody,
    this.optimisticComments = const {},
    this.optimisticReviewComments = const {},
    this.savingCommentIds = const {},
    this.pendingAssignees = const {},
    this.pendingReviewers = const {},
    this.pendingLabels = const {},
    this.hiddenIssueCommentIds = const {},
    this.hiddenReviewCommentIds = const {},
    this.signInRefusals = 0,
    this.refusedNeed,
  });

  /// Whether a title save is in flight.
  final bool savingTitle;

  /// Whether a body save is in flight.
  final bool savingBody;

  /// Markdown body shown while a checkbox toggle (or other body save) is in
  /// flight, so the box does not snap back until the detail stream catches up.
  final String? optimisticBody;

  /// Per-comment markdown shown while a checkbox toggle is in flight.
  final Map<int, String> optimisticComments;

  /// Per-review-comment markdown shown from an edit until the comment
  /// streams carry it. Keyed apart from [optimisticComments]: inline review
  /// comments and conversation comments are numbered independently.
  final Map<int, String> optimisticReviewComments;

  /// Comment ids whose body save is in flight.
  final Set<int> savingCommentIds;

  /// User logins (lowercased) whose assignee add/remove is in flight.
  final Set<String> pendingAssignees;

  /// Reviewer selection keys (`user:<login>` / `team:<slug>`) whose change is
  /// in flight.
  final Set<String> pendingReviewers;

  /// Label names (lowercased) whose add/remove is in flight.
  final Set<String> pendingLabels;

  /// Conversation comments hidden while a delete is in flight (and after it
  /// succeeds, until the stream drops them). Restored if the forge refuses.
  final Set<int> hiddenIssueCommentIds;

  /// Inline review comments hidden the same way. A separate set: the two
  /// forges number them independently, so id 12 is not one comment.
  final Set<int> hiddenReviewCommentIds;

  /// How many edits the server refused for want of the reader's own
  /// sign-in. A counter rather than a flag so every refusal can be noticed,
  /// even two in a row.
  final int signInRefusals;

  /// The sign-in (or token) the latest such refusal asked for.
  final SignInNeed? refusedNeed;

  /// Returns a copy with the given fields replaced.
  PrEditState copyWith({
    bool? savingTitle,
    bool? savingBody,
    String? optimisticBody,
    bool clearOptimisticBody = false,
    Map<int, String>? optimisticComments,
    Map<int, String>? optimisticReviewComments,
    Set<int>? savingCommentIds,
    Set<String>? pendingAssignees,
    Set<String>? pendingReviewers,
    Set<String>? pendingLabels,
    Set<int>? hiddenIssueCommentIds,
    Set<int>? hiddenReviewCommentIds,
    int? signInRefusals,
    SignInNeed? refusedNeed,
  }) {
    return PrEditState(
      savingTitle: savingTitle ?? this.savingTitle,
      savingBody: savingBody ?? this.savingBody,
      optimisticBody: clearOptimisticBody
          ? null
          : (optimisticBody ?? this.optimisticBody),
      optimisticComments: optimisticComments ?? this.optimisticComments,
      optimisticReviewComments:
          optimisticReviewComments ?? this.optimisticReviewComments,
      savingCommentIds: savingCommentIds ?? this.savingCommentIds,
      pendingAssignees: pendingAssignees ?? this.pendingAssignees,
      pendingReviewers: pendingReviewers ?? this.pendingReviewers,
      pendingLabels: pendingLabels ?? this.pendingLabels,
      hiddenIssueCommentIds:
          hiddenIssueCommentIds ?? this.hiddenIssueCommentIds,
      hiddenReviewCommentIds:
          hiddenReviewCommentIds ?? this.hiddenReviewCommentIds,
      signInRefusals: signInRefusals ?? this.signInRefusals,
      refusedNeed: refusedNeed ?? this.refusedNeed,
    );
  }
}

/// Drives PR metadata edits: calls the repository, flips loading/optimistic
/// flags and invalidates the relevant providers so the streams re-fetch. Each
/// mutating method returns `null` on success or an error message on failure
/// (the caller surfaces it via a snackbar — the notifier has no context).
class PrEditNotifier extends Notifier<PrEditState> {
  /// Creates a [PrEditNotifier] for [pr].
  PrEditNotifier(this.pr);

  /// The PR this notifier manages: repo coords + number, so every edit lands
  /// on the PR's OWN repo — a number alone is ambiguous across repos.
  final PrRef pr;

  @override
  PrEditState build() {
    ref.listen(prDetailProvider(pr), (previous, next) {
      final body = next.asData?.value?.body;
      if (body != null && state.optimisticBody == body) {
        state = state.copyWith(clearOptimisticBody: true);
      }
    });
    ref.listen(prIssueCommentsProvider(pr), (previous, next) {
      final comments = next.asData?.value;
      if (comments == null || state.optimisticComments.isEmpty) {
        return;
      }
      final remaining = Map<int, String>.of(state.optimisticComments);
      var changed = false;
      for (final comment in comments) {
        if (remaining[comment.id] == comment.body) {
          remaining.remove(comment.id);
          changed = true;
        }
      }
      if (changed) {
        state = state.copyWith(optimisticComments: remaining);
      }
    });
    return const PrEditState();
  }

  /// The PR number this notifier edits, sourced from [pr].
  int get prNumber => pr.number;

  PrReviewRepository? get _repo => ref.read(prRepositoryProvider(pr));

  void _refreshDetail() => ref.invalidate(prDetailProvider(pr));

  void _refreshReviewers() {
    ref.invalidate(prReviewersProvider(pr));
    ref.invalidate(prDetailProvider(pr));
  }

  static String _msg(Object e) => e is AppException ? e.message : e.toString();

  /// The error message for a failed edit. A refusal for want of the
  /// reader's own sign-in is also recorded, so the screen can offer one.
  String _fail(Object e) {
    final forge = ref.read(prRepoRowProvider(pr))?.forge;
    final need = needsSignIn(
      e,
      fallback: forge == null
          ? const LaneSignInNeed(ConnectOAuthLane.github)
          : SignInNeed.forForge(forge),
    );
    if (need != null) {
      state = state.copyWith(
        signInRefusals: state.signInRefusals + 1,
        refusedNeed: need,
      );
    }
    // A repository replaced on its forge, or one the person's own forge
    // account cannot read, is worded by its kind, not the server's English.
    final l10n = AppLocalizationsLoader.lookupLoaded(
      remapTranslationLocale(
        ref.read(localeProvider) ?? PlatformDispatcher.instance.locale,
      ),
    );
    return repoCodeRefusalMessage(l10n, e) ?? _msg(e);
  }

  /// Saves the PR [title]. Returns null on success, else an error message.
  Future<String?> saveTitle(String title) async {
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    state = state.copyWith(savingTitle: true);
    try {
      await repo.updatePullRequest(prNumber: prNumber, title: title);
      if (!ref.mounted) {
        return null;
      }
      _refreshDetail();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(savingTitle: false);
      }
    }
  }

  /// Saves the PR [body] (markdown). Returns null on success, else an error.
  Future<String?> saveBody(String body) async {
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    state = state.copyWith(savingBody: true, optimisticBody: body);
    try {
      await repo.updatePullRequest(prNumber: prNumber, body: body);
      if (!ref.mounted) {
        return null;
      }
      _refreshDetail();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      state = state.copyWith(clearOptimisticBody: true);
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(savingBody: false);
      }
    }
  }

  /// Ticks or unticks the [index]-th GFM task-list checkbox in [currentBody]
  /// and PATCHes the PR. Returns null on success, else an error message.
  Future<String?> toggleTaskListItem({
    required String currentBody,
    required int index,
  }) async {
    if (state.savingBody) {
      return null;
    }
    final source = state.optimisticBody ?? currentBody;
    final next = toggleMarkdownTaskListItem(source, index);
    if (next == null || next == source) {
      return null;
    }
    return saveBody(next);
  }

  /// Ticks or unticks the [index]-th GFM task-list checkbox in a conversation
  /// comment and PATCHes it. Returns null on success, else an error message.
  Future<String?> toggleCommentTaskListItem({
    required int commentId,
    required String currentBody,
    required int index,
  }) async {
    if (state.savingCommentIds.contains(commentId)) {
      return null;
    }
    final source = state.optimisticComments[commentId] ?? currentBody;
    final next = toggleMarkdownTaskListItem(source, index);
    if (next == null || next == source) {
      return null;
    }
    return saveIssueComment(commentId: commentId, body: next);
  }

  /// Saves a conversation comment's [body]. Returns null on success, else an
  /// error message.
  Future<String?> saveIssueComment({
    required int commentId,
    required String body,
  }) async {
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    state = state.copyWith(
      savingCommentIds: {...state.savingCommentIds, commentId},
      optimisticComments: {...state.optimisticComments, commentId: body},
    );
    try {
      await repo.updateIssueComment(
        prNumber: prNumber,
        commentId: commentId,
        body: body,
      );
      if (!ref.mounted) {
        return null;
      }
      ref.invalidate(prIssueCommentsProvider(pr));
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      final remaining = Map<int, String>.of(state.optimisticComments)
        ..remove(commentId);
      state = state.copyWith(optimisticComments: remaining);
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(
          savingCommentIds: state.savingCommentIds.difference({commentId}),
        );
      }
    }
  }

  /// Saves an inline review comment's [body]. Returns null on success, else
  /// an error message.
  ///
  /// The new body shows at once and stays until every comment stream open
  /// now carries it: the diff reads the full stream and the timeline the
  /// index, and dropping it at the first one would let the other snap back.
  Future<String?> saveReviewComment({
    required int commentId,
    required String body,
  }) async {
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    final previous = state.optimisticReviewComments[commentId];
    state = state.copyWith(
      optimisticReviewComments: {
        ...state.optimisticReviewComments,
        commentId: body,
      },
    );
    try {
      await repo.updateReviewComment(
        prNumber: prNumber,
        commentId: commentId,
        body: body,
      );
      if (!ref.mounted) {
        return null;
      }
      _dropReviewBodyWhenShown(commentId, body);
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      if (state.optimisticReviewComments[commentId] == body) {
        final remaining = Map<int, String>.of(state.optimisticReviewComments);
        if (previous == null) {
          remaining.remove(commentId);
        } else {
          remaining[commentId] = previous;
        }
        state = state.copyWith(optimisticReviewComments: remaining);
      }
      return _fail(e);
    }
  }

  /// Refreshes the open review-comment streams and drops the optimistic
  /// [body] once each of them shows it. Streams nobody has open are not
  /// started: they fetch the new body when they are.
  void _dropReviewBodyWhenShown(int commentId, String body) {
    final sources = [
      prReviewCommentsProvider(pr),
      prReviewCommentIndexProvider(pr),
    ].where(ref.exists).toList();
    void drop() {
      if (state.optimisticReviewComments[commentId] != body) {
        return;
      }
      final remaining = Map<int, String>.of(state.optimisticReviewComments)
        ..remove(commentId);
      state = state.copyWith(optimisticReviewComments: remaining);
    }

    if (sources.isEmpty) {
      drop();
      return;
    }
    var waiting = sources.length;
    for (final source in sources) {
      ProviderSubscription<AsyncValue<List<PrCodeReviewComment>>>? sub;
      sub = ref.listen(source, (_, next) {
        // A later save took over; its own listeners wait for its body.
        if (state.optimisticReviewComments[commentId] != body) {
          sub?.close();
          return;
        }
        final comments = next.asData?.value;
        if (comments == null) {
          return;
        }
        final match = comments.where((c) => c.id == commentId).firstOrNull;
        // Gone counts as shown: a delete elsewhere leaves nothing to show.
        if (match != null && match.body != body) {
          return;
        }
        sub?.close();
        waiting--;
        if (waiting == 0) {
          drop();
        }
      });
      ref.invalidate(source);
    }
  }

  /// Deletes a conversation comment. Hides it immediately and restores it if
  /// the forge refuses (the usual reason: the caller is not the author and
  /// does not have write access).
  Future<String?> deleteIssueComment({required int commentId}) {
    return _deleteComment(
      commentId: commentId,
      hidden: state.hiddenIssueCommentIds,
      write: (ids) => state.copyWith(hiddenIssueCommentIds: ids),
      send: (repo) =>
          repo.deleteIssueComment(prNumber: prNumber, commentId: commentId),
      refresh: () => ref.invalidate(prIssueCommentsProvider(pr)),
    );
  }

  /// Deletes one inline review comment. Same hide-then-restore as
  /// [deleteIssueComment].
  Future<String?> deleteReviewComment({required int commentId}) {
    return _deleteComment(
      commentId: commentId,
      hidden: state.hiddenReviewCommentIds,
      write: (ids) => state.copyWith(hiddenReviewCommentIds: ids),
      send: (repo) =>
          repo.deleteReviewComment(prNumber: prNumber, commentId: commentId),
      refresh: () => ref.invalidate(prReviewCommentsProvider(pr)),
    );
  }

  Future<String?> _deleteComment({
    required int commentId,
    required Set<int> hidden,
    required PrEditState Function(Set<int> ids) write,
    required Future<void> Function(PrReviewRepository repo) send,
    required void Function() refresh,
  }) async {
    final repo = _repo;
    if (repo == null || hidden.contains(commentId)) {
      return null;
    }
    state = write({...hidden, commentId});
    try {
      await send(repo);
      if (!ref.mounted) {
        return null;
      }
      refresh();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      state = write(hidden);
      return _fail(e);
    }
  }

  /// Applies an assignee diff in one shot (used by the picker's Save).
  Future<String?> applyAssigneeChanges({
    List<String> add = const [],
    List<String> remove = const [],
  }) async {
    if (add.isEmpty && remove.isEmpty) {
      return null;
    }
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    final keys = {...add, ...remove}.map((l) => l.toLowerCase()).toSet();
    state = state.copyWith(
      pendingAssignees: {...state.pendingAssignees, ...keys},
    );
    try {
      if (add.isNotEmpty) {
        await repo.addAssignees(prNumber: prNumber, logins: add);
      }
      if (remove.isNotEmpty) {
        await repo.removeAssignees(prNumber: prNumber, logins: remove);
      }
      if (!ref.mounted) {
        return null;
      }
      _refreshDetail();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(
          pendingAssignees: state.pendingAssignees.difference(keys),
        );
      }
    }
  }

  /// Removes a single assignee (used by the inline remove affordance).
  Future<String?> removeAssignee(String login) =>
      applyAssigneeChanges(remove: [login]);

  /// Applies a label diff in one shot (used by the picker's close).
  Future<String?> applyLabelChanges({
    List<String> add = const [],
    List<String> remove = const [],
  }) async {
    if (add.isEmpty && remove.isEmpty) {
      return null;
    }
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    final keys = {...add, ...remove}.map((name) => name.toLowerCase()).toSet();
    state = state.copyWith(pendingLabels: {...state.pendingLabels, ...keys});
    try {
      if (add.isNotEmpty) {
        await repo.addLabels(prNumber: prNumber, names: add);
      }
      if (remove.isNotEmpty) {
        await repo.removeLabels(prNumber: prNumber, names: remove);
      }
      if (!ref.mounted) {
        return null;
      }
      _refreshDetail();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(
          pendingLabels: state.pendingLabels.difference(keys),
        );
      }
    }
  }

  /// Removes a single label (used by the inline remove affordance).
  Future<String?> removeLabel(String name) => applyLabelChanges(remove: [name]);

  /// Applies a reviewer diff in one shot (used by the picker's Save).
  Future<String?> applyReviewerChanges({
    List<String> addUsers = const [],
    List<String> addTeams = const [],
    List<String> removeUsers = const [],
    List<String> removeTeams = const [],
  }) async {
    if (addUsers.isEmpty &&
        addTeams.isEmpty &&
        removeUsers.isEmpty &&
        removeTeams.isEmpty) {
      return null;
    }
    final repo = _repo;
    if (repo == null) {
      return null;
    }
    try {
      if (addUsers.isNotEmpty || addTeams.isNotEmpty) {
        await repo.requestReviewers(
          prNumber: prNumber,
          userLogins: addUsers,
          teamSlugs: addTeams,
        );
      }
      if (removeUsers.isNotEmpty || removeTeams.isNotEmpty) {
        await repo.removeRequestedReviewers(
          prNumber: prNumber,
          userLogins: removeUsers,
          teamSlugs: removeTeams,
        );
      }
      if (!ref.mounted) {
        return null;
      }
      _refreshReviewers();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      return _fail(e);
    }
  }

  /// Requests a review (or re-request) from a single user or team.
  Future<String?> requestReviewer({String? userLogin, String? teamSlug}) async {
    assert(userLogin != null || teamSlug != null);
    final key = userLogin != null
        ? 'user:${userLogin.toLowerCase()}'
        : 'team:${teamSlug!.toLowerCase()}';
    final repo = _repo;
    if (repo == null || state.pendingReviewers.contains(key)) {
      return null;
    }
    state = state.copyWith(pendingReviewers: {...state.pendingReviewers, key});
    try {
      await repo.requestReviewers(
        prNumber: prNumber,
        userLogins: userLogin != null ? [userLogin] : const [],
        teamSlugs: teamSlug != null ? [teamSlug] : const [],
      );
      if (!ref.mounted) {
        return null;
      }
      _refreshReviewers();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(
          pendingReviewers: state.pendingReviewers.difference({key}),
        );
      }
    }
  }

  /// Removes a single requested reviewer (user or team) via the inline remove.
  Future<String?> removeReviewer({String? userLogin, String? teamSlug}) async {
    assert(userLogin != null || teamSlug != null);
    final key = userLogin != null
        ? 'user:${userLogin.toLowerCase()}'
        : 'team:${teamSlug!.toLowerCase()}';
    final repo = _repo;
    if (repo == null || state.pendingReviewers.contains(key)) {
      return null;
    }
    state = state.copyWith(pendingReviewers: {...state.pendingReviewers, key});
    try {
      await repo.removeRequestedReviewers(
        prNumber: prNumber,
        userLogins: userLogin != null ? [userLogin] : const [],
        teamSlugs: teamSlug != null ? [teamSlug] : const [],
      );
      if (!ref.mounted) {
        return null;
      }
      _refreshReviewers();
      return null;
    } catch (e) {
      if (!ref.mounted) {
        return _msg(e);
      }
      return _fail(e);
    } finally {
      if (ref.mounted) {
        state = state.copyWith(
          pendingReviewers: state.pendingReviewers.difference({key}),
        );
      }
    }
  }
}

/// Per-PR edit-state notifier. Lives as long as an editing widget watches it;
/// auto-disposes when the detail screen leaves.
final prEditProvider = NotifierProvider.family
    .autoDispose<PrEditNotifier, PrEditState, PrRef>(PrEditNotifier.new);
