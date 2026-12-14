import 'package:cc_domain/cc_domain.dart';
import 'package:cc_infra/src/network/github/github_forge_pr_client.dart';
import 'package:cc_infra/src/network/github_api_client.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

/// The reviewer rail's code-owner shield on GitHub: worked out on every read
/// from the CODEOWNERS file of the commit GitHub would use and the paths the
/// pull request changes, with nothing remembered between reads.

Map<String, dynamic> _bodyOf(HttpRequest request) =>
    (request.body! as HttpBodyJson).json as Map<String, dynamic>;

Map<String, Object?> _user(String login) => {
  '__typename': 'User',
  'login': login,
  'avatarUrl': '',
};

Map<String, Object?> _team(String slug) => {
  '__typename': 'Team',
  'name': slug,
  'slug': slug,
  'avatarUrl': '',
};

Map<String, Object?> _request(
  Map<String, Object?> reviewer, {
  bool asCodeOwner = false,
}) => {'asCodeOwner': asCodeOwner, 'requestedReviewer': reviewer};

Map<String, Object?> _review(String login, {String? forTeam}) => {
  'state': 'APPROVED',
  'author': _user(login),
  'onBehalfOf': {
    'nodes': [if (forTeam != null) _team(forTeam)],
  },
};

/// A GitHub that answers the three queries the reviewer read sends. Every
/// field is mutable, so one test can move the rules or the files between two
/// reads.
class _FakeGitHub {
  String prState = 'OPEN';
  bool isDraft = false;
  String baseRefOid = 'recorded-base';
  String? baseHead = 'base-tip';
  String? mergeParent;
  List<Map<String, Object?>> requests = [];
  List<Map<String, Object?>> reviews = [];

  /// CODEOWNERS text by the commit it is read at.
  Map<String, String> codeOwnersAt = {};
  List<String> paths = [];

  /// When set, the code-owner inputs query answers with this body instead.
  Map<String, Object?>? inputsAnswer;

  /// The `<sha>:<path>` expressions the inputs query asked for, per read.
  final List<String> rulesReads = [];
  int resolveCalls = 0;

  late final TestHttpClient http = TestHttpClient(handler: _answer);

  late final GitHubForgePrClient client = GitHubForgePrClient(
    client: GitHubApiClient(http),
    owner: 'acme',
    repo: 'shop-ui',
    approvalGuard: (_, _) async {},
  );

  HttpResponse _answer(HttpRequest request) {
    final body = _bodyOf(request);
    final query = body['query'] as String;
    final variables = body['variables'] as Map;
    if (query.contains('reviewRequests')) {
      return httpTextResponse(request, {
        'data': {
          'repository': {
            'pullRequest': {
              'state': prState,
              'isDraft': isDraft,
              'baseRefOid': baseRefOid,
              'baseRef': baseHead == null
                  ? null
                  : {
                      'target': {'oid': baseHead},
                    },
              'mergeCommit': mergeParent == null
                  ? null
                  : {
                      'parents': {
                        'nodes': [
                          {'oid': mergeParent},
                        ],
                      },
                    },
              'author': {'login': 'author'},
              'reviewRequests': {'nodes': requests},
              'latestReviews': {'nodes': reviews},
            },
          },
        },
      });
    }
    if (query.contains('files(first')) {
      final expression = variables['f0'] as String;
      rulesReads.add(expression);
      final answer = inputsAnswer;
      if (answer != null) {
        return httpTextResponse(request, answer);
      }
      final sha = expression.substring(0, expression.indexOf(':'));
      final text = codeOwnersAt[sha];
      return httpTextResponse(request, {
        'data': {
          'repository': {
            'f0': text == null ? null : {'text': text},
            'f1': null,
            'f2': null,
            'pullRequest': {
              'files': {
                'pageInfo': {'hasNextPage': false, 'endCursor': null},
                'nodes': [
                  for (final path in paths) {'path': path},
                ],
              },
            },
          },
        },
      });
    }
    resolveCalls++;
    return httpTextResponse(request, {'data': <String, Object?>{}});
  }

  Future<Map<String, bool>> shields() async {
    final state = await client.getReviewerState(1);
    return {for (final r in state.reviewers) r.identity: r.isCodeOwner};
  }
}

void main() {
  late _FakeGitHub github;

  setUp(() {
    github = _FakeGitHub()
      ..codeOwnersAt = {
        'base-tip': '/apps/shop/ @acme/storefront\n/apps/api/ @acme/platform\n',
      }
      ..paths = ['apps/shop/cart.ts', 'apps/api/orders.ts'];
  });

  test('an owner who reviewed before the first read still carries the '
      'shield', () async {
    // Nothing is pending, so GitHub flags no one: the request was consumed by
    // the review before this server ever looked at the pull request.
    github.reviews = [
      _review('mona', forTeam: 'storefront'),
      _review('hubot', forTeam: 'platform'),
    ];

    expect(await github.shields(), {
      'team:storefront': isTrue,
      'team:platform': isTrue,
    });
  });

  test('a reviewer asked by hand who owns nothing has no shield', () async {
    github
      ..requests = [_request(_user('visitor'))]
      ..reviews = [_review('passerby')];

    expect(await github.shields(), {
      'user:passerby': isFalse,
      'user:visitor': isFalse,
    });
  });

  test('a person named by the rules is an owner, and the author never '
      'is', () async {
    github
      ..codeOwnersAt = {'base-tip': '* @Mona @author\n'}
      ..reviews = [_review('mona'), _review('author')];

    expect(await github.shields(), {
      'user:mona': isTrue,
      'user:author': isFalse,
    });
  });

  test('a team of another organization owns nothing here', () async {
    github
      ..codeOwnersAt = {'base-tip': '* @elsewhere/storefront\n'}
      ..reviews = [_review('mona', forTeam: 'storefront')];

    expect(await github.shields(), {'team:storefront': isFalse});
  });

  test('an owner the rules stop naming loses the shield on the next '
      'read', () async {
    github.reviews = [_review('mona', forTeam: 'storefront')];
    expect(await github.shields(), {'team:storefront': isTrue});

    // The base branch moves: its CODEOWNERS now gives the folder away.
    github
      ..baseHead = 'base-tip-2'
      ..codeOwnersAt = {'base-tip-2': '/apps/shop/ @acme/checkout\n'};

    expect(await github.shields(), {'team:storefront': isFalse});
  });

  test('an owner whose files leave the pull request loses the shield', () async {
    github.reviews = [_review('mona', forTeam: 'storefront')];
    expect(await github.shields(), {'team:storefront': isTrue});

    github.paths = ['apps/api/orders.ts'];

    expect(await github.shields(), {'team:storefront': isFalse});
  });

  test('an owner the rules start naming gains the shield', () async {
    github
      ..codeOwnersAt = {'base-tip': '/docs/ @acme/storefront\n'}
      ..reviews = [_review('mona', forTeam: 'storefront')];
    expect(await github.shields(), {'team:storefront': isFalse});

    github
      ..baseHead = 'base-tip-2'
      ..codeOwnersAt = {'base-tip-2': '/apps/ @acme/storefront\n'};

    expect(await github.shields(), {'team:storefront': isTrue});
  });

  test("GitHub's own flag on an outstanding request counts, for an owner "
      'the file names by email', () async {
    github
      ..codeOwnersAt = {'base-tip': '* mona@example.com\n'}
      ..requests = [
        _request(_user('mona'), asCodeOwner: true),
        _request(_team('platform')),
      ];

    expect(await github.shields(), {
      'user:mona': isTrue,
      'team:platform': isFalse,
    });
  });

  test('every owner carries the shield, however many there are', () async {
    final slugs = [for (var i = 0; i < 30; i++) 'team-$i'];
    github
      ..codeOwnersAt = {
        'base-tip': [
          for (final slug in slugs) '/apps/$slug/ @acme/$slug',
        ].join('\n'),
      }
      ..paths = [for (final slug in slugs) 'apps/$slug/index.ts']
      ..reviews = [for (final slug in slugs) _review('mona', forTeam: slug)];

    final shields = await github.shields();

    expect(shields, hasLength(30));
    expect(shields.values, everyElement(isTrue));
  });

  group('the commit the rules are read at', () {
    test('an open pull request follows the base branch tip, never the '
        'base recorded when it was opened', () async {
      github
        ..codeOwnersAt = {
          'recorded-base': '* @acme/platform\n',
          'base-tip': '* @acme/storefront\n',
        }
        ..reviews = [
          _review('mona', forTeam: 'storefront'),
          _review('hubot', forTeam: 'platform'),
        ];

      expect(await github.shields(), {
        'team:storefront': isTrue,
        'team:platform': isFalse,
      });
      expect(github.rulesReads.single, 'base-tip:.github/CODEOWNERS');
    });

    test('a merged pull request keeps the commit it merged into', () async {
      github
        ..prState = 'MERGED'
        ..mergeParent = 'merged-into'
        ..codeOwnersAt = {
          'merged-into': '* @acme/storefront\n',
          // The branch moved on after the merge and gave the code away.
          'base-tip': '* @acme/platform\n',
        }
        ..reviews = [_review('mona', forTeam: 'storefront')];

      expect(await github.shields(), {'team:storefront': isTrue});
      expect(github.rulesReads.single, 'merged-into:.github/CODEOWNERS');
    });

    test('a closed pull request keeps its recorded base', () async {
      github
        ..prState = 'CLOSED'
        ..codeOwnersAt = {'recorded-base': '* @acme/storefront\n'}
        ..reviews = [_review('mona', forTeam: 'storefront')];

      expect(await github.shields(), {'team:storefront': isTrue});
      expect(github.rulesReads.single, 'recorded-base:.github/CODEOWNERS');
    });

    test('an open pull request whose base branch is gone falls back to its '
        'recorded base', () async {
      github
        ..baseHead = null
        ..codeOwnersAt = {'recorded-base': '* @acme/storefront\n'}
        ..reviews = [_review('mona', forTeam: 'storefront')];

      expect(await github.shields(), {'team:storefront': isTrue});
    });
  });

  group('when the inputs cannot be read', () {
    test('a repository without CODEOWNERS has no owners', () async {
      github
        ..codeOwnersAt = {}
        ..reviews = [_review('mona', forTeam: 'storefront')];

      expect(await github.shields(), {'team:storefront': isFalse});
    });

    test('an unreadable repository fails the read, never "no owners"', () {
      github
        ..reviews = [_review('mona', forTeam: 'storefront')]
        ..inputsAnswer = {
          'data': {'repository': null},
        };

      expect(github.shields(), throwsA(isA<NetworkException>()));
    });

    test('an unreadable file list fails the read', () {
      github
        ..reviews = [_review('mona', forTeam: 'storefront')]
        ..inputsAnswer = {
          'data': {
            'repository': {
              'f0': {'text': '* @acme/storefront\n'},
              'pullRequest': null,
            },
          },
        };

      expect(github.shields(), throwsA(isA<NetworkException>()));
    });

    test('a GraphQL error fails the read', () {
      github
        ..reviews = [_review('mona', forTeam: 'storefront')]
        ..inputsAnswer = {
          'errors': [
            {'message': 'Something went wrong'},
          ],
        };

      expect(github.shields(), throwsA(isA<NetworkException>()));
    });
  });

  group('a draft', () {
    setUp(() => github.isDraft = true);

    test('lists the owners it will request, each with the shield', () async {
      final state = await github.client.getReviewerState(1);

      expect(
        {for (final r in state.reviewers) r.identity: r.awaitsReady},
        {'team:storefront': isTrue, 'team:platform': isTrue},
      );
      expect(state.reviewers.map((r) => r.isCodeOwner), everyElement(isTrue));
      expect(github.resolveCalls, 1);
    });

    test('a pull request that is not a draft looks no owner up', () async {
      github.isDraft = false;

      final state = await github.client.getReviewerState(1);

      expect(state.reviewers, isEmpty);
      expect(github.resolveCalls, 0);
    });
  });
}
