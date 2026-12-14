import 'package:cc_domain/core/domain/entities/github_user_profile.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewer_badges.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewer_row.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_team_member_reviews.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

PrTeamReviewer _team(List<String> members) => PrTeamReviewer(
  name: 'Frontend',
  slug: 'fe',
  isCodeOwner: false,
  awaitsReady: false,
  state: PrReviewSubmissionState.approved,
  reviews: [
    for (final login in members)
      PrTeamMemberReview(
        user: PrUser(login: login, avatarUrl: ''),
        state: PrReviewSubmissionState.approved,
      ),
  ],
);

Widget _row(PrTeamReviewer team) => SizedBox(
  width: 280,
  child: PrReviewerRow(reviewer: team, pending: false, organization: 'acme'),
);

void main() {
  testWidgets('one reviewing member stays merged into the team row', (
    tester,
  ) async {
    await tester.pumpWidget(testWrap(_row(_team(['dave']))));
    await tester.pump();
    expect(find.text('via dave'), findsOneWidget);
    expect(find.byType(PrTeamMemberReviews), findsNothing);
  });

  testWidgets('several reviewing members each get a line under the team', (
    tester,
  ) async {
    await tester.pumpWidget(testWrap(_row(_team(['dave', 'erin']))));
    await tester.pump();
    expect(find.textContaining('via '), findsNothing);
    final team = tester.getRect(find.text('Frontend'));
    final dave = tester.getRect(find.text('dave'));
    final erin = tester.getRect(find.text('erin'));
    expect(dave.top, greaterThan(team.bottom));
    expect(erin.top, greaterThan(dave.bottom));
    // Members are indented under the team name.
    expect(dave.left, greaterThan(team.left));
  });

  testWidgets('member lines mirror under RTL', (tester) async {
    await tester.pumpWidget(
      testWrap(_row(_team(['dave', 'erin'])), textDirection: TextDirection.rtl),
    );
    await tester.pump();
    final team = tester.getRect(find.text('Frontend'));
    final dave = tester.getRect(find.text('dave'));
    // Indented from the right edge instead of the left.
    expect(dave.right, lessThan(team.right));
  });

  testWidgets('a bot reviewer reads as its App name and a Bot badge', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final fetched = <String>[];
    await tester.pumpWidget(
      testWrap(
        ProviderScope(
          overrides: [
            githubUserProfileProvider.overrideWith((ref, login) async {
              fetched.add(login);
              return const GitHubUserProfile(
                login: 'review-helper',
                name: 'Review Helper',
                avatarUrl: '',
              );
            }),
          ],
          child: const SizedBox(
            width: 280,
            child: PrReviewerRow(
              // GraphQL reports a bot by its bare slug and flags it.
              reviewer: PrUserReviewer(
                user: PrUser(login: 'review-helper', avatarUrl: ''),
                isBot: true,
                isCodeOwner: false,
                awaitsReady: false,
                state: PrReviewSubmissionState.commented,
              ),
              pending: false,
              organization: 'acme',
            ),
          ),
        ),
      ),
    );
    // The slug holds the place until the App name is known.
    expect(find.text('review-helper'), findsOneWidget);
    await tester.pump();

    expect(find.text('Review Helper'), findsOneWidget);
    expect(find.text('Bot'), findsOneWidget);
    expect(find.textContaining('[bot]'), findsNothing);
    expect(fetched, ['review-helper[bot]']);
    expect(
      find.bySemanticsLabel(RegExp(r'^Review Helper, Bot, ')),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('a code owner the draft has yet to request says so', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      testWrap(
        const SizedBox(
          width: 280,
          child: PrReviewerRow(
            reviewer: PrTeamReviewer(
              name: 'Backend Platform',
              slug: 'backend-platform',
              isCodeOwner: true,
              awaitsReady: true,
              state: PrReviewSubmissionState.pending,
            ),
            pending: false,
            organization: 'acme',
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Backend Platform'), findsOneWidget);
    expect(find.byType(PrReviewerStateDot), findsNothing);
    expect(
      find.bySemanticsLabel(
        'Backend Platform, Review requested once marked ready, '
        'Required by code owners',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
