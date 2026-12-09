// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cache_database.dart';

// ignore_for_file: type=lint
class $CachesTableTable extends CachesTable
    with TableInfo<$CachesTableTable, CachesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta(
    'workspaceId',
  );
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    check: () => kind.isIn(PlatformStoredValues.cacheKind),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    workspaceId,
    kind,
    key,
    payload,
    revision,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'caches';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('workspace_id')) {
      context.handle(
        _workspaceIdMeta,
        workspaceId.isAcceptableOrUnknown(
          data['workspace_id']!,
          _workspaceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kind, key, workspaceId};
  @override
  CachesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachesTableData(
      workspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workspace_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CachesTableTable createAlias(String alias) {
    return $CachesTableTable(attachedDatabase, alias);
  }
}

class CachesTableData extends DataClass implements Insertable<CachesTableData> {
  /// Workspace this entry belongs to.
  final String workspaceId;

  /// Logical kind, e.g. `prDetail`, `prFiles`, `prDiff`: a declared
  /// `CacheKind` name.
  final String kind;

  /// Sub-key within the kind, e.g. the PR number as a string.
  final String key;

  /// Serialized payload (JSON string, raw text, …).
  final String payload;

  /// Stamp of the write that produced this row, different for every write
  /// (`CacheDao.put`). A watch reads it in place of the payload to tell
  /// whether its row changed.
  final int revision;

  /// When the entry was last refreshed.
  final DateTime updatedAt;
  const CachesTableData({
    required this.workspaceId,
    required this.kind,
    required this.key,
    required this.payload,
    required this.revision,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['workspace_id'] = Variable<String>(workspaceId);
    map['kind'] = Variable<String>(kind);
    map['key'] = Variable<String>(key);
    map['payload'] = Variable<String>(payload);
    map['revision'] = Variable<int>(revision);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachesTableCompanion toCompanion(bool nullToAbsent) {
    return CachesTableCompanion(
      workspaceId: Value(workspaceId),
      kind: Value(kind),
      key: Value(key),
      payload: Value(payload),
      revision: Value(revision),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachesTableData(
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      kind: serializer.fromJson<String>(json['kind']),
      key: serializer.fromJson<String>(json['key']),
      payload: serializer.fromJson<String>(json['payload']),
      revision: serializer.fromJson<int>(json['revision']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workspaceId': serializer.toJson<String>(workspaceId),
      'kind': serializer.toJson<String>(kind),
      'key': serializer.toJson<String>(key),
      'payload': serializer.toJson<String>(payload),
      'revision': serializer.toJson<int>(revision),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachesTableData copyWith({
    String? workspaceId,
    String? kind,
    String? key,
    String? payload,
    int? revision,
    DateTime? updatedAt,
  }) => CachesTableData(
    workspaceId: workspaceId ?? this.workspaceId,
    kind: kind ?? this.kind,
    key: key ?? this.key,
    payload: payload ?? this.payload,
    revision: revision ?? this.revision,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CachesTableData copyWithCompanion(CachesTableCompanion data) {
    return CachesTableData(
      workspaceId: data.workspaceId.present
          ? data.workspaceId.value
          : this.workspaceId,
      kind: data.kind.present ? data.kind.value : this.kind,
      key: data.key.present ? data.key.value : this.key,
      payload: data.payload.present ? data.payload.value : this.payload,
      revision: data.revision.present ? data.revision.value : this.revision,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachesTableData(')
          ..write('workspaceId: $workspaceId, ')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('payload: $payload, ')
          ..write('revision: $revision, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(workspaceId, kind, key, payload, revision, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachesTableData &&
          other.workspaceId == this.workspaceId &&
          other.kind == this.kind &&
          other.key == this.key &&
          other.payload == this.payload &&
          other.revision == this.revision &&
          other.updatedAt == this.updatedAt);
}

class CachesTableCompanion extends UpdateCompanion<CachesTableData> {
  final Value<String> workspaceId;
  final Value<String> kind;
  final Value<String> key;
  final Value<String> payload;
  final Value<int> revision;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachesTableCompanion({
    this.workspaceId = const Value.absent(),
    this.kind = const Value.absent(),
    this.key = const Value.absent(),
    this.payload = const Value.absent(),
    this.revision = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachesTableCompanion.insert({
    required String workspaceId,
    required String kind,
    required String key,
    required String payload,
    required int revision,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : workspaceId = Value(workspaceId),
       kind = Value(kind),
       key = Value(key),
       payload = Value(payload),
       revision = Value(revision);
  static Insertable<CachesTableData> custom({
    Expression<String>? workspaceId,
    Expression<String>? kind,
    Expression<String>? key,
    Expression<String>? payload,
    Expression<int>? revision,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (kind != null) 'kind': kind,
      if (key != null) 'key': key,
      if (payload != null) 'payload': payload,
      if (revision != null) 'revision': revision,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachesTableCompanion copyWith({
    Value<String>? workspaceId,
    Value<String>? kind,
    Value<String>? key,
    Value<String>? payload,
    Value<int>? revision,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CachesTableCompanion(
      workspaceId: workspaceId ?? this.workspaceId,
      kind: kind ?? this.kind,
      key: key ?? this.key,
      payload: payload ?? this.payload,
      revision: revision ?? this.revision,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachesTableCompanion(')
          ..write('workspaceId: $workspaceId, ')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('payload: $payload, ')
          ..write('revision: $revision, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CacheDatabase extends GeneratedDatabase {
  _$CacheDatabase(QueryExecutor e) : super(e);
  $CacheDatabaseManager get managers => $CacheDatabaseManager(this);
  late final $CachesTableTable cachesTable = $CachesTableTable(this);
  late final Index idxCachesKindUpdated = Index(
    'idx_caches_kind_updated',
    'CREATE INDEX idx_caches_kind_updated ON caches (kind, updated_at)',
  );
  late final CacheDao cacheDao = CacheDao(this as CacheDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cachesTable,
    idxCachesKindUpdated,
  ];
}

typedef $$CachesTableTableCreateCompanionBuilder =
    CachesTableCompanion Function({
      required String workspaceId,
      required String kind,
      required String key,
      required String payload,
      required int revision,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$CachesTableTableUpdateCompanionBuilder =
    CachesTableCompanion Function({
      Value<String> workspaceId,
      Value<String> kind,
      Value<String> key,
      Value<String> payload,
      Value<int> revision,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CachesTableTableFilterComposer
    extends Composer<_$CacheDatabase, $CachesTableTable> {
  $$CachesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get workspaceId => $composableBuilder(
    column: $table.workspaceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachesTableTableOrderingComposer
    extends Composer<_$CacheDatabase, $CachesTableTable> {
  $$CachesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get workspaceId => $composableBuilder(
    column: $table.workspaceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachesTableTableAnnotationComposer
    extends Composer<_$CacheDatabase, $CachesTableTable> {
  $$CachesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get workspaceId => $composableBuilder(
    column: $table.workspaceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachesTableTableTableManager
    extends
        RootTableManager<
          _$CacheDatabase,
          $CachesTableTable,
          CachesTableData,
          $$CachesTableTableFilterComposer,
          $$CachesTableTableOrderingComposer,
          $$CachesTableTableAnnotationComposer,
          $$CachesTableTableCreateCompanionBuilder,
          $$CachesTableTableUpdateCompanionBuilder,
          (
            CachesTableData,
            BaseReferences<_$CacheDatabase, $CachesTableTable, CachesTableData>,
          ),
          CachesTableData,
          PrefetchHooks Function()
        > {
  $$CachesTableTableTableManager(_$CacheDatabase db, $CachesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> workspaceId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> revision = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachesTableCompanion(
                workspaceId: workspaceId,
                kind: kind,
                key: key,
                payload: payload,
                revision: revision,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String workspaceId,
                required String kind,
                required String key,
                required String payload,
                required int revision,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachesTableCompanion.insert(
                workspaceId: workspaceId,
                kind: kind,
                key: key,
                payload: payload,
                revision: revision,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachesTableTable, CachesTableData>(table),
                  BaseReferences<
                    _$CacheDatabase,
                    $CachesTableTable,
                    CachesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$CacheDatabase,
      $CachesTableTable,
      CachesTableData,
      $$CachesTableTableFilterComposer,
      $$CachesTableTableOrderingComposer,
      $$CachesTableTableAnnotationComposer,
      $$CachesTableTableCreateCompanionBuilder,
      $$CachesTableTableUpdateCompanionBuilder,
      (
        CachesTableData,
        BaseReferences<_$CacheDatabase, $CachesTableTable, CachesTableData>,
      ),
      CachesTableData,
      PrefetchHooks Function()
    >;

class $CacheDatabaseManager {
  final _$CacheDatabase _db;
  $CacheDatabaseManager(this._db);
  $$CachesTableTableTableManager get cachesTable =>
      $$CachesTableTableTableManager(_db, _db.cachesTable);
}
