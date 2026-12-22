import 'package:cc_domain/cc_domain.dart'
    show SpaceMemoryConflictException, SpaceMemoryRefusedException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_panel.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';
import 'space_memory_fixtures.dart';

Future<void> _pump(
  WidgetTester tester,
  FakeSpaceMemoryRepository repo, {
  TextDirection? textDirection,
  double width = 380,
}) async {
  tester.view.physicalSize = const Size(1000, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: memoryOverrides(repo),
      child: testWrap(
        Align(
          alignment: AlignmentDirectional.topStart,
          child: SizedBox(
            width: width,
            height: 800,
            child: const SpaceMemoryPanel(workspaceId: kWs, spaceId: kSpace),
          ),
        ),
        textDirection: textDirection,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _text(String text) => find.text(text, findRichText: true);

void main() {
  group('reading', () {
    testWidgets('renders the text, who saved it and the attachments', (
      tester,
    ) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(
          content: '# Conventions\n\nShip **small** changes.',
          revision: 3,
          views: [
            readableTicket('t1', 'Fix login'),
            SpaceMemoryAttachmentView.notReadable(
              attachment(SpaceMemoryAttachmentKind.document, 'd-secret'),
            ),
            SpaceMemoryAttachmentView.missing(
              attachment(SpaceMemoryAttachmentKind.ticket, 't-gone'),
            ),
          ],
        ),
      );
      await _pump(tester, repo);

      expect(_text('Conventions'), findsOneWidget);
      expect(find.textContaining('Updated by Ada Park'), findsOneWidget);
      expect(find.text('Fix login · In progress'), findsOneWidget);
      expect(find.text('Document · Not readable for you'), findsOneWidget);
      expect(find.text('Ticket · Deleted or in the trash'), findsOneWidget);
      expect(find.text('3 of 20'), findsOneWidget);
      // A target the person cannot open is marked by a glyph, not only text.
      expect(find.byIcon(AppIcons.lock), findsOneWidget);
    });

    testWidgets("an agent writer reads as its conversation's title, else "
        'the assistant', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Notes', revision: 1, by: 'agent:conv1'),
      );
      await _pump(tester, repo);
      expect(find.textContaining('Updated by Release prep'), findsOneWidget);

      repo.push(snapshot(content: 'Notes', revision: 2, by: 'agent:gone'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Updated by Assistant '), findsOneWidget);
    });

    testWidgets('an empty memory teaches what it is for', (tester) async {
      await _pump(tester, FakeSpaceMemoryRepository(snapshot()));

      expect(find.text('This space has no memory yet'), findsOneWidget);
      expect(
        find.textContaining('Every run in this space reads its memory'),
        findsOneWidget,
      );
      expect(find.text('Write memory'), findsOneWidget);
      expect(find.text('0 of 20'), findsOneWidget);
    });
  });

  group('read-only', () {
    testWidgets('offers no edit, attach or remove', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(
          content: 'Shared notes',
          revision: 2,
          canEdit: false,
          views: [readableTicket('t1', 'Fix login')],
        ),
      );
      await _pump(tester, repo);

      expect(
        find.text('You can read this memory but not change it.'),
        findsOneWidget,
      );
      expect(find.textContaining('Updated by Ada Park'), findsOneWidget);
      expect(find.text('Edit'), findsNothing);
      expect(find.text('Attach'), findsNothing);
      final chip = tester.widget<CcChip>(find.byType(CcChip));
      expect(chip.onDeleted, isNull);
      expect(chip.onPressed, isNotNull);
    });

    testWidgets('an empty read-only memory has no write action', (
      tester,
    ) async {
      await _pump(tester, FakeSpaceMemoryRepository(snapshot(canEdit: false)));

      expect(find.text('This space has no memory yet'), findsOneWidget);
      expect(find.textContaining('Nobody has written it yet'), findsOneWidget);
      expect(find.text('Write memory'), findsNothing);
    });
  });

  group('editing', () {
    testWidgets('saves the draft with the revision it started from', (
      tester,
    ) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Old text', revision: 3),
      );
      await _pump(tester, repo);

      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'New text');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(repo.saves, [(content: 'New text', revision: 3)]);
      expect(find.byType(EditableText), findsNothing);
      expect(_text('New text'), findsOneWidget);
    });

    testWidgets('cancel asks before it drops a changed draft', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Old text', revision: 3),
      );
      await _pump(tester, repo);
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'Half done');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Discard your changes?'), findsOneWidget);

      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.byType(EditableText), findsNothing);
      expect(_text('Old text'), findsOneWidget);
      expect(repo.saves, isEmpty);
    });

    testWidgets('the limit warns, then blocks the save', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Short', revision: 1),
      );
      await _pump(tester, repo);
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();

      expect(find.text('5 of 65,536 characters'), findsOneWidget);

      await tester.enterText(
        find.byType(EditableText),
        'x' * (SpaceMemoryLimits.maxContentChars + 12),
      );
      await tester.pumpAndSettle();

      expect(
        find.textContaining('12 characters over the limit'),
        findsOneWidget,
      );
      final save = tester.widget<CcButton>(
        find.ancestor(of: find.text('Save'), matching: find.byType(CcButton)),
      );
      expect(save.onPressed, isNull);
    });

    testWidgets('a save over a newer version shows both and can reload', (
      tester,
    ) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Base', revision: 2),
      );
      await _pump(tester, repo);
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'My draft');
      await tester.pumpAndSettle();

      repo.onSave = () {
        repo.onSave = null;
        repo.push(
          snapshot(content: 'Their text', revision: 3, by: 'agent:c1/main'),
        );
        return const SpaceMemoryConflictException(currentRevision: 3);
      };
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(
        find.text('The memory changed while you were editing'),
        findsOneWidget,
      );
      expect(_text('Their text'), findsOneWidget);
      expect(_text('My draft'), findsOneWidget);
      expect(find.textContaining('Saved version'), findsOneWidget);
      expect(find.textContaining('Your draft'), findsOneWidget);

      await tester.tap(find.text('Load saved version'));
      await tester.pumpAndSettle();

      final field = tester.widget<EditableText>(find.byType(EditableText));
      expect(field.controller.text, 'Their text');
      expect(repo.saves, hasLength(1));
    });

    testWidgets('overwrite saves the draft on top of the newer version', (
      tester,
    ) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Base', revision: 2),
      );
      await _pump(tester, repo);
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'My draft');
      await tester.pumpAndSettle();
      repo.onSave = () {
        repo.onSave = null;
        repo.push(snapshot(content: 'Their text', revision: 3));
        return const SpaceMemoryConflictException(currentRevision: 3);
      };
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save my draft over it'));
      await tester.pumpAndSettle();

      expect(repo.saves, [
        (content: 'My draft', revision: 2),
        (content: 'My draft', revision: 3),
      ]);
      expect(
        find.text('The memory changed while you were editing'),
        findsNothing,
      );
      expect(_text('My draft'), findsOneWidget);
    });
  });

  group('conflict', () {
    testWidgets('reads the winning version when the refusal comes first', (
      tester,
    ) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Base', revision: 2),
      );
      await _pump(tester, repo);
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'My draft');
      await tester.pumpAndSettle();
      // The newer version is stored, but no watcher hears of it.
      repo.onSave = () {
        repo.onSave = null;
        repo.current = snapshot(content: 'Their text', revision: 3);
        return const SpaceMemoryConflictException(currentRevision: 3);
      };
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(_text('Their text'), findsOneWidget);
      await tester.tap(find.text('Save my draft over it'));
      await tester.pumpAndSettle();

      expect(repo.saves.last, (content: 'My draft', revision: 3));
      expect(_text('My draft'), findsOneWidget);
    });

    testWidgets('sits side by side when wide, right to left', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(content: 'Base', revision: 2),
      );
      await _pump(tester, repo, width: 760, textDirection: TextDirection.rtl);
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.enterText(find.byType(EditableText), 'My draft');
      await tester.pumpAndSettle();
      repo.onSave = () {
        repo.onSave = null;
        repo.push(snapshot(content: 'Their text', revision: 3));
        return const SpaceMemoryConflictException(currentRevision: 3);
      };
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final saved = tester.getCenter(find.textContaining('Saved version'));
      final draft = tester.getCenter(find.textContaining('Your draft'));
      // Same row; the saved version comes first, on the right.
      expect(saved.dy, draft.dy);
      expect(saved.dx, greaterThan(draft.dx));
    });
  });

  group('attachments', () {
    testWidgets('remove detaches the chip target', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(
          content: 'Notes',
          revision: 1,
          views: [readableDocument('d1', 'Runbook')],
        ),
      );
      await _pump(tester, repo);

      tester.widget<CcChip>(find.byType(CcChip)).onDeleted!();
      await tester.pumpAndSettle();

      expect(repo.detached, [(SpaceMemoryAttachmentKind.document, 'd1')]);
      expect(find.byType(CcChip), findsNothing);
    });

    testWidgets('a change shows before the live memory delivers it', (
      tester,
    ) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(
          content: 'Notes',
          revision: 1,
          views: [readableDocument('d1', 'Runbook')],
        ),
      )..pushChanges = false;
      await _pump(tester, repo);

      tester.widget<CcChip>(find.byType(CcChip)).onDeleted!();
      await tester.pumpAndSettle();

      expect(find.byType(CcChip), findsNothing);
      expect(find.text('0 of 20'), findsOneWidget);
    });

    testWidgets('a full memory disables attach', (tester) async {
      final repo = FakeSpaceMemoryRepository(
        snapshot(
          content: 'Notes',
          revision: 1,
          views: [
            for (var i = 0; i < SpaceMemoryLimits.maxAttachments; i++)
              readableTicket('t$i', 'Ticket $i'),
          ],
        ),
      );
      await _pump(tester, repo);

      expect(find.text('20 of 20'), findsOneWidget);
      expect(
        find.textContaining('The memory holds at most 20 attachments'),
        findsOneWidget,
      );
      final attach = tester.widget<CcButton>(
        find.ancestor(of: find.text('Attach'), matching: find.byType(CcButton)),
      );
      expect(attach.onPressed, isNull);
    });

    testWidgets('a refused attach says why in the reader\'s language', (
      tester,
    ) async {
      final repo =
          FakeSpaceMemoryRepository(snapshot(content: 'Notes', revision: 1))
            ..onAttach = () => const SpaceMemoryRefusedException(
              'full',
              kind: SpaceMemoryRefusedException.attachmentsFullKind,
            );
      tester.view.physicalSize = const Size(1000, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: memoryOverrides(
            repo,
            tickets: [ticket('t1', 'Fix login')],
          ),
          child: testWrapWithToastOverlay(
            const SizedBox(
              width: 380,
              height: 800,
              child: SpaceMemoryPanel(workspaceId: kWs, spaceId: kSpace),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Attach'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fix login'));
      await tester.pumpAndSettle();

      expect(repo.attached, [(SpaceMemoryAttachmentKind.ticket, 't1')]);
      expect(
        find.text(
          'The memory already holds as many attachments as it can. '
          'Remove one first.',
        ),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 10));
    });
  });

  testWidgets('lays out right to left', (tester) async {
    final repo = FakeSpaceMemoryRepository(
      snapshot(
        content: 'Notes',
        revision: 1,
        views: [readableTicket('t1', 'Fix login')],
      ),
    );
    await _pump(tester, repo, textDirection: TextDirection.rtl);

    expect(tester.takeException(), isNull);
    // The edit action sits at the end of the header, which is the left in
    // right-to-left text; the byline starts on the right.
    final edit = tester.getCenter(find.text('Edit'));
    final byline = tester.getCenter(find.textContaining('Updated by'));
    expect(edit.dx, lessThan(byline.dx));
    final attach = tester.getCenter(find.text('Attach'));
    final heading = tester.getCenter(find.text('Attached'));
    expect(attach.dx, lessThan(heading.dx));
  });

  testWidgets('without a space it asks for a conversation', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: memoryOverrides(FakeSpaceMemoryRepository(snapshot())),
        child: testWrap(
          const SpaceMemoryPanel(workspaceId: kWs, spaceId: null),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Select a conversation'), findsOneWidget);
    expect(find.text('This space has no memory yet'), findsNothing);
  });
}
