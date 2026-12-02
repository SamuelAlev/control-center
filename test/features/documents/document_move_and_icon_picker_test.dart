import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_move_dialog.dart';
import 'package:control_center/features/documents/presentation/widgets/document_title_header.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/active_workspace.dart';
import '../../helpers/test_wrap.dart';

Document _doc(String id, {String? parentId, String? title}) {
  final now = DateTime.utc(2026, 12, 1);
  return Document(
    id: id,
    workspaceId: kTestWorkspaceId,
    parentId: parentId,
    kind: DocumentKind.text,
    title: title ?? 'Doc $id',
    createdByType: 'user',
    createdById: 'user-alice',
    updatedByType: 'user',
    updatedById: 'user-alice',
    createdAt: now,
    updatedAt: now,
  );
}

DocumentSummary _summary(Document doc, {bool canEdit = true}) =>
    DocumentSummary(
      document: doc,
      capabilities: DocumentCapabilities(
        canView: true,
        canEdit: canEdit,
        canShare: canEdit,
        canDelete: canEdit,
      ),
    );

void main() {
  final moving = _doc('a', parentId: 'p', title: 'Moving');
  final summaries = [
    _summary(_doc('p', title: 'Parent')),
    _summary(moving),
    _summary(_doc('b', parentId: 'a', title: 'Child')),
    _summary(_doc('c', parentId: 'b', title: 'Grandchild')),
    _summary(_doc('d', title: 'Elsewhere')),
    _summary(_doc('e', title: 'Read only'), canEdit: false),
  ];

  group('documentMoveTargets', () {
    test('never offers the document, its descendants, or a page the caller '
        'cannot edit', () {
      expect(documentMoveTargets(moving, summaries).map((d) => d.id), [
        'p',
        'd',
      ]);
    });

    test('a parent cycle in the list ends the walk instead of hanging', () {
      final loop = [
        _summary(_doc('x', parentId: 'y')),
        _summary(_doc('y', parentId: 'x')),
      ];
      expect(documentMoveTargets(_doc('z'), loop).map((d) => d.id), ['x', 'y']);
    });
  });

  group('DocumentMoveDialog', () {
    Future<List<bool>> open(
      WidgetTester tester,
      Future<void> Function(String? parentId) onMove,
    ) async {
      final results = <bool>[];
      await tester.pumpWidget(
        testWrap(
          Builder(
            builder: (context) => CcButton(
              onPressed: () async => results.add(
                await showDocumentMoveDialog(
                  context,
                  document: moving,
                  allSummaries: summaries,
                  onMove: onMove,
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return results;
    }

    testWidgets('lists only valid targets', (tester) async {
      await open(tester, (_) async {});
      expect(find.text('My documents (top level)'), findsOneWidget);
      expect(find.text('Parent'), findsOneWidget);
      expect(find.text('Elsewhere'), findsOneWidget);
      expect(find.text('Moving'), findsNothing);
      expect(find.text('Child'), findsNothing);
      expect(find.text('Grandchild'), findsNothing);
      expect(find.text('Read only'), findsNothing);
    });

    testWidgets('closes once the move lands', (tester) async {
      final moves = <String?>[];
      final results = await open(tester, (parentId) async {
        moves.add(parentId);
      });
      await tester.tap(find.text('Elsewhere'));
      await tester.pumpAndSettle();
      expect(moves, ['d']);
      expect(results, [true]);
      expect(find.text('Move document'), findsNothing);
    });

    testWidgets('a refused move says why and stays open for another pick', (
      tester,
    ) async {
      var fail = true;
      final moves = <String?>[];
      final results = await open(tester, (parentId) async {
        moves.add(parentId);
        if (fail) {
          throw RemoteRpcException(RpcErrorCodes.notFound, 'gone');
        }
      });
      await tester.tap(find.text('Elsewhere'));
      await tester.pumpAndSettle();
      expect(find.text('Move document'), findsOneWidget);
      expect(
        find.text('Document not found or access was removed.'),
        findsOneWidget,
      );
      expect(results, isEmpty);

      fail = false;
      await tester.tap(find.text('My documents (top level)'));
      await tester.pumpAndSettle();
      expect(moves, ['d', null]);
      expect(results, [true]);
    });

    testWidgets('picking the current parent closes without moving', (
      tester,
    ) async {
      final moves = <String?>[];
      final results = await open(tester, (parentId) async {
        moves.add(parentId);
      });
      await tester.tap(find.text('Parent'));
      await tester.pumpAndSettle();
      expect(moves, isEmpty);
      expect(results, [false]);
    });
  });

  group('the icon picker popover', () {
    testWidgets('closes after an icon is picked, and the pick is applied', (
      tester,
    ) async {
      final picked = <DocumentIcon?>[];
      await tester.binding.setSurfaceSize(const Size(1000, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        testWrap(
          DocumentTitleHeader(
            document: moving,
            canEdit: true,
            showAuthorNames: false,
            creatorDisplayName: '',
            childrenDocs: const [],
            onTitleSubmitted: (_) {},
            onIconSelected: picked.add,
            onAddSubpage: () {},
            onSelectChild: (_) {},
            actions: const [],
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(AppIcons.fileText).first);
      await tester.pumpAndSettle();
      expect(find.text('Emojis'), findsOneWidget);

      await tester.tap(find.text('Emojis'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('🚀'));
      await tester.pumpAndSettle();

      expect(picked, [DocumentIcon(type: 'emoji', value: '🚀')]);
      expect(find.text('Emojis'), findsNothing);
    });

    testWidgets('a child page chip is a button that opens the page', (
      tester,
    ) async {
      final opened = <String>[];
      await tester.pumpWidget(
        testWrap(
          DocumentTitleHeader(
            document: moving,
            canEdit: false,
            showAuthorNames: false,
            creatorDisplayName: '',
            childrenDocs: [_summary(_doc('b', parentId: 'a', title: 'Child'))],
            onTitleSubmitted: (_) {},
            onIconSelected: (_) {},
            onAddSubpage: () {},
            onSelectChild: opened.add,
            actions: const [],
          ),
        ),
      );
      await tester.pumpAndSettle();
      final chip = find.ancestor(
        of: find.text('Child'),
        matching: find.byType(CcTappable),
      );
      expect(chip, findsOneWidget);
      await tester.tap(chip);
      expect(opened, ['b']);
    });
  });
}
