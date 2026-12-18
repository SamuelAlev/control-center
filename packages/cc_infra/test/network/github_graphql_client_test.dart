import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_infra/src/network/github_graphql_client.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

/// Exercises the GitHub GraphQL client: variable passing, pagination cursor
/// walking, partial-failure tolerance (errored repo aliases), the
/// `_postTolerant` cancel-as-null path and the `_runQuery` GraphQL-error →
/// NetworkException mapping. Uses a canned [TestHttpClient].

/// Builds the response for a captured request.
typedef Handler = HttpResponse Function(HttpRequest request);

/// A [status] response carrying the JSON-encoded [body].
HttpResponse _json(HttpRequest request, Object? body, {int status = 200}) =>
    httpTextResponse(request, body, statusCode: status);

/// A JSON error response. Statuses ≥ 400 make the client throw the same
/// [RhttpStatusCodeException] a real transport would.
HttpResponse _error(
  HttpRequest request,
  int status, {
  String message = 'boom',
}) => _json(request, {'message': message}, status: status);

/// The JSON body a captured request posted.
Map<String, dynamic> _bodyOf(HttpRequest request) =>
    (request.body! as HttpBodyJson).json as Map<String, dynamic>;

({GitHubGraphQLClient client, TestHttpClient fake}) build(Handler handler) {
  final fake = TestHttpClient(handler: handler);
  return (client: GitHubGraphQLClient(fake), fake: fake);
}

void main() {
  group('GitHubGraphQLClient markFileAsViewed / unmarkFileAsViewed', () {
    test('POSTs the mutation with variables', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'markFileAsViewed': null},
        }),
      );
      await b.client.markFileAsViewed(pullRequestId: 'PR_1', path: 'a.dart');
      final req = b.fake.requests.single;
      expect(req.method.value, 'POST');
      expect(req.url, '/graphql');
      final body = _bodyOf(req);
      expect(body['query'], contains('MarkFileAsViewed'));
      expect((body['variables'] as Map)['pullRequestId'], 'PR_1');
      expect((body['variables'] as Map)['path'], 'a.dart');
    });

    test('unmark POSTs the unmark mutation', () async {
      final b = build((r) => _json(r, {'data': <String, Object?>{}}));
      await b.client.unmarkFileAsViewed(pullRequestId: 'PR_1', path: 'a.dart');
      final body = _bodyOf(b.fake.requests.single);
      expect(body['query'], contains('UnmarkFileAsViewed'));
    });

    test('maps a non-cancel RhttpException via mapHttpException', () async {
      final b = build((r) => _error(r, 401));
      await expectLater(
        b.client.markFileAsViewed(pullRequestId: 'PR_1', path: 'a.dart'),
        throwsA(isA<NetworkException>()),
      );
    });
  });

  group('GitHubGraphQLClient.getFileStates', () {
    test('walks pages and collects state and line counts by path', () async {
      var page = 0;
      final b = build((r) {
        page++;
        final hasNext = page == 1;
        return _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'files': {
                  'pageInfo': {
                    'hasNextPage': hasNext,
                    if (hasNext) 'endCursor': 'cur$page',
                  },
                  'nodes': [
                    {
                      'path': 'a.dart',
                      'viewerViewedState': 'VIEWED',
                      'additions': 3,
                      'deletions': 1,
                    },
                    {'path': 'b.dart', 'viewerViewedState': 'UNVIEWED'},
                    // A node without a path is skipped; one without a state
                    // still carries its counts.
                    {'viewerViewedState': 'DISMISSED'},
                    {'path': 'c.dart', 'deletions': 76},
                  ],
                },
              },
            },
          },
        });
      });
      final states = await b.client.getFileStates(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(states, {
        'a.dart': (viewedState: 'VIEWED', additions: 3, deletions: 1),
        'b.dart': (viewedState: 'UNVIEWED', additions: 0, deletions: 0),
        'c.dart': (viewedState: null, additions: 0, deletions: 76),
      });
      expect(b.fake.requests, hasLength(2));
    });

    test('breaks when the files connection is null', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {'pullRequest': null},
          },
        }),
      );
      final states = await b.client.getFileStates(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(states, isEmpty);
    });
  });

  group('GitHubGraphQLClient.listBranchesWithActivity', () {
    test('maps branch name + committed date + author login', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'refs': {
                'pageInfo': {'hasNextPage': false},
                'nodes': [
                  {
                    'name': 'main',
                    'target': {
                      'committedDate': '2026-01-02T03:04:05Z',
                      'author': {
                        'user': {'login': 'sam'},
                      },
                    },
                  },
                  {
                    'name': '', // skipped
                    'target': <String, Object?>{},
                  },
                  {'name': 'orphan', 'target': null},
                ],
              },
            },
          },
        }),
      );
      final branches = await b.client.listBranchesWithActivity('o', 'r');
      expect(branches.map((b) => b.name), ['main', 'orphan']);
      expect(branches.first.authorLogin, 'sam');
      expect(branches.first.committedDate, isNotNull);
      expect(branches.last.committedDate, isNull);
    });
  });

  group('GitHubGraphQLClient.listAssignableUsers', () {
    test('maps login, name and avatar and paginates', () async {
      var page = 0;
      final b = build((r) {
        page++;
        final hasNext = page == 1;
        return _json(r, {
          'data': {
            'repository': {
              'assignableUsers': {
                'pageInfo': {
                  'hasNextPage': hasNext,
                  if (hasNext) 'endCursor': 'cur$page',
                },
                'nodes': [
                  if (page == 1)
                    {
                      'login': 'alice',
                      'name': 'Alice Smith',
                      'avatarUrl': 'https://a/alice',
                    }
                  else
                    {'login': 'bob', 'name': '', 'avatarUrl': 'https://a/bob'},
                  {'login': ''},
                ],
              },
            },
          },
        });
      });
      final users = await b.client.listAssignableUsers('o', 'r');
      expect(users.map((u) => u.login), ['alice', 'bob']);
      expect(users.first.name, 'Alice Smith');
      expect(users.first.displayLabel, 'alice (Alice Smith)');
      expect(users.last.name, isNull);
      expect(users.last.displayLabel, 'bob');
      expect(b.fake.requests, hasLength(2));
    });

    test('breaks when the connection is null', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {'assignableUsers': null},
          },
        }),
      );
      expect(await b.client.listAssignableUsers('o', 'r'), isEmpty);
    });
  });

  group('GitHubGraphQLClient.fetchPullRequestTemplates', () {
    test('returns [] on any non-cancel RhttpException', () async {
      final b = build((r) => _error(r, 500));
      final templates = await b.client.fetchPullRequestTemplates('o', 'r');
      expect(templates, isEmpty);
    });

    test(
      'returns [] on a NetworkException-shaped response (no data)',
      () async {
        final b = build(
          (r) => _json(r, {
            'errors': [
              {'message': 'bad repo'},
            ],
          }),
        );
        expect(await b.client.fetchPullRequestTemplates('o', 'r'), isEmpty);
      },
    );

    test('collects named templates from dirs then the default file', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'githubDir': {
                'entries': [
                  {
                    'name': 'bug_fix.md',
                    'type': 'blob',
                    'object': {'text': 'bug template'},
                  },
                  {
                    'name': 'not_md.txt',
                    'type': 'blob',
                    'object': {'text': 'skip'},
                  },
                  {
                    'name': 'empty.md',
                    'type': 'blob',
                    'object': {'text': '   '},
                  },
                  {
                    'name': 'tree_dir',
                    'type': 'tree',
                    'object': {'text': 'skip'},
                  },
                ],
              },
              'githubFile': {'text': 'default body'},
            },
          },
        }),
      );
      final templates = await b.client.fetchPullRequestTemplates('o', 'r');
      // Named first, then the default.
      expect(templates, hasLength(2));
      expect(templates.first.name, 'bug fix'); // _ replaced with space
      expect(templates.first.body, 'bug template');
      expect(templates.first.isDefault, isFalse);
      expect(templates.last.isDefault, isTrue);
      expect(templates.last.name, '');
    });

    test('first-found default wins (.github > root > docs)', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'githubFile': {'text': 'gh'},
              'rootFile': {'text': 'root'},
              'docsFile': {'text': 'docs'},
            },
          },
        }),
      );
      final templates = await b.client.fetchPullRequestTemplates('o', 'r');
      expect(templates.single.body, 'gh');
      expect(templates.single.isDefault, isTrue);
    });

    test('dedupes named templates by lowercased display name', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'githubDir': {
                'entries': [
                  {
                    'name': 'Bug_Fix.md',
                    'type': 'blob',
                    'object': {'text': 'one'},
                  },
                  {
                    'name': 'bug-fix.markdown',
                    'type': 'blob',
                    'object': {'text': 'two'},
                  },
                ],
              },
            },
          },
        }),
      );
      final templates = await b.client.fetchPullRequestTemplates('o', 'r');
      expect(templates, hasLength(1)); // 'bug fix' dedup
      expect(templates.single.body, 'one');
    });
  });

  group('GitHubGraphQLClient.fetchOpenPullRequestsBatch', () {
    test('empty repo list returns an empty result without a request', () async {
      final b = build((r) => _json(r, {}));
      final res = await b.client.fetchOpenPullRequestsBatch(const []);
      expect(res.viewerLogin, isNull);
      expect(res.byIndex, isEmpty);
      expect(b.fake.requests, isEmpty);
    });

    /// The repo name a single-repo list request asks for.
    String repoOf(HttpRequest r) => RegExp(
      r'name: "([^"]+)"',
    ).firstMatch(_bodyOf(r)['query'] as String)!.group(1)!;

    /// A one-repo response listing [numbers].
    Object prs(List<int> numbers, {bool hasMore = false}) => {
      'data': {
        'r0': {
          'pullRequests': {
            'pageInfo': {'hasNextPage': hasMore},
            'nodes': [
              for (final n in numbers) {'number': n},
            ],
          },
        },
      },
    };

    test('one repo per request, keyed by the caller\'s index', () async {
      final b = build(
        (r) => _json(r, switch (repoOf(r)) {
          'a' => prs([1, 2], hasMore: true),
          'b' => {
            'data': {'r0': null}, // inaccessible repo — absent
          },
          _ => prs([9]),
        }),
      );
      final res = await b.client.fetchOpenPullRequestsBatch(const [
        (owner: 'o', name: 'a'),
        (owner: 'o', name: 'b'),
        (owner: 'o', name: 'c'),
      ]);

      expect(
        b.fake.requests,
        hasLength(3),
        reason:
            'aliasing busy repos into one query ran past GitHub\'s GraphQL '
            'timeout, so each repo is its own request',
      );
      for (final r in b.fake.requests) {
        expect(_bodyOf(r)['query'] as String, isNot(contains('r1:')));
      }
      expect(res.byIndex[0]!.nodes.map((n) => n['number']), [1, 2]);
      expect(res.byIndex[0]!.hasMore, isTrue);
      expect(res.byIndex.containsKey(1), isFalse);
      expect(res.byIndex[2]!.nodes.map((n) => n['number']), [9]);
      expect(res.byIndex[2]!.hasMore, isFalse);
    });

    test('carries the repo\'s open PR total across every page', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'r0': {
              'pullRequests': {
                'totalCount': 109,
                'pageInfo': {'hasNextPage': true},
                'nodes': [
                  {'number': 1},
                ],
              },
            },
          },
        }),
      );
      final res = await b.client.fetchOpenPullRequestsBatch(const [
        (owner: 'o', name: 'a'),
      ]);

      expect(_bodyOf(b.fake.requests.single)['query'], contains('totalCount'));
      expect(res.byIndex[0]!.totalCount, 109);
    });

    test('a repo timing out leaves only that repo unread', () async {
      final b = build(
        (r) => repoOf(r) == 'busy' ? _error(r, 504) : _json(r, prs([1])),
      );
      final res = await b.client.fetchOpenPullRequestsBatch(const [
        (owner: 'o', name: 'busy'),
        (owner: 'o', name: 'b'),
        (owner: 'o', name: 'c'),
        (owner: 'o', name: 'd'),
        (owner: 'o', name: 'e'),
      ]);

      expect(res.byIndex.containsKey(0), isFalse);
      expect(res.byIndex.keys, unorderedEquals([1, 2, 3, 4]));
    });

    test('every repo failing still throws', () async {
      final b = build((r) => _error(r, 504));
      await expectLater(
        b.client.fetchOpenPullRequestsBatch(const [
          (owner: 'o', name: 'a'),
          (owner: 'o', name: 'b'),
        ]),
        throwsA(isA<NetworkException>()),
      );
    });

    test('continues when a chunk returns no data', () async {
      final b = build((r) => _json(r, {'data': null}));
      final res = await b.client.fetchOpenPullRequestsBatch(const [
        (owner: 'o', name: 'a'),
      ]);
      expect(res.byIndex, isEmpty);
    });

    test(
      'a cancelled chunk resolves to no repos rather than throwing',
      () async {
        final b = build((r) => throw RhttpCancelException(r));
        final res = await b.client.fetchOpenPullRequestsBatch(const [
          (owner: 'o', name: 'a'),
        ]);
        expect(res.byIndex, isEmpty);
        expect(b.fake.requests, hasLength(1));
      },
    );
  });

  group('GitHubGraphQLClient.fetchOpenPullRequestsChecks', () {
    test('empty repos → empty map', () async {
      final b = build((r) => _json(r, {}));
      expect(await b.client.fetchOpenPullRequestsChecks(const []), isEmpty);
      expect(b.fake.requests, isEmpty);
    });

    test('decodes rollup state + review decision per PR number', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'r0': {
              'pullRequests': {
                'nodes': [
                  {
                    'number': 11,
                    'reviewDecision': 'APPROVED',
                    'lastCommit': {
                      'nodes': [
                        {
                          'commit': {
                            'statusCheckRollup': {'state': 'SUCCESS'},
                          },
                        },
                      ],
                    },
                  },
                  {
                    'number': 22,
                    'reviewDecision': null,
                    'lastCommit': {
                      'nodes': [
                        {
                          'commit': {
                            'statusCheckRollup': {'state': null},
                          },
                        },
                      ],
                    },
                  },
                  {'number': 0}, // filtered (number <= 0)
                  {'number': 33}, // no lastCommit → state null
                ],
              },
            },
          },
        }),
      );
      final res = await b.client.fetchOpenPullRequestsChecks(const [
        (owner: 'o', name: 'a'),
      ]);
      expect(res[0]![11]!.checksRollup, 'SUCCESS');
      expect(res[0]![11]!.reviewDecision, 'APPROVED');
      expect(res[0]![22]!.checksRollup, isNull);
      expect(res[0]![22]!.reviewDecision, isNull);
      expect(res[0]![33]!.checksRollup, isNull);
      expect(res[0]!.containsKey(0), isFalse);
    });

    /// Builds a one-repo-alias response whose single PR carries [state].
    Object rollup(String state) => {
      'data': {
        'r0': {
          'pullRequests': {
            'nodes': [
              {
                'number': 1,
                'reviewDecision': 'APPROVED',
                'lastCommit': {
                  'nodes': [
                    {
                      'commit': {
                        'statusCheckRollup': {'state': state},
                      },
                    },
                  ],
                },
              },
            ],
          },
        },
      },
    };

    test('one repo per request, in small pages', () async {
      final b = build((r) => _json(r, rollup('SUCCESS')));
      await b.client.fetchOpenPullRequestsChecks(const [
        (owner: 'o', name: 'a'),
        (owner: 'o', name: 'b'),
        (owner: 'o', name: 'c'),
      ]);
      expect(
        b.fake.requests,
        hasLength(3),
        reason:
            'statusCheckRollup is the query GitHub 502s/504s on, so each '
            'repo is its own request',
      );
      final query = _bodyOf(b.fake.requests.first)['query'] as String;
      expect(query, contains('first: 25'));
      expect(query, isNot(contains('r1:')));
    });

    test('follows the cursor until the list page is covered', () async {
      Map<String, Object?> page(int number, {String? cursor}) => {
        'data': {
          'r0': {
            'pullRequests': {
              'pageInfo': {'hasNextPage': cursor != null, 'endCursor': cursor},
              'nodes': [
                {'number': number, 'reviewDecision': 'APPROVED'},
              ],
            },
          },
        },
      };
      var call = 0;
      final b = build(
        (r) => _json(r, switch (call++) {
          0 => page(1, cursor: 'c1'),
          1 => page(2, cursor: 'c2'),
          _ => page(3),
        }),
      );
      final res = await b.client.fetchOpenPullRequestsChecks(const [
        (owner: 'o', name: 'a'),
      ]);

      expect(b.fake.requests, hasLength(3));
      expect(
        _bodyOf(b.fake.requests[1])['query'] as String,
        contains('after: "c1"'),
      );
      expect(res[0]!.keys, unorderedEquals([1, 2, 3]));
    });

    test('a page failing leaves only its own repo unread', () async {
      final b = build(
        (r) => (_bodyOf(r)['query'] as String).contains('name: "a"')
            ? _error(r, 504)
            : _json(r, rollup('FAILURE')),
      );
      final res = await b.client.fetchOpenPullRequestsChecks(const [
        (owner: 'o', name: 'a'),
        (owner: 'o', name: 'b'),
        (owner: 'o', name: 'c'),
      ]);

      // Indices stay the caller's: the failed repo is absent, not shifted.
      expect(res.containsKey(0), isFalse);
      expect(res[1]![1]!.checksRollup, 'FAILURE');
      expect(res[2]![1]!.checksRollup, 'FAILURE');
    });

    test('every chunk failing still throws', () async {
      final b = build((r) => _error(r, 504));
      await expectLater(
        b.client.fetchOpenPullRequestsChecks(const [
          (owner: 'o', name: 'a'),
          (owner: 'o', name: 'b'),
        ]),
        throwsA(isA<NetworkException>()),
      );
    });
  });

  group('GitHubGraphQLClient review-requested / reviewed-by / search', () {
    test(
      'searchReviewRequestedPullRequests short-circuits on empty inputs',
      () async {
        final b = build((r) => _json(r, {}));
        expect(
          await b.client.searchReviewRequestedPullRequests(
            reviewerLogin: '',
            repos: const [(owner: 'o', name: 'r')],
          ),
          isEmpty,
        );
        expect(
          await b.client.searchReviewRequestedPullRequests(
            reviewerLogin: 'me',
            repos: const [],
          ),
          isEmpty,
        );
        expect(b.fake.requests, isEmpty);
      },
    );

    test('searchReviewRequestedPullRequests returns raw PR nodes', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'search': {
              'nodes': [
                {'number': 1, 'title': 'A'},
                <String, Object?>{}, // empty (non-PR) hit filtered out
              ],
            },
          },
        }),
      );
      final nodes = await b.client.searchReviewRequestedPullRequests(
        reviewerLogin: 'me',
        repos: const [(owner: 'o', name: 'r')],
      );
      expect(nodes, hasLength(1));
      expect(nodes.single['number'], 1);
    });

    test(
      'searchReviewedByPullRequests returns (repoFullName,number) pairs',
      () async {
        final b = build(
          (r) => _json(r, {
            'data': {
              'search': {
                'nodes': [
                  {
                    'number': 5,
                    'repository': {'nameWithOwner': 'o/r'},
                  },
                  {
                    'number': 0,
                    'repository': {'nameWithOwner': 'o/r'},
                  }, // filtered
                  {
                    'number': 6,
                    'repository': {'nameWithOwner': ''},
                  }, // filtered
                ],
              },
            },
          }),
        );
        final pairs = await b.client.searchReviewedByPullRequests(
          reviewerLogin: 'me',
          repos: const [(owner: 'o', name: 'r')],
        );
        expect(pairs, hasLength(1));
        expect(pairs.single.repoFullName, 'o/r');
        expect(pairs.single.number, 5);
      },
    );

    test('searchPullRequestNodes returns [] for empty repos', () async {
      final b = build((r) => _json(r, {}));
      expect(
        await b.client.searchPullRequestNodes(
          searchQualifiers: 'x',
          repos: const [],
        ),
        isEmpty,
      );
    });

    test('searchPullRequestNodes decodes matched nodes', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'search': {
              'nodes': [
                {'number': 7, 'title': 'x'},
              ],
            },
          },
        }),
      );
      final nodes = await b.client.searchPullRequestNodes(
        searchQualifiers: 'author:me',
        repos: const [(owner: 'o', name: 'r')],
      );
      expect(nodes.single['number'], 7);
    });
  });

  group('GitHubGraphQLClient getUserProfile / getUserContributions', () {
    test('getUserProfile parses a full profile', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repositoryOwner': {
              '__typename': 'User',
              'login': 'sam',
              'name': 'Sam',
              'avatarUrl': 'a',
              'location': 'Paris',
            },
          },
        }),
      );
      final profile = await b.client.getUserProfile(login: 'sam');
      expect(profile?.login, 'sam');
      expect(profile?.location, 'Paris');
    });

    test('getUserProfile leaves the slow contribution calendar out', () async {
      // GitHub takes about three times as long to compute the calendar as to
      // answer the rest; every hover card would wait for a heatmap it never
      // draws.
      final b = build(
        (r) => _json(r, {
          'data': {
            'repositoryOwner': {'__typename': 'User', 'login': 'sam'},
          },
        }),
      );
      await b.client.getUserProfile(login: 'sam');
      expect(
        _bodyOf(b.fake.requests.single)['query'] as String,
        isNot(contains('contributionsCollection')),
      );
    });

    test('getUserProfile returns null when repositoryOwner is null', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'repositoryOwner': null},
        }),
      );
      expect(await b.client.getUserProfile(login: 'x'), isNull);
    });

    test('getUserProfile POSTs its variables', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repositoryOwner': {
              '__typename': 'User',
              'login': 'sam',
              'name': 'Sam',
              'avatarUrl': 'a',
            },
          },
        }),
      );
      await b.client.getUserProfile(login: 'sam');
      final body = _bodyOf(b.fake.requests.single);
      expect(body['query'], contains('repositoryOwner(login: \$login)'));
      final variables = body['variables'] as Map;
      // Only the login: no date range, because no calendar is asked for.
      expect(variables, {'login': 'sam'});
    });

    // A GitHub App installation token cannot read `organizations.nodes.teams`;
    // GitHub nulls each org node and reports one FORBIDDEN error per org while
    // every other field resolves. Throwing on that errors array threw away a
    // complete profile and blanked the hover card.
    test('getUserProfile keeps a partial answer alongside errors', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repositoryOwner': {
              '__typename': 'User',
              'login': 'sam',
              'name': 'Sam',
              'avatarUrl': 'a',
              'bio': 'hi',
              'organizations': {
                'nodes': [null, null],
              },
            },
          },
          'errors': [
            {
              'type': 'FORBIDDEN',
              'path': ['repositoryOwner', 'organizations', 'nodes', 0, 'teams'],
              'message': 'Resource not accessible by integration',
            },
          ],
        }),
      );
      final profile = await b.client.getUserProfile(login: 'sam');
      expect(profile?.login, 'sam');
      expect(profile?.bio, 'hi');
      // The unreadable part is simply absent — not an error.
      expect(profile?.organizations, isEmpty);
      expect(profile?.orgTeams, isEmpty);
    });

    test('getUserProfile throws when errors come back with no owner', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'repositoryOwner': null},
          'errors': [
            {'message': 'Bad credentials'},
          ],
        }),
      );
      await expectLater(
        b.client.getUserProfile(login: 'sam'),
        throwsA(
          isA<NetworkException>()
              .having((e) => e.code, 'code', 'graphql_error')
              .having((e) => e.message, 'message', 'Bad credentials'),
        ),
      );
    });

    test('getUserProfile maps an organization owner', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repositoryOwner': {
              '__typename': 'Organization',
              'login': 'acme',
              'name': 'Acme',
              'avatarUrl': 'org.png',
              'description': 'Widgets',
              'location': 'Earth',
              'websiteUrl': 'https://acme.example',
            },
          },
        }),
      );
      final profile = await b.client.getUserProfile(login: 'acme');
      expect(profile?.login, 'acme');
      expect(profile?.name, 'Acme');
      expect(profile?.bio, 'Widgets');
      expect(profile?.location, 'Earth');
      expect(profile?.websiteUrl, 'https://acme.example');
    });

    test(
      'getUserProfile does not throw when GitHub cannot resolve a User',
      () async {
        final b = build((r) {
          if (r.method.value == 'GET') {
            return _json(r, {'message': 'Not Found'}, status: 404);
          }
          return _json(r, {
            'data': {'repositoryOwner': null},
            'errors': [
              {
                'type': 'NOT_FOUND',
                'message':
                    "Could not resolve to a User with the login of 'acme'.",
              },
            ],
          });
        });
        expect(await b.client.getUserProfile(login: 'acme'), isNull);
      },
    );

    test('getUserProfile falls back to GET /apps/{slug}', () async {
      final b = build((r) {
        if (r.url == '/apps/acme') {
          return _json(r, {
            'id': 42,
            'slug': 'acme',
            'name': 'Acme',
            'description': 'A GitHub App',
            'html_url': 'https://github.com/apps/acme',
            'external_url': 'https://acme.example',
          });
        }
        return _json(r, {
          'data': {'repositoryOwner': null},
          'errors': [
            {
              'type': 'NOT_FOUND',
              'message':
                  "Could not resolve to a User with the login of 'acme'.",
            },
          ],
        });
      });
      final profile = await b.client.getUserProfile(login: 'acme');
      expect(profile?.login, 'acme');
      expect(profile?.name, 'Acme');
      expect(profile?.bio, 'A GitHub App');
      expect(profile?.websiteUrl, 'https://acme.example');
      expect(
        profile?.avatarUrl,
        'https://avatars.githubusercontent.com/in/42?v=4',
      );
      expect(b.fake.requests.map((r) => r.url), ['/graphql', '/apps/acme']);
    });

    test('getUserProfile asks a bot login\'s App directly', () async {
      final b = build((r) {
        if (r.url == '/apps/review-helper') {
          return _json(r, {
            'id': 7,
            'slug': 'review-helper',
            'name': 'Review Helper',
          });
        }
        return _json(r, {'data': <String, Object?>{}});
      });
      final profile = await b.client.getUserProfile(
        login: 'review-helper[bot]',
      );
      expect(profile?.login, 'review-helper');
      expect(profile?.name, 'Review Helper');
      expect(
        profile?.avatarUrl,
        'https://avatars.githubusercontent.com/in/7?v=4',
      );
      // No `repositoryOwner` query: the bare slug may be someone else.
      expect(b.fake.requests.map((r) => r.url), ['/apps/review-helper']);
    });

    test('getUserProfile answers an unknown bot App with null', () async {
      final b = build((r) => _json(r, {'message': 'Not Found'}, status: 404));
      expect(await b.client.getUserProfile(login: 'gone[bot]'), isNull);
      expect(await b.client.getUserProfile(login: '[bot]'), isNull);
      expect(b.fake.requests.map((r) => r.url), ['/apps/gone']);
    });

    test('getUserContributions returns the parsed calendar', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'user': {
              'contributionsCollection': {
                'restrictedContributionsCount': 2,
                'contributionCalendar': {
                  'totalContributions': 7,
                  'weeks': [
                    {
                      'contributionDays': [
                        {'contributionCount': 4, 'date': '2026-01-01'},
                      ],
                    },
                  ],
                },
              },
            },
          },
        }),
      );
      final cal = await b.client.getUserContributions(login: 'x');
      expect(cal?.totalContributions, 7);
      expect(cal?.restrictedContributions, 2);
      expect(cal?.grandTotal, 9);
      expect(cal?.weeks.single.contributionDays.single.contributionCount, 4);
    });

    test('getUserContributions is null for an organization login', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'user': null},
          'errors': [
            {'type': 'NOT_FOUND', 'message': 'Could not resolve to a User'},
          ],
        }),
      );
      expect(await b.client.getUserContributions(login: 'acme'), isNull);
    });

    test('getUserContributions returns null when calendar missing', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'user': null},
        }),
      );
      expect(await b.client.getUserContributions(login: 'x'), isNull);
    });

    test('getUserContributions does not query GitHub App bot logins', () async {
      final b = build((r) => _json(r, {'data': <String, Object?>{}}));
      expect(
        await b.client.getUserContributions(login: 'renovate[bot]'),
        isNull,
      );
      expect(b.fake.requests, isEmpty);
    });
  });

  group('GitHubGraphQLClient code owner lookups', () {
    test('getCodeOwnerInputs reads the first file with rules and every '
        'changed path', () async {
      var page = 0;
      final b = build((r) {
        page++;
        return _json(r, {
          'data': {
            'repository': {
              'f0': null,
              'f1': {'text': '* @acme/backend\n'},
              'f2': {'text': 'ignored'},
              'pullRequest': {
                'files': {
                  'pageInfo': {
                    'hasNextPage': page == 1,
                    'endCursor': page == 1 ? 'c1' : null,
                  },
                  'nodes': [
                    {'path': 'lib/$page.dart'},
                  ],
                },
              },
            },
          },
        });
      });
      final inputs = await b.client.getCodeOwnerInputs(
        owner: 'acme',
        repo: 'app',
        number: 7,
        rulesSha: 'abc',
        codeOwnersPaths: const ['.github/CODEOWNERS', 'CODEOWNERS', 'docs/CO'],
      );
      expect(inputs.codeOwners, '* @acme/backend\n');
      expect(inputs.paths, ['lib/1.dart', 'lib/2.dart']);
      expect(b.fake.requests, hasLength(2));
      final variables = _bodyOf(b.fake.requests.first)['variables'] as Map;
      expect(variables['f0'], 'abc:.github/CODEOWNERS');
      expect(variables['f1'], 'abc:CODEOWNERS');
      expect(
        (_bodyOf(b.fake.requests.last)['variables'] as Map)['after'],
        'c1',
      );
    });

    test('getCodeOwnerInputs stops at one request without a file', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'f0': null,
              'pullRequest': {
                'files': {
                  'pageInfo': {'hasNextPage': true, 'endCursor': 'c1'},
                  'nodes': [
                    {'path': 'a'},
                  ],
                },
              },
            },
          },
        }),
      );
      final inputs = await b.client.getCodeOwnerInputs(
        owner: 'acme',
        repo: 'app',
        number: 7,
        rulesSha: 'abc',
        codeOwnersPaths: const ['CODEOWNERS'],
      );
      expect(inputs.codeOwners, isNull);
      expect(inputs.paths, isEmpty);
      expect(b.fake.requests, hasLength(1));
    });

    test('resolveCodeOwners keeps what GitHub answers for and reads past a '
        'miss', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'u0': {'login': 'Mona', 'avatarUrl': 'm'},
            'u1': null,
            'organization': {
              't0': {
                'name': 'Backend Platform',
                'slug': 'backend-platform',
                'avatarUrl': 'https://t/b',
              },
            },
          },
          'errors': [
            {'type': 'NOT_FOUND', 'message': 'Could not resolve to a User'},
          ],
        }),
      );
      final resolved = await b.client.resolveCodeOwners(
        organization: 'acme',
        logins: const ['mona', 'ghost'],
        teamSlugs: const ['backend-platform'],
      );
      expect(resolved.users.keys, ['mona']);
      expect(resolved.users['mona']!.login, 'Mona');
      expect(resolved.teams['backend-platform']!.name, 'Backend Platform');
      final body = _bodyOf(b.fake.requests.single);
      // Names from the file travel as variables, never inside the query.
      expect(body['query'], isNot(contains('ghost')));
      expect((body['variables'] as Map)['u1'], 'ghost');
      expect((body['variables'] as Map)['org'], 'acme');
    });

    test('resolveCodeOwners asks nothing for nobody', () async {
      final b = build((r) => _json(r, {'data': <String, Object?>{}}));
      final resolved = await b.client.resolveCodeOwners(
        organization: 'acme',
        logins: const [],
        teamSlugs: const [],
      );
      expect(resolved.users, isEmpty);
      expect(resolved.teams, isEmpty);
      expect(b.fake.requests, isEmpty);
    });
  });

  group('GitHubGraphQLClient.getPullRequestReviewState', () {
    test('returns empty state when pullRequest is null', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {'pullRequest': null},
          },
        }),
      );
      final state = await b.client.getPullRequestReviewState(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(state.pendingUsers, isEmpty);
      expect(state.pendingTeams, isEmpty);
      expect(state.completedReviews, isEmpty);
      expect(state.isDraft, isFalse);
    });

    test(
      'maps pending users + teams + completed reviews with onBehalfOf',
      () async {
        final b = build(
          (r) => _json(r, {
            'data': {
              'repository': {
                'pullRequest': {
                  'reviewRequests': {
                    'nodes': [
                      {
                        'asCodeOwner': true,
                        'requestedReviewer': {
                          '__typename': 'User',
                          'login': 'sam',
                          'avatarUrl': 'a',
                        },
                      },
                      {
                        'asCodeOwner': false,
                        'requestedReviewer': {
                          '__typename': 'Team',
                          'name': 'Eng',
                          'slug': 'eng',
                          'avatarUrl':
                              'https://avatars.githubusercontent.com/t/9',
                        },
                      },
                      {
                        'asCodeOwner': false,
                        'requestedReviewer': {
                          '__typename': 'Team',
                          'name': '',
                          'slug': '',
                        },
                      },
                      {
                        'asCodeOwner': false,
                        'requestedReviewer': {
                          '__typename': 'User',
                          'login': '',
                          'avatarUrl': '',
                        },
                      },
                    ],
                  },
                  'latestReviews': {
                    'nodes': [
                      {
                        'state': 'APPROVED',
                        'author': {'login': 'joe', 'avatarUrl': 'j'},
                        'onBehalfOf': {
                          'nodes': [
                            {
                              'name': 'Eng',
                              'slug': 'eng',
                              'avatarUrl': 'https://t/eng',
                            },
                            {'name': '', 'slug': ''}, // filtered
                          ],
                        },
                      },
                    ],
                  },
                },
              },
            },
          }),
        );
        final state = await b.client.getPullRequestReviewState(
          owner: 'o',
          repo: 'r',
          number: 1,
        );
        expect(state.pendingUsers.single.login, 'sam');
        expect(state.pendingUsers.single.asCodeOwner, isTrue);
        expect(state.pendingTeams.single.slug, 'eng');
        // team name empty → falls back to slug
        expect(state.pendingTeams.single.name, 'Eng');
        expect(
          state.pendingTeams.single.avatarUrl,
          'https://avatars.githubusercontent.com/t/9',
        );
        expect(state.completedReviews.single.authorLogin, 'joe');
        expect(state.completedReviews.single.state, 'APPROVED');
        expect(state.completedReviews.single.onBehalfOf.single.slug, 'eng');
        expect(
          state.completedReviews.single.onBehalfOf.single.avatarUrl,
          'https://t/eng',
        );
        expect(state.isDraft, isFalse);
        expect(state.prState, isEmpty);
      },
    );

    test('a Bot node is a bot, though its login has no [bot] suffix', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'reviewRequests': {
                  'nodes': [
                    {
                      'asCodeOwner': false,
                      'requestedReviewer': {
                        '__typename': 'Bot',
                        'login': 'review-helper',
                        'avatarUrl': 'b',
                      },
                    },
                    {
                      'asCodeOwner': false,
                      'requestedReviewer': {
                        '__typename': 'User',
                        'login': 'sam',
                        'avatarUrl': 'a',
                      },
                    },
                  ],
                },
                'latestReviews': {
                  'nodes': [
                    {
                      'state': 'COMMENTED',
                      'author': {
                        '__typename': 'Bot',
                        'login': 'lint-helper',
                        'avatarUrl': 'l',
                      },
                    },
                    {
                      'state': 'APPROVED',
                      'author': {
                        '__typename': 'User',
                        'login': 'joe',
                        'avatarUrl': 'j',
                      },
                    },
                  ],
                },
              },
            },
          },
        }),
      );
      final state = await b.client.getPullRequestReviewState(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(
        {for (final u in state.pendingUsers) u.login: u.isBot},
        {'review-helper': true, 'sam': false},
      );
      expect(
        {for (final r in state.completedReviews) r.authorLogin: r.authorIsBot},
        {'lint-helper': true, 'joe': false},
      );
    });

    test('completed review with empty author login is skipped', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'latestReviews': {
                  'nodes': [
                    {
                      'state': 'COMMENTED',
                      'author': {'login': '', 'avatarUrl': ''},
                    },
                  ],
                },
              },
            },
          },
        }),
      );
      final state = await b.client.getPullRequestReviewState(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(state.completedReviews, isEmpty);
    });

    test('pending team without avatarUrl uses databaseId CDN path', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'reviewRequests': {
                  'nodes': [
                    {
                      'asCodeOwner': false,
                      'requestedReviewer': {
                        '__typename': 'Team',
                        'name': 'Ops',
                        'slug': 'ops',
                        'databaseId': 11,
                      },
                    },
                  ],
                },
              },
            },
          },
        }),
      );
      final state = await b.client.getPullRequestReviewState(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(state.pendingTeams.single.slug, 'ops');
      expect(
        state.pendingTeams.single.avatarUrl,
        'https://avatars.githubusercontent.com/t/11',
      );
    });

    test('maps isDraft from the pull request', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {'state': 'OPEN', 'isDraft': true},
            },
          },
        }),
      );
      final state = await b.client.getPullRequestReviewState(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(state.isDraft, isTrue);
      expect(state.prState, 'OPEN');
      final body = _bodyOf(b.fake.requests.single);
      expect(body['query'], contains('isDraft'));
    });
  });

  group('GitHubGraphQLClient _runQuery error mapping', () {
    test('a GraphQL errors array maps to NetworkException', () async {
      final b = build(
        (r) => _json(r, {
          'errors': [
            {'message': 'field x missing'},
          ],
        }),
      );
      await expectLater(
        b.client.getPullRequestReviewState(owner: 'o', repo: 'r', number: 1),
        throwsA(isA<NetworkException>()),
      );
    });

    test('a non-200 transport error maps via mapHttpException', () async {
      final b = build((r) => _error(r, 403));
      await expectLater(
        b.client.getUserProfile(login: 'x'),
        throwsA(isA<NetworkException>()),
      );
    });
  });

  group('GitHubGraphQLClient searchBotConversationCandidates', () {
    test('searches @usectrl and the label, never the App bot login', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'mentioned': {
              'nodes': [
                {
                  'number': 7,
                  'title': 'Default mention',
                  'updatedAt': '2026-01-02T03:04:05Z',
                  'repository': {'nameWithOwner': 'acme/app'},
                },
              ],
            },
            'labeled': {'nodes': <Object>[]},
          },
        }),
      );
      final result = await b.client.searchBotConversationCandidates(
        botLogin: 'cc-test[bot]',
        label: 'ai-review',
        since: DateTime.utc(2026, 1, 2, 3, 4, 5),
      );

      final body = _bodyOf(b.fake.requests.single);
      final query = body['query'] as String;
      final variables = (body['variables'] as Map).cast<String, Object?>();
      expect(query, isNot(contains('cc-test')));
      expect(variables.keys, unorderedEquals(['mn', 'lb', 'first']));
      expect(
        variables['mn'],
        'is:pr mentions:"usectrl" updated:>2026-01-02T03:04:05',
      );
      expect(variables['lb'], 'is:pr is:open label:"ai-review"');
      expect(result.mentioned.single.key, 'acme/app#7');
    });

    test('sends no filler search for a lane with nothing to find', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'mentioned': {'nodes': <Object>[]},
          },
        }),
      );
      final result = await b.client.searchBotConversationCandidates(
        botLogin: 'octocat',
        label: '',
      );
      final body = _bodyOf(b.fake.requests.single);
      final query = body['query'] as String;
      final variables = (body['variables'] as Map).cast<String, Object?>();
      expect(query, isNot(contains('labeled')));
      expect(variables.keys, unorderedEquals(['mn', 'first']));
      expect(result.labeled, isEmpty);
    });
  });

  group('GitHubGraphQLClient searchViewerPullRequestActivity', () {
    HttpResponse emptyLanes(HttpRequest request) => _json(request, {
      'data': {
        'reviewRequested': {'nodes': <Object>[]},
        'mentioned': {'nodes': <Object>[]},
        'merged': {'nodes': <Object>[]},
        'updated': {'nodes': <Object>[]},
      },
    });

    test('supplies every variable its operation declares', () async {
      // A declared-but-unpassed variable is not a compile error and not a
      // transport error: GitHub answers 200 with an `errors` array ("Variable
      // $first of type Int! was provided invalid value"), so the whole sweep
      // fails at runtime and nothing else notices. Deriving the expected set
      // from the query text keeps this honest as the query grows.
      final b = build(emptyLanes);
      await b.client.searchViewerPullRequestActivity();

      final body = _bodyOf(b.fake.requests.single);
      final query = body['query'] as String;
      final variables = (body['variables'] as Map).cast<String, Object?>();

      final signature = RegExp(r'query\(([^)]*)\)').firstMatch(query);
      expect(signature, isNotNull, reason: 'the operation declares variables');
      final declared = RegExp(
        r'\$(\w+):',
      ).allMatches(signature!.group(1)!).map((m) => m.group(1)!).toSet();

      expect(declared, isNotEmpty);
      for (final name in declared) {
        expect(
          variables[name],
          isNotNull,
          reason: '\$$name is declared but never passed',
        );
      }
      expect(variables.keys.toSet(), declared, reason: 'no unused extras');
    });

    test('each lane carries the qualifier that defines it', () async {
      final b = build(emptyLanes);
      await b.client.searchViewerPullRequestActivity(
        since: DateTime.utc(2026, 1, 2, 3, 4, 5),
      );
      final variables = (_bodyOf(b.fake.requests.single)['variables'] as Map)
          .cast<String, Object?>();

      // Team review requests ride `review-requested:` — `user-review-requested:`
      // would silently drop every request made of a team the viewer is in.
      expect(variables['rr'], contains('review-requested:@me'));
      expect(variables['rr'], isNot(contains('user-review-requested')));
      expect(variables['rr'], contains('draft:false'));
      expect(variables['mn'], contains('mentions:@me'));
      expect(variables['mg'], contains('is:merged'));
      expect(variables['up'], contains('is:open'));

      // Second precision, no sub-second fraction (GitHub rejects one).
      for (final key in ['mn', 'mg', 'up']) {
        expect(variables[key], contains('updated:>2026-01-02T03:04:05'));
        expect(variables[key], isNot(contains('.000')));
      }
      // The pending set is a set, not a delta: never windowed.
      expect(variables['rr'], isNot(contains('updated:>')));
    });

    test('decodes the four lanes and skips unusable nodes', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'reviewRequested': {
              'nodes': [
                {
                  'number': 7,
                  'title': 'Fix things',
                  'updatedAt': '2026-01-02T03:04:05Z',
                  'repository': {'nameWithOwner': 'o/r1'},
                },
                // A non-PR hit deserializes as an empty map.
                <String, dynamic>{},
                // Missing the repo: unroutable, so dropped.
                {'number': 9, 'title': 'orphan'},
              ],
            },
            'mentioned': {
              'nodes': [
                {
                  'number': 4,
                  'title': 'Mentioned',
                  'repository': {'nameWithOwner': 'o/r2'},
                },
              ],
            },
            'merged': {'nodes': <Object>[]},
            'updated': {'nodes': <Object>[]},
          },
        }),
      );

      final activity = await b.client.searchViewerPullRequestActivity();

      expect(activity.reviewRequested, hasLength(1));
      final pr = activity.reviewRequested.single;
      expect(pr.key, 'o/r1#7');
      expect(pr.owner, 'o');
      expect(pr.name, 'r1');
      expect(pr.title, 'Fix things');
      expect(pr.updatedAt, DateTime.utc(2026, 1, 2, 3, 4, 5));
      expect(activity.mentioned.single.key, 'o/r2#4');
      expect(activity.merged, isEmpty);
      expect(activity.all.map((p) => p.key), ['o/r1#7', 'o/r2#4']);
    });

    test('a missing lane decodes as empty rather than throwing', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'reviewRequested': {'nodes': <Object>[]},
          },
        }),
      );
      final activity = await b.client.searchViewerPullRequestActivity();
      expect(activity.reviewRequested, isEmpty);
      expect(activity.mentioned, isEmpty);
      expect(activity.merged, isEmpty);
      expect(activity.updated, isEmpty);
    });

    test('a GraphQL error surfaces as NetworkException', () async {
      final b = build(
        (r) => _json(r, {
          'errors': [
            {'message': r'Variable $first of type Int! ...'},
          ],
        }),
      );
      await expectLater(
        b.client.searchViewerPullRequestActivity(),
        throwsA(isA<NetworkException>()),
      );
    });
  });

  group('GitHubGraphQLClient review reactions', () {
    test('listReviewReactions walks pages and shortcodes contents', () async {
      var page = 0;
      final b = build((r) {
        page++;
        final hasNext = page == 1;
        return _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'reviews': {
                  'pageInfo': {
                    'hasNextPage': hasNext,
                    if (hasNext) 'endCursor': 'cur$page',
                  },
                  'nodes': [
                    if (page == 1)
                      {
                        'databaseId': 11,
                        'id': 'PRR_1',
                        'reactions': {
                          'nodes': [
                            {
                              'id': 'REACT_1',
                              'content': 'THUMBS_UP',
                              'user': {'login': 'sam'},
                            },
                            {
                              'id': 'REACT_2',
                              'content': 'THUMBS_UP',
                              'user': {'login': 'ada'},
                            },
                            {
                              'id': 'REACT_3',
                              'content': 'ROCKET',
                              'user': <String, Object?>{},
                            },
                          ],
                        },
                      }
                    else
                      {
                        // A node without databaseId/nodeId is skipped.
                        'reactions': {'nodes': <Object?>[]},
                      },
                  ],
                },
              },
            },
          },
        });
      });
      final sets = await b.client.listReviewReactions(
        owner: 'o',
        repo: 'r',
        number: 1,
      );
      expect(b.fake.requests, hasLength(2));
      expect(sets, hasLength(1));
      expect(sets[0].databaseId, 11);
      expect(sets[0].nodeId, 'PRR_1');
      expect(sets[0].reactions.map((r) => r.content).toList(), [
        '+1',
        '+1',
        'rocket',
      ]);
      expect(sets[0].reactions[0].id, 'REACT_1');
      expect(sets[0].reactions[0].login, 'sam');
      expect(sets[0].reactions[2].login, '');
    });

    test('addReaction maps the shortcode to the enum name', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'addReaction': null},
        }),
      );
      await b.client.addReaction(subjectId: 'PRR_1', content: '+1');
      final body = _bodyOf(b.fake.requests.single);
      expect(body['query'], contains('addReaction'));
      expect((body['variables'] as Map)['subject'], 'PRR_1');
      expect((body['variables'] as Map)['content'], 'THUMBS_UP');
    });

    test('removeReaction sends the reaction node id', () async {
      final b = build(
        (r) => _json(r, {
          'data': {'removeReaction': null},
        }),
      );
      await b.client.removeReaction(reactionId: 'REACT_1');
      final body = _bodyOf(b.fake.requests.single);
      expect(body['query'], contains('removeReaction'));
      expect((body['variables'] as Map)['reactionId'], 'REACT_1');
    });
  });

  group('GitHubGraphQLClient profile activity', () {
    test('paginates every visible team member', () async {
      var page = 0;
      final b = build((r) {
        page++;
        return _json(r, {
          'data': {
            'organization': {
              'team': {
                'name': 'Platform',
                'slug': 'platform',
                'description': 'Owns the paved road',
                'avatarUrl': 'https://avatars.example/team',
                'url': 'https://github.com/orgs/acme/teams/platform',
                'members': {
                  'totalCount': 2,
                  'nodes': [
                    {
                      'login': page == 1 ? 'ada' : 'grace',
                      'name': page == 1 ? 'Ada' : 'Grace',
                      'avatarUrl': 'https://avatars.example/$page',
                    },
                  ],
                  'pageInfo': {
                    'hasNextPage': page == 1,
                    if (page == 1) 'endCursor': 'member-cursor',
                  },
                },
              },
            },
          },
        });
      });

      final profile = await b.client.getTeamProfile(
        organization: 'acme',
        slug: 'platform',
      );

      expect(b.fake.requests, hasLength(2));
      expect(profile?.organization, 'acme');
      expect(profile?.memberCount, 2);
      expect(profile?.members.map((member) => member.login), ['ada', 'grace']);
      final secondBody = _bodyOf(b.fake.requests[1]);
      expect((secondBody['variables'] as Map)['after'], 'member-cursor');
    });

    test(
      'chunks profile authors and repos cleanly via buildProfileSearchChunks',
      () {
        final chunks = GitHubGraphQLClient.buildProfileSearchChunks(
          logins: [for (var i = 0; i < 11; i++) 'user$i'],
          repos: const [(owner: 'acme', name: 'app')],
        );

        expect(chunks, hasLength(2));
        expect(chunks.first.authors, hasLength(10));
        expect(chunks.last.authors, ['user10']);
      },
    );

    test('returns all-state PR nodes with lean query fields', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'search': {
              'nodes': [
                {
                  'number': 42,
                  'title': 'Ship profile PRs',
                  'state': 'MERGED',
                  'repository': {'nameWithOwner': 'acme/app'},
                },
              ],
            },
          },
        }),
      );

      final nodes = await b.client.searchProfilePullRequestNodes(
        logins: const ['ada'],
        repos: const [(owner: 'acme', name: 'app')],
      );

      expect(nodes, hasLength(1));
      expect(nodes.single['number'], 42);
      final body = _bodyOf(b.fake.requests.single);
      final query = body['query'] as String;
      expect(query, isNot(contains('reviews')));
      expect(query, isNot(contains('closedAt')));
      expect(query, isNot(contains('issueCount')));
      expect(query, isNot(contains('pageInfo')));
      expect(query, isNot(contains('after')));
      final variables = body['variables'] as Map;
      expect(variables['q'], contains('author:ada'));
      expect(variables['q'], contains('repo:acme/app'));
    });

    test('runs a single wave per chunk and caps at maxResults', () async {
      final b = build((r) {
        return _json(r, {
          'data': {
            'search': {
              'nodes': [
                for (var i = 0; i < 6; i++)
                  {
                    'number': 10 + i,
                    'title': 'PR $i',
                    'state': 'MERGED',
                    'repository': {'nameWithOwner': 'acme/app'},
                  },
              ],
            },
          },
        });
      });

      final nodes = await b.client.searchProfilePullRequestNodes(
        logins: const ['ada'],
        repos: const [(owner: 'acme', name: 'app')],
        maxResults: 5,
      );

      expect(b.fake.requests, hasLength(1));
      expect(nodes, hasLength(5));
    });

    test(
      'queries all provided chunks so later repo chunks are not starved',
      () async {
        final repos = [
          for (var i = 0; i < 11; i++) (owner: 'acme', name: 'repo-$i'),
        ];
        final b = build((r) {
          final q = (_bodyOf(r)['variables'] as Map)['q'] as String;
          final fromSecondChunk = q.contains('repo:acme/repo-10');
          return _json(r, {
            'data': {
              'search': {
                'nodes': [
                  {
                    'number': fromSecondChunk ? 202 : 101,
                    'title': fromSecondChunk ? 'Late chunk' : 'Early chunk',
                    'state': 'OPEN',
                    'repository': {
                      'nameWithOwner': fromSecondChunk
                          ? 'acme/repo-10'
                          : 'acme/repo-0',
                    },
                  },
                ],
              },
            },
          });
        });

        final nodes = await b.client.searchProfilePullRequestNodes(
          logins: const ['ada'],
          repos: repos,
        );

        expect(b.fake.requests, hasLength(2));
        expect(nodes.map((n) => n['number']).toSet(), equals({101, 202}));
      },
    );

    test('halves page size on 504 gateway timeout and retries', () async {
      final askedSizes = <int>[];
      final b = build((r) {
        final first = (_bodyOf(r)['variables'] as Map)['first'] as int;
        askedSizes.add(first);
        if (askedSizes.length == 1) {
          return _error(r, 504, message: 'Gateway timeout');
        }
        return _json(r, {
          'data': {
            'search': {
              'nodes': [
                {
                  'number': 7,
                  'title': 'Recovered PR',
                  'state': 'OPEN',
                  'repository': {'nameWithOwner': 'acme/app'},
                },
              ],
            },
          },
        });
      });

      final nodes = await b.client.searchProfilePullRequestNodes(
        logins: const ['ada'],
        repos: const [(owner: 'acme', name: 'app')],
      );

      expect(askedSizes, [100, 50]);
      expect(nodes, hasLength(1));
      expect(nodes.single['number'], 7);
    });
  });

  group('hidden comments', () {
    test('a thread names its hidden comments and why', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'reviewThreads': {
                  'pageInfo': {'hasNextPage': false},
                  'nodes': [
                    {
                      'id': 'PRRT_1',
                      'isResolved': false,
                      'isOutdated': false,
                      'comments': {
                        'nodes': [
                          {'databaseId': 101, 'isMinimized': false},
                          {
                            'databaseId': 102,
                            'isMinimized': true,
                            'minimizedReason': 'off-topic',
                          },
                        ],
                      },
                    },
                  ],
                },
              },
            },
          },
        }),
      );
      final thread = (await b.client.listReviewThreads(
        owner: 'acme',
        repo: 'app',
        number: 42,
      )).single;
      expect(
        _bodyOf(b.fake.requests.single)['query'],
        contains('isMinimized minimizedReason'),
      );
      expect(thread.commentIds, [101, 102]);
      expect(thread.hiddenComments, {102: PrCommentHiddenReason.offTopic});
    });

    test('a hidden review summary carries its reason', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'reviews': {
                  'pageInfo': {'hasNextPage': false},
                  'nodes': [
                    {
                      'databaseId': 6230405665,
                      'id': 'PRR_1',
                      'isMinimized': true,
                      'minimizedReason': 'outdated',
                      'reactions': {'nodes': <Object>[]},
                    },
                    {
                      'databaseId': 7,
                      'id': 'PRR_2',
                      'isMinimized': false,
                      'minimizedReason': null,
                      'reactions': {'nodes': <Object>[]},
                    },
                  ],
                },
              },
            },
          },
        }),
      );
      final sets = await b.client.listReviewReactions(
        owner: 'acme',
        repo: 'app',
        number: 42,
      );
      expect(sets[0].databaseId, 6230405665);
      expect(sets[0].hiddenReason, PrCommentHiddenReason.outdated);
      expect(sets[1].hiddenReason, isNull);
    });

    test('conversation comments page through and keep the hidden', () async {
      var page = 0;
      final b = build((r) {
        page++;
        return _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'comments': {
                  'pageInfo': {
                    'hasNextPage': page == 1,
                    'endCursor': page == 1 ? 'c1' : null,
                  },
                  'nodes': [
                    if (page == 1) ...[
                      {'databaseId': 1, 'fullDatabaseId': '1'},
                      {
                        // Past 32 bits: only the string form is whole.
                        'databaseId': null,
                        'fullDatabaseId': '9000000001',
                        'isMinimized': true,
                        'minimizedReason': 'spam',
                      },
                    ] else
                      {
                        'databaseId': 3,
                        'isMinimized': true,
                        'minimizedReason': 'something-new',
                      },
                  ],
                },
              },
            },
          },
        });
      });
      final hidden = await b.client.listHiddenIssueComments(
        owner: 'acme',
        repo: 'app',
        number: 42,
      );
      expect(b.fake.requests, hasLength(2));
      expect(hidden, {
        9000000001: PrCommentHiddenReason.spam,
        3: PrCommentHiddenReason.other,
      });
    });
  });

  group('GitHubGraphQLClient.listReviewThreads', () {
    test('requests resolvedBy { login } and parses resolvedByLogin', () async {
      final b = build(
        (r) => _json(r, {
          'data': {
            'repository': {
              'pullRequest': {
                'reviewThreads': {
                  'pageInfo': {'hasNextPage': false},
                  'nodes': [
                    {
                      'id': 'PRRT_1',
                      'isResolved': true,
                      'isOutdated': false,
                      'resolvedBy': {'login': 'teammate'},
                      'comments': {
                        'nodes': [
                          {'databaseId': 101},
                        ],
                      },
                    },
                    {
                      'id': 'PRRT_2',
                      'isResolved': true,
                      'isOutdated': false,
                      'resolvedBy': null,
                      'comments': {
                        'nodes': [
                          {'databaseId': 102},
                        ],
                      },
                    },
                    {
                      'id': 'PRRT_3',
                      'isResolved': true,
                      'isOutdated': false,
                      'resolvedBy': {'login': ''},
                      'comments': {
                        'nodes': [
                          {'databaseId': 103},
                        ],
                      },
                    },
                  ],
                },
              },
            },
          },
        }),
      );

      final threads = await b.client.listReviewThreads(
        owner: 'acme',
        repo: 'app',
        number: 42,
      );

      final query = _bodyOf(b.fake.requests.single)['query'] as String;
      expect(query, contains('resolvedBy { login }'));
      expect(threads, hasLength(3));
      expect(threads[0].id, 'PRRT_1');
      expect(threads[0].resolvedByLogin, 'teammate');
      expect(threads[1].id, 'PRRT_2');
      expect(threads[1].resolvedByLogin, isNull);
      expect(threads[2].id, 'PRRT_3');
      expect(threads[2].resolvedByLogin, isNull);
    });
  });

  group('GitHubGraphQLClient adaptive batching & surgical PR fetch', () {
    test(
      'fetchOpenPullRequestsBatch paginates first: 50 up to 100 and fires onPage',
      () async {
        final pagesSeen = <(int, List<int>)>[];
        var call = 0;
        final b = build((r) {
          call++;
          final q = _bodyOf(r)['query'] as String;
          expect(q, contains('first: 50'));
          if (call == 1) {
            expect(q, isNot(contains('after:')));
            return _json(r, {
              'data': {
                'r0': {
                  'pullRequests': {
                    'totalCount': 75,
                    'pageInfo': {'hasNextPage': true, 'endCursor': 'c1'},
                    'nodes': [
                      for (var i = 1; i <= 50; i++)
                        {'number': i, 'id': 'ID_$i'},
                    ],
                  },
                },
              },
            });
          }
          expect(q, contains('after: "c1"'));
          return _json(r, {
            'data': {
              'r0': {
                'pullRequests': {
                  'totalCount': 75,
                  'pageInfo': {'hasNextPage': false, 'endCursor': 'c2'},
                  'nodes': [
                    for (var i = 51; i <= 75; i++) {'number': i, 'id': 'ID_$i'},
                  ],
                },
              },
            },
          });
        });

        final res = await b.client.fetchOpenPullRequestsBatch(
          const [(owner: 'o', name: 'a')],
          onPage: (idx, nodes) {
            pagesSeen.add((idx, [for (final n in nodes) n['number'] as int]));
          },
        );

        expect(b.fake.requests, hasLength(2));
        expect(res.byIndex[0]!.nodes, hasLength(75));
        expect(res.byIndex[0]!.totalCount, 75);
        expect(res.byIndex[0]!.hasMore, isFalse);
        expect(pagesSeen, hasLength(2));
        expect(pagesSeen[0].$2, hasLength(50));
        expect(pagesSeen[1].$2, hasLength(25));
      },
    );

    test('fetchOpenPullRequestsBatch halves page size on 504 and recovers from '
        'the same cursor', () async {
      final askedSizes = <int>[];
      final cursors = <String?>[];
      final b = build((r) {
        final q = _bodyOf(r)['query'] as String;
        final size = int.parse(
          RegExp(r'first: (\d+)').firstMatch(q)!.group(1)!,
        );
        final cursor = RegExp(r'after: "([^"]+)"').firstMatch(q)?.group(1);
        askedSizes.add(size);
        cursors.add(cursor);
        if (size >= 50) {
          return _error(r, 504);
        }
        if (cursor == null) {
          return _json(r, {
            'data': {
              'r0': {
                'pullRequests': {
                  'totalCount': 30,
                  'pageInfo': {'hasNextPage': true, 'endCursor': 'c_half'},
                  'nodes': [
                    for (var i = 1; i <= 25; i++) {'number': i},
                  ],
                },
              },
            },
          });
        }
        return _json(r, {
          'data': {
            'r0': {
              'pullRequests': {
                'totalCount': 30,
                'pageInfo': {'hasNextPage': false, 'endCursor': 'c_end'},
                'nodes': [
                  for (var i = 26; i <= 30; i++) {'number': i},
                ],
              },
            },
          },
        });
      });

      final res = await b.client.fetchOpenPullRequestsBatch(const [
        (owner: 'o', name: 'busy'),
      ]);

      expect(askedSizes, [50, 25, 25]);
      expect(cursors, [null, null, 'c_half']);
      expect(res.byIndex[0]!.nodes.map((n) => n['number']), [
        for (var i = 1; i <= 30; i++) i,
      ]);
    });

    test('fetchOpenPullRequestsBatch does NOT split on 403/401', () async {
      final b = build((r) => _error(r, 403));
      await expectLater(
        b.client.fetchOpenPullRequestsBatch(const [(owner: 'o', name: 'a')]),
        throwsA(isA<NetworkException>()),
      );
      expect(b.fake.requests, hasLength(1));
    });

    test(
      'fetchPullRequestStatusByIds chunks by 20 and binary-splits 502 chunks '
      'around a pathological PR',
      () async {
        final b = build((r) {
          final vars = _bodyOf(r)['variables'] as Map<String, dynamic>;
          final ids = (vars['ids'] as List).cast<String>();
          expect(ids.length, lessThanOrEqualTo(20));
          // ID_7 always 504s on GitHub's side; any batch containing it fails.
          if (ids.contains('ID_7')) {
            return _error(r, 502);
          }
          return _json(r, {
            'data': {
              'nodes': [
                for (final id in ids)
                  {
                    'number': int.parse(id.split('_').last),
                    'reviewDecision': 'APPROVED',
                    'lastCommit': {
                      'nodes': [
                        {
                          'commit': {
                            'statusCheckRollup': {'state': 'SUCCESS'},
                          },
                        },
                      ],
                    },
                  },
              ],
            },
          });
        });

        final ids = [for (var i = 1; i <= 25; i++) 'ID_$i'];
        final res = await b.client.fetchPullRequestStatusByIds(ids);

        // Every PR except the poisoned ID_7 was recovered!
        expect(
          res.keys,
          unorderedEquals([
            for (var i = 1; i <= 25; i++)
              if (i != 7) i,
          ]),
        );
        expect(res[1]!.checksRollup, 'SUCCESS');
        expect(res[1]!.reviewDecision, 'APPROVED');
      },
    );

    test('fetchPullRequestStatusByIds throws when every chunk fails', () async {
      final b = build((r) => _error(r, 504));
      await expectLater(
        b.client.fetchPullRequestStatusByIds(const ['ID_1', 'ID_2']),
        throwsA(isA<NetworkException>()),
      );
    });

    test('fetchPullRequestStatusByIds empty input makes 0 requests', () async {
      final b = build((r) => _json(r, {}));
      expect(await b.client.fetchPullRequestStatusByIds(const []), isEmpty);
      expect(b.fake.requests, isEmpty);
    });

    test('fetchOpenPullRequestsChecks halves page size on 504', () async {
      final askedSizes = <int>[];
      final b = build((r) {
        final q = _bodyOf(r)['query'] as String;
        final size = int.parse(
          RegExp(r'first: (\d+)').firstMatch(q)!.group(1)!,
        );
        askedSizes.add(size);
        if (size >= 25) {
          return _error(r, 504);
        }
        return _json(r, {
          'data': {
            'r0': {
              'pullRequests': {
                'pageInfo': {'hasNextPage': false, 'endCursor': 'end'},
                'nodes': [
                  {
                    'number': 1,
                    'reviewDecision': 'CHANGES_REQUESTED',
                    'lastCommit': {
                      'nodes': [
                        {
                          'commit': {
                            'statusCheckRollup': {'state': 'FAILURE'},
                          },
                        },
                      ],
                    },
                  },
                ],
              },
            },
          },
        });
      });

      final res = await b.client.fetchOpenPullRequestsChecks(const [
        (owner: 'o', name: 'a'),
      ]);
      expect(askedSizes, [25, 12]);
      expect(res[0]![1]!.checksRollup, 'FAILURE');
      expect(res[0]![1]!.reviewDecision, 'CHANGES_REQUESTED');
    });

    test(
      'fetchPullRequestsByNumbers fetches aliased nodes with state & checks',
      () async {
        final b = build(
          (r) => _json(r, {
            'data': {
              'repository': {
                'p0': {
                  'number': 10,
                  'title': 'Open PR',
                  'state': 'OPEN',
                  'reviewDecision': 'APPROVED',
                },
                'p1': null, // deleted or non-existent PR
                'p2': {
                  'number': 12,
                  'title': 'Merged PR',
                  'state': 'MERGED',
                  'mergedAt': '2026-11-25T10:00:00Z',
                },
              },
            },
          }),
        );

        final res = await b.client.fetchPullRequestsByNumbers(
          owner: 'o',
          repo: 'r',
          numbers: const [10, 11, 12, 10],
        );

        expect(b.fake.requests, hasLength(1));
        final q = _bodyOf(b.fake.requests.single)['query'] as String;
        expect(q, contains('p0: pullRequest(number: 10)'));
        expect(q, contains('p1: pullRequest(number: 11)'));
        expect(q, contains('p2: pullRequest(number: 12)'));
        expect(res.keys, unorderedEquals([10, 12]));
        expect(res[10]!['state'], 'OPEN');
        expect(res[12]!['state'], 'MERGED');
      },
    );
  });
}
