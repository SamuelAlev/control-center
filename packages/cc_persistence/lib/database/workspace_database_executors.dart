part of 'workspace_database_manager.dart';

/// Forwards a [QueryExecutor] and holds [_lease] for each in-flight call.
final class _ActivityExecutor implements QueryExecutor {
  _ActivityExecutor(this._inner, this._lease, {this._onClose});

  final QueryExecutor _inner;
  final _WorkspaceLease _lease;
  void Function()? _onClose;

  Future<T> _track<T>(Future<T> future, [String? statement]) {
    _lease.enter();
    if (statement != null) {
      _lease.noteStatement(statement);
    }
    return future.whenComplete(_lease.leave);
  }

  @override
  SqlDialect get dialect => _inner.dialect;

  @override
  Future<bool> ensureOpen(QueryExecutorUser user) =>
      _track(_inner.ensureOpen(user));

  @override
  Future<List<Map<String, Object?>>> runSelect(
    String statement,
    List<Object?> args,
  ) => _track(_inner.runSelect(statement, args), statement);

  @override
  Future<int> runInsert(String statement, List<Object?> args) =>
      _track(_inner.runInsert(statement, args), statement);

  @override
  Future<int> runUpdate(String statement, List<Object?> args) =>
      _track(_inner.runUpdate(statement, args), statement);

  @override
  Future<int> runDelete(String statement, List<Object?> args) =>
      _track(_inner.runDelete(statement, args), statement);

  @override
  Future<void> runCustom(String statement, [List<Object?>? args]) =>
      _track(_inner.runCustom(statement, args), statement);

  @override
  Future<void> runBatched(BatchedStatements statements) =>
      _track(_inner.runBatched(statements));

  @override
  TransactionExecutor beginTransaction() {
    _lease.enter();
    _lease.noteStatement('a transaction');
    try {
      return _ActivityTransaction(_inner.beginTransaction(), _lease.leave);
    } catch (_) {
      _lease.leave();
      rethrow;
    }
  }

  @override
  QueryExecutor beginExclusive() {
    _lease.enter();
    try {
      return _ActivityExecutor(
        _inner.beginExclusive(),
        _lease,
        onClose: _lease.leave,
      );
    } catch (_) {
      _lease.leave();
      rethrow;
    }
  }

  @override
  Future<void> close() async {
    try {
      await _inner.close();
    } finally {
      final hook = _onClose;
      _onClose = null;
      hook?.call();
    }
  }
}

/// The code index's executor: opens the file, and when that open refuses it
/// (damaged, foreign, newer than this build) discards it and opens a fresh
/// one, once.
///
/// The open is where the decision belongs: [WorkspaceDatabaseManager.codeIndexOf]
/// is synchronous, and the first statement is what opens the file. Doing it
/// here means that statement simply runs against the new, empty file.
final class _ReplaceableExecutor implements QueryExecutor {
  _ReplaceableExecutor({
    required QueryExecutor Function() open,
    required this._discard,
    required this._onReplaced,
  }) : _openExecutor = open,
       _inner = open();

  final QueryExecutor Function() _openExecutor;
  final Future<void> Function() _discard;
  final void Function(Object reason) _onReplaced;
  QueryExecutor _inner;
  bool _ready = false;
  Future<bool>? _opening;

  @override
  SqlDialect get dialect => _inner.dialect;

  @override
  Future<bool> ensureOpen(QueryExecutorUser user) {
    if (_ready) {
      return _inner.ensureOpen(user);
    }
    // Concurrent first statements wait for the same open, so a file is
    // never discarded under a connection another statement is opening.
    return _opening ??= _openOrReplace(user).whenComplete(() {
      _opening = null;
    });
  }

  Future<bool> _openOrReplace(QueryExecutorUser user) async {
    try {
      final opened = await _inner.ensureOpen(user);
      _ready = true;
      return opened;
    } on Object catch (error) {
      final reason = _reasonToReplace(user, error);
      if (reason == null) {
        rethrow;
      }
      try {
        await _inner.close();
      } on Object {
        // The connection is being thrown away with its file.
      }
      await _discard();
      if (user is CodeIndexDatabase) {
        user.clearRefusal();
      }
      _inner = _openExecutor();
      _onReplaced(reason);
      final opened = await _inner.ensureOpen(user);
      _ready = true;
      return opened;
    }
  }

  /// Why the file that failed to open should be replaced, or null when the
  /// failure is not about the file (a full disk, a busy lock).
  static Object? _reasonToReplace(QueryExecutorUser user, Object error) {
    if (user is CodeIndexDatabase) {
      final refusal = user.refusal;
      if (refusal != null) {
        return refusal;
      }
    }
    if (error is DatabaseNewerThanBinaryException ||
        error is ForeignDatabaseFileException ||
        error is CodeIndexDamagedException ||
        storageFailureOf(error) == StorageFailure.damaged) {
      return error;
    }
    return null;
  }

  @override
  Future<List<Map<String, Object?>>> runSelect(
    String statement,
    List<Object?> args,
  ) => _inner.runSelect(statement, args);

  @override
  Future<int> runInsert(String statement, List<Object?> args) =>
      _inner.runInsert(statement, args);

  @override
  Future<int> runUpdate(String statement, List<Object?> args) =>
      _inner.runUpdate(statement, args);

  @override
  Future<int> runDelete(String statement, List<Object?> args) =>
      _inner.runDelete(statement, args);

  @override
  Future<void> runCustom(String statement, [List<Object?>? args]) =>
      _inner.runCustom(statement, args);

  @override
  Future<void> runBatched(BatchedStatements statements) =>
      _inner.runBatched(statements);

  @override
  TransactionExecutor beginTransaction() => _inner.beginTransaction();

  @override
  QueryExecutor beginExclusive() => _inner.beginExclusive();

  @override
  Future<void> close() => _inner.close();
}

/// Holds [_leave] from [beginTransaction] until the transaction ends.
final class _ActivityTransaction implements TransactionExecutor {
  _ActivityTransaction(this._inner, this._leave);

  final TransactionExecutor _inner;
  final void Function() _leave;
  var _finished = false;

  void _finish() {
    if (_finished) {
      return;
    }
    _finished = true;
    _leave();
  }

  @override
  bool get supportsNestedTransactions => _inner.supportsNestedTransactions;

  @override
  SqlDialect get dialect => _inner.dialect;

  @override
  Future<bool> ensureOpen(QueryExecutorUser user) => _inner.ensureOpen(user);

  @override
  Future<List<Map<String, Object?>>> runSelect(
    String statement,
    List<Object?> args,
  ) => _inner.runSelect(statement, args);

  @override
  Future<int> runInsert(String statement, List<Object?> args) =>
      _inner.runInsert(statement, args);

  @override
  Future<int> runUpdate(String statement, List<Object?> args) =>
      _inner.runUpdate(statement, args);

  @override
  Future<int> runDelete(String statement, List<Object?> args) =>
      _inner.runDelete(statement, args);

  @override
  Future<void> runCustom(String statement, [List<Object?>? args]) =>
      _inner.runCustom(statement, args);

  @override
  Future<void> runBatched(BatchedStatements statements) =>
      _inner.runBatched(statements);

  @override
  TransactionExecutor beginTransaction() => _inner.beginTransaction();

  @override
  QueryExecutor beginExclusive() => _inner.beginExclusive();

  @override
  Future<void> send() => _inner.send().whenComplete(_finish);

  @override
  Future<void> rollback() => _inner.rollback().whenComplete(_finish);

  @override
  Future<void> close() => _inner.close().whenComplete(_finish);
}
