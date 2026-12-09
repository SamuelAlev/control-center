@TestOn('browser')
library;

import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/widgets/messaging/space_folder_rows.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

SpaceFolderView _folder() => SpaceFolderView(
  folder: SpaceFolder(
    id: 'f',
    workspaceId: 'a',
    name: 'Launch',
    createdByUserId: 'me',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026, 2),
  ),
  spaceIds: const [],
  canEdit: true,
  canShare: false,
  canDelete: true,
  shared: false,
);

Widget _host({required bool expanded}) => WidgetsApp(
  color: const Color(0xFFFFFFFF),
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, _) => CcTheme(
    data: CcThemeData.light(),
    child: RemoteSpaceFolderRow(
      folder: _folder(),
      expanded: expanded,
      onToggle: () {},
      onActions: () {},
    ),
  ),
);

void main() {
  testWidgets('the folder header announces whether it is open', (tester) async {
    final semantics = tester.ensureSemantics();
    for (final expanded in [true, false]) {
      await tester.pumpWidget(_host(expanded: expanded));
      expect(
        // The visible name merges into the button's own label.
        tester.getSemantics(find.bySemanticsLabel(RegExp('^Launch'))),
        isSemantics(
          isButton: true,
          hasExpandedState: true,
          isExpanded: expanded,
        ),
      );
    }
    semantics.dispose();
  });
}
