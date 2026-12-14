import 'package:cc_domain/features/pr_review/domain/usecases/code_owners.dart';
import 'package:test/test.dart';

bool matches(String pattern, String path) =>
    CodeOwners.parse('$pattern @someone').ownersOf(path).isNotEmpty;

void main() {
  group('patterns', () {
    test('a bare star owns every file', () {
      expect(matches('*', 'README.md'), isTrue);
      expect(matches('*', 'src/deep/file.ts'), isTrue);
    });

    test('an extension matches at any depth', () {
      expect(matches('*.js', 'index.js'), isTrue);
      expect(matches('*.js', 'src/a/b/index.js'), isTrue);
      expect(matches('*.js', 'src/index.jsx'), isFalse);
    });

    test('a rooted directory owns everything under it, only at the root', () {
      expect(matches('/build/logs/', 'build/logs/a/b.log'), isTrue);
      expect(matches('/build/logs/', 'x/build/logs/b.log'), isFalse);
      expect(matches('/build/logs/', 'build/logs'), isFalse);
    });

    test('a directory/star owns direct children only', () {
      expect(matches('docs/*', 'docs/getting-started.md'), isTrue);
      expect(matches('docs/*', 'docs/build-app/troubleshooting.md'), isFalse);
    });

    test('a bare directory name matches at any depth', () {
      expect(matches('apps/', 'apps/a.dart'), isTrue);
      expect(matches('apps/', 'packages/x/apps/y/a.dart'), isTrue);
      expect(matches('apps/', 'packages/apps.dart'), isFalse);
    });

    test('a path with an inner slash is anchored at the root', () {
      expect(matches('docs/guide', 'docs/guide/intro.md'), isTrue);
      expect(matches('docs/guide', 'x/docs/guide/intro.md'), isFalse);
    });

    test('a path without a trailing slash is the file or its contents', () {
      expect(matches('/apps/github', 'apps/github'), isTrue);
      expect(matches('/apps/github', 'apps/github/main.go'), isTrue);
      expect(matches('/apps/github', 'apps/github-next/main.go'), isFalse);
    });

    test('double star spans directories', () {
      expect(matches('**/logs', 'logs/a.log'), isTrue);
      expect(matches('**/logs', 'deep/build/logs/a.log'), isTrue);
      expect(matches('/src/**/test/', 'src/test/a.ts'), isTrue);
      expect(matches('/src/**/test/', 'src/a/b/test/a.ts'), isTrue);
      expect(matches('/src/**/test/', 'src/a/b/tests/a.ts'), isFalse);
    });

    test('patterns are case-sensitive and regex characters are literal', () {
      expect(matches('/Docs/', 'docs/a.md'), isFalse);
      expect(
        matches('/pages/(group)/a+b.tsx', 'pages/(group)/a+b.tsx'),
        isTrue,
      );
      expect(matches('/a.b', 'axb'), isFalse);
    });

    test('an escaped space stays in the pattern', () {
      expect(matches(r'/my\ docs/', 'my docs/a.md'), isTrue);
    });

    test('unsupported syntax is skipped', () {
      final owners = CodeOwners.parse('''
!keep.md @someone
/src/[ab].ts @someone
''');
      expect(owners.rules, isEmpty);
    });
  });

  group('ownership', () {
    const file = '''
# Everything defaults to the platform team.
*            @acme/platform

/apps/web/   @Octocat docs@example.com  # inline comment
/apps/web/generated/
*.md         @acme/docs @hubot
''';
    final owners = CodeOwners.parse(file);

    test('the last matching rule decides', () {
      expect(owners.ownersOf('lib/main.dart'), {'acme/platform'});
      expect(owners.ownersOf('apps/web/src/app.tsx'), {
        'octocat',
        'docs@example.com',
      });
      expect(owners.ownersOf('apps/web/README.md'), {'acme/docs', 'hubot'});
    });

    test('a rule without owners un-owns its files', () {
      expect(owners.ownersOf('apps/web/generated/api.ts'), isEmpty);
    });

    test('a login matches without regard to case', () {
      expect(
        owners.isOwnedBy('apps/web/src/app.tsx', viewerLogin: 'octoCAT'),
        isTrue,
      );
      expect(
        owners.isOwnedBy('apps/web/src/app.tsx', viewerLogin: 'hubot'),
        isFalse,
      );
    });

    test('a team matches only in its own org', () {
      expect(
        owners.isOwnedBy(
          'lib/main.dart',
          viewerLogin: 'mona',
          viewerTeamsByOrg: {
            'acme': {'platform'},
          },
        ),
        isTrue,
      );
      expect(
        owners.isOwnedBy(
          'lib/main.dart',
          viewerLogin: 'mona',
          viewerTeamsByOrg: {
            'other': {'platform'},
            'acme': {'docs'},
          },
        ),
        isFalse,
      );
    });

    test('nobody owns anything without a login', () {
      expect(owners.isOwnedBy('lib/main.dart', viewerLogin: ''), isFalse);
    });
  });

  group('requestedFor', () {
    final rules = CodeOwners.parse(
      [
        '* @acme/everyone',
        '/lib/ @Mona @acme/Backend-Platform',
        '/lib/gen/',
        '/docs/ docs@example.com @other/writers @hubot',
      ].join('\n'),
    );

    ({Set<String> logins, Set<String> teamSlugs}) ask(List<String> paths) =>
        rules.requestedFor(paths, organization: 'Acme', authorLogin: 'HuBot');

    test('names the owners of the changed files, last rule winning', () {
      final r = ask(['lib/a.dart', 'lib/b.dart']);
      expect(r.logins, {'mona'});
      expect(r.teamSlugs, {'backend-platform'});
    });

    test('an owner-less rule leaves its files unowned', () {
      final r = ask(['lib/gen/x.dart']);
      expect(r.logins, isEmpty);
      expect(r.teamSlugs, isEmpty);
    });

    test('leaves out the author, emails and another organization', () {
      final r = ask(['docs/intro.md']);
      expect(r.logins, isEmpty);
      expect(r.teamSlugs, isEmpty);
    });

    test('unions owners across files in file order', () {
      final r = ask(['README.md', 'lib/a.dart']);
      expect(r.teamSlugs.toList(), ['everyone', 'backend-platform']);
      expect(r.logins, {'mona'});
    });
  });
}
