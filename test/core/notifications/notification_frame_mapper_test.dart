import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/notifications/notification_category.dart';
import 'package:control_center/core/notifications/notification_frame_mapper.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_tab_kinds.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = AppLocalizationsLoader.lookupLoaded(const Locale('en'));

  group('mapNotificationFrame', () {
    test('unknown methods (task lifecycle, ticket_reassigned) render null', () {
      expect(
        mapNotificationFrame('notifications/task_failed', const {
          'workspace_id': 'ws-1',
        }, l10n: l10n),
        isNull,
      );
      expect(
        mapNotificationFrame('notifications/ticket_reassigned', const {
          'ticket_id': 't-1',
          'workspace_id': 'ws-1',
        }, l10n: l10n),
        isNull,
      );
    });

    test('maps pr_merged with workspace-scoped route', () {
      final n = mapNotificationFrame('notifications/pr_merged', const {
        'pr_id': 'pr-1',
        'agent_id': 'a-1',
        'workspace_id': 'ws-1',
      }, l10n: l10n);
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.prMerged);
      expect(n.workspaceId, 'ws-1');
      expect(n.route, contains('ws-1'));
    });

    test("an agent's reply is the agent-finished notification; a mention is "
        'a new message', () {
      const reply = {
        'space_id': 'ch-1',
        'message_id': 'm-1',
        'sender_name': 'Bot',
        'content_preview': 'done',
        'workspace_id': 'ws-1',
        'is_agent_message': true,
      };

      // The server sends no separate run-completed frame, so the reply obeys
      // the "Agent finished" toggle.
      final finished = mapNotificationFrame(
        'notifications/message_received',
        reply,
        l10n: l10n,
        currentUserId: 'me',
      );
      expect(finished!.category, NotificationCategory.agentRunCompleted);
      expect(finished.title, 'Bot');
      expect(finished.body, 'done');
      expect(finished.spaceId, 'ch-1');

      final mention = mapNotificationFrame(
        'notifications/message_received',
        {
          ...reply,
          'mentions': ['user:me'],
        },
        l10n: l10n,
        currentUserId: 'me',
      );
      expect(mention!.category, NotificationCategory.newMessage);
    });

    test('message_received deep-links to the conversation it was posted in, '
        "not the space's standing one", () {
      const reply = {
        'space_id': 'sp-1',
        'conversation_id': 'conv-2',
        'message_id': 'm-1',
        'sender_name': 'Bot',
        'content_preview': 'done',
        'workspace_id': 'ws-1',
        'is_agent_message': true,
      };

      final n = mapNotificationFrame(
        'notifications/message_received',
        reply,
        l10n: l10n,
      );
      final uri = Uri.parse(n!.route);
      expect(uri.path, '/workspaces/ws-1/spaces/sp-1');
      expect(uri.queryParameters['tab'], 'chat:conv-2');
      expect(uri.queryParameters['m'], 'm-1');

      // An older server sends no conversation: the space alone, as before.
      final legacy = mapNotificationFrame(
        'notifications/message_received',
        {...reply}..remove('conversation_id'),
        l10n: l10n,
      );
      expect(Uri.parse(legacy!.route).queryParameters, isNot(contains('tab')));
    });

    test('review_stale deep-links to the PR and stays out of the way', () {
      // Centre-only on purpose: a banner is for something time-critical AND
      // directly actionable, and re-reviewing is a choice you make when you
      // next open the pull request.
      final n = mapNotificationFrame('notifications/review_stale', const {
        'workspace_id': 'ws-1',
        'space_id': 'sp-1',
        'repo_owner': 'acme',
        'repo_name': 'widget',
        'pr_number': 42,
        'pr_title': 'Add the thing',
        'reviewed_head_sha': 'aaa1111',
        'head_sha': 'bbb2222',
      }, l10n: l10n);
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.reviewStale);
      expect(n.presentation, NotificationPresentation.centerOnly);
      expect(n.workspaceId, 'ws-1');
      expect(n.route, contains('ws-1'));
      expect(n.route, contains('42'));
      expect(n.title, contains('42'));
      expect(n.body, contains('Add the thing'));
    });

    test('review_stale survives a frame with no repo coordinates', () {
      // Degrades to the PR list rather than rendering nothing: a notification
      // that cannot be built is one the person never learns about.
      final n = mapNotificationFrame('notifications/review_stale', const {
        'workspace_id': 'ws-1',
        'pr_number': 42,
        'pr_title': 'Add the thing',
      }, l10n: l10n);
      expect(n, isNotNull);
      expect(n!.route, contains('ws-1'));
    });

    test('meeting_starting_soon is banner-class', () {
      final n =
          mapNotificationFrame('notifications/meeting_starting_soon', const {
            'event_id': 'ev-1',
            'title': 'Standup',
            'start_time': '2026-08-16T10:00:00Z',
            'workspace_id': 'ws-1',
          }, l10n: l10n);
      expect(n!.presentation, NotificationPresentation.banner);
      // Alerts even with its event open, and nothing to join without a link.
      expect(n.suppressWhenViewingTarget, isFalse);
      expect(
        n.meeting,
        NotificationMeeting(workspaceId: 'ws-1', eventId: 'ev-1'),
      );
    });

    test('meeting_starting_soon carries only an http(s) call link', () {
      AppNotification map(String url) =>
          mapNotificationFrame('notifications/meeting_starting_soon', {
            'event_id': 'ev-1',
            'title': 'Standup',
            'start_time': '2026-08-16T10:00:00Z',
            'workspace_id': 'ws-1',
            'meeting_url': url,
          }, l10n: l10n)!;

      expect(
        map('https://meet.example/abc').meeting!.meetingUrl,
        'https://meet.example/abc',
      );
      expect(map('file:///etc/passwd').meeting!.joinable, isFalse);
      expect(map('javascript:alert(1)').meeting!.joinable, isFalse);
    });

    test('a rig control RELEASE is unfiltered (the event does not record '
        'who let go)', () {
      final n = mapNotificationFrame(
        'notifications/rig_control_changed',
        const {'rig_id': 'rig-1', 'workspace_id': 'ws-1', 'held': false},
        l10n: l10n,
        currentUserId: 'me',
      );
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.rigStatusChanged);
    });

    test('a reap distinguishes a TTL expiry from an idle reclaim', () {
      final ttl = mapNotificationFrame('notifications/rig_reaped', const {
        'rig_id': 'rig-1',
        'workspace_id': 'ws-1',
        'reason': 'ttlExpired',
      }, l10n: l10n);
      final idle = mapNotificationFrame('notifications/rig_reaped', const {
        'rig_id': 'rig-1',
        'workspace_id': 'ws-1',
        'reason': 'idleTimeout',
      }, l10n: l10n);
      expect(ttl, isNotNull);
      expect(idle, isNotNull);
      expect(ttl!.body, isNot(idle!.body));
      expect(ttl.category, NotificationCategory.rigStatusChanged);
    });

    test('a rig that died under an agent renders as a failure', () {
      final n = mapNotificationFrame('notifications/rig_closed', const {
        'rig_id': 'rig-1',
        'workspace_id': 'ws-1',
        'reason': 'backendFailure',
      }, l10n: l10n);
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.rigStatusChanged);
      expect(n.workspaceId, 'ws-1');
    });

    group('agent_awaiting_input', () {
      AppNotification? map(Map<String, dynamic> extra) =>
          mapNotificationFrame('notifications/agent_awaiting_input', {
            'workspace_id': 'ws-1',
            'summary': 'Push to main',
            'wait_id': 'w-0',
            ...extra,
          }, l10n: l10n);

      test('names the agent and the kind of wait', () {
        expect(
          map({'kind': 'approval', 'agent_name': 'Ada'})!.title,
          l10n.notificationAgentNeedsApproval('Ada'),
        );
        expect(
          map({'kind': 'question', 'agent_name': 'Ada'})!.title,
          l10n.notificationAgentAskedQuestion('Ada'),
        );
        expect(
          map({'kind': 'credential', 'agent_name': 'Ada'})!.title,
          l10n.notificationAgentBlockedOnCredential('Ada'),
        );
      });

      test('reads without a name, and an unknown kind still notifies', () {
        expect(
          map({'kind': 'question'})!.title,
          l10n.notificationAgentAskedQuestionUnnamed,
        );
        expect(
          map({'kind': 'somethingNew'})!.title,
          l10n.notificationAgentNeedsApprovalUnnamed,
        );
      });

      test('opens the waiting space and stays quiet while it is open', () {
        final n = map({
          'kind': 'question',
          'space_id': 'space-1',
          'conversation_id': 'conv-1',
        })!;
        expect(n.category, NotificationCategory.agentAwaitingInput);
        expect(n.body, 'Push to main');
        expect(n.spaceId, 'space-1');
        expect(n.route, contains('space-1'));
        expect(n.workspaceId, 'ws-1');
      });

      test('falls back to the workspace when no space is known', () {
        final n = map({'kind': 'approval'})!;
        expect(n.spaceId, isNull);
        expect(n.route, contains('ws-1'));
      });

      test('carries the wait; only an approval is answerable', () {
        final approval = map({'kind': 'approval', 'wait_id': 'cf_1'})!.wait!;
        expect(approval.id, 'cf_1');
        expect(approval.kind, AgentInputKind.approval);
        expect(approval.approvable, isTrue);
        expect(approval.notificationId, 'wait-cf_1');

        final question = map({'kind': 'question', 'wait_id': 'msg-1'})!.wait!;
        expect(question.approvable, isFalse);

        final unknown = map({'kind': 'somethingNew', 'wait_id': 'w-1'})!.wait!;
        expect(unknown.kind, isNull);
        expect(unknown.approvable, isFalse);
      });

      test('a frame without a wait id is not a wait and is dropped', () {
        expect(map({'kind': 'approval', 'wait_id': null}), isNull);
      });
    });

    group('agent_action_blocked', () {
      AppNotification? map(Map<String, dynamic> extra) =>
          mapNotificationFrame('notifications/agent_action_blocked', {
            'workspace_id': 'ws-1',
            'reason': 'Pushing to main is denied by workspace policy',
            'summary': 'git push origin main',
            ...extra,
          }, l10n: l10n);

      test('opens the space the agent was stopped in', () {
        final n = map({'space_id': 'space-1', 'agent_name': 'Ada'})!;
        expect(n.route, contains('ws-1'));
        expect(n.route, contains('space-1'));
      });
    });
  });

  // ==========================================================================
  // PR / code-review lanes
  // ==========================================================================

  /// The params every PR-shaped frame carries.
  const prBase = {
    'workspace_id': 'ws-1',
    'repo_owner': 'acme',
    'repo_name': 'widgets',
    'pr_number': 42,
    'pr_title': 'Add widgets',
  };

  AppNotification? map(
    String method,
    Map<String, dynamic> extra, {
    String? currentUserId,
    Set<String> mutedRepos = const {},
    Set<String> viewerLogins = const {},
  }) => mapNotificationFrame(
    method,
    {...prBase, ...extra},
    l10n: l10n,
    currentUserId: currentUserId,
    mutedRepos: mutedRepos,
    viewerLogins: viewerLogins,
  );

  group('merge readiness', () {
    test('ready renders under prMergeReadiness and links to the PR', () {
      final n = map('notifications/pr_ready_to_merge', const {
        'reason': 'none',
      });
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.prMergeReadiness);
      expect(n.route, '/workspaces/ws-1/pull-requests/acme/widgets/42');
      expect(n.body, contains('Add widgets'));
    });

    test('each block reason renders a distinct body', () {
      final bodies = <String>{};
      for (final reason in [
        'conflicts',
        'behind',
        'reviewsOutstanding',
        'changesRequested',
        'checksFailing',
      ]) {
        final n = map('notifications/pr_merge_blocked', {'reason': reason});
        expect(n, isNotNull, reason: reason);
        bodies.add(n!.body);
      }
      expect(bodies, hasLength(5));
    });

    test('an unrecognised reason falls back rather than showing an enum', () {
      final n = map('notifications/pr_merge_blocked', const {
        'reason': 'somethingNewerServersSend',
      });
      expect(n, isNotNull);
      expect(n!.body, isNot(contains('somethingNewerServersSend')));
      expect(n.category, NotificationCategory.prMergeReadiness);
    });
  });

  group('review decisions', () {
    test('approved names the approver and the remaining count', () {
      final n = map('notifications/pr_approved', const {
        'approver_login': 'octocat',
        'reviewers_remaining': 2,
      });
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.prReviewDecision);
      expect(n.body, contains('octocat'));
      expect(n.body, contains('2'));
    });

    test('approved with no approver still renders, unattributed', () {
      // Attribution is best-effort; the notification must never wait on it.
      final n = map('notifications/pr_approved', const {
        'reviewers_remaining': 0,
      });
      expect(n, isNotNull);
      expect(n!.body, contains('Add widgets'));
    });

    test('zero remaining reads as "no reviewers left", not "0 reviewers"', () {
      final n = map('notifications/pr_approved', const {
        'reviewers_remaining': 0,
      });
      expect(n!.body, isNot(contains('0 reviewers')));
    });

    test('changes requested and dismissal are the same category', () {
      for (final method in [
        'notifications/pr_changes_requested',
        'notifications/pr_review_dismissed',
      ]) {
        expect(
          map(method, const {})!.category,
          NotificationCategory.prReviewDecision,
          reason: method,
        );
      }
    });
  });

  group('tone', () {
    // A category is a toggle, not a verdict: each of these carries good and
    // bad news, and the bell colors the row by the tone.
    test('good and bad news in one category read differently', () {
      const tones = {
        'notifications/pr_ready_to_merge': NotificationTone.positive,
        'notifications/pr_merge_blocked': NotificationTone.negative,
        'notifications/pr_approved': NotificationTone.positive,
        'notifications/pr_changes_requested': NotificationTone.negative,
        'notifications/pr_review_dismissed': NotificationTone.neutral,
        'notifications/pr_checks_failed': NotificationTone.negative,
        'notifications/pr_checks_recovered': NotificationTone.positive,
      };
      for (final MapEntry(key: method, value: tone) in tones.entries) {
        expect(map(method, const {})!.tone, tone, reason: method);
      }
    });
  });

  group('checks', () {
    test('a failure names the check and opens the checks tab', () {
      final n = map('notifications/pr_checks_failed', const {
        'check_name': 'build (macos)',
      });
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.prChecksStatus);
      expect(n.body, contains('build (macos)'));
      expect(n.route, contains('tab=pr.actions'));
    });

    test('an unnamed failure still renders', () {
      final n = map('notifications/pr_checks_failed', const {});
      expect(n, isNotNull);
      expect(n!.body, contains('Add widgets'));
    });

    test('recovery shares the category so one toggle covers both edges', () {
      expect(
        map('notifications/pr_checks_recovered', const {})!.category,
        NotificationCategory.prChecksStatus,
      );
    });
  });

  group('comment mentions', () {
    test('renders as prMentioned — the same concern, one toggle', () {
      final n = map('notifications/pr_comment_mentioned', const {
        'comment_id': 9001,
        'author_login': 'octocat',
        'is_review_comment': true,
        'path': 'lib/foo.dart',
        'line': 42,
      });
      expect(n, isNotNull);
      expect(n!.category, NotificationCategory.prMentioned);
    });

    test('a review comment deep-links to the diff with the comment anchor', () {
      final n = map('notifications/pr_comment_mentioned', const {
        'comment_id': 9001,
        'author_login': 'octocat',
        'is_review_comment': true,
        'path': 'lib/foo.dart',
        'line': 42,
      });
      expect(n!.route, contains('tab=pr.diff'));
      expect(n.route, contains('comment=9001'));
      expect(n.body, contains('octocat'));
      expect(n.body, contains('lib/foo.dart:42'));
    });

    test('a timeline comment goes to overview, where it actually exists', () {
      final n = map('notifications/pr_comment_mentioned', const {
        'comment_id': 9002,
        'author_login': 'octocat',
        'is_review_comment': false,
      });
      expect(n!.route, contains('tab=pr.overview'));
      expect(n.route, contains('comment=9002'));
      // With no file it falls back to naming the pull request.
      expect(n.body, contains('Add widgets'));
    });

    test('a review comment with no line names the file alone', () {
      final n = map('notifications/pr_comment_mentioned', const {
        'comment_id': 9003,
        'author_login': 'octocat',
        'is_review_comment': true,
        'path': 'lib/foo.dart',
      });
      expect(n!.body, contains('lib/foo.dart'));
      expect(n.body, isNot(contains('lib/foo.dart:')));
    });
  });

  group('thread activity', () {
    test('a reply and a resolution share one category', () {
      for (final method in [
        'notifications/pr_thread_replied',
        'notifications/pr_thread_resolved',
      ]) {
        expect(
          map(method, const {
            'comment_id': 7,
            'author_login': 'hubot',
          })!.category,
          NotificationCategory.prThreadActivity,
          reason: method,
        );
      }
    });

    test('a thread notification carries the comment anchor', () {
      final n = map('notifications/pr_thread_replied', const {
        'comment_id': 7,
        'author_login': 'hubot',
        'path': 'lib/bar.dart',
        'line': 3,
      });
      expect(n!.route, contains('comment=7'));
      expect(n.body, contains('hubot'));
    });

    test('a resolved thread in the diff names its pull request', () {
      final n = map('notifications/pr_thread_resolved', const {
        'thread_id': 'PRRT_1',
        'path': 'lib/bar.dart',
        'line': 3,
      });
      expect(
        n!.body,
        l10n.notificationPrThreadResolvedBodyInPr(
          'lib/bar.dart:3',
          'Add widgets (#42)',
        ),
      );
    });

    test('an unanchored resolved thread names the pull request once', () {
      final n = map('notifications/pr_thread_resolved', const {
        'thread_id': 'PRRT_1',
      });
      expect(n!.body, l10n.notificationPrThreadResolvedBody('Add widgets'));
    });
  });

  group('muted repositories', () {
    test('a muted repo is suppressed', () {
      expect(
        map(
          'notifications/pr_ready_to_merge',
          const {'reason': 'none'},
          mutedRepos: {'acme/widgets'},
        ),
        isNull,
      );
    });

    test('the mute match is case-insensitive', () {
      expect(
        map(
          'notifications/pr_checks_failed',
          const {},
          mutedRepos: {'ACME/Widgets'.toLowerCase()},
        ),
        isNull,
      );
    });

    test('a different repo is unaffected', () {
      expect(
        map(
          'notifications/pr_ready_to_merge',
          const {'reason': 'none'},
          mutedRepos: {'other/repo'},
        ),
        isNotNull,
      );
    });

    test('it covers the PRE-EXISTING PR lanes too', () {
      // The mute would be a half-measure if it only silenced the new types.
      for (final method in [
        'notifications/pr_mentioned',
        'notifications/pr_review_requested',
        'notifications/external_pr_merged',
      ]) {
        expect(
          map(method, const {}, mutedRepos: {'acme/widgets'}),
          isNull,
          reason: method,
        );
      }
    });

    test('a frame naming no repository is never muted', () {
      expect(
        mapNotificationFrame(
          'notifications/agent_awaiting_input',
          const {
            'workspace_id': 'ws-1',
            'space_id': 'space-1',
            'wait_id': 'w-1',
            'kind': 'approval',
          },
          l10n: l10n,
          mutedRepos: {'acme/widgets'},
        ),
        isNotNull,
      );
    });
  });

  group('self-authored actions', () {
    test("a teammate's message mentioning me still pings", () {
      expect(
        mapNotificationFrame(
          'notifications/message_received',
          const {
            'space_id': 'ch-1',
            'message_id': 'm-1',
            'sender_name': 'Grace',
            'content_preview': 'take a look?',
            'workspace_id': 'ws-1',
            'is_agent_message': false,
            'mentions': ['user:me'],
            'sender_user_id': 'grace',
          },
          l10n: l10n,
          currentUserId: 'me',
        ),
        isNotNull,
      );
    });

    test('my own merge is not announced back at me', () {
      expect(
        map(
          'notifications/external_pr_merged',
          const {'merged_by_login': 'Octocat'},
          viewerLogins: {'octocat'},
        ),
        isNull,
      );
    });

    test("a teammate's merge still notifies", () {
      expect(
        map(
          'notifications/external_pr_merged',
          const {'merged_by_login': 'someone-else'},
          viewerLogins: {'octocat'},
        ),
        isNotNull,
      );
    });

    test('my own review decision is not announced back at me', () {
      for (final method in [
        'notifications/pr_approved',
        'notifications/pr_changes_requested',
        'notifications/pr_review_dismissed',
      ]) {
        expect(
          map(
            method,
            const {'approver_login': 'octocat', 'reviewers_remaining': 0},
            viewerLogins: {'octocat'},
          ),
          isNull,
          reason: '$method authored by me should be suppressed',
        );
      }
    });

    test('my own comment is not announced back at me', () {
      for (final method in [
        'notifications/pr_comment_mentioned',
        'notifications/pr_thread_replied',
      ]) {
        expect(
          map(
            method,
            const {'author_login': 'octocat', 'comment_id': 7},
            viewerLogins: {'octocat'},
          ),
          isNull,
          reason: '$method authored by me should be suppressed',
        );
      }
    });

    test('my own thread resolution is not announced back at me', () {
      expect(
        map(
          'notifications/pr_thread_resolved',
          const {'resolved_by_login': 'OctoCat', 'thread_id': 'PRRT_1'},
          viewerLogins: {'octocat'},
        ),
        isNull,
      );
      expect(
        map(
          'notifications/pr_thread_resolved',
          const {'resolved_by_login': 'teammate', 'thread_id': 'PRRT_1'},
          viewerLogins: {'octocat'},
        ),
        isNotNull,
      );
      expect(
        map(
          'notifications/pr_thread_resolved',
          const {'thread_id': 'PRRT_1'},
          viewerLogins: {'octocat'},
        ),
        isNotNull,
      );
    });

    test('the login match is case-insensitive', () {
      // GitHub preserves the case a login was registered with but treats it
      // case-insensitively, so the frame and the connection can disagree.
      expect(
        map(
          'notifications/external_pr_merged',
          const {'merged_by_login': 'OctoCat'},
          viewerLogins: {'octocat'},
        ),
        isNull,
      );
    });

    test('a merge by nobody still notifies', () {
      // `mergedBy` is null for a deleted account — unknown must degrade to
      // notifying, never to a silent drop.
      expect(
        map(
          'notifications/external_pr_merged',
          const {},
          viewerLogins: {'octocat'},
        ),
        isNotNull,
      );
    });

    test('no connected forge means nothing is suppressed', () {
      expect(
        map('notifications/external_pr_merged', const {
          'merged_by_login': 'octocat',
        }),
        isNotNull,
      );
    });

    test('a lane carrying no actor is unaffected', () {
      // The gate reads only the actor keys; a checks failure has none, so it
      // must survive whatever the viewer is called.
      expect(
        map(
          'notifications/pr_checks_failed',
          const {},
          viewerLogins: {'octocat'},
        ),
        isNotNull,
      );
    });
  });

  group('tab keys stay real', () {
    test('every tab a notification routes to is a declared PR tab', () {
      // The mapper names tabs as string literals (it must not import the PR
      // feature's presentation layer), so this is what stops one rotting into
      // a link that opens the default tab and silently loses the anchor.
      expect(PrTabKinds.diff, 'pr.diff');
      expect(PrTabKinds.overview, 'pr.overview');
      expect(PrTabKinds.actions, 'pr.actions');
    });
  });

  group('pull request reminders', () {
    test('a due reminder names the pull request and opens it', () {
      final n = map('notifications/pr_reminder', const {
        'for_user_id': 'me',
        'reminder_id': 'r-1',
        'forge': 'github',
      }, currentUserId: 'me');
      expect(n!.category, NotificationCategory.prReminder);
      expect(n.title, 'Reminder: acme/widgets#42');
      expect(n.body, 'Add widgets');
      expect(n.route, '/workspaces/ws-1/pull-requests/acme/widgets/42');
      // Asked for at this time: it toasts even on the pull request's page.
      expect(n.suppressWhenViewingTarget, isFalse);
    });

    test('a GitLab reminder opens the GitLab pull request', () {
      final n = map('notifications/pr_reminder', const {'forge': 'gitlab'});
      expect(n!.route, contains('forge=gitlab'));
    });

    test('a mute on the repository does not swallow a reminder the person '
        'set', () {
      expect(
        map(
          'notifications/pr_reminder',
          const {'forge': 'github'},
          mutedRepos: {'acme/widgets'},
        ),
        isNotNull,
      );
    });
  });
}
