import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/code_owners.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_code_owner_shield.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/unified/file_header.dart';
import 'package:control_center/features/pr_review/providers/pr_code_owners_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

PrFile _file(String path) => PrFile(
  filename: path,
  status: PrFileStatus.modified,
  additions: 1,
  deletions: 0,
  patch: '',
);

Widget _wrap(PrViewerCodeOwnership? ownership, String path) => MaterialApp(
  localizationsDelegates: appLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: CcTheme(
    data: CcThemeData.light(),
    child: Scaffold(
      body: PrCodeOwnershipScope(
        ownership: ownership,
        child: FastFileHeader(
          file: _file(path),
          expanded: true,
          isViewed: false,
        ),
      ),
    ),
  ),
);

void main() {
  final ownership = PrViewerCodeOwnership(
    rules: CodeOwners.parse('/src/ @acme/web\n/docs/ @someone-else'),
    viewerLogin: 'mona',
    viewerTeamsByOrg: const {
      'acme': {'web'},
    },
  );

  testWidgets('a file owned through a team shows the shield', (tester) async {
    await tester.pumpWidget(_wrap(ownership, 'src/app.tsx'));
    await tester.pumpAndSettle();

    expect(find.byIcon(AppIcons.shield), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('code owner')), findsOneWidget);
  });

  testWidgets('a file owned by someone else shows none', (tester) async {
    await tester.pumpWidget(_wrap(ownership, 'docs/intro.md'));
    await tester.pumpAndSettle();

    expect(find.byIcon(AppIcons.shield), findsNothing);
  });

  testWidgets('the shield appears once ownership arrives', (tester) async {
    await tester.pumpWidget(_wrap(null, 'src/app.tsx'));
    await tester.pumpAndSettle();
    expect(find.byIcon(AppIcons.shield), findsNothing);

    await tester.pumpWidget(_wrap(ownership, 'src/app.tsx'));
    await tester.pumpAndSettle();
    expect(find.byIcon(AppIcons.shield), findsOneWidget);
  });
}
