import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_infra/src/network/error_mapper.dart';
import 'package:cc_infra/src/network/github/github_http.dart';
import 'package:rhttp/rhttp.dart';

/// Client for GitHub content and user operations that don't target a specific PR.
class GitHubContentClient {
  /// Creates a [GitHubContentClient] backed by [RhttpClient].
  GitHubContentClient(RhttpClient httpClient) : _httpClient = httpClient;

  final RhttpClient _httpClient;

  /// Fetches the raw contents of a single file at a specific [ref] (branch
  /// name, tag, or commit SHA). Used by the diff viewer for context-expansion.
  Future<String> getFileContent(
    String owner,
    String repo,
    String path,
    String ref, {
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.get(
        '/repos/$owner/$repo/contents/$path',
        query: {'ref': ref},
        headers: const HttpHeaders.rawMap({
          'Accept': 'application/vnd.github.raw',
        }),
        cancelToken: cancelToken,
      );
      return response.body;
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }

      throw mapHttpException(e);
    }
  }

  /// Fetches the raw bytes of a single file at [ref] (branch name, tag, or
  /// commit SHA). Same endpoint as [getFileContent] with a bytes response so
  /// rasters are not decoded as UTF-8.
  Future<Uint8List> getFileBytes(
    String owner,
    String repo,
    String path,
    String ref, {
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.getBytes(
        '/repos/$owner/$repo/contents/$path',
        query: {'ref': ref},
        headers: const HttpHeaders.rawMap({
          'Accept': 'application/vnd.github.raw',
        }),
        cancelToken: cancelToken,
      );
      return _asBytes(response.body);
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }

      throw mapHttpException(e);
    }
  }

  /// The latest commit SHA touching [path] on [branch] (default branch when
  /// null), or null when the history is empty / the path is unknown. Used by the
  /// skill update-check to detect when a pinned skill has moved upstream.
  Future<String?> getLatestCommitSha(
    String owner,
    String repo,
    String path, {
    String? branch,
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.get(
        '/repos/$owner/$repo/commits',
        query: {
          'path': path,
          'per_page': '1',
          if (branch != null && branch.isNotEmpty) 'sha': branch,
        },
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is List && data.isNotEmpty) {
        final first = data.first;
        if (first is Map<String, dynamic>) {
          return first['sha'] as String?;
        }
      }
      return null;
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      throw mapHttpException(e);
    }
  }

  /// Repository summary for [owner]/[repo]: description, default branch and
  /// star count. Also serves as the existence probe for adding a skill
  /// source — a 404 maps to a typed error naming the repository.
  Future<({String description, String defaultBranch, int starCount})>
  getRepoSummary(String owner, String repo, {CancelToken? cancelToken}) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.get(
        '/repos/$owner/$repo',
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is Map<String, dynamic>) {
        return (
          description: (data['description'] as String?) ?? '',
          defaultBranch: (data['default_branch'] as String?) ?? 'main',
          starCount: (data['stargazers_count'] as num?)?.toInt() ?? 0,
        );
      }
      throw const NetworkException(
        'GitHub returned an unexpected repository shape',
        code: 'bad_repo_response',
      );
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      if (isHttpStatus(e, 404)) {
        throw NetworkException(
          'Repository $owner/$repo was not found (or is inaccessible with the '
          'configured credentials)',
          code: 'repo_not_found',
        );
      }
      throw mapHttpException(e);
    }
  }

  /// One entry of a recursive git tree listing.
  Future<List<({String path, String type})>> listTree(
    String owner,
    String repo,
    String ref, {
    bool recursive = true,
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.get(
        '/repos/$owner/$repo/git/trees/${Uri.encodeComponent(ref)}',
        query: recursive ? const {'recursive': '1'} : null,
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is! Map<String, dynamic>) {
        throw const NetworkException(
          'GitHub returned an unexpected tree shape',
          code: 'bad_tree_response',
        );
      }
      if (data['truncated'] == true) {
        throw const NetworkException(
          'Repository tree is too large to list',
          code: 'tree_truncated',
        );
      }
      final raw = data['tree'];
      if (raw is! List) {
        throw const NetworkException(
          'GitHub returned an unexpected tree shape',
          code: 'bad_tree_response',
        );
      }
      return [
        for (final e in raw)
          if (e is Map<String, dynamic> &&
              e['path'] is String &&
              e['type'] is String)
            (path: e['path'] as String, type: e['type'] as String),
      ];
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      throw mapHttpException(e);
    }
  }

  /// Creates a git blob in [owner]/[repo].
  ///
  /// Returns the blob SHA. Note: a blob SHA cannot be used directly in a
  /// raw.githubusercontent.com URL (those require a branch/tag/commit ref).
  Future<String> createBlob(
    String owner,
    String repo,
    String base64Content, {
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.post(
        '/repos/$owner/$repo/git/blobs',
        body: HttpBody.json({'content': base64Content, 'encoding': 'base64'}),
        cancelToken: cancelToken,
      );
      return (httpJsonBody(response) as Map<String, dynamic>)['sha'] as String;
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }

      throw mapHttpException(e);
    }
  }

  /// Creates or updates a file in [owner]/[repo] at [path] with [base64Content].
  ///
  /// Returns the `download_url` from the created content, which is a real
  /// `raw.githubusercontent.com` URL that can be embedded in markdown.
  Future<String> createFileContent(
    String owner,
    String repo,
    String path,
    String base64Content,
    String message, {
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.put(
        '/repos/$owner/$repo/contents/$path',
        body: HttpBody.json({'message': message, 'content': base64Content}),
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response) as Map<String, dynamic>;
      final content = data['content'] as Map<String, dynamic>?;
      final downloadUrl = content?['download_url'] as String?;
      if (downloadUrl == null || downloadUrl.isEmpty) {
        throw const NetworkException(
          'GitHub did not return a download_url',
          code: 'missing_download_url',
        );
      }
      return downloadUrl;
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }

      throw mapHttpException(e);
    }
  }

  /// The teams the authenticated user belongs to, across all orgs
  /// (`GET /user/teams`), paginated fully. Resolves whether a pending
  /// TEAM review request concerns the viewer (REST `GET /pulls/{n}` never
  /// returns team reviewers).
  Future<List<({String org, String slug})>> listViewerTeams({
    CancelToken? cancelToken,
  }) async {
    final teams = <({String org, String slug})>[];
    var page = 1;
    try {
      while (true) {
        final response = await _httpClient.get(
          '/user/teams',
          query: {'per_page': '100', 'page': '$page'},
          cancelToken: cancelToken,
        );
        final data = httpJsonBody(response);
        final raw = data is List ? data : const <Object?>[];
        for (final json in raw.whereType<Map<String, dynamic>>()) {
          final org =
              (json['organization'] as Map<String, dynamic>?)?['login']
                  as String? ??
              '';
          final slug = json['slug'] as String? ?? '';
          if (org.isNotEmpty && slug.isNotEmpty) {
            teams.add((org: org, slug: slug));
          }
        }
        if (raw.length < 100) {
          break;
        }
        page++;
      }
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      throw mapHttpException(e);
    }
    return teams;
  }

  /// Fetches the authenticated user's profile.
  Future<GitHubUser?> getAuthenticatedUser({CancelToken? cancelToken}) async {
    try {
      final response = await _httpClient.get('/user', cancelToken: cancelToken);
      final data = httpJsonBody(response);
      if (data is Map<String, dynamic>) {
        return GitHubUser.fromJson(data);
      }
      return null;
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }

      throw mapHttpException(e);
    }
  }

  // NOTE: there is deliberately no `listNotifications` here. `GET
  // /notifications` is a user-only endpoint that NO GitHub App token can read —
  // installation or user-to-server alike — and signing in to Control Center
  // mints a GitHub App user token, so it answered "Resource not accessible by
  // integration" forever. The viewer's activity is read with
  // `GitHubGraphQLClient.searchViewerPullRequestActivity` instead, which every
  // credential kind can call. Do not add it back.

  /// Fetches a GitHub user's profile by login via the REST API.
  ///
  /// Returns [GitHubUser] with login, avatarUrl, name and bio if available.
  /// This is a simpler REST fallback that does not include contribution data.
  Future<GitHubUser?> getUserByLogin(
    String login, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _httpClient.get(
        '/users/$login',
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is Map<String, dynamic>) {
        return GitHubUser.fromJson(data);
      }
      return null;
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }

      throw mapHttpException(e);
    }
  }

  /// The authenticated token's own permission on [owner]/[repo].
  ///
  /// Reads `permissions` from `GET /repos/{owner}/{repo}` — Metadata:read is
  /// enough, and the answer is what this token can do, not the user's role on
  /// the repo. Fine-grained PATs often 403 the collaborators-permission
  /// endpoint even when Contents is read-write, which hid the merge button.
  ///
  /// Returns one of: "admin", "write", "read", "none".
  Future<String> getAuthenticatedRepoPermission(
    String owner,
    String repo, {
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.get(
        '/repos/$owner/$repo',
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is! Map<String, dynamic>) {
        return 'none';
      }
      final perms = data['permissions'];
      if (perms is Map) {
        if (perms['admin'] == true) {
          return 'admin';
        }
        if (perms['maintain'] == true || perms['push'] == true) {
          return 'write';
        }
        if (perms['triage'] == true || perms['pull'] == true) {
          return 'read';
        }
      }
      return switch (data['role_name'] as String?) {
        'admin' => 'admin',
        'maintain' || 'write' => 'write',
        'triage' || 'read' => 'read',
        _ => 'none',
      };
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      throw mapHttpException(e);
    }
  }

  /// Fetches the repository permission level for [username].
  ///
  /// Returns one of: "admin", "write", "read", "none".
  Future<String> getCollaboratorPermission(
    String owner,
    String repo,
    String username, {
    CancelToken? cancelToken,
  }) async {
    _requireOwnerRepo(owner, repo);
    try {
      final response = await _httpClient.get(
        '/repos/$owner/$repo/collaborators/$username/permission',
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is Map<String, dynamic>) {
        return (data['permission'] as String?) ?? 'none';
      }
      return 'none';
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      throw mapHttpException(e);
    }
  }

  /// Fetches public members of the GitHub organization [org].
  ///
  /// Paginates up to 100 members. Returns an empty list on 404 (the owner may
  /// be a user, not an org) or on other non-catastrophic errors.
  Future<List<GitHubUser>> getOrganizationMembers(
    String org, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _httpClient.get(
        '/orgs/$org/members',
        query: {'per_page': '100'},
        cancelToken: cancelToken,
      );
      final data = httpJsonBody(response);
      if (data is List) {
        return data
            .whereType<Map<String, dynamic>>()
            .map(GitHubUser.fromJson)
            .toList();
      }
      return const [];
    } on RhttpException catch (e) {
      if (e is RhttpCancelException) {
        rethrow;
      }
      // 404 = not an org or no access; return empty rather than crashing.
      if (isHttpStatus(e, 404)) {
        return const [];
      }
      throw mapHttpException(e);
    }
  }

  void _requireOwnerRepo(String owner, String repo) {
    if (owner.isEmpty || repo.isEmpty) {
      throw ArgumentError('owner and repo must not be empty');
    }
  }
}

Uint8List _asBytes(List<int>? data) {
  if (data == null || data.isEmpty) {
    return Uint8List(0);
  }
  return data is Uint8List ? data : Uint8List.fromList(data);
}
