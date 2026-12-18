import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:cc_domain/features/pr_review/domain/services/diff_parser.dart';
import 'package:cc_markdown/cc_markdown.dart' show CcSelectionRegion;
import 'package:cc_syntax/syntax_languages.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/app_fonts.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/pr_review/presentation/utils/syntax_highlighter.dart';
import 'package:control_center/features/pr_review/presentation/utils/word_diff.dart';
import 'package:control_center/features/pr_review/presentation/widgets/github_reference_link_builder.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_inline_comments/suggestion_blocks.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_inline_comments/suggestion_diff_line.dart';
import 'package:control_center/features/pr_review/providers/pr_detail_polling_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/syntax/grammar_registry.dart';
import 'package:control_center/shared/widgets/github_markdown_body.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'suggestion_mini_diff.dart';

/// Suggestion aware markdown.
class SuggestionAwareMarkdown extends ConsumerWidget {
  /// SuggestionAwareMarkdown({.
  const SuggestionAwareMarkdown({
    super.key,
    this.prRef,
    required this.body,
    required this.originalCode,
    this.bodyHtml,
    this.filePath,
    this.originalStartLine,
  });

  /// The PR this suggestion belongs to: its repo resolves the owner/repo that
  /// bare `#N` references link against — never the UI-selected active repo.
  final PrRef? prRef;

  /// Raw markdown body (may contain suggestion fences).
  final String body;

  /// The forge's HTML for [body], which holds the fetchable URL of a private
  /// attachment. Null for a local comment and for a body that embeds none.
  final String? bodyHtml;

  /// Original code the suggestion replaces.
  final String originalCode;

  /// String?.
  final String? filePath;

  /// int?.
  final int? originalStartLine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blocks = parseSuggestionBlocks(body);
    if (blocks.isEmpty) {
      return _markdown(context, ref, body);
    }

    final sections = <Widget>[];
    var cursor = 0;
    for (final block in blocks) {
      final markdown = body.substring(cursor, block.start).trim();
      if (markdown.isNotEmpty) {
        sections.add(_markdown(context, ref, markdown));
      }
      sections.add(
        _SuggestionMiniDiff(
          original: originalCode,
          suggested: block.code,
          filePath: filePath,
          originalStartLine: originalStartLine ?? 1,
        ),
      );
      cursor = block.end;
    }
    final trailingMarkdown = body.substring(cursor).trim();
    if (trailingMarkdown.isNotEmpty) {
      sections.add(_markdown(context, ref, trailingMarkdown));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sections.length; i++) ...[
          if (i > 0) const SizedBox(height: 6),
          sections[i],
        ],
      ],
    );
  }

  Widget _markdown(BuildContext context, WidgetRef ref, String data) {
    final codeFont = ref.watch(codeFontFamilyProvider);
    final activeRepo = prRef == null ? null : ref.watch(prRepoRowProvider(prRef!));
    final owner = activeRepo?.remoteOwner ?? '';
    final repo = activeRepo?.remoteName ?? '';
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final workspaceRepos = workspaceId == null
        ? const <String>{}
        : (ref.watch(reposForWorkspaceProvider(workspaceId)).value ?? const [])
              .map(
                (r) =>
                    '${r.remoteOwner.toLowerCase()}/${r.remoteName.toLowerCase()}',
              )
              .toSet();

    Future<void> switchToRepo(String wsId, String repoId) async {
      await ref.read(activeWorkspaceIdProvider.notifier).setActive(wsId);
      await ref.read(activeRepoIdProvider.notifier).setActive(repoId);
    }

    final pr = prRef;
    return GitHubMarkdownBody(
      data: data,
      bodyHtml: bodyHtml,
      onAttachmentLoadFailed: pr == null || bodyHtml == null
          ? null
          : () => refreshPrAttachments(ref, pr),
      repoOwner: owner.isEmpty ? null : owner,
      repoName: repo.isEmpty ? null : repo,
      compact: true,
      codeFontFamily: codeFont,
      codeLigatures: ref.watch(codeFontLigaturesProvider),
      linkBuilder: owner.isNotEmpty && repo.isNotEmpty
          ? GitHubReferenceLinkBuilder(
              currentOwner: owner,
              currentRepo: repo,
              knownWorkspaceRepos: workspaceRepos,
              onSwitchToRepo: switchToRepo,
            )
          : null,
      onSwitchToRepo: switchToRepo,
    );
  }
}
