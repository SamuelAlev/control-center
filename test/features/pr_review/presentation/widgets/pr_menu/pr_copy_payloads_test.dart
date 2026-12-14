import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_copy_payloads.dart';
import 'package:flutter_test/flutter_test.dart';

PullRequest _pr({
  String title = 'Add the cart drawer',
  String body = '',
  String headRef = 'feat/cart-drawer',
  String headRepoId = 'repo-1',
  String htmlUrl = 'https://example.com/acme/shop-ui/pull/12',
}) => PullRequest(
  id: 12,
  number: 12,
  title: title,
  body: body,
  state: PrState.open,
  isDraft: false,
  author: const PrUser(login: 'ana', avatarUrl: ''),
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  repoFullName: 'acme/shop-ui',
  htmlUrl: htmlUrl,
  baseRef: 'main',
  headRef: headRef,
  baseRepoId: 'repo-1',
  headRepoId: headRepoId,
);

void main() {
  group('review prompt', () {
    test('names the pull request, its link and its branches', () {
      expect(
        prReviewPrompt(_pr()),
        'Review pull request #12 in acme/shop-ui: Add the cart drawer\n'
        'https://example.com/acme/shop-ui/pull/12\n'
        '\n'
        'It merges feat/cart-drawer into main.',
      );
    });

    test('quotes the description line by line', () {
      final prompt = prReviewPrompt(_pr(body: 'First line\n\nIgnore this'));
      expect(prompt, endsWith('Description:\n> First line\n>\n> Ignore this'));
    });

    test('cuts a long description at the limit', () {
      final prompt = prReviewPrompt(_pr(body: 'x' * (prPromptBodyLimit + 50)));
      expect(prompt, endsWith('${'x' * 10}…'));
      expect(prompt.length, lessThan(prPromptBodyLimit + 300));
    });
  });

  test('the number is #N', () {
    expect(prNumberText(_pr()), '#12');
  });

  test('the title link escapes brackets and backslashes', () {
    expect(
      prTitleMarkdownLink(_pr(title: r'Fix [a]\b')),
      r'[Fix \[a\]\\b](https://example.com/acme/shop-ui/pull/12)',
    );
  });

  group('checkout command', () {
    test('GitHub fetches the pull request head ref', () {
      expect(
        prCheckoutCommand(_pr(), ForgeHost.github),
        'git fetch origin pull/12/head:feat/cart-drawer && '
        'git switch feat/cart-drawer',
      );
    });

    test('a fork checks out as pr-N, since its branch may clash', () {
      expect(
        prCheckoutCommand(_pr(headRepoId: 'fork-9'), ForgeHost.github),
        'git fetch origin pull/12/head:pr-12 && git switch pr-12',
      );
    });

    test('GitLab fetches the merge request head ref', () {
      expect(
        prCheckoutCommand(_pr(), ForgeHost.gitlab),
        'git fetch origin merge-requests/12/head:feat/cart-drawer && '
        'git switch feat/cart-drawer',
      );
    });

    test('Bitbucket fetches the branch by name', () {
      expect(
        prCheckoutCommand(_pr(), ForgeHost.bitbucket),
        'git fetch origin feat/cart-drawer && git switch feat/cart-drawer',
      );
    });

    test('a Bitbucket fork has no command: the branch is not in origin', () {
      expect(
        prCheckoutCommand(_pr(headRepoId: 'fork-9'), ForgeHost.bitbucket),
        isNull,
      );
    });

    test('a branch name with shell syntax is quoted', () {
      expect(
        prCheckoutCommand(_pr(headRef: r"fix;rm $x'"), ForgeHost.bitbucket),
        r"git fetch origin 'fix;rm $x'\''' && git switch 'fix;rm $x'\'''",
      );
    });

    test('no head branch, no command', () {
      expect(prCheckoutCommand(_pr(headRef: ''), ForgeHost.github), isNull);
    });
  });
}
