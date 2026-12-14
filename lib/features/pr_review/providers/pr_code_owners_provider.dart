import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/code_owners.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart'
    show currentUserLoginForPrProvider;
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The CODEOWNERS rules that apply to this pull request, from the first of
/// GitHub's three locations that has one. Null when the repository has none,
/// or the forge is not GitHub (other forges write the file in their own
/// dialect and keep their own team model).
///
/// GitHub reads the file from the base branch, which moves, so an open pull
/// request reads it at the branch itself and follows its edits: the commit
/// recorded when the PR was opened can be days behind. A merged or closed one
/// reads at that recorded commit, which no longer moves.
final prCodeOwnersProvider = FutureProvider.autoDispose
    .family<CodeOwners?, PrRef>((ref, pr) async {
      final forge =
          ref.watch(prRepoRowProvider(pr))?.forge ??
          pr.forge ??
          ForgeHost.github;
      if (forge != ForgeHost.github) {
        return null;
      }
      final base = await ref.watch(
        prDetailProvider(pr).selectAsync((detail) {
          if (detail == null) {
            return '';
          }
          final branch = detail.baseRef;
          if (detail.state == PrState.open && branch.isNotEmpty) {
            return branch;
          }
          return detail.baseSha.isNotEmpty ? detail.baseSha : branch;
        }),
      );
      if (base.isEmpty) {
        return null;
      }
      for (final path in kGitHubCodeOwnersPaths) {
        final String content;
        try {
          content = await ref.watch(
            prFileContentProvider((pr: pr, path: path, ref: base)).future,
          );
        } on Object {
          // Not at this location (the forge answers 404): try the next one.
          continue;
        }
        if (content.trim().isNotEmpty) {
          return CodeOwners.parse(content);
        }
      }
      return null;
    });

/// Which of a pull request's files the signed-in person is a code owner of,
/// by their own login or one of their teams.
class PrViewerCodeOwnership {
  /// Creates the viewer's ownership over [rules].
  PrViewerCodeOwnership({
    required this.rules,
    required this.viewerLogin,
    required this.viewerTeamsByOrg,
  });

  /// The pull request's CODEOWNERS rules.
  final CodeOwners rules;

  /// The viewer's login on the PR's forge.
  final String viewerLogin;

  /// The viewer's team slugs by lower-case org login.
  final Map<String, Set<String>> viewerTeamsByOrg;

  final Map<String, bool> _memo = {};

  /// Whether the viewer is a code owner of the repo-relative [path].
  bool owns(String path) => _memo[path] ??= rules.isOwnedBy(
    path,
    viewerLogin: viewerLogin,
    viewerTeamsByOrg: viewerTeamsByOrg,
  );
}

/// The viewer's code ownership on this pull request, or null while it is
/// unknown or when there is nothing to show: no CODEOWNERS file, no sign-in.
final prViewerCodeOwnershipProvider = Provider.autoDispose
    .family<PrViewerCodeOwnership?, PrRef>((ref, pr) {
      final rules = ref.watch(prCodeOwnersProvider(pr)).value;
      final login = ref.watch(currentUserLoginForPrProvider(pr));
      if (rules == null || rules.rules.isEmpty || login.isEmpty) {
        return null;
      }
      return PrViewerCodeOwnership(
        rules: rules,
        viewerLogin: login,
        viewerTeamsByOrg:
            ref.watch(viewerGitHubTeamsProvider).value ??
            const <String, Set<String>>{},
      );
    });
