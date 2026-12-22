@TestOn('browser')
library;

import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/widgets/space_management/space_form_content.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'work_test_host.dart';

/// Where [text]'s glyphs are drawn, in global coordinates: a paragraph's own
/// box fills the width it is given, so only its glyphs show its alignment.
Rect _inkOf(WidgetTester tester, String text) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(of: find.text(text), matching: find.byType(RichText)),
  );
  final boxes = paragraph.getBoxesForSelection(
    TextSelection(baseOffset: 0, extentOffset: text.length),
  );
  final local = boxes
      .map((b) => b.toRect())
      .reduce((a, b) => a.expandToInclude(b));
  return local.shift(paragraph.localToGlobal(Offset.zero));
}

/// The space form's mode selector and its caption read from the start edge,
/// right to left included.
void main() {
  late AppLocalizations l;
  setUpAll(() async => l = await english());

  Future<List<Mode>> pumpForm(
    WidgetTester tester, {
    required Mode mode,
    required TextDirection direction,
  }) async {
    final picked = <Mode>[];
    final name = TextEditingController(text: 'Checkout');
    addTearDown(name.dispose);
    final branches = <String, TextEditingController>{};
    addTearDown(() {
      for (final c in branches.values) {
        c.dispose();
      }
    });
    final rpc = WorkRpcHost();
    addTearDown(rpc.close);
    await pumpWork(
      tester,
      SpaceFormContent(
        workspaceId: ws,
        space: null,
        role: WorkspaceRole.member,
        selfId: 'u1',
        members: const [],
        repos: const [],
        participants: const [],
        baseBranches: const {},
        autonomy: null,
        name: name,
        mode: mode,
        allRepos: false,
        selectedRepos: const {},
        selectedPeople: const {},
        busy: false,
        error: null,
        createdSpaceId: null,
        branchController: (id) =>
            branches.putIfAbsent(id, TextEditingController.new),
        onClearError: () {},
        onManageCreated: () {},
        onMode: picked.add,
        onHuman: (_) {},
        onAllRepos: () {},
        onClearRepos: () {},
        onRepo: (_) {},
        onBranch: (_, _) {},
        onAutonomy: (_) {},
        onSubmit: () {},
        onArchive: () {},
      ),
      direction: direction,
      scroll: false,
      overrides: workOverrides(rpc),
    );
    return picked;
  }

  testWidgets('right to left: the heading, the choices and the caption start '
      'at the right edge, and a pick reports its mode', (tester) async {
    final picked = await pumpForm(
      tester,
      mode: Mode.plan,
      direction: TextDirection.rtl,
    );
    final width = tester.getSize(find.byType(SpaceFormContent)).width;
    final heading = _inkOf(tester, l.mobileSpacesMode);
    final caption = _inkOf(tester, l.modePlanDescription);
    final choice = _inkOf(tester, l.modeAgent);
    // Start-aligned under RTL: each sits against the right padding, far from
    // the left one.
    for (final rect in [heading, caption]) {
      expect(width - rect.right, lessThan(40));
    }
    expect(heading.left, greaterThan(width / 2));
    expect(choice.center.dx, greaterThan(width / 2));
    expect(tester.takeException(), isNull);

    await tapLabel(tester, l.modeReview);
    expect(picked, [Mode.review]);
  });

  testWidgets('left to right: the caption starts at the left edge', (
    tester,
  ) async {
    await pumpForm(tester, mode: Mode.chat, direction: TextDirection.ltr);
    final width = tester.getSize(find.byType(SpaceFormContent)).width;
    final heading = _inkOf(tester, l.mobileSpacesMode);
    final caption = _inkOf(tester, l.modeAgentDescription);
    expect(caption.left, lessThan(40));
    expect(heading.right, lessThan(width / 2));
    expect(tester.takeException(), isNull);
  });
}
