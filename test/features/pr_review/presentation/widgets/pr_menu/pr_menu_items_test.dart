import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_items.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_model.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

PullRequest _pr({
  PrState state = PrState.open,
  bool isDraft = false,
  String headRef = 'feat/cart-drawer',
}) => PullRequest(
  id: 12,
  number: 12,
  title: 'Add the cart drawer',
  body: '',
  state: state,
  isDraft: isDraft,
  author: const PrUser(login: 'ana', avatarUrl: ''),
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  repoFullName: 'acme/shop-ui',
  htmlUrl: 'https://example.com/acme/shop-ui/pull/12',
  baseRef: 'main',
  headRef: headRef,
);

void main() {
  final l10n = AppLocalizationsLoader.lookupLoaded(const Locale('en'));
  final log = <String>[];

  Widget panel(BuildContext _, VoidCallback _) => const SizedBox();

  final actions = PrMenuActions(
    openOnForge: () => log.add('forge'),
    openInEditor: (e) => log.add('editor:${e.id}'),
    copy: (text) => log.add('copy:$text'),
    appLink: '/workspaces/ws-1/pull-requests/acme/shop-ui/12',
    reviewPrompt: 'PROMPT',
    titleLink: 'TITLE-LINK',
    remindPanel: panel,
    assigneesPanel: panel,
    labelsPanel: panel,
    reviewersPanel: panel,
    editorLogo: (_, _) => const SizedBox(),
    quickApprove: () => log.add('approve'),
    askAi: (level) => log.add('ai:${level.name}'),
    toggleDraft: () => log.add('draft'),
    merge: () => log.add('merge'),
    close: () => log.add('close'),
  );

  setUp(log.clear);

  List<String> labels(List<CcMenuItem> items) => [
    for (final i in items)
      i.isDivider ? '—' : (i.isSection ? '§${i.label}' : i.label),
  ];

  CcMenuItem row(List<CcMenuItem> items, String label) =>
      items.firstWhere((i) => i.label == label);

  test('a viewer with no grants gets open, copy and Ask AI only', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(pr: _pr(), forge: ForgeHost.github),
      actions,
    );
    expect(labels(items), ['Open on GitHub', '—', 'Copy', '—', 'Ask AI']);
  });

  test('every gate open shows the five groups in order', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(
        pr: _pr(),
        forge: ForgeHost.github,
        editors: const [
          IdeEditor(id: 'zed', displayName: 'Zed', installed: true),
        ],
        canRemind: true,
        reminderLabel: '9:00 AM',
        canEdit: true,
        canEditLabels: true,
        canEditReviewers: true,
        canQuickApprove: true,
        canToggleDraft: true,
        mergeLabel: 'Merge',
        canClose: true,
        checkoutCommand: 'git switch x',
      ),
      actions,
    );
    expect(labels(items), [
      'Open on GitHub',
      'Open in',
      'Remind me',
      '—',
      'Copy',
      '—',
      'Assignees',
      'Labels',
      'Reviewers',
      'Approve this pull request',
      'Ask AI',
      '—',
      'Convert to draft',
      'Merge',
      '—',
      'Close pull request',
    ]);
    expect(row(items, 'Close pull request').destructive, isTrue);
    for (final name in ['Remind me', 'Assignees', 'Labels', 'Reviewers']) {
      expect(row(items, name).hasPanel, isTrue, reason: name);
    }
    expect(row(items, 'Remind me').trailingChild, isNotNull);
  });

  test('labels need their own gate: a forge without them hides the row', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(
        pr: _pr(),
        forge: ForgeHost.github,
        canEdit: true,
        canEditReviewers: true,
      ),
      actions,
    );
    expect(labels(items), containsAll(['Assignees', 'Reviewers']));
    expect(labels(items), isNot(contains('Labels')));
  });

  test('reviewers wait for the current ones to load', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(pr: _pr(), forge: ForgeHost.github, canEdit: true),
      actions,
    );
    expect(labels(items), contains('Assignees'));
    expect(labels(items), isNot(contains('Reviewers')));
  });

  test('a draft offers ready for review instead', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(
        pr: _pr(isDraft: true),
        forge: ForgeHost.github,
        canToggleDraft: true,
      ),
      actions,
    );
    expect(labels(items), contains('Ready for review'));
    expect(labels(items), isNot(contains('Convert to draft')));
    row(items, 'Ready for review').onSelected();
    expect(log, ['draft']);
  });

  test('a closed pull request drops close, draft and Ask AI', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(
        pr: _pr(state: PrState.closed),
        forge: ForgeHost.github,
        canToggleDraft: true,
        canClose: true,
      ),
      actions,
    );
    expect(labels(items), ['Open on GitHub', '—', 'Copy']);
  });

  test('the merge row carries the readiness label it was given', () {
    final items = buildPrMenuItems(
      l10n,
      PrMenuGates(
        pr: _pr(),
        forge: ForgeHost.github,
        mergeLabel: 'Bypass and merge',
      ),
      actions,
    );
    row(items, 'Bypass and merge').onSelected();
    expect(log, ['merge']);
  });

  test('Ask AI starts each level and checks the default', () {
    final ai = row(
      buildPrMenuItems(
        l10n,
        PrMenuGates(
          pr: _pr(),
          forge: ForgeHost.github,
          reviewLevel: ReviewLevel.balanced,
        ),
        actions,
      ),
      'Ask AI',
    );
    expect([for (final c in ai.children) c.selected], [false, true, false]);
    ai.children.first.onSelected();
    expect(log, ['ai:light']);
  });

  test('Ask AI is disabled while a review starts', () {
    final ai = row(
      buildPrMenuItems(
        l10n,
        PrMenuGates(pr: _pr(), forge: ForgeHost.github, aiLoading: true),
        actions,
      ),
      'Ask AI',
    );
    expect(ai.enabled, isFalse);
  });

  test('Open in lists copy as prompt, then the editors', () {
    final openIn = row(
      buildPrMenuItems(
        l10n,
        PrMenuGates(
          pr: _pr(),
          forge: ForgeHost.github,
          editors: const [
            IdeEditor(id: 'zed', displayName: 'Zed', installed: true),
            IdeEditor(id: 'vscode', displayName: 'VS Code', installed: true),
          ],
        ),
        actions,
      ),
      'Open in',
    );
    expect(labels(openIn.children), [
      'Copy as prompt',
      '§Editors',
      'Zed',
      'VS Code',
    ]);
    openIn.children.first.onSelected();
    openIn.children.last.onSelected();
    expect(log, ['copy:PROMPT', 'editor:vscode']);
  });

  group('copy', () {
    List<CcMenuItem> copyRows(PrMenuGates gates) =>
        row(buildPrMenuItems(l10n, gates, actions), 'Copy').children;

    test('each row copies its payload', () {
      final rows = copyRows(
        PrMenuGates(
          pr: _pr(),
          forge: ForgeHost.gitlab,
          checkoutCommand: 'CHECKOUT',
        ),
      );
      expect(labels(rows), [
        'As prompt',
        'Pull request number',
        'App link',
        'Title as Markdown link',
        'Branch name',
        'Checkout command',
        '—',
        'GitLab URL',
      ]);
      for (final r in rows) {
        if (!r.isDivider) {
          r.onSelected();
        }
      }
      expect(log, [
        'copy:PROMPT',
        'copy:#12',
        'copy:/workspaces/ws-1/pull-requests/acme/shop-ui/12',
        'copy:TITLE-LINK',
        'copy:feat/cart-drawer',
        'copy:CHECKOUT',
        'copy:https://example.com/acme/shop-ui/pull/12',
      ]);
    });

    test('no head branch, no branch or checkout rows', () {
      final rows = copyRows(
        PrMenuGates(
          pr: _pr(headRef: ''),
          forge: ForgeHost.github,
        ),
      );
      expect(labels(rows), isNot(contains('Branch name')));
      expect(labels(rows), isNot(contains('Checkout command')));
    });
  });
}
