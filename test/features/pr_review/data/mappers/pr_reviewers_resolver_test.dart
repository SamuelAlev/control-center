import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_infra/src/network/models/github_pr_review_state.dart';
import 'package:cc_infra/src/network/pr_review_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('prReviewersFromReviewState', () {
    test('maps a pending code-owner user request', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          pendingUsers: [
            GitHubPendingUserRequest(
              isBot: false,
              login: 'octocat',
              avatarUrl: 'a',
              asCodeOwner: true,
            ),
          ],
        ),
      );
      expect(result, hasLength(1));
      final r = result.single as PrUserReviewer;
      expect(r.user.login, 'octocat');
      expect(r.isCodeOwner, isTrue);
      expect(r.state, PrReviewSubmissionState.pending);
    });

    test('maps a pending code-owner team request', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          pendingTeams: [
            GitHubPendingTeamRequest(
              name: 'Frontend platform',
              slug: 'frontend-platform',
              asCodeOwner: true,
              avatarUrl: 'https://t/fe',
            ),
          ],
        ),
      );
      final r = result.single as PrTeamReviewer;
      expect(r.slug, 'frontend-platform');
      expect(r.name, 'Frontend platform');
      expect(r.avatarUrl, 'https://t/fe');
      expect(r.isCodeOwner, isTrue);
      expect(r.reviews, isEmpty);
      expect(r.state, PrReviewSubmissionState.pending);
    });

    test('a pending team request overrides a prior on-behalf team review', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          pendingTeams: [
            GitHubPendingTeamRequest(
              name: 'Platform',
              slug: 'platform',
              asCodeOwner: true,
            ),
          ],
          completedReviews: [
            GitHubCompletedReview(
              authorIsBot: false,
              authorLogin: 'kim',
              authorAvatarUrl: 'k',
              state: 'APPROVED',
              onBehalfOf: [
                GitHubReviewTeamRef(name: 'Platform', slug: 'platform'),
              ],
            ),
          ],
        ),
      );
      final r = result.single as PrTeamReviewer;
      expect(r.slug, 'platform');
      expect(r.reviews, isEmpty);
      expect(r.isCodeOwner, isTrue);
      expect(r.state, PrReviewSubmissionState.pending);
    });

    test(
      'completed on-behalf review populates team row when none is pending',
      () {
        final result = prReviewersFromReviewState(
          const GitHubPrReviewState(
            completedReviews: [
              GitHubCompletedReview(
                authorIsBot: false,
                authorLogin: 'kim',
                authorAvatarUrl: 'k',
                state: 'APPROVED',
                onBehalfOf: [
                  GitHubReviewTeamRef(name: 'Platform', slug: 'platform'),
                ],
              ),
            ],
          ),
          knownCodeOwnerIds: const {'team:platform'},
        );
        final r = result.single as PrTeamReviewer;
        expect(r.slug, 'platform');
        expect(r.reviews.single.user.login, 'kim');
        expect(r.isCodeOwner, isTrue);
        expect(r.state, PrReviewSubmissionState.approved);
      },
    );

    test(
      'pending request overrides a prior completed review for the same user',
      () {
        final result = prReviewersFromReviewState(
          const GitHubPrReviewState(
            pendingUsers: [
              GitHubPendingUserRequest(
                isBot: false,
                login: 'octocat',
                avatarUrl: 'a',
                asCodeOwner: false,
              ),
            ],
            completedReviews: [
              GitHubCompletedReview(
                authorIsBot: false,
                authorLogin: 'octocat',
                authorAvatarUrl: 'a',
                state: 'CHANGES_REQUESTED',
              ),
            ],
          ),
        );
        expect(result, hasLength(1));
        final r = result.single as PrUserReviewer;
        expect(r.state, PrReviewSubmissionState.pending);
      },
    );

    test('maps a dismissed review to pending', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          completedReviews: [
            GitHubCompletedReview(
              authorIsBot: false,
              authorLogin: 'octocat',
              authorAvatarUrl: 'a',
              state: 'DISMISSED',
            ),
          ],
        ),
      );
      expect(
        (result.single as PrUserReviewer).state,
        PrReviewSubmissionState.pending,
      );
    });

    test('knownCodeOwnerIds marks a reviewer as code owner', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          completedReviews: [
            GitHubCompletedReview(
              authorIsBot: false,
              authorLogin: 'octocat',
              authorAvatarUrl: 'a',
              state: 'APPROVED',
            ),
          ],
        ),
        knownCodeOwnerIds: {'user:octocat'},
      );
      expect((result.single as PrUserReviewer).isCodeOwner, isTrue);
    });

    test('renders users before teams', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          pendingUsers: [
            GitHubPendingUserRequest(
              isBot: false,
              login: 'u',
              avatarUrl: '',
              asCodeOwner: false,
            ),
          ],
          pendingTeams: [
            GitHubPendingTeamRequest(name: 't', slug: 't', asCodeOwner: false),
          ],
        ),
      );
      expect(result.first, isA<PrUserReviewer>());
      expect(result.last, isA<PrTeamReviewer>());
    });
  });

  group('codeOwnerIdentitiesFromReviewState', () {
    test('collects only the pending asCodeOwner identities', () {
      final ids = codeOwnerIdentitiesFromReviewState(
        const GitHubPrReviewState(
          pendingUsers: [
            GitHubPendingUserRequest(
              isBot: false,
              login: 'A',
              avatarUrl: '',
              asCodeOwner: true,
            ),
            GitHubPendingUserRequest(
              isBot: false,
              login: 'B',
              avatarUrl: '',
              asCodeOwner: false,
            ),
          ],
          pendingTeams: [
            GitHubPendingTeamRequest(
              name: 'T',
              slug: 'Team',
              asCodeOwner: true,
            ),
          ],
        ),
      );
      expect(ids, {'user:a', 'team:team'});
    });
  });

  group('code owners a draft has yet to request', () {
    const team = GitHubReviewTeamRef(
      name: 'Backend Platform',
      slug: 'backend-platform',
    );

    test('become awaiting code-owner rows', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(prState: 'OPEN', isDraft: true),
        awaitingUsers: const [PrUser(login: 'mona', avatarUrl: 'm')],
        awaitingTeams: const [team],
      );
      expect(result, hasLength(2));
      final user = result.first as PrUserReviewer;
      expect(user.user.login, 'mona');
      expect(user.awaitsReady, isTrue);
      expect(user.isCodeOwner, isTrue);
      final row = result.last as PrTeamReviewer;
      expect(row.name, 'Backend Platform');
      expect(row.awaitsReady, isTrue);
      expect(row.isCodeOwner, isTrue);
      expect(row.state, PrReviewSubmissionState.pending);
    });

    test('never replace a real request or a review', () {
      final result = prReviewersFromReviewState(
        const GitHubPrReviewState(
          pendingTeams: [
            GitHubPendingTeamRequest(
              name: 'Backend Platform',
              slug: 'Backend-Platform',
              asCodeOwner: false,
            ),
          ],
          completedReviews: [
            GitHubCompletedReview(
              authorLogin: 'Mona',
              authorAvatarUrl: '',
              authorIsBot: false,
              state: 'APPROVED',
            ),
          ],
        ),
        awaitingUsers: const [PrUser(login: 'mona', avatarUrl: '')],
        awaitingTeams: const [team],
      );
      expect(result, hasLength(2));
      expect(result.every((r) => !r.awaitsReady), isTrue);
      expect(result.first.state, PrReviewSubmissionState.approved);
    });

    test('are not remembered as code owners', () {
      expect(
        codeOwnerIdentitiesFromReviewState(
          const GitHubPrReviewState(prState: 'OPEN', isDraft: true),
        ),
        isEmpty,
      );
    });
  });
}
