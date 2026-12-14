import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_reminder_repository.dart';
import 'package:cc_host/cc_host.dart' show RepoOp, RepoOpContext;
import 'package:cc_server_core/src/catalog/forge_compose_ops.dart'
    show ForgeReadAccessCheck, WorkspaceReposLookup, requireLinkedForgeRepo;
import 'package:uuid/uuid.dart';

/// `prReminders.get`, `prReminders.set` and `prReminders.cancel`: a person's
/// own reminder on one pull request.
///
/// Every op acts for the caller (`ctx.userId`), never for a person named in the
/// args, so a reminder is set, read and cancelled only by the person it
/// notifies; another person's reminder on the same pull request is simply not
/// theirs to see. The `owner`/`repo` (and optional `forge`) args must name a
/// forge repo linked to the bound workspace that the caller may see pull
/// requests of (grant AND their own forge sign-in), the same gate as every
/// per-repository PR read. The stored name is the linked repo's own, so
/// differently cased args find the same reminder.
///
/// Personal state, so the floor is a guest: anyone who can see the pull request
/// can ask to be reminded of it. The time is the client's: it resolves "4 pm"
/// in the person's own clock and sends the instant; the server only requires
/// it ahead of now and within [maxPrReminderLead]. Injected via `extraOps` so
/// `remote_rpc_catalog.dart` does not grow. Empty when no store is wired.
List<RepoOp> buildPrReminderOps(
  PrReminderStore? store, {
  required WorkspaceReposLookup linkedRepos,
  required WorkspaceMembershipRepository? members,
  required ForgeReadAccessCheck? forgeAccess,
  DateTime Function() clock = DateTime.now,
}) {
  if (store == null) {
    return const [];
  }
  const uuid = Uuid();

  Future<({ForgeHost forge, String repoFullName, int prNumber})> target(
    RepoOpContext ctx,
  ) async {
    final repo = await requireLinkedForgeRepo(
      ctx,
      linkedRepos: linkedRepos,
      members: members,
      forgeAccess: forgeAccess,
    );
    final number = ctx.args['pr_number'];
    if (number is! num || number.toInt() <= 0 || number != number.toInt()) {
      throw const ValidationException('pr_number must be a positive integer');
    }
    return (
      forge: repo.forge,
      repoFullName: '${repo.remoteOwner}/${repo.remoteName}',
      prNumber: number.toInt(),
    );
  }

  return [
    RepoOp(
      name: 'prReminders.get',
      kind: RepoOpKind.read,
      requiredArgs: ['workspace_id', 'owner', 'repo', 'pr_number'],
      handler: (ctx) async {
        final t = await target(ctx);
        final reminder = await store.find(
          workspaceId: ctx.workspaceId!,
          userId: ctx.userId,
          forge: t.forge,
          repoFullName: t.repoFullName,
          prNumber: t.prNumber,
        );
        return {
          'reminder': reminder == null ? null : prReminderToWire(reminder),
        };
      },
    ),
    RepoOp(
      name: 'prReminders.set',
      kind: RepoOpKind.mutate,
      minRole: WorkspaceRole.guest,
      requiredArgs: ['workspace_id', 'owner', 'repo', 'pr_number', 'remind_at'],
      handler: (ctx) async {
        final t = await target(ctx);
        final raw = ctx.args['remind_at'];
        final remindAt = raw is String ? DateTime.tryParse(raw) : null;
        final now = clock();
        if (remindAt == null) {
          throw const ValidationException('remind_at must be an ISO-8601 time');
        }
        if (!remindAt.isAfter(now)) {
          throw const ValidationException('remind_at must be in the future');
        }
        if (remindAt.isAfter(now.add(maxPrReminderLead))) {
          throw const ValidationException('remind_at is too far ahead');
        }
        final title = ctx.args['pr_title'];
        final titleText = title is String ? title.trim() : '';
        final reminder = await store.upsert(
          PrReminder(
            id: uuid.v4(),
            workspaceId: ctx.workspaceId!,
            userId: ctx.userId,
            forge: t.forge,
            repoFullName: t.repoFullName,
            prNumber: t.prNumber,
            prTitle: titleText.length > maxPrReminderTitleLength
                ? titleText.substring(0, maxPrReminderTitleLength)
                : titleText,
            remindAt: remindAt,
            createdAt: now,
          ),
        );
        return {'reminder': prReminderToWire(reminder)};
      },
    ),
    RepoOp(
      name: 'prReminders.cancel',
      kind: RepoOpKind.mutate,
      minRole: WorkspaceRole.guest,
      requiredArgs: ['workspace_id', 'owner', 'repo', 'pr_number'],
      handler: (ctx) async {
        final t = await target(ctx);
        final cancelled = await store.delete(
          workspaceId: ctx.workspaceId!,
          userId: ctx.userId,
          forge: t.forge,
          repoFullName: t.repoFullName,
          prNumber: t.prNumber,
        );
        return {'cancelled': cancelled};
      },
    ),
  ];
}

/// One reminder on the wire. `user_id` is always the caller's own.
Map<String, dynamic> prReminderToWire(PrReminder r) => {
  'id': r.id,
  'workspace_id': r.workspaceId,
  'user_id': r.userId,
  'forge': r.forge.wire,
  'repo_full_name': r.repoFullName,
  'pr_number': r.prNumber,
  'pr_title': r.prTitle,
  'remind_at': r.remindAt.toUtc().toIso8601String(),
  'created_at': r.createdAt.toUtc().toIso8601String(),
};
