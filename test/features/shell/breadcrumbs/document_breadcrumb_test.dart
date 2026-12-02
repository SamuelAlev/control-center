import 'dart:async';

import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_client_repository.dart'
    show DocumentWatchState;
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/shell/presentation/widgets/title_bar_breadcrumb.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/router/app_router.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/active_workspace.dart';

DocumentWatchState _state(DocumentIcon? icon) {
  final now = DateTime.utc(2026, 12, 1);
  return DocumentWatchState(
    detail: (
      document: Document(
        id: 'doc-1',
        workspaceId: kTestWorkspaceId,
        kind: DocumentKind.canvas,
        title: 'New canvas',
        icon: icon,
        content: '',
        createdByType: 'user',
        createdById: 'user-alice',
        updatedByType: 'user',
        updatedById: 'user-alice',
        createdAt: now,
        updatedAt: now,
      ),
      capabilities: const DocumentCapabilities(canView: true),
      prefs: null,
      children: const <DocumentSummary>[],
    ),
  );
}

void main() {
  testWidgets('document breadcrumb shows the icon and follows live changes', (
    tester,
  ) async {
    final detail = StreamController<DocumentWatchState>();
    addTearDown(detail.close);
    final router = GoRouter(
      initialLocation: documentDetailRoute(kTestWorkspaceId, 'doc-1'),
      routes: [
        GoRoute(
          path: '${documentsRoute(workspaceIdParam)}/:documentId',
          builder: (_, _) => CcTheme(
            data: CcThemeData.light(),
            child: const Scaffold(body: TitleBarBreadcrumb()),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          routerProvider.overrideWithValue(router),
          activeWorkspaceIdOverride(),
          documentDetailProvider.overrideWith((ref, doc) => detail.stream),
          documentsListProvider.overrideWith(
            (ref, q) => Stream.value(const <DocumentSummary>[]),
          ),
        ],
        child: MaterialApp.router(
          localizationsDelegates: [
            ...appLocalizationsDelegates,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          routerConfig: router,
        ),
      ),
    );

    DocumentIconBadge badge() =>
        tester.widget<DocumentIconBadge>(find.byType(DocumentIconBadge));

    detail.add(_state(null));
    await tester.pump();
    await tester.pump();
    expect(find.text('New canvas'), findsOneWidget);
    expect(badge().icon, isNull);
    expect(badge().kind, DocumentKind.canvas);

    detail.add(_state(DocumentIcon(type: 'icon', value: 'keyRound')));
    await tester.pump();
    await tester.pump();
    expect(badge().icon?.value, 'keyRound');
  });
}
