import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const user = PrUser(login: 'Alice', avatarUrl: 'https://a.vatar');

  group('PrUserReviewer', () {
    test('creates with all fields', timeout: const Timeout.factor(2), () {
      const reviewer = PrUserReviewer(
        isBot: false,
        user: user,
        isCodeOwner: true,
        awaitsReady: false,
        state: PrReviewSubmissionState.approved,
      );
      expect(reviewer.user, user);
      expect(reviewer.isCodeOwner, true);
      expect(reviewer.state, PrReviewSubmissionState.approved);
    });

    test(
      'identity is lowercased user login',
      timeout: const Timeout.factor(2),
      () {
        const reviewer = PrUserReviewer(
          isBot: false,
          user: PrUser(login: 'Bob', avatarUrl: ''),
          isCodeOwner: false,
          awaitsReady: false,
          state: PrReviewSubmissionState.pending,
        );
        expect(reviewer.identity, 'user:bob');
      },
    );

    test('equal when all fields match', timeout: const Timeout.factor(2), () {
      const a = PrUserReviewer(
        isBot: false,
        user: user,
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.commented,
      );
      const b = PrUserReviewer(
        isBot: false,
        user: user,
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.commented,
      );
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('not equal when user differs', timeout: const Timeout.factor(2), () {
      const a = PrUserReviewer(
        isBot: false,
        user: PrUser(login: 'a', avatarUrl: ''),
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      const b = PrUserReviewer(
        isBot: false,
        user: PrUser(login: 'b', avatarUrl: ''),
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      expect(a, isNot(equals(b)));
    });

    test(
      'not equal when isCodeOwner differs',
      timeout: const Timeout.factor(2),
      () {
        const a = PrUserReviewer(
          isBot: false,
          user: user,
          isCodeOwner: true,
          awaitsReady: false,
          state: PrReviewSubmissionState.pending,
        );
        const b = PrUserReviewer(
          isBot: false,
          user: user,
          isCodeOwner: false,
          awaitsReady: false,
          state: PrReviewSubmissionState.pending,
        );
        expect(a, isNot(equals(b)));
      },
    );

    test('not equal when state differs', timeout: const Timeout.factor(2), () {
      const a = PrUserReviewer(
        isBot: false,
        user: user,
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.approved,
      );
      const b = PrUserReviewer(
        isBot: false,
        user: user,
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.changesRequested,
      );
      expect(a, isNot(equals(b)));
    });

    test('self equality', timeout: const Timeout.factor(2), () {
      const reviewer = PrUserReviewer(
        isBot: false,
        user: user,
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      expect(reviewer, equals(reviewer));
    });
  });

  group('PrTeamReviewer', () {
    test('creates with all fields', timeout: const Timeout.factor(2), () {
      const reviewer = PrTeamReviewer(
        name: 'Frontend',
        slug: 'frontend-team',
        isCodeOwner: true,
        awaitsReady: false,
        state: PrReviewSubmissionState.approved,
        reviews: [
          PrTeamMemberReview(
            user: user,
            state: PrReviewSubmissionState.approved,
          ),
        ],
      );
      expect(reviewer.name, 'Frontend');
      expect(reviewer.slug, 'frontend-team');
      expect(reviewer.isCodeOwner, true);
      expect(reviewer.state, PrReviewSubmissionState.approved);
      expect(reviewer.reviews.single.user, user);
    });

    test(
      'identity is lowercased team slug',
      timeout: const Timeout.factor(2),
      () {
        const reviewer = PrTeamReviewer(
          name: 'Backend',
          slug: 'Backend-Core',
          isCodeOwner: false,
          awaitsReady: false,
          state: PrReviewSubmissionState.pending,
        );
        expect(reviewer.identity, 'team:backend-core');
      },
    );

    test('reviews default to empty', timeout: const Timeout.factor(2), () {
      const reviewer = PrTeamReviewer(
        name: 'DevOps',
        slug: 'devops',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      expect(reviewer.reviews, isEmpty);
    });

    test('equal when all fields match', timeout: const Timeout.factor(2), () {
      const a = PrTeamReviewer(
        name: 'Team',
        slug: 'team',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.approved,
        reviews: [
          PrTeamMemberReview(
            user: user,
            state: PrReviewSubmissionState.approved,
          ),
        ],
      );
      const b = PrTeamReviewer(
        name: 'Team',
        slug: 'team',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.approved,
        reviews: [
          PrTeamMemberReview(
            user: user,
            state: PrReviewSubmissionState.approved,
          ),
        ],
      );
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('not equal when slug differs', timeout: const Timeout.factor(2), () {
      const a = PrTeamReviewer(
        name: 'Team',
        slug: 'a',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      const b = PrTeamReviewer(
        name: 'Team',
        slug: 'b',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      expect(a, isNot(equals(b)));
    });

    test('not equal when name differs', timeout: const Timeout.factor(2), () {
      const a = PrTeamReviewer(
        name: 'A',
        slug: 'team',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      const b = PrTeamReviewer(
        name: 'B',
        slug: 'team',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
      );
      expect(a, isNot(equals(b)));
    });

    test('not equal when reviews differ', timeout: const Timeout.factor(2), () {
      const a = PrTeamReviewer(
        name: 'Team',
        slug: 'team',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
        reviews: [
          PrTeamMemberReview(
            user: PrUser(login: 'alice', avatarUrl: ''),
            state: PrReviewSubmissionState.approved,
          ),
        ],
      );
      const b = PrTeamReviewer(
        name: 'Team',
        slug: 'team',
        isCodeOwner: false,
        awaitsReady: false,
        state: PrReviewSubmissionState.pending,
        reviews: [
          PrTeamMemberReview(
            user: PrUser(login: 'bob', avatarUrl: ''),
            state: PrReviewSubmissionState.approved,
          ),
        ],
      );
      expect(a, isNot(equals(b)));
    });
  });

  group('ReviewerKind', () {
    test('has user and team values', timeout: const Timeout.factor(2), () {
      expect(
        ReviewerKind.values,
        containsAll([ReviewerKind.user, ReviewerKind.team]),
      );
    });
  });

  group('PrReviewerCandidate', () {
    test(
      'user factory creates user candidate',
      timeout: const Timeout.factor(2),
      () {
        final candidate = PrReviewerCandidate.user(user);
        expect(candidate.kind, ReviewerKind.user);
        expect(candidate.key, 'Alice');
        expect(candidate.label, 'Alice');
        expect(candidate.avatarUrl, 'https://a.vatar');
      },
    );

    test(
      'user factory labels with login (name) when name differs',
      timeout: const Timeout.factor(2),
      () {
        final candidate = PrReviewerCandidate.user(
          const PrUser(login: 'alice', avatarUrl: '', name: 'Alice Smith'),
        );
        expect(candidate.key, 'alice');
        expect(candidate.label, 'alice (Alice Smith)');
      },
    );

    test('selectionKey for user', timeout: const Timeout.factor(2), () {
      const candidate = PrReviewerCandidate(
        kind: ReviewerKind.user,
        key: 'Alice',
        label: 'Alice',
      );
      expect(candidate.selectionKey, 'user:alice');
    });

    test('selectionKey for team', timeout: const Timeout.factor(2), () {
      const candidate = PrReviewerCandidate(
        kind: ReviewerKind.team,
        key: 'Frontend-Core',
        label: 'Frontend Core',
      );
      expect(candidate.selectionKey, 'team:frontend-core');
    });

    test(
      'equal when kind and key match (case-insensitive)',
      timeout: const Timeout.factor(2),
      () {
        const a = PrReviewerCandidate(
          kind: ReviewerKind.user,
          key: 'Alice',
          label: 'Alice Smith',
        );
        const b = PrReviewerCandidate(
          kind: ReviewerKind.user,
          key: 'alice',
          label: 'Different label',
        );
        expect(a, equals(b));
        expect(a.hashCode, equals(b.hashCode));
      },
    );

    test('not equal when kind differs', timeout: const Timeout.factor(2), () {
      const a = PrReviewerCandidate(
        kind: ReviewerKind.user,
        key: 'frontend',
        label: 'Frontend',
      );
      const b = PrReviewerCandidate(
        kind: ReviewerKind.team,
        key: 'frontend',
        label: 'Frontend',
      );
      expect(a, isNot(equals(b)));
    });

    test('not equal when key differs', timeout: const Timeout.factor(2), () {
      const a = PrReviewerCandidate(
        kind: ReviewerKind.user,
        key: 'alice',
        label: 'A',
      );
      const b = PrReviewerCandidate(
        kind: ReviewerKind.user,
        key: 'bob',
        label: 'B',
      );
      expect(a, isNot(equals(b)));
    });

    test(
      'avatarUrl defaults to null for teams',
      timeout: const Timeout.factor(2),
      () {
        const candidate = PrReviewerCandidate(
          kind: ReviewerKind.team,
          key: 'team',
          label: 'Team',
        );
        expect(candidate.avatarUrl, isNull);
      },
    );

    test('team candidate can carry a logo URL', () {
      const candidate = PrReviewerCandidate(
        kind: ReviewerKind.team,
        key: 'eng',
        label: 'Eng',
        avatarUrl: 'https://t/eng',
      );
      expect(candidate.avatarUrl, 'https://t/eng');
    });
  });
}
