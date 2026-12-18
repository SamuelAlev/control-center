// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_delivery_dao.dart';

// ignore_for_file: type=lint
mixin _$WebhookDeliveryDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelinesTableTable get pipelinesTable => attachedDatabase.pipelinesTable;
  $PipelineTriggersTableTable get pipelineTriggersTable =>
      attachedDatabase.pipelineTriggersTable;
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $WebhookDeliveriesTableTable get webhookDeliveriesTable =>
      attachedDatabase.webhookDeliveriesTable;
  WebhookDeliveryDaoManager get managers => WebhookDeliveryDaoManager(this);
}

class WebhookDeliveryDaoManager {
  final _$WebhookDeliveryDaoMixin _db;
  WebhookDeliveryDaoManager(this._db);
  $$PipelinesTableTableTableManager get pipelinesTable =>
      $$PipelinesTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelinesTable,
      );
  $$PipelineTriggersTableTableTableManager get pipelineTriggersTable =>
      $$PipelineTriggersTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelineTriggersTable,
      );
  $$PipelineRunsTableTableTableManager get pipelineRunsTable =>
      $$PipelineRunsTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelineRunsTable,
      );
  $$WebhookDeliveriesTableTableTableManager get webhookDeliveriesTable =>
      $$WebhookDeliveriesTableTableTableManager(
        _db.attachedDatabase,
        _db.webhookDeliveriesTable,
      );
}
