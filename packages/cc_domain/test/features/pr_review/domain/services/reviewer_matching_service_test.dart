import 'package:cc_domain/features/pipelines/domain/builtin/builtin_agent_nodes.dart';
import 'package:cc_domain/features/pr_review/domain/services/reviewer_matching_service.dart';
import 'package:test/test.dart';

void main() {
  const service = ReviewerMatchingService();

  group('ReviewerMatchingService.briefFor', () {
    for (final (role, agent) in [
      ('security', BuiltInAgent.security),
      ('Auth & secrets', BuiltInAgent.security),
      ('Performance', BuiltInAgent.performance),
      ('memory use', BuiltInAgent.performance),
      ('QA', BuiltInAgent.qa),
      ('test coverage', BuiltInAgent.qa),
      ('architecture', BuiltInAgent.architect),
      ('API design', BuiltInAgent.architect),
      ('docs', BuiltInAgent.librarian),
      ('README', BuiltInAgent.librarian),
      ('lead', BuiltInAgent.lead),
      ('verifier', BuiltInAgent.lead),
      ('engineer', BuiltInAgent.engineer),
      ('code correctness', BuiltInAgent.engineer),
    ]) {
      test('"$role" is the ${agent.name}', () {
        final brief = service.briefFor(role);
        expect(brief.agent, agent);
        expect(brief.prompt, agent.prompt);
        expect(brief.skills, agent.skills);
        expect(brief.role, role.trim());
      });
    }

    test('the first matching agent wins', () {
      // Security is checked before the engineer.
      expect(
        service.briefFor('security of the code').agent,
        BuiltInAgent.security,
      );
    });

    test('a stem inside another word does not match', () {
      for (final role in [
        'latest changes',
        'misleading copy',
        'docker image',
      ]) {
        expect(service.briefFor(role).agent, isNull, reason: role);
      }
      expect(service.briefFor('author intent').agent, isNull);
    });

    test('a role no agent covers gets a brief built from its label', () {
      final brief = service.briefFor('  Flutter widgets ');
      expect(brief.agent, isNull);
      expect(brief.role, 'Flutter widgets');
      expect(brief.prompt, contains('Flutter widgets'));
      expect(brief.skills, isNull);
    });

    test('an empty role still gets a brief', () {
      final brief = service.briefFor('   ');
      expect(brief.agent, isNull);
      expect(brief.prompt, contains('Reviewer'));
    });

    test('briefs compare by value', () {
      expect(service.briefFor('qa'), service.briefFor('qa'));
      expect(service.briefFor('qa').hashCode, service.briefFor('qa').hashCode);
      expect(service.briefFor('qa'), isNot(service.briefFor('docs')));
    });
  });
}
