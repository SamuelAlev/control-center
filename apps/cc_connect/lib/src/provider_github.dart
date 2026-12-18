import 'dart:convert';

import 'package:cc_connect/src/provider_support.dart';
import 'package:cc_connect/src/service_config.dart';
import 'package:cc_connect/src/upstream_http.dart';
import 'package:cc_connect_core/cc_connect_core.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

/// A GitHub App user token pair.
final class GitHubTokens {
  /// Creates the pair.
  const GitHubTokens({
    required this.access,
    required this.accessExpiresAt,
    required this.refresh,
  });

  /// The `ghu_` user token.
  final String access;

  /// When [access] expires.
  final DateTime accessExpiresAt;

  /// The single-use `ghr_` refresh token.
  final String refresh;
}

/// The authenticated GitHub user.
final class GitHubUser {
  /// Creates the user.
  const GitHubUser({required this.id, required this.login});

  /// Immutable numeric id.
  final int id;

  /// Current login.
  final String login;
}

/// One installation of an app, as `GET /user/installations` reports it.
final class GitHubInstallation {
  /// Creates the installation.
  const GitHubInstallation({
    required this.id,
    required this.appId,
    required this.targetType,
    required this.accountId,
    required this.accountLogin,
    required this.suspended,
  });

  /// Parses one item; null when malformed.
  static GitHubInstallation? tryParse(Object? json) {
    if (json is! Map) {
      return null;
    }
    final id = json['id'];
    final appId = json['app_id'];
    final type = json['target_type'];
    final account = json['account'];
    if (id is! int || appId is! int || type is! String || account is! Map) {
      return null;
    }
    final accountId = account['id'];
    final login = account['login'];
    if (accountId is! int || login is! String) {
      return null;
    }
    return GitHubInstallation(
      id: id,
      appId: appId,
      targetType: type,
      accountId: accountId,
      accountLogin: login,
      suspended: json['suspended_at'] != null,
    );
  }

  /// The installation id.
  final int id;

  /// The app it belongs to.
  final int appId;

  /// `Organization` or `User`.
  final String targetType;

  /// The account it is installed on.
  final int accountId;

  /// That account's login.
  final String accountLogin;

  /// Whether it is suspended.
  final bool suspended;

  /// The cache form.
  Map<String, Object?> toJson() => {
    'id': id,
    'app_id': appId,
    'target_type': targetType,
    'account': {'id': accountId, 'login': accountLogin},
    'suspended_at': suspended ? 'suspended' : null,
  };
}

/// The repository fields Connect needs.
final class GitHubRepo {
  /// Creates the repo.
  const GitHubRepo({
    required this.id,
    required this.ownerId,
    required this.isPrivate,
    required this.permissions,
  });

  /// Parses `GET /repos/{o}/{r}`; null when malformed.
  static GitHubRepo? tryParse(Object? json) {
    if (json is! Map) {
      return null;
    }
    final id = json['id'];
    final owner = json['owner'];
    final private = json['private'];
    if (id is! int || owner is! Map || private is! bool) {
      return null;
    }
    final ownerId = owner['id'];
    if (ownerId is! int) {
      return null;
    }
    final permissions = json['permissions'];
    return GitHubRepo(
      id: id,
      ownerId: ownerId,
      isPrivate: private,
      permissions: {
        if (permissions is Map)
          for (final entry in permissions.entries)
            if (entry.key is String && entry.value is bool)
              entry.key as String: entry.value as bool,
      },
    );
  }

  /// Numeric repository id.
  final int id;

  /// Numeric owner id.
  final int ownerId;

  /// Whether it is private (or internal).
  final bool isPrivate;

  /// The caller's role flags.
  final Map<String, bool> permissions;
}

/// A child token from `POST /applications/{client_id}/token/scoped`, whose
/// answer proved a `selected` repository selection and exactly the requested
/// permissions.
final class GitHubScopedMint {
  /// Creates the mint.
  const GitHubScopedMint({
    required this.token,
    required this.expiresAt,
    required this.requestId,
  });

  /// The one-repository `ghu_`.
  final String token;

  /// When it expires, or null when GitHub did not say.
  final DateTime? expiresAt;

  /// GitHub's `x-github-request-id` for the mint, when shaped like one.
  final String? requestId;
}

/// A one-repository installation token from `POST
/// /app/installations/{id}/access_tokens`, with GitHub's own account of what
/// it covers.
final class GitHubInstallationMint {
  /// Creates the mint.
  const GitHubInstallationMint({
    required this.token,
    required this.expiresAt,
    required this.repositorySelection,
    required this.repositoryIds,
    required this.permissions,
    required this.requestId,
  });

  /// The `ghs_` token.
  final String token;

  /// When it expires, or null when GitHub did not say.
  final DateTime? expiresAt;

  /// `selected`.
  final String repositorySelection;

  /// The repository ids it covers (exactly one).
  final List<int> repositoryIds;

  /// The permissions it carries.
  final Map<String, String> permissions;

  /// GitHub's `x-github-request-id` for the mint, when shaped like one.
  final String? requestId;
}

final RegExp _requestIdShape = RegExp(r'^[A-Fa-f0-9:]{1,64}$');

String? _requestId(UpstreamResponse response) {
  final id = response.headers['x-github-request-id'];
  return id != null && _requestIdShape.hasMatch(id) ? id : null;
}

/// GitHub calls, all to fixed hosts. Error bodies are read only to pick a
/// wire code and never forwarded.
final class GitHubApi {
  /// Creates the client.
  GitHubApi(this._http, this._creds, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final UpstreamHttp _http;
  final GitHubCredentials _creds;
  final DateTime Function() _clock;
  String _keyPem = '';
  RSAPrivateKey? _key;
  String _jwt = '';
  DateTime? _jwtIssuedAt;

  static final Uri _tokenUrl = Uri.parse(
    'https://github.com/login/oauth/access_token',
  );

  static Map<String, String> _apiHeaders(String token) => {
    'accept': 'application/vnd.github+json',
    'x-github-api-version': githubApiVersion,
    'authorization': 'Bearer $token',
  };

  String _basic(String secret) =>
      'Basic ${base64.encode(utf8.encode('${_creds.clientId}:$secret'))}';

  Future<GitHubTokens> _token(Map<String, String> fields) =>
      withDualSecret(_creds.clientSecret, (secret, _) async {
        final response = await sendUpstream(
          _http,
          UpstreamRequest.form(_tokenUrl, {
            'client_id': _creds.clientId,
            'client_secret': secret,
            ...fields,
          }),
        );
        final json = response.jsonObject;
        final error = json?['error'];
        if (error is String) {
          if (error == 'incorrect_client_credentials' ||
              error == 'invalid_client') {
            throw const InvalidClientCredentials();
          }
          // GitHub's own codes for a dead code or token, besides the shared
          // refresh table.
          if (oauthRefreshRejectedErrors.contains(error) ||
              error == 'bad_verification_code' ||
              error == 'expired_token') {
            throw GrantRejected(logSlug([error, json?['error_description']]));
          }
          throw const ConnectException(ConnectErrorCode.providerUnavailable);
        }
        if (!response.ok || json == null) {
          throw const ConnectException(ConnectErrorCode.providerUnavailable);
        }
        final access = json['access_token'];
        final expiresIn = intField(json['expires_in']);
        final refresh = json['refresh_token'];
        // Non-expiring tokens mean the App has expiry switched off: refuse
        // rather than seal a token that can never be rotated.
        if (access is! String ||
            !access.startsWith('ghu_') ||
            expiresIn == null ||
            expiresIn <= 0 ||
            refresh is! String ||
            !refresh.startsWith('ghr_')) {
          // No refresh token is the App's "Expire user authorization tokens"
          // switched off.
          throw ConnectException(
            ConnectErrorCode.accessDenied,
            reason: refresh is String && refresh.startsWith('ghr_')
                ? 'github_token_shape'
                : 'github_token_expiry_off',
          );
        }
        final now = _clock().toUtc();
        return GitHubTokens(
          access: access,
          accessExpiresAt: now.add(Duration(seconds: expiresIn)),
          refresh: refresh,
        );
      });

  /// Exchanges an authorization code (claim). A rejected code answers
  /// `access_denied`.
  Future<GitHubTokens> exchangeCode({
    required String code,
    required String redirectUri,
    required String codeVerifier,
  }) async {
    try {
      return await _token({
        'code': code,
        'redirect_uri': redirectUri,
        'code_verifier': codeVerifier,
      });
    } on GrantRejected catch (e) {
      throw ConnectException(ConnectErrorCode.accessDenied, reason: e.reason);
    }
  }

  /// Rotates a `ghr_` refresh token. A rejected token answers
  /// `needs_sign_in`.
  Future<GitHubTokens> refresh(String refreshToken) async {
    try {
      return await _token({
        'grant_type': 'refresh_token',
        'refresh_token': refreshToken,
      });
    } on GrantRejected {
      throw const ConnectException(ConnectErrorCode.needsSignIn);
    }
  }

  Future<UpstreamResponse> _api(
    String method,
    String path,
    String token, {
    Map<String, String>? query,
  }) async {
    final response = await sendUpstream(
      _http,
      UpstreamRequest(
        method,
        Uri.https('api.github.com', path, query),
        headers: _apiHeaders(token),
      ),
    );
    if (response.status == 401) {
      throw const ConnectException(ConnectErrorCode.needsSignIn);
    }
    if (response.status == 403 &&
        response.headers['x-ratelimit-remaining'] == '0') {
      throw const ConnectException(ConnectErrorCode.rateLimited);
    }
    return response;
  }

  /// `GET /user`; the token must belong to a `User`.
  Future<GitHubUser> user(String token) async {
    final response = await _api('GET', '/user', token);
    final json = response.jsonObject;
    final id = json?['id'];
    final login = json?['login'];
    if (!response.ok || id is! int || login is! String) {
      throw ConnectException(
        ConnectErrorCode.accessDenied,
        reason: 'github_user_http_${response.status}',
      );
    }
    if (json?['type'] != 'User') {
      throw const ConnectException(
        ConnectErrorCode.accessDenied,
        reason: 'github_not_a_user',
      );
    }
    return GitHubUser(id: id, login: login);
  }

  /// `GET /user/installations`, every page (at most 1000 installations), of
  /// this app only.
  Future<List<GitHubInstallation>> installations(String token) async {
    final out = <GitHubInstallation>[];
    for (var page = 1; page <= 10; page++) {
      final response = await _api(
        'GET',
        '/user/installations',
        token,
        query: {'per_page': '100', 'page': '$page'},
      );
      final items = response.jsonObject?['installations'];
      if (!response.ok || items is! List) {
        throw const ConnectException(ConnectErrorCode.accessDenied);
      }
      for (final item in items) {
        final installation = GitHubInstallation.tryParse(item);
        if (installation != null && installation.appId == _creds.appId) {
          out.add(installation);
        }
      }
      if (items.length < 100) {
        break;
      }
    }
    return out;
  }

  /// `GET /repos/{owner}/{name}` as the person.
  Future<GitHubRepo> repo(String token, String owner, String name) async {
    final response = await _api('GET', '/repos/$owner/$name', token);
    if (response.status == 404 || response.status == 403) {
      throw const ConnectException(ConnectErrorCode.accessDenied);
    }
    final repo = GitHubRepo.tryParse(response.jsonObject);
    if (!response.ok || repo == null) {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    return repo;
  }

  /// Mints a one-repository child of [parent]. GitHub intersects the
  /// person's role, SSO, rulesets and the installation with the request.
  /// The answer must name exactly [permissions] (and, when it lists them,
  /// exactly [repoId]); anything else is refused.
  Future<GitHubScopedMint> scoped({
    required String parent,
    required int targetId,
    required int repoId,
    required Map<String, String> permissions,
  }) => withDualSecret(_creds.clientSecret, (secret, _) async {
    final response = await sendUpstream(
      _http,
      UpstreamRequest.json(
        'POST',
        Uri.https(
          'api.github.com',
          '/applications/${_creds.clientId}/token/scoped',
        ),
        {
          'access_token': parent,
          'target_id': targetId,
          'repository_ids': [repoId],
          'permissions': permissions,
        },
        headers: {
          'accept': 'application/vnd.github+json',
          'x-github-api-version': githubApiVersion,
          'authorization': _basic(secret),
        },
      ),
    );
    switch (response.status) {
      case 200 || 201:
        break;
      case 401:
        throw const InvalidClientCredentials();
      case 404:
        // Unknown parent token, or (during a rotation) unknown credentials.
        throw const ConnectException(ConnectErrorCode.accessDenied);
      case 422:
        throw const ConnectException(ConnectErrorCode.accessDenied);
      default:
        throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    final json = response.jsonObject;
    final token = json?['token'];
    if (json == null || token is! String || !token.startsWith('ghu_')) {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    // GitHub's answer names the selection and permissions (under
    // `installation`) but no repository list; the request named [repoId].
    if (!scopedTokenMatches(
      json,
      repoId: repoId,
      permissions: permissions,
      requireRepositories: false,
    )) {
      try {
        await deleteToken(token);
      } on Object {
        // Refused either way; the child dies with its parent's expiry.
      }
      throw const ConnectException(ConnectErrorCode.accessDenied);
    }
    final expires = json['expires_at'];
    return GitHubScopedMint(
      token: token,
      expiresAt: expires is String ? DateTime.tryParse(expires)?.toUtc() : null,
      requestId: _requestId(response),
    );
  });

  Future<void> _delete(String path, String token) =>
      withDualSecret(_creds.clientSecret, (secret, _) async {
        final response = await sendUpstream(
          _http,
          UpstreamRequest.json(
            'DELETE',
            Uri.https('api.github.com', path),
            {'access_token': token},
            headers: {
              'accept': 'application/vnd.github+json',
              'x-github-api-version': githubApiVersion,
              'authorization': _basic(secret),
            },
          ),
        );
        // 404/422: the token or grant is already gone, which is the goal.
        if (response.ok || response.status == 404 || response.status == 422) {
          return;
        }
        if (response.status == 401) {
          throw const InvalidClientCredentials();
        }
        throw const ConnectException(ConnectErrorCode.providerUnavailable);
      });

  // ------------------------------------------------------ App installations

  /// How long one App JWT is reused: it lives nine minutes.
  static const Duration appJwtReuse = Duration(minutes: 8);

  /// The App JWT (RS256, `iss` = app id, issued a minute in the past for
  /// clock skew, nine minutes of life: GitHub caps it at ten), reused for
  /// [appJwtReuse]. The parsed key is kept until the key's value changes
  /// (a file-backed key is re-read on rotation).
  String _appJwt() {
    final pem = _creds.privateKey.value;
    if (pem.isEmpty) {
      throw const ConnectException(
        ConnectErrorCode.providerUnavailable,
        reason: 'github_app_key_missing',
      );
    }
    final now = _clock().toUtc();
    final issued = _jwtIssuedAt;
    if (pem == _keyPem &&
        issued != null &&
        now.difference(issued) < appJwtReuse &&
        !now.isBefore(issued)) {
      return _jwt;
    }
    try {
      var key = _key;
      if (key == null || pem != _keyPem) {
        key = RSAPrivateKey(normalizePem(pem));
        _key = key;
        _keyPem = pem;
      }
      final seconds = now.millisecondsSinceEpoch ~/ 1000;
      _jwt = JWT({
        'iss': '${_creds.appId}',
        'iat': seconds - 60,
        'exp': seconds + 9 * 60,
      }).sign(key, algorithm: JWTAlgorithm.RS256, noIssueAt: true);
      _jwtIssuedAt = now;
      return _jwt;
    } on Object {
      _key = null;
      _keyPem = '';
      _jwtIssuedAt = null;
      throw const ConnectException(
        ConnectErrorCode.providerUnavailable,
        reason: 'github_app_key_unreadable',
      );
    }
  }

  Future<UpstreamResponse> _app(String method, String path, {Object? json}) =>
      sendUpstream(
        _http,
        json == null
            ? UpstreamRequest(
                method,
                Uri.https('api.github.com', path),
                headers: _apiHeaders(_appJwt()),
              )
            : UpstreamRequest.json(
                method,
                Uri.https('api.github.com', path),
                json,
                headers: _apiHeaders(_appJwt()),
              ),
      );

  GitHubInstallation? _ownInstallation(UpstreamResponse response) {
    final installation = GitHubInstallation.tryParse(response.jsonObject);
    if (installation == null || installation.appId != _creds.appId) {
      throw const ConnectException(
        ConnectErrorCode.providerUnavailable,
        reason: 'github_installation_shape',
      );
    }
    return installation;
  }

  /// The installation of this App that covers [owner]/[name]
  /// (`GET /repos/{o}/{r}/installation`, App JWT), or null when none does:
  /// not installed on the owner, or installed without this repository.
  Future<GitHubInstallation?> repoInstallation(
    String owner,
    String name,
  ) async {
    final response = await _app('GET', '/repos/$owner/$name/installation');
    if (response.status == 404) {
      return null;
    }
    if (!response.ok) {
      throw ConnectException(
        ConnectErrorCode.providerUnavailable,
        reason: 'github_repo_installation_http_${response.status}',
      );
    }
    return _ownInstallation(response);
  }

  /// The installation of this App on the account [owner]
  /// (`GET /users/{owner}/installation`, App JWT; organizations included),
  /// or null when it is not installed there.
  Future<GitHubInstallation?> accountInstallation(String owner) async {
    final response = await _app('GET', '/users/$owner/installation');
    if (response.status == 404) {
      return null;
    }
    if (!response.ok) {
      throw ConnectException(
        ConnectErrorCode.providerUnavailable,
        reason: 'github_account_installation_http_${response.status}',
      );
    }
    return _ownInstallation(response);
  }

  /// Mints an installation token for exactly repository [repoId] with
  /// exactly [permissions]. An answer that covers anything else is revoked
  /// (`DELETE /installation/token`) and refused.
  Future<GitHubInstallationMint> installationToken({
    required int installationId,
    required int repoId,
    required Map<String, String> permissions,
  }) async {
    final response = await _app(
      'POST',
      '/app/installations/$installationId/access_tokens',
      json: {
        'repository_ids': [repoId],
        'permissions': permissions,
      },
    );
    final json = response.jsonObject;
    switch (response.status) {
      case 200 || 201:
        break;
      case 403:
        final message = '${json?['message'] ?? ''}'.toLowerCase();
        throw message.contains('suspended')
            ? const ConnectException(ConnectErrorCode.suspended)
            : const ConnectException(
                ConnectErrorCode.accessDenied,
                reason: 'github_installation_token_forbidden',
              );
      case 404:
        throw const ConnectException(ConnectErrorCode.notInstalled);
      case 422:
        // The repository is not in the installation, or the App lacks a
        // permission the scope asks for (an App misconfiguration).
        final message = '${json?['message'] ?? ''}'.toLowerCase();
        throw message.contains('permission')
            ? const ConnectException(
                ConnectErrorCode.accessDenied,
                reason: 'github_app_permission_missing',
              )
            : const ConnectException(ConnectErrorCode.repoNotSelected);
      default:
        throw ConnectException(
          ConnectErrorCode.providerUnavailable,
          reason: 'github_installation_token_http_${response.status}',
        );
    }
    final token = json?['token'];
    if (json == null || token is! String || !token.startsWith('ghs_')) {
      throw const ConnectException(
        ConnectErrorCode.providerUnavailable,
        reason: 'github_installation_token_shape',
      );
    }
    if (!scopedTokenMatches(json, repoId: repoId, permissions: permissions) ||
        json['repository_selection'] != 'selected') {
      await revokeInstallationToken(token);
      throw const ConnectException(
        ConnectErrorCode.accessDenied,
        reason: 'github_installation_token_too_wide',
      );
    }
    final listed = json['repositories'];
    final expires = json['expires_at'];
    return GitHubInstallationMint(
      token: token,
      expiresAt: expires is String ? DateTime.tryParse(expires)?.toUtc() : null,
      repositorySelection: 'selected',
      repositoryIds: listed is List
          ? [
              for (final r in listed)
                if (r is Map && r['id'] is int) r['id'] as int,
            ]
          : [repoId],
      permissions: permissions,
      requestId: _requestId(response),
    );
  }

  /// Revokes an installation token with itself (`DELETE
  /// /installation/token`), best effort: it expires within the hour.
  Future<void> revokeInstallationToken(String token) async {
    try {
      await sendUpstream(
        _http,
        UpstreamRequest(
          'DELETE',
          Uri.https('api.github.com', '/installation/token'),
          headers: _apiHeaders(token),
        ),
      );
    } on Object {
      // Refused either way.
    }
  }

  /// Posts a single inline pull-request review comment with an installation
  /// token (`POST /repos/{owner}/{name}/pulls/{prNumber}/comments`).
  ///
  /// Classifies out-of-diff 422 rejections separately from other failures and
  /// throws [ConnectErrorCode.rateLimited] on GitHub rate-limit answers.
  Future<({GitHubReviewCommentStatus status, int? commentId})>
  postPullRequestReviewComment({
    required String installationToken,
    required String owner,
    required String name,
    required int prNumber,
    required String commitSha,
    required String path,
    required int line,
    required String side,
    required String body,
    int? startLine,
    String? startSide,
  }) async {
    final payload = <String, Object?>{
      'commit_id': commitSha,
      'path': path,
      'body': body,
      'line': line,
      'side': side,
      'start_line': ?startLine,
      if (startLine != null) 'start_side': startSide ?? side,
    };
    final UpstreamResponse response;
    try {
      response = await _http.send(
        UpstreamRequest.json(
          'POST',
          Uri.https(
            'api.github.com',
            '/repos/$owner/$name/pulls/$prNumber/comments',
          ),
          payload,
          headers: _apiHeaders(installationToken),
        ),
      );
    } on UpstreamUnavailable {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    if (response.status == 200 || response.status == 201) {
      final id = response.jsonObject?['id'];
      return (
        status: GitHubReviewCommentStatus.posted,
        commentId: id is int ? id : null,
      );
    }
    if ((response.status == 403 &&
            response.headers['x-ratelimit-remaining'] == '0') ||
        response.status == 429) {
      throw const ConnectException(ConnectErrorCode.rateLimited);
    }
    if (response.status >= 500) {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    if (response.status == 422 &&
        response.text.contains('pull_request_review_thread.')) {
      return (status: GitHubReviewCommentStatus.outOfDiff, commentId: null);
    }
    return (status: GitHubReviewCommentStatus.failed, commentId: null);
  }

  /// Posts one reply inside an inline review-comment thread with an
  /// installation token
  /// (`POST /repos/{owner}/{name}/pulls/{prNumber}/comments/{id}/replies`).
  ///
  /// Answers the reply's id, or null when GitHub refused it (no such thread,
  /// a closed conversation, an invalid body). Throws
  /// [ConnectErrorCode.rateLimited] on GitHub rate-limit answers.
  Future<({bool posted, int? commentId})> replyToPullRequestReviewComment({
    required String installationToken,
    required String owner,
    required String name,
    required int prNumber,
    required int parentCommentId,
    required String body,
  }) async {
    final UpstreamResponse response;
    try {
      response = await _http.send(
        UpstreamRequest.json(
          'POST',
          Uri.https(
            'api.github.com',
            '/repos/$owner/$name/pulls/$prNumber/comments/$parentCommentId'
                '/replies',
          ),
          {'body': body},
          headers: _apiHeaders(installationToken),
        ),
      );
    } on UpstreamUnavailable {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    if (response.status == 200 || response.status == 201) {
      final id = response.jsonObject?['id'];
      return (posted: true, commentId: id is int ? id : null);
    }
    if ((response.status == 403 &&
            response.headers['x-ratelimit-remaining'] == '0') ||
        response.status == 429) {
      throw const ConnectException(ConnectErrorCode.rateLimited);
    }
    if (response.status >= 500) {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    return (posted: false, commentId: null);
  }

  /// Leaves the bot's claim reaction on one inline review comment with an
  /// installation token
  /// (`POST /repos/{owner}/{name}/pulls/comments/{id}/reactions`).
  ///
  /// GitHub answers 201 for a new reaction and 200 for one the bot had left
  /// already. Throws [ConnectErrorCode.rateLimited] on rate-limit answers.
  Future<GitHubReviewReactionStatus> reactToPullRequestReviewComment({
    required String installationToken,
    required String owner,
    required String name,
    required int commentId,
  }) async {
    final UpstreamResponse response;
    try {
      response = await _http.send(
        UpstreamRequest.json(
          'POST',
          Uri.https(
            'api.github.com',
            '/repos/$owner/$name/pulls/comments/$commentId/reactions',
          ),
          {'content': connectReviewClaimReaction},
          headers: _apiHeaders(installationToken),
        ),
      );
    } on UpstreamUnavailable {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    if (response.status == 201) {
      return GitHubReviewReactionStatus.created;
    }
    if (response.status == 200) {
      return GitHubReviewReactionStatus.exists;
    }
    if ((response.status == 403 &&
            response.headers['x-ratelimit-remaining'] == '0') ||
        response.status == 429) {
      throw const ConnectException(ConnectErrorCode.rateLimited);
    }
    if (response.status >= 500) {
      throw const ConnectException(ConnectErrorCode.providerUnavailable);
    }
    return GitHubReviewReactionStatus.failed;
  }

  /// Submits one pull-request review with an installation token
  /// (`POST /repos/{owner}/{name}/pulls/{prNumber}/reviews`): [body], its
  /// inline [comments] and [event].
  ///
  /// A 422 answers [GitHubReviewStatus.unprocessable] (GitHub refuses the
  /// whole review when one inline anchor is outside the diff). A timeout or
  /// a 5xx does not say the review was refused: GitHub often finishes
  /// writing a large one after it stopped answering, so the pull request is
  /// read once ([_findSubmittedReview]) and a review that is there is
  /// answered as posted. Throws
  /// [ConnectErrorCode.rateLimited] on GitHub rate-limit answers,
  /// [ConnectErrorCode.providerUnavailable] on an outage and
  /// [ConnectErrorCode.accessDenied] on any other refusal.
  Future<({GitHubReviewStatus status, int? reviewId})> submitPullRequestReview({
    required String installationToken,
    required String owner,
    required String name,
    required int prNumber,
    required GitHubReviewEvent event,
    required String body,
    required List<GitHubReviewCommentInput> comments,
  }) async {
    final payload = <String, Object?>{
      'event': event.wire,
      'body': body,
      if (comments.isNotEmpty)
        'comments': [
          for (final c in comments)
            {
              'path': c.path,
              'line': c.line,
              'side': c.side,
              'body': c.body,
              'start_line': ?c.startLine,
              if (c.startLine != null) 'start_side': c.startSide ?? c.side,
            },
        ],
    };
    final sentAt = _clock().toUtc();
    Future<({GitHubReviewStatus status, int? reviewId})> unanswered() async {
      final id = await _findSubmittedReview(
        installationToken: installationToken,
        owner: owner,
        name: name,
        prNumber: prNumber,
        event: event,
        body: body,
        sentAt: sentAt,
      );
      if (id == null) {
        throw const ConnectException(ConnectErrorCode.providerUnavailable);
      }
      return (status: GitHubReviewStatus.posted, reviewId: id);
    }

    final UpstreamResponse response;
    try {
      response = await _http.send(
        UpstreamRequest.json(
          'POST',
          Uri.https(
            'api.github.com',
            '/repos/$owner/$name/pulls/$prNumber/reviews',
          ),
          payload,
          headers: _apiHeaders(installationToken),
          timeout: upstreamReviewTimeout,
        ),
      );
    } on UpstreamUnavailable {
      return unanswered();
    }
    if (response.status == 200 || response.status == 201) {
      final id = response.jsonObject?['id'];
      return (
        status: GitHubReviewStatus.posted,
        reviewId: id is int ? id : null,
      );
    }
    if ((response.status == 403 &&
            response.headers['x-ratelimit-remaining'] == '0') ||
        response.status == 429) {
      throw const ConnectException(ConnectErrorCode.rateLimited);
    }
    if (response.status >= 500) {
      return unanswered();
    }
    if (response.status == 422) {
      return (status: GitHubReviewStatus.unprocessable, reviewId: null);
    }
    throw const ConnectException(
      ConnectErrorCode.accessDenied,
      reason: 'github_review_refused',
    );
  }

  /// How many of a pull request's newest reviews [_findSubmittedReview]
  /// reads: the bot's own is the newest unless people reviewed in the same
  /// seconds.
  static const int _newestReviewsRead = 3;

  /// How far before the submit a review may say it was submitted and still
  /// be that submit: the two clocks differ.
  static const Duration _submitClockSkew = Duration(minutes: 1);

  static final RegExp _lastPage = RegExp(
    r'<[^>]*[?&]page=(\d+)[^>]*>;\s*rel="last"',
  );

  /// [text] as two copies of one review body compare: GitHub answers its
  /// own line endings and outer whitespace, and the mention break is not
  /// relied on to come back.
  static String _reviewText(String text) => text
      .replaceAll('\r\n', '\n')
      .replaceAll(connectMentionBreak, '')
      .trim();

  /// The id of the review a submit GitHub never answered left on the pull
  /// request, or null when there is none: the bot's own ([botLogin]), saying
  /// [event] and exactly [body], submitted since [sentAt]. Reviews are read
  /// one a page, newest first, since a page of long reviews is more than one
  /// answer may carry. Best effort: a pull request that cannot be read has no
  /// such review.
  Future<int?> _findSubmittedReview({
    required String installationToken,
    required String owner,
    required String name,
    required int prNumber,
    required GitHubReviewEvent event,
    required String body,
    required DateTime sentAt,
  }) async {
    final state = switch (event) {
      GitHubReviewEvent.comment => 'COMMENTED',
      GitHubReviewEvent.approve => 'APPROVED',
      GitHubReviewEvent.requestChanges => 'CHANGES_REQUESTED',
    };
    final wanted = _reviewText(body);
    final earliest = sentAt.subtract(_submitClockSkew);
    Future<UpstreamResponse> page(int number) => _http.send(
      UpstreamRequest(
        'GET',
        Uri.https(
          'api.github.com',
          '/repos/$owner/$name/pulls/$prNumber/reviews',
          {'per_page': '1', 'page': '$number'},
        ),
        headers: _apiHeaders(installationToken),
      ),
    );
    int? match(UpstreamResponse response) {
      final Object? items;
      try {
        items = jsonDecode(response.text);
      } on FormatException {
        return null;
      }
      if (response.status != 200 || items is! List || items.isEmpty) {
        return null;
      }
      final item = items.first;
      if (item is! Map) {
        return null;
      }
      final user = item['user'];
      final login = user is Map ? user['login'] : null;
      final id = item['id'];
      final text = item['body'];
      final submitted = item['submitted_at'];
      final at = submitted is String ? DateTime.tryParse(submitted) : null;
      return id is int &&
              login is String &&
              login.toLowerCase() == botLogin.toLowerCase() &&
              item['state'] == state &&
              text is String &&
              _reviewText(text) == wanted &&
              at != null &&
              !at.toUtc().isBefore(earliest)
          ? id
          : null;
    }

    try {
      final first = await page(1);
      final last = int.tryParse(
        _lastPage.firstMatch(first.headers['link'] ?? '')?.group(1) ?? '',
      );
      if (last == null || last <= 1) {
        return match(first);
      }
      for (
        var number = last;
        number >= 1 && number > last - _newestReviewsRead;
        number--
      ) {
        final id = match(number == 1 ? first : await page(number));
        if (id != null) {
          return id;
        }
      }
      return null;
    } on UpstreamUnavailable {
      return null;
    }
  }

  /// The App bot's login: who its reviews are by.
  String get botLogin => '${_creds.appSlug}[bot]';

  /// Dismisses every approval or request for changes the App's own bot
  /// still holds on a pull request, so a review that only comments does not
  /// leave an older verdict standing. Only the bot's own reviews
  /// ([botLogin]) are touched, never a person's. Best effort: a pull request
  /// whose reviews cannot be listed or dismissed keeps them, and the count
  /// of dismissed reviews is answered.
  Future<int> dismissBotVerdicts({
    required String installationToken,
    required String owner,
    required String name,
    required int prNumber,
    required String message,
  }) async {
    final standing = <int>[];
    try {
      for (var page = 1; page <= 10; page++) {
        final response = await _http.send(
          UpstreamRequest(
            'GET',
            Uri.https(
              'api.github.com',
              '/repos/$owner/$name/pulls/$prNumber/reviews',
              {'per_page': '100', 'page': '$page'},
            ),
            headers: _apiHeaders(installationToken),
          ),
        );
        final Object? items;
        try {
          items = jsonDecode(response.text);
        } on FormatException {
          return 0;
        }
        if (response.status != 200 || items is! List) {
          return 0;
        }
        for (final item in items) {
          if (item is! Map) {
            continue;
          }
          final user = item['user'];
          final login = user is Map ? user['login'] : null;
          final id = item['id'];
          final state = item['state'];
          if (id is int &&
              login is String &&
              login.toLowerCase() == botLogin.toLowerCase() &&
              (state == 'APPROVED' || state == 'CHANGES_REQUESTED')) {
            standing.add(id);
          }
        }
        if (items.length < 100) {
          break;
        }
      }
      var dismissed = 0;
      for (final id in standing) {
        final response = await _http.send(
          UpstreamRequest.json(
            'PUT',
            Uri.https(
              'api.github.com',
              '/repos/$owner/$name/pulls/$prNumber/reviews/$id/dismissals',
            ),
            {'message': message, 'event': 'DISMISS'},
            headers: _apiHeaders(installationToken),
          ),
        );
        if (response.status == 200) {
          dismissed++;
        }
      }
      return dismissed;
    } on UpstreamUnavailable {
      return 0;
    }
  }

  /// Revokes one token (`DELETE /applications/{client_id}/token`). Never the
  /// whole authorization: on a shared App that would sign the person out of
  /// every other server too.
  Future<void> deleteToken(String token) =>
      _delete('/applications/${_creds.clientId}/token', token);
}
