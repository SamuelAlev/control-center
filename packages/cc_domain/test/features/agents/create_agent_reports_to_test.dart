import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/features/agents/domain/usecases/create_agent.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';
import 'package:test/test.dart';

/// Scoped like the real repositories: an id resolves only in its workspace.
class _Agents implements AgentRepository {
  final rows = <Agent>[];

  @override
  Stream<List<Agent>> watchAll() => Stream.value(rows);

  @override
  Stream<List<Agent>> watchByWorkspace(String workspaceId) =>
      Stream.value([...rows.where((a) => a.workspaceId == workspaceId)]);

  @override
  Future<Agent?> getById(String workspaceId, String id) async =>
      rows.where((a) => a.workspaceId == workspaceId && a.id == id).firstOrNull;

  @override
  Future<Agent?> findByWorkspaceAndName(
    String workspaceId,
    String name,
  ) async => rows
      .where((a) => a.workspaceId == workspaceId && a.name == name)
      .firstOrNull;

  @override
  Future<void> upsert(Agent agent) async => rows.add(agent);

  @override
  Future<void> delete(String workspaceId, String id) async =>
      rows.removeWhere((a) => a.workspaceId == workspaceId && a.id == id);
}

Agent _agent(String id, String workspaceId) => Agent(
  id: id,
  name: 'agent-$id',
  title: 'Agent $id',
  agentMdPath: '',
  workspaceId: workspaceId,
  skills: AgentSkills(const []),
  createdAt: DateTime.utc(2026),
);

void main() {
  late _Agents repository;
  late CreateAgentUseCase useCase;

  setUp(() {
    repository = _Agents()
      ..rows.addAll([_agent('ceo', 'ws-1'), _agent('boss', 'ws-2')]);
    useCase = CreateAgentUseCase(repository: repository);
  });

  CreateAgentCommand command(String? reportsTo) => CreateAgentCommand(
    name: 'Worker',
    title: 'Worker Agent',
    skills: const [],
    reportsTo: reportsTo,
    workspaceId: 'ws-1',
  );

  test('a manager in the same workspace is accepted', () async {
    final agent = await useCase.execute(command('ceo'));
    expect(agent.reportsTo, 'ceo');
    expect(repository.rows, contains(agent));
  });

  test(
    'a manager that does not exist is refused before anything is saved',
    () async {
      await expectLater(
        useCase.execute(command('ghost')),
        throwsA(isA<ValidationException>()),
      );
      expect(repository.rows, hasLength(2));
    },
  );

  test('a manager from another workspace is refused', () async {
    await expectLater(
      useCase.execute(command('boss')),
      throwsA(isA<ValidationException>()),
    );
    expect(repository.rows, hasLength(2));
  });

  test('no manager (null or empty) stays top-level', () async {
    expect((await useCase.execute(command(null))).reportsTo, isNull);
    repository.rows.removeWhere((a) => a.name == 'Worker');
    expect((await useCase.execute(command(''))).reportsTo, '');
  });
}
