import 'package:cc_domain/cc_domain.dart'
    show RpcErrorCodes, UserDto, WorkspaceMemberDto;
import 'package:cc_domain/core/domain/authz/rebac_client_repository.dart'
    show DocumentGrantsWatchState;
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_client_repository.dart'
    show DocumentWatchState;
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_editor.dart';
import 'package:control_center/features/documents/presentation/editor/document_slash_menu.dart'
    show DocumentEditorViewMode;
import 'package:control_center/features/documents/presentation/widgets/document_card.dart';
import 'package:control_center/features/documents/presentation/widgets/document_card_thumbnail.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_picker.dart';
import 'package:control_center/features/documents/presentation/widgets/document_share_dialog.dart';
import 'package:control_center/features/documents/presentation/widgets/document_share_rows.dart'
    show DocumentGrantListRow;
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/documents/providers/document_trail_provider.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/entity_ref_chips.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_mention_sources.dart';
import 'package:control_center/router/app_router.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/composer.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/mention/sources/document_mention_source.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/active_workspace.dart';
import '../../helpers/test_wrap.dart';

class _RecordingDocumentActions implements DocumentActions {
  final List<(String docId, DocumentRelation rel, RebacSubject subject)>
  grants = [];
  final List<(String docId, DocumentRelation rel, RebacSubject subject)>
  revokes = [];

  @override
  Future<void> grant({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) async {
    grants.add((documentId, relation, subject));
  }

  @override
  Future<void> revoke({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) async {
    revokes.add((documentId, relation, subject));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Document _doc({
  required String id,
  required String title,
  DocumentKind kind = DocumentKind.text,
  DocumentIcon? icon,
  String content = '',
}) {
  final now = DateTime.utc(2026, 12, 1);
  return Document(
    id: id,
    workspaceId: kTestWorkspaceId,
    kind: kind,
    title: title,
    icon: icon,
    content: content,
    createdByType: 'user',
    createdById: 'user-alice',
    updatedByType: 'user',
    updatedById: 'user-alice',
    createdAt: now,
    updatedAt: now,
  );
}

DocumentSummary _summary(
  Document doc, {
  bool pinned = false,
  bool isShared = false,
  String excerpt = '',
}) => DocumentSummary(
  document: doc,
  capabilities: const DocumentCapabilities(
    canView: true,
    canEdit: true,
    canShare: true,
    canDelete: true,
  ),
  prefs: DocumentUserPrefs(
    documentId: doc.id,
    workspaceId: kTestWorkspaceId,
    userId: 'user-alice',
    pinned: pinned,
  ),
  isShared: isShared,
  excerpt: excerpt,
);

Finder _byCcTooltip(String message) =>
    find.byWidgetPredicate((w) => w is CcTooltip && w.message == message);

void main() {
  testWidgets(
    'DocumentsHubScreen renders tabs, pinned, text/canvas rows, overflow',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1100, 760));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final items = [
        _summary(
          _doc(id: 'd1', title: 'Architecture Spec', kind: DocumentKind.text),
          pinned: true,
          excerpt: '# Goals\n- **Fast** boot',
        ),
        _summary(
          _doc(
            id: 'd2',
            title: 'System Diagram',
            kind: DocumentKind.canvas,
            icon: DocumentIcon(type: 'emoji', value: '📐'),
          ),
          isShared: true,
        ),
      ];

      // The production route table: every list is its own location.
      final router = historyTestRouter(
        initialLocation: documentsRoute(kTestWorkspaceId),
        routes: documentsHubRoutes(),
      );
      addTearDown(router.dispose);
      String location() => router.routerDelegate.currentConfiguration.uri.path;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride(),
            documentsListProvider.overrideWith((ref, q) {
              if (q.filter == DocumentListFilter.trash) {
                return Stream.value(const <DocumentSummary>[]);
              }
              if (q.search.isNotEmpty) {
                return Stream.value(
                  items
                      .where(
                        (i) => i.document.title.toLowerCase().contains(
                          q.search.toLowerCase(),
                        ),
                      )
                      .toList(),
                );
              }
              return Stream.value(items);
            }),
          ],
          child: testRouterWrap(router),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Documents'), findsOneWidget);
      expect(find.text('Recent'), findsOneWidget);
      expect(find.text('My documents'), findsOneWidget);
      expect(find.text('Shared with me'), findsOneWidget);
      expect(find.text('Pinned'), findsOneWidget);
      expect(find.text('Architecture Spec'), findsOneWidget);
      expect(find.text('System Diagram'), findsOneWidget);

      // Search filters rows live
      await tester.enterText(find.byType(CcTextField), 'Diagram');
      await tester.pumpAndSettle();
      expect(find.text('Architecture Spec'), findsNothing);
      expect(find.text('System Diagram'), findsOneWidget);

      // A search that finds nothing is not an empty trash, so clear it first.
      await tester.enterText(find.byType(CcTextField), '');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      // Each tab is a location.
      await tester.tap(find.text('My documents'));
      await tester.pumpAndSettle();
      expect(
        location(),
        documentsListRoute(kTestWorkspaceId, DocumentListFilter.mine),
      );
      await tester.tap(find.text('Shared with me'));
      await tester.pumpAndSettle();
      expect(
        location(),
        documentsListRoute(kTestWorkspaceId, DocumentListFilter.shared),
      );

      // The pinned text document shows the opening of its body; the canvas,
      // with no stored picture yet, shows none.
      expect(find.textContaining('Goals', findRichText: true), findsOneWidget);
      expect(find.byType(DocumentCard), findsNWidgets(2));

      // A card's own menu acts on that document.
      await tester.tap(
        find.descendant(
          of: find.widgetWithText(DocumentCard, 'Architecture Spec'),
          matching: _byCcTooltip('More'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Unpin from Documents'), findsOneWidget);
      expect(find.text('Duplicate'), findsOneWidget);
      expect(find.text('Copy link'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      await tester.tapAt(const Offset(4, 4));
      await tester.pumpAndSettle();

      // Overflow -> View recently deleted documents
      await tester.tap(_byCcTooltip('More').first);
      await tester.pumpAndSettle();
      expect(find.text('View recently deleted documents'), findsOneWidget);
      await tester.tap(find.text('View recently deleted documents'));
      await tester.pumpAndSettle();
      expect(
        location(),
        documentsListRoute(kTestWorkspaceId, DocumentListFilter.trash),
      );
      expect(find.text('Recently deleted'), findsOneWidget);
      expect(find.text('No recently deleted documents'), findsOneWidget);

      // Its back button returns to the tab it was opened from, and the mouse's
      // back button steps through the tabs.
      await tester.tap(_byCcTooltip('Documents'));
      await tester.pumpAndSettle();
      expect(
        location(),
        documentsListRoute(kTestWorkspaceId, DocumentListFilter.shared),
      );
      await pressMouseHistoryButton(tester);
      expect(
        location(),
        documentsListRoute(kTestWorkspaceId, DocumentListFilter.mine),
      );
      await pressMouseHistoryButton(tester);
      expect(location(), documentsRoute(kTestWorkspaceId));
    },
  );

  test('documentExcerptLines drops Markdown marks and syntax-only lines', () {
    expect(
      documentExcerptLines(
        '## Plan\n> quoted `code`\n- [x] done\n* [link](https://x.test) **bold**\n'
        '```dart\n---\n![shot](blob:sha256:ab)\nplain *text*',
      ),
      [
        (text: 'Plan', heading: true),
        (text: 'quoted code', heading: false),
        (text: '• done', heading: false),
        (text: '• link bold', heading: false),
        (text: 'plain text', heading: false),
      ],
    );
    expect(documentExcerptLines(''), isEmpty);
  });

  testWidgets(
    'DocumentIconPicker switches Icons/Emojis tabs, searches, selects',
    (tester) async {
      DocumentIcon? picked;
      await tester.pumpWidget(
        testWrap(
          Center(
            child: DocumentIconPicker(
              current: DocumentIcon(type: 'icon', value: 'fileText'),
              onSelected: (icon) => picked = icon,
              onRecolored: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Icons'), findsOneWidget);
      expect(find.text('Emojis'), findsOneWidget);

      await tester.enterText(find.byType(CcTextField), 'Security');
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(AppIcons.shield));
      expect(picked?.type, 'icon');
      expect(picked?.value, 'shield');

      await tester.tap(find.text('Emojis'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('🚀'));
      expect(picked, DocumentIcon(type: 'emoji', value: '🚀'));
    },
  );

  testWidgets(
    'DocumentShareDialog shows direct + inherited grants and toggles workspace access',
    (tester) async {
      final recorder = _RecordingDocumentActions();
      final doc = _doc(id: 'd1', title: 'Roadmap');
      final now = DateTime.utc(2026, 12, 1);
      final grantsState = DocumentGrantsWatchState(
        grants: [
          DocumentGrantView(
            tuple: RebacTuple(
              workspaceId: kTestWorkspaceId,
              object: RebacObject.document('d1'),
              relation: 'owner',
              subject: RebacSubject.user('user-alice'),
              createdAt: now,
            ),
          ),
          DocumentGrantView(
            tuple: RebacTuple(
              workspaceId: kTestWorkspaceId,
              object: RebacObject.document('d1'),
              relation: 'viewer',
              subject: RebacSubject.user('user-carol'),
              createdAt: now,
            ),
          ),
          DocumentGrantView(
            tuple: RebacTuple(
              workspaceId: kTestWorkspaceId,
              object: RebacObject.document('d1'),
              relation: 'editor',
              subject: RebacSubject.user('user-bob'),
              createdAt: now,
            ),
            inherited: true,
            sourceDocumentId: 'parent-1',
            sourceDocumentTitle: 'Product Spec',
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdOverride(),
            documentActionsProvider.overrideWith((ref, _) => recorder),
            documentGrantsProvider.overrideWith(
              (ref, _) => Stream.value(grantsState),
            ),
            usersByIdProvider.overrideWith(
              (ref) => Stream.value(const <String, UserDto>{}),
            ),
            workspaceMembersProvider.overrideWith(
              (ref, _) => Stream.value(const <WorkspaceMemberDto>[]),
            ),
          ],
          child: testWrap(
            DocumentShareDialog(
              document: doc,
              canShare: true,
              onCopyLink: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Share "Roadmap"'), findsOneWidget);
      expect(find.text('Inherited from Product Spec'), findsOneWidget);

      // Only non-sole direct grant (Carol) gets a revoke button; sole owner
      // (Alice) and inherited grant (Bob) do not.
      final revokeBtn = find.descendant(
        of: find.byType(DocumentGrantListRow),
        matching: find.byType(CcIconButton),
      );
      expect(revokeBtn, findsOneWidget);

      await tester.tap(find.byType(CcSwitch));
      await tester.pumpAndSettle();
      expect(recorder.grants.length, 1);
      expect(
        recorder.grants.single.$3,
        RebacSubject.workspaceMembers(kTestWorkspaceId),
      );

      await tester.tap(revokeBtn);
      await tester.pumpAndSettle();
      expect(recorder.revokes.length, 1);
      expect(recorder.revokes.single.$3, RebacSubject.user('user-carol'));
    },
  );

  testWidgets(
    'EntityRefChips renders text & canvas document chips cleanly in RTL',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [activeWorkspaceIdOverride()],
          child: testWrap(
            Column(
              children: [
                const EntityRefChips(
                  refs: [
                    EntityRef(
                      type: EntityRefType.document,
                      id: 'd1',
                      label: 'Design RFC',
                      documentKind: 'text',
                    ),
                    EntityRef(
                      type: EntityRefType.document,
                      id: 'd2',
                      label: 'Topology Canvas',
                      documentKind: 'canvas',
                    ),
                  ],
                ),
                SizedBox(
                  width: 240,
                  height: 210,
                  child: DocumentCard(
                    summary: DocumentSummary(
                      document: _rtlSampleDoc(),
                      capabilities: const DocumentCapabilities(canView: true),
                      excerpt: '# Heading\nBody line',
                    ),
                    workspaceId: kTestWorkspaceId,
                    onOpen: _noop,
                    menuItems: const [],
                  ),
                ),
              ],
            ),
            textDirection: TextDirection.rtl,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Design RFC'), findsOneWidget);
      expect(find.text('Topology Canvas'), findsOneWidget);
      expect(find.text('RTL Spec'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'DocumentMarkdownEditor opens slash menu and toggles Split preview',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1100, 760));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final saved = <(String, String?, bool)>[];
      await tester.pumpWidget(
        testWrap(
          DocumentMarkdownEditor(
            workspaceId: kTestWorkspaceId,
            documentId: 'doc-1',
            initialContent: '',
            currentRevisionId: 'rev-1',
            canEdit: true,
            onSaveContent: (c, baseRev, {required newRevision}) async {
              saved.add((c, baseRev, newRevision));
              return 'rev-${saved.length + 1}';
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(CcTextField), '/');
      await tester.pumpAndSettle();
      expect(find.text('Heading 1'), findsOneWidget);

      await tester.tap(find.text('Heading 1'));
      await tester.pumpAndSettle();
      expect(find.text('# '), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(CcSegmentedToggle<DocumentEditorViewMode>),
          matching: find.byIcon(AppIcons.columns),
        ),
      );
      await tester.pumpAndSettle();
      // Wait for debounce autosave to fire so no pending timer remains.
      await tester.pump(const Duration(milliseconds: 700));
      // Each save is based on the revision the one before it returned.
      expect(saved, [('/', 'rev-1', false), ('# ', 'rev-2', false)]);
      expect(tester.takeException(), isNull);
    },
  );

  group('DocumentMarkdownEditor when the document changed elsewhere', () {
    late List<(String, String?, bool)> saves;

    Widget editor(String revId, String content) => testWrap(
      DocumentMarkdownEditor(
        workspaceId: kTestWorkspaceId,
        documentId: 'doc-rev',
        initialContent: content,
        currentRevisionId: revId,
        canEdit: true,
        onSaveContent: (body, baseRev, {required newRevision}) async {
          saves.add((body, baseRev, newRevision));
          if (baseRev == 'rev-1') {
            // The head moved to rev-2 under this editor.
            throw RemoteRpcException(RpcErrorCodes.conflict, 'changed');
          }
          return 'rev-3';
        },
      ),
    );

    Future<void> conflict(WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(1000, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      saves = [];
      await tester.pumpWidget(editor('rev-1', 'initial'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(CcTextField), 'local edit');
      await tester.pump();
      // Someone else's save arrives while this editor holds unsaved text:
      // the text is not replaced.
      await tester.pumpWidget(editor('rev-2', 'remote edit'));
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pump();
      expect(saves, [('local edit', 'rev-1', false)]);
      expect(find.text('local edit'), findsOneWidget);
      expect(find.text('Keep my version'), findsOneWidget);
      expect(find.text('Load latest version'), findsOneWidget);
    }

    testWidgets('nothing more is saved until the person picks a side', (
      tester,
    ) async {
      await conflict(tester);
      await tester.enterText(find.byType(CcTextField), 'local edit, more');
      await tester.pump(const Duration(seconds: 2));
      expect(saves, hasLength(1));
    });

    testWidgets('keeping mine saves over the head as a revision of its own', (
      tester,
    ) async {
      await conflict(tester);
      await tester.tap(find.text('Keep my version'));
      await tester.pumpAndSettle();
      expect(saves.last, ('local edit', null, true));
      expect(find.text('Keep my version'), findsNothing);
      // Typing saves again, on the revision the overwrite returned.
      await tester.enterText(find.byType(CcTextField), 'local edit!');
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pump();
      expect(saves.last, ('local edit!', 'rev-3', false));
    });

    testWidgets('loading the latest drops the edits and saves nothing', (
      tester,
    ) async {
      await conflict(tester);
      await tester.tap(find.text('Load latest version'));
      await tester.pumpAndSettle();
      expect(find.text('remote edit'), findsOneWidget);
      expect(find.text('Keep my version'), findsNothing);
      expect(saves, hasLength(1));
      // The next edit is based on the revision that was loaded.
      await tester.enterText(find.byType(CcTextField), 'remote edit, mine');
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pump();
      expect(saves.last, ('remote edit, mine', 'rev-2', false));
    });

    testWidgets('leaving with unresolved edits still saves them', (
      tester,
    ) async {
      await conflict(tester);
      await tester.pumpWidget(testWrap(const SizedBox()));
      await tester.pumpAndSettle();
      // Nobody is left to ask, so the text goes in as its own revision
      // instead of being lost.
      expect(saves.last, ('local edit', null, true));
    });
  });

  testWidgets('DocumentMarkdownEditor saves what is still unsaved when it is '
      'taken down, and shows a clean remote frame', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1000, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final saves = <(String, String?)>[];
    Widget editor(String revId, String content) => testWrap(
      DocumentMarkdownEditor(
        workspaceId: kTestWorkspaceId,
        documentId: 'doc-x',
        initialContent: content,
        currentRevisionId: revId,
        canEdit: true,
        onSaveContent: (body, baseRev, {required newRevision}) async {
          saves.add((body, baseRev));
          return 'rev-next';
        },
      ),
    );
    await tester.pumpWidget(editor('rev-1', 'one'));
    await tester.pumpAndSettle();
    // Clean editor: a newer frame replaces the text and saves nothing.
    await tester.pumpWidget(editor('rev-2', 'two'));
    await tester.pumpAndSettle();
    expect(find.text('two'), findsOneWidget);
    expect(saves, isEmpty);

    await tester.enterText(find.byType(CcTextField), 'two, typed');
    await tester.pump(const Duration(milliseconds: 100));
    // Gone before the debounce fired.
    await tester.pumpWidget(testWrap(const SizedBox()));
    await tester.pumpAndSettle();
    expect(saves, [('two, typed', 'rev-2')]);
  });

  test(
    'documentAncestorsProvider lists visible parents, outermost first',
    () async {
      final root = _doc(id: 'root', title: 'Handbook');
      final mid = _doc(
        id: 'mid',
        title: 'Engineering',
      ).copyWith(parentId: 'root');
      final leaf = _doc(id: 'leaf', title: 'On-call').copyWith(parentId: 'mid');
      // A parent the caller cannot see is absent from their list.
      final orphan = _doc(
        id: 'orphan',
        title: 'Notes',
      ).copyWith(parentId: 'hidden');
      final byId = {'leaf': leaf, 'orphan': orphan, 'root': root};

      final container = ProviderContainer(
        overrides: [
          documentsListProvider.overrideWith(
            (ref, q) =>
                Stream.value([_summary(root), _summary(mid), _summary(leaf)]),
          ),
          documentDetailProvider.overrideWith(
            (ref, doc) => Stream.value(
              DocumentWatchState(
                detail: (
                  document: byId[doc.documentId]!,
                  capabilities: const DocumentCapabilities(canView: true),
                  prefs: null,
                  children: const <DocumentSummary>[],
                ),
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      Future<List<String>> trail(String documentId) async {
        final ref = (workspaceId: kTestWorkspaceId, documentId: documentId);
        final sub = container.listen(documentAncestorsProvider(ref), (_, _) {});
        addTearDown(sub.close);
        await container.read(documentDetailProvider(ref).future);
        await container.read(
          documentsListProvider((
            workspaceId: kTestWorkspaceId,
            filter: DocumentListFilter.recent,
            search: '',
          )).future,
        );
        return [for (final d in sub.read()) d.title];
      }

      expect(await trail('leaf'), ['Handbook', 'Engineering']);
      expect(await trail('root'), isEmpty);
      expect(await trail('orphan'), isEmpty);
    },
  );

  testWidgets(
    'Composer @<document> mention survives multi-word labels and emits EntityRefType.document',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(900, 500));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final submissions = <ComposerSubmission>[];
      final source = DocumentMentionSource(const [
        DocumentMentionItem(
          id: 'doc-api',
          title: 'API Architecture',
          kind: 'canvas',
        ),
      ]);

      await tester.pumpWidget(
        ProviderScope(
          child: testWrap(
            Align(
              alignment: Alignment.bottomCenter,
              child: Composer(
                sources: [source],
                onSubmit: (sub) async => submissions.add(sub),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(CcTextField), '@API');
      await tester.pumpAndSettle();

      expect(find.text('API Architecture'), findsOneWidget);
      await tester.tap(find.text('API Architecture'));
      await tester.pumpAndSettle();

      // Typing additional text after selecting keeps the bracket mention alive.
      await tester.enterText(
        find.byType(CcTextField),
        '@[doc:doc-api:API Architecture] check diagram',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(AppIcons.arrowUp));
      await tester.pumpAndSettle();

      expect(submissions, hasLength(1));
      final refs = entityRefsFromMentions(submissions.single.mentions);
      expect(refs, hasLength(1));
      expect(refs.single.type, EntityRefType.document);
      expect(refs.single.id, 'doc-api');
      expect(refs.single.documentKind, 'canvas');

      // Removing the token from the composer clears the reference on submit.
      await tester.enterText(find.byType(CcTextField), 'plain text');
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(AppIcons.arrowUp));
      await tester.pumpAndSettle();

      expect(submissions, hasLength(2));
      expect(entityRefsFromMentions(submissions.last.mentions), isEmpty);
    },
  );
}

void _noop() {}

Document _rtlSampleDoc() => Document(
  id: 'rtl-1',
  workspaceId: kTestWorkspaceId,
  kind: DocumentKind.text,
  title: 'RTL Spec',
  createdByType: 'user',
  createdById: 'user-alice',
  updatedByType: 'user',
  updatedById: 'user-alice',
  createdAt: DateTime.utc(2026, 12, 1),
  updatedAt: DateTime.utc(2026, 12, 1),
);
