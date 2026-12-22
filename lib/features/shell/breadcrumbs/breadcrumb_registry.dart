import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/calendar/presentation/providers/calendar_ui_providers.dart';
import 'package:control_center/features/documents/presentation/widgets/document_favorite_button.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/documents/providers/document_trail_provider.dart';
import 'package:control_center/features/meetings/providers/meeting_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_status_badge.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_status_palette.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_breadcrumb_menu_region.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_status_badge.dart';
import 'package:control_center/features/pr_review/providers/pr_ref_route.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/settings/settings_nav.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/pr_title_text.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Builds the breadcrumb trail for a single route. Runs inside the title bar
/// widget's build, so ref/context/l10n are all live — builders may watch async
/// providers and use context.go for link targets.
typedef BreadcrumbBuilder =
    List<CcBreadcrumbItem> Function(
      WidgetRef ref,
      BuildContext context,
      GoRouterState state,
      AppLocalizations l10n,
    );

/// Route `fullPath` pattern → builder. Patterns mirror go_router's
/// `GoRouterState.fullPath` (with `:param` placeholders, not concrete values).
/// A missing entry means the title bar shows no breadcrumb for that route.
final Map<String, BreadcrumbBuilder> breadcrumbRegistry = {
  inboxRoute(workspaceIdParam): _inboxCrumbs,
  pullRequestsRoute(workspaceIdParam): _pullRequestsListCrumbs,
  pullRequestDetailRoutePattern: _pullRequestDetailCrumbs,
  documentsRoute(workspaceIdParam): _documentsCrumbs,
  documentsListRoute(workspaceIdParam, DocumentListFilter.mine):
      _documentsCrumbs,
  documentsListRoute(workspaceIdParam, DocumentListFilter.shared):
      _documentsCrumbs,
  documentsListRoute(workspaceIdParam, DocumentListFilter.trash):
      _documentsTrashCrumbs,
  '${documentsRoute(workspaceIdParam)}/:documentId': _documentDetailCrumbs,
  spacesRoute(workspaceIdParam): _spacesCrumbs,
  '${spacesRoute(workspaceIdParam)}/:spaceId': _spacesCrumbs,
  ticketsRoute(workspaceIdParam): _ticketsCrumbs,
  '${ticketsRoute(workspaceIdParam)}/:ticketId': _ticketDetailCrumbs,
  projectOverviewRoute(workspaceIdParam, ':projectId'): _projectOverviewCrumbs,
  pipelinesRoute(workspaceIdParam): _pipelinesCrumbs,
  runPipelineRoute(workspaceIdParam): _runPipelineCrumbs,
  '${pipelinesRoute(workspaceIdParam)}/:runId': _pipelineRunDetailCrumbs,
  newsfeedRoute(workspaceIdParam): _newsfeedHomeCrumbs,
  '${newsfeedRoute(workspaceIdParam)}/article/:articleId':
      _newsfeedArticleCrumbs,
  meetingsRoute(workspaceIdParam): _meetingsCrumbs,
  '${meetingsRoute(workspaceIdParam)}/record': _meetingRecordCrumbs,
  '${meetingsRoute(workspaceIdParam)}/:meetingId': _meetingDetailCrumbs,
  calendarRoute(workspaceIdParam): _calendarCrumbs,
  '${calendarRoute(workspaceIdParam)}/:eventId': _calendarEventDetailCrumbs,
  memoryRoute(workspaceIdParam): _memoryCrumbs,
  apiKeysRoute(workspaceIdParam): _apiKeysCrumbs,
  observabilityRoute(workspaceIdParam): _observabilityCrumbs,
  codeExecutionsRoute(workspaceIdParam): _codeExecutionsCrumbs,
  codeExecutionRoute(workspaceIdParam, codeExecutionIdParam):
      _codeExecutionsCrumbs,
  runsRoute(workspaceIdParam): _runsCrumbs,
  runRoute(workspaceIdParam, runIdParam): _runsCrumbs,
  // Settings breadcrumbs are DERIVED from `kSettingsNav`, so a page cannot
  // move between scopes and leave a stale trail. Each is three deep —
  // Settings › <scope> › <page> — which is what makes the scope legible from
  // the crumb alone, not just from the sidebar you may have navigated away
  // from. Pipelines keeps a bespoke builder: a foreign feature that merely
  // lives under `/settings` and has a child route.
  for (final group in kSettingsNav)
    for (final entry in group.items)
      if (entry.id != 'workspace.pipelines')
        entry.route(workspaceIdParam): _settingsCrumbsFor(group, entry),
  for (final group in kSettingsNav)
    for (final entry in group.items)
      for (final detail in entry.detailRoutes)
        detail(workspaceIdParam): _settingsCrumbsFor(group, entry),
  settingsPipelinesRoute(workspaceIdParam): _settingsPipelinesCrumbs,
  '${settingsPipelinesRoute(workspaceIdParam)}/:pipelineId':
      _pipelineEditorCrumbs,
  userProfileRoute(workspaceIdParam, ':login'): _userProfileCrumbs,
  teamProfileRoute(workspaceIdParam, ':organization', ':slug'):
      _teamProfileCrumbs,
  workspaceListRoute: _manageWorkspacesCrumbs,
};

List<CcBreadcrumbItem> _inboxCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.inboxTitle))];

List<CcBreadcrumbItem> _spacesCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final w = state.pathParameters['workspaceId']!;
  // The URL is the source of truth for the open space.
  final selectedId = state.pathParameters['spaceId'];
  if (selectedId == null) {
    return [
      CcBreadcrumbItem(current: true, child: Text(l10n.navConversations)),
    ];
  }
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  final spaces = workspaceId != null
      ? ref.watch(workspaceSpacesProvider(workspaceId)).value ?? const []
      : ref.watch(spacesProvider).value ?? const [];
  final space = spaces.where((c) => c.id == selectedId).firstOrNull;
  if (space == null) {
    return [
      CcBreadcrumbItem(current: true, child: Text(l10n.navConversations)),
    ];
  }
  final label = space.name.isNotEmpty ? space.name : l10n.spaceLabel;
  return [
    CcBreadcrumbItem(
      onPress: () => context.go(spacesRoute(w)),
      child: Text(l10n.navConversations),
    ),
    CcBreadcrumbItem(current: true, child: Text(label)),
  ];
}

List<CcBreadcrumbItem> _newsfeedHomeCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.newsfeedLabel))];

List<CcBreadcrumbItem> _newsfeedArticleCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(newsfeedRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.newsfeedLabel),
  );
  final id = state.pathParameters['articleId'] ?? '';
  if (id.isEmpty) {
    return [
      base,
      CcBreadcrumbItem(current: true, child: Text(l10n.newsfeedLabel)),
    ];
  }
  final articleAsync = ref.watch(articleByIdProvider(id));
  return articleAsync.maybeWhen(
    data: (article) {
      final title = (article != null && article.title.isNotEmpty)
          ? article.title
          : l10n.newsfeedLabel;
      return [base, CcBreadcrumbItem(current: true, child: Text(title))];
    },
    orElse: () => [
      base,
      CcBreadcrumbItem(current: true, child: Text(l10n.newsfeedLabel)),
    ],
  );
}

List<CcBreadcrumbItem> _meetingsCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.navMeetings))];

List<CcBreadcrumbItem> _meetingRecordCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [
  CcBreadcrumbItem(
    onPress: () =>
        context.go(meetingsRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.navMeetings),
  ),
  CcBreadcrumbItem(current: true, child: Text(l10n.meetingsRecordingCrumb)),
];

List<CcBreadcrumbItem> _meetingDetailCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final meetingId = state.pathParameters['meetingId'] ?? '';
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(meetingsRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.navMeetings),
  );
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (meetingId.isEmpty || workspaceId == null) {
    return [base, const CcBreadcrumbItem(current: true, child: Text('…'))];
  }
  final meetingAsync = ref.watch(
    meetingDetailProvider((workspaceId: workspaceId, meetingId: meetingId)),
  );
  return meetingAsync.maybeWhen(
    data: (meeting) {
      final title = (meeting != null && meeting.title.isNotEmpty)
          ? meeting.title
          : l10n.navMeetings;
      return [base, CcBreadcrumbItem(current: true, child: Text(title))];
    },
    orElse: () => [
      base,
      const CcBreadcrumbItem(current: true, child: Text('…')),
    ],
  );
}

List<CcBreadcrumbItem> _calendarCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.navCalendar))];

List<CcBreadcrumbItem> _calendarEventDetailCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final eventId = state.pathParameters['eventId'] ?? '';
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(calendarRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.navCalendar),
  );
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (eventId.isEmpty || workspaceId == null) {
    return [
      base,
      CcBreadcrumbItem(current: true, child: Text(l10n.calendarEventLabel)),
    ];
  }
  final eventAsync = ref.watch(
    calendarEventByIdProvider((workspaceId: workspaceId, eventId: eventId)),
  );
  return eventAsync.maybeWhen(
    data: (event) {
      final title = (event != null && event.title.isNotEmpty)
          ? event.title
          : l10n.calendarEventLabel;
      return [base, CcBreadcrumbItem(current: true, child: Text(title))];
    },
    orElse: () => [
      base,
      CcBreadcrumbItem(current: true, child: Text(l10n.calendarEventLabel)),
    ],
  );
}

List<CcBreadcrumbItem> _memoryCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [
  _settingsRoot(context, state, l10n),
  CcBreadcrumbItem(current: true, child: Text(l10n.navMemory)),
];

List<CcBreadcrumbItem> _apiKeysCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.apiKeys))];

List<CcBreadcrumbItem> _observabilityCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.navObservability))];

/// Observability › Code executions, and › Record on an open record. The
/// record crumb is a fixed word: its id is a machine value, not a title.
List<CcBreadcrumbItem> _codeExecutionsCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final workspaceId = state.pathParameters['workspaceId']!;
  final record = state.pathParameters['executionId'] != null;
  return [
    CcBreadcrumbItem(
      onPress: () => context.go(observabilityRoute(workspaceId)),
      child: Text(l10n.navObservability),
    ),
    CcBreadcrumbItem(
      current: !record,
      onPress: record
          ? () => context.go(codeExecutionsRoute(workspaceId))
          : null,
      child: Text(l10n.codeExecutionsTitle),
    ),
    if (record)
      CcBreadcrumbItem(current: true, child: Text(l10n.codeExecutionRecord)),
  ];
}

/// Observability › Runs, and › Run on an open run.
List<CcBreadcrumbItem> _runsCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final workspaceId = state.pathParameters['workspaceId']!;
  final record = state.pathParameters['runId'] != null;
  return [
    CcBreadcrumbItem(
      onPress: () => context.go(observabilityRoute(workspaceId)),
      child: Text(l10n.navObservability),
    ),
    CcBreadcrumbItem(
      current: !record,
      onPress: record ? () => context.go(runsRoute(workspaceId)) : null,
      child: Text(l10n.runsPageTitle),
    ),
    if (record)
      CcBreadcrumbItem(current: true, child: Text(l10n.runDetailRecord)),
  ];
}

List<CcBreadcrumbItem> _manageWorkspacesCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.manageWorkspaces))];

List<CcBreadcrumbItem> _ticketsCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.navTickets))];

List<CcBreadcrumbItem> _ticketDetailCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final ticketId = state.pathParameters['ticketId'] ?? '';
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(ticketsRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.navTickets),
  );
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (ticketId.isEmpty || workspaceId == null) {
    return [base, const CcBreadcrumbItem(current: true, child: Text('…'))];
  }
  final ticketAsync = ref.watch(
    ticketByIdProvider((workspaceId: workspaceId, ticketId: ticketId)),
  );
  return ticketAsync.maybeWhen(
    data: (ticket) => [
      base,
      CcBreadcrumbItem(current: true, child: Text(ticket?.title ?? '…')),
    ],
    orElse: () => [
      base,
      const CcBreadcrumbItem(current: true, child: Text('…')),
    ],
  );
}

List<CcBreadcrumbItem> _projectOverviewCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final projectId = state.pathParameters['projectId'] ?? '';
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(ticketsRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.navTickets),
  );
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (projectId.isEmpty || workspaceId == null) {
    return [base, const CcBreadcrumbItem(current: true, child: Text('…'))];
  }
  final project = ref.watch(
    projectByIdProvider((workspaceId: workspaceId, projectId: projectId)),
  );
  return [
    base,
    CcBreadcrumbItem(current: true, child: Text(project?.name ?? '…')),
  ];
}

List<CcBreadcrumbItem> _pipelinesCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.pipelinesScreenTitle))];

List<CcBreadcrumbItem> _runPipelineCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [
  CcBreadcrumbItem(
    onPress: () =>
        context.go(pipelinesRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.pipelinesScreenTitle),
  ),
  CcBreadcrumbItem(current: true, child: Text(l10n.pipelinesRunPipeline)),
];

List<CcBreadcrumbItem> _pipelineRunDetailCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final runId = state.pathParameters['runId'] ?? '';
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(pipelinesRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.pipelinesScreenTitle),
  );
  if (runId.isEmpty) {
    return [base];
  }
  // PipelineRun carries no display name of its own — only id, pipelineId and
  // workspaceId. The human-readable label lives on the matching
  // PipelineDefinition (keyed by pipelineId), so we first load the run, then
  // its workspace's pipelines, falling back to the pipelineId while pending.
  final run = ref.watch(pipelineRunProvider(runId)).value;
  if (run == null) {
    return [base, const CcBreadcrumbItem(current: true, child: Text('…'))];
  }
  final definition = ref
      .watch(pipelinesProvider(run.workspaceId))
      .value
      ?.where((t) => t.pipelineId == run.pipelineId)
      .firstOrNull;
  final label = definition?.name ?? run.pipelineId;
  return [
    base,
    CcBreadcrumbItem(
      current: true,
      // The run page has no title header of its own, so this segment carries
      // both identities: what ran and how it ended. The label flexes so it
      // ellipsizes rather than pushing the status pill off the bar.
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 8),
          PipelineStatusBadge.forRun(status: run.status),
        ],
      ),
    ),
  ];
}

List<CcBreadcrumbItem> _documentsCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [CcBreadcrumbItem(current: true, child: Text(l10n.documents))];

List<CcBreadcrumbItem> _documentsTrashCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [
  CcBreadcrumbItem(
    onPress: () =>
        context.go(documentsRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.documents),
  ),
  CcBreadcrumbItem(current: true, child: Text(l10n.documentsRecentlyDeleted)),
];

List<CcBreadcrumbItem> _documentDetailCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final documentId = state.pathParameters['documentId'] ?? '';
  final base = CcBreadcrumbItem(
    onPress: () =>
        context.go(documentsRoute(state.pathParameters['workspaceId']!)),
    child: Text(l10n.documents),
  );
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (documentId.isEmpty || workspaceId == null) {
    return [base, const CcBreadcrumbItem(current: true, child: Text('…'))];
  }
  final routeWorkspaceId = state.pathParameters['workspaceId'] ?? workspaceId;
  final docRef = (workspaceId: routeWorkspaceId, documentId: documentId);
  final detailAsync = ref.watch(documentDetailProvider(docRef));
  final ancestors = ref.watch(documentAncestorsProvider(docRef));
  return detailAsync.maybeWhen(
    data: (watch) {
      final doc = watch.detail?.document;
      final title = (doc != null && doc.title.isNotEmpty)
          ? doc.title
          : l10n.documentsUntitled;
      // The bar has room for the two nearest parents; a deeper nesting folds
      // the rest into one inert segment.
      const shown = 2;
      final nearest = ancestors.length > shown
          ? ancestors.sublist(ancestors.length - shown)
          : ancestors;
      return [
        base,
        if (ancestors.length > shown) const CcBreadcrumbItem(child: Text('…')),
        for (final parent in nearest)
          CcBreadcrumbItem(
            onPress: () =>
                context.go(documentDetailRoute(routeWorkspaceId, parent.id)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 160),
              child: Text(
                parent.title.isNotEmpty ? parent.title : l10n.documentsUntitled,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        CcBreadcrumbItem(
          current: true,
          // The document page has no trail of its own, so its icon and
          // favorite star ride on this segment. Both come from the live
          // detail stream, so an icon picked here or elsewhere shows at once.
          // The title flexes so it ellipsizes rather than pushing the star
          // off the bar.
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (doc != null) ...[
                DocumentIconBadge(icon: doc.icon, kind: doc.kind, size: 14),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (doc != null) ...[
                const SizedBox(width: 4),
                DocumentFavoriteButton(
                  workspaceId: routeWorkspaceId,
                  documentId: doc.id,
                  favorited: watch.detail?.prefs?.favorited ?? false,
                ),
              ],
            ],
          ),
        ),
      ];
    },
    orElse: () => [
      base,
      const CcBreadcrumbItem(current: true, child: Text('…')),
    ],
  );
}

List<CcBreadcrumbItem> _pullRequestsListCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final workspaceId = state.pathParameters['workspaceId']!;
  final repo = state.uri.queryParameters['repo'];
  if (repo == null || repo.isEmpty) {
    return [CcBreadcrumbItem(current: true, child: Text(l10n.pullRequests))];
  }
  return [
    CcBreadcrumbItem(
      onPress: () => context.go(pullRequestsRoute(workspaceId)),
      child: Text(l10n.pullRequests),
    ),
    CcBreadcrumbItem(current: true, child: Text(repo)),
  ];
}

List<CcBreadcrumbItem> _pullRequestDetailCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final workspaceId = state.pathParameters['workspaceId']!;
  final raw = state.pathParameters['prNumber'] ?? '';
  final prRef = prRefFromRouteState(state);
  final owner = state.pathParameters['owner'] ?? '';
  final repo = state.pathParameters['repo'] ?? '';
  final repoFullName = (owner.isNotEmpty && repo.isNotEmpty)
      ? '$owner/$repo'
      : null;
  final listCrumb = CcBreadcrumbItem(
    onPress: () => context.go(pullRequestsRoute(workspaceId)),
    child: Text(l10n.pullRequests),
  );
  final repoCrumb = repoFullName == null
      ? null
      : CcBreadcrumbItem(
          onPress: () =>
              context.go(pullRequestsRoute(workspaceId, repo: repoFullName)),
          child: Text(repoFullName),
        );
  List<CcBreadcrumbItem> trail(CcBreadcrumbItem current) => [
    listCrumb,
    ?repoCrumb,
    current,
  ];
  if (prRef == null) {
    return trail(CcBreadcrumbItem(current: true, child: Text('#$raw')));
  }
  final prAsync = ref.watch(prDetailProvider(prRef));
  return prAsync.maybeWhen(
    data: (pr) {
      if (pr == null) {
        return trail(
          CcBreadcrumbItem(current: true, child: Text('#${prRef.number}')),
        );
      }
      final hasDelta = pr.additions > 0 || pr.deletions > 0;
      return trail(
        CcBreadcrumbItem(
          current: true,
          // A right-click anywhere on the segment opens the menu of the "…"
          // button that trails it.
          child: PrBreadcrumbMenuRegion(
            prRef: prRef,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Status (draft/open/closed/merged) as a colour-coded icon only —
                // no badge chrome — leading the segment.
                PrStatusIcon(pr: pr, size: 14),
                const SizedBox(width: 8),
                // The title is the only variable-length part; let it flex so it
                // ellipsizes to fit and never pushes the line counts off the edge.
                // (CcBreadcrumb makes this final segment width-bounded.)
                Flexible(
                  child: PrTitleText(
                    pr.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Diff size (+added −removed), colour-coded, after the title.
                if (hasDelta) ...[
                  const SizedBox(width: 10),
                  Text(
                    '+${pr.additions}',
                    style: const TextStyle(
                      color: ReviewStatusColors.success,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '−${pr.deletions}',
                    style: const TextStyle(
                      color: ReviewStatusColors.failure,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    },
    orElse: () =>
        trail(CcBreadcrumbItem(current: true, child: Text('#${prRef.number}'))),
  );
}

CcBreadcrumbItem _settingsRoot(
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => CcBreadcrumbItem(
  onPress: () =>
      context.go(settingsLandingRoute(state.pathParameters['workspaceId']!)),
  child: Text(l10n.settingsLabel),
);

/// Builds `Settings › <scope> › <page>` for one nav entry.
///
/// Replaces seventeen near-identical hand-written builders. The scope crumb is
/// new: it states who a change on this page affects even when you arrived by
/// deep link and never saw the sidebar grouping. It links back to the scope's
/// first page rather than being inert, so the trail stays navigable.
BreadcrumbBuilder _settingsCrumbsFor(
  SettingsNavGroup group,
  SettingsNavItem entry,
) =>
    (ref, context, state, l10n) => [
      _settingsRoot(context, state, l10n),
      CcBreadcrumbItem(
        onPress: () => context.go(
          group.items.first.route(state.pathParameters['workspaceId']!),
        ),
        child: Text(group.label(l10n)),
      ),
      CcBreadcrumbItem(current: true, child: Text(entry.label(l10n))),
    ];

List<CcBreadcrumbItem> _settingsPipelinesCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) => [
  _settingsRoot(context, state, l10n),
  CcBreadcrumbItem(current: true, child: Text(l10n.pipelinesTitle)),
];

List<CcBreadcrumbItem> _pipelineEditorCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final pipelineId = state.pathParameters['pipelineId'] ?? '';
  final base = [
    _settingsRoot(context, state, l10n),
    CcBreadcrumbItem(
      onPress: () => context.go(
        settingsPipelinesRoute(state.pathParameters['workspaceId']!),
      ),
      child: Text(l10n.pipelinesTitle),
    ),
  ];
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null || pipelineId.isEmpty) {
    return [...base, CcBreadcrumbItem(current: true, child: Text(pipelineId))];
  }
  final pipelinesAsync = ref.watch(pipelinesProvider(workspaceId));
  return pipelinesAsync.maybeWhen(
    data: (pipelines) {
      final pipeline = pipelines
          .where((t) => t.pipelineId == pipelineId)
          .firstOrNull;
      return [
        ...base,
        CcBreadcrumbItem(
          current: true,
          child: Text(pipeline?.name ?? pipelineId),
        ),
      ];
    },
    orElse: () => [
      ...base,
      CcBreadcrumbItem(current: true, child: Text(pipelineId)),
    ],
  );
}

List<CcBreadcrumbItem> _userProfileCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final login = state.pathParameters['login'] ?? '';
  return [
    CcBreadcrumbItem(child: Text(l10n.usersLabel)),
    CcBreadcrumbItem(current: true, child: Text(login)),
  ];
}

List<CcBreadcrumbItem> _teamProfileCrumbs(
  WidgetRef ref,
  BuildContext context,
  GoRouterState state,
  AppLocalizations l10n,
) {
  final organization = state.pathParameters['organization'] ?? '';
  final slug = state.pathParameters['slug'] ?? '';
  return [
    CcBreadcrumbItem(child: Text(l10n.teamsSectionLabel)),
    CcBreadcrumbItem(current: true, child: Text('$organization/$slug')),
  ];
}
