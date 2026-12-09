import 'dart:io';

import 'package:cc_domain/cc_domain.dart' show NetworkException;
import 'package:cc_harness_runtime/cc_harness_runtime.dart'
    show isNonPublicAddress;
import 'package:rhttp/rhttp.dart';

/// Which addresses the newsfeed may fetch from.
///
/// A feed URL is typed by a workspace member, and every link after it (an
/// article page, a site's homepage, each redirect hop) is the publisher's.
/// None of them may reach the server's own network: loopback, private ranges,
/// link-local cloud metadata. A literal address is judged by [admit] before
/// the request; a name is judged where the client resolves it ([resolve]), so
/// the address a request dials is the one that was judged, never a second
/// lookup an attacker's DNS answers differently.
final class NewsfeedAddressPolicy {
  /// A policy that resolves names through `lookup`.
  NewsfeedAddressPolicy({required this._lookup});

  /// The production policy, over the system resolver.
  NewsfeedAddressPolicy.system() : this(lookup: InternetAddress.lookup);

  final Future<List<InternetAddress>> Function(String host) _lookup;

  /// DNS settings for a client the newsfeed fetches through: every name it
  /// dials resolves through [resolve].
  DnsSettings get dnsSettings => DnsSettings.dynamic(resolver: resolve);

  /// [base] as the settings of a client the newsfeed fetches through.
  ///
  /// Redirects are off, because [follow] admits each hop itself. Every name
  /// resolves through [resolve]. And no proxy: a proxy would resolve the
  /// target's name itself, past [resolve], and the policy would judge only
  /// the proxy's own address. That is how every guarded outbound client here
  /// connects, and a feed host reachable only through a proxy is not fetched.
  /// rhttp's `copyWith` cannot set [ProxySettings.noProxy] (it is the value
  /// that means "keep"), so every field is carried over by name.
  ClientSettings clientSettings([
    ClientSettings base = const ClientSettings(),
  ]) => ClientSettings(
    baseUrl: base.baseUrl,
    cookieSettings: base.cookieSettings,
    httpVersionPref: base.httpVersionPref,
    timeoutSettings: base.timeoutSettings,
    throwOnStatusCode: base.throwOnStatusCode,
    proxySettings: const ProxySettings.noProxy(),
    redirectSettings: const RedirectSettings.none(),
    tlsSettings: base.tlsSettings,
    dnsSettings: dnsSettings,
    userAgent: base.userAgent,
  );

  /// Throws a [NetworkException] unless [uri] is an http(s) URL this policy
  /// lets the newsfeed fetch. A name passes here and is judged in [resolve].
  ///
  /// The client reads a host its own way before it dials: it percent-decodes
  /// it, maps it through IDNA (full-width digits and ideographic full stops
  /// become ASCII) and reads any host whose last label is a number as IPv4,
  /// dialling that address without asking the resolver. So only two shapes
  /// pass, both of which it reads exactly as written here: a canonical IP
  /// literal that is public, and a plain ASCII hostname (letters, digits,
  /// hyphens, dots; an IDN in its `xn--` form). A Unicode hostname is refused
  /// rather than mapped here.
  void admit(Uri uri) {
    if (uri.scheme != 'http' && uri.scheme != 'https') {
      throw NetworkException('Refused a non-http(s) URL: $uri');
    }
    var host = uri.host.toLowerCase();
    if (host.endsWith('.')) {
      host = host.substring(0, host.length - 1);
    }
    if (host.isEmpty) {
      throw NetworkException('Refused a URL with no host: $uri');
    }
    if (host.contains(':')) {
      // An IPv6 literal. A zone (`%25en0`) names an interface, never public.
      final literal = host.contains('%')
          ? null
          : InternetAddress.tryParse(host);
      if (literal == null ||
          literal.type != InternetAddressType.IPv6 ||
          isNonPublicAddress(literal)) {
        throw NetworkException('Refused a non-public address: $uri');
      }
      return;
    }
    if (!_asciiHostname.hasMatch(host)) {
      throw NetworkException('Refused a host that is not plain ASCII: $uri');
    }
    if (host == 'localhost' || host.endsWith('.localhost')) {
      throw NetworkException('Refused a loopback host: $uri');
    }
    final lastLabel = host.substring(host.lastIndexOf('.') + 1);
    if (!lastLabel.startsWith('0x') &&
        !RegExp(r'^[0-9]+$').hasMatch(lastLabel)) {
      return;
    }
    // IPv4 in the client's eyes, whatever the spelling (`2130706433`,
    // `0x7f.1` and `0177.0.0.1` are all loopback): only the canonical dotted
    // quad is read, and every other numeric spelling is refused.
    final literal = _canonicalIpv4.hasMatch(host)
        ? InternetAddress.tryParse(host)
        : null;
    if (literal == null || isNonPublicAddress(literal)) {
      throw NetworkException('Refused a non-public address: $uri');
    }
  }

  /// Resolves [host] for the HTTP client, returning only addresses that are
  /// public, or none at all.
  ///
  /// Never throws: the client is native and expects a list. An empty answer
  /// fails the request as a connection error, the fetcher's own failure path.
  /// One non-public answer refuses the whole name, so a resolver cannot mix a
  /// private address in among public ones.
  Future<List<String>> resolve(String host) async {
    final List<InternetAddress> addresses;
    try {
      addresses = await _lookup(host);
    } on Object {
      return const [];
    }
    if (addresses.isEmpty || addresses.any(isNonPublicAddress)) {
      return const [];
    }
    return [for (final address in addresses) address.address];
  }

  /// Fetches [start] through [fetch], following up to [maxRedirects]
  /// `Location` hops itself and admitting every URL before it is requested.
  ///
  /// [fetch] must run on a client with redirects turned off: a redirect the
  /// client followed on its own would reach a URL nobody admitted. A redirect's
  /// response goes to [discard] before the next hop.
  Future<({R response, Uri uri})> follow<R extends HttpResponse>(
    Uri start, {
    required Future<R> Function(Uri uri) fetch,
    required int maxRedirects,
    Future<void> Function(R redirect)? discard,
  }) async {
    var current = start;
    for (var hop = 0; hop <= maxRedirects; hop++) {
      admit(current);
      final response = await fetch(current);
      final location = _header(response, 'location');
      if (response.statusCode ~/ 100 != 3 ||
          location == null ||
          location.isEmpty) {
        return (response: response, uri: current);
      }
      await discard?.call(response);
      current = current.resolve(location);
    }
    throw NetworkException('Stopped after $maxRedirects redirects: $start');
  }

  /// Case-insensitive lookup of [name] in a response's headers (reqwest
  /// lower-cases them; a canned test response may not).
  static String? _header(HttpResponse response, String name) {
    final direct = response.headerMap[name];
    if (direct != null) {
      return direct;
    }
    for (final entry in response.headerMap.entries) {
      if (entry.key.toLowerCase() == name) {
        return entry.value;
      }
    }
    return null;
  }

  /// A plain ASCII hostname: dot-separated labels of letters, digits and
  /// hyphens, which the client dials exactly as written (an IDN's `xn--` form
  /// included).
  static final RegExp _asciiHostname = RegExp(r'^[a-z0-9-]+(?:\.[a-z0-9-]+)*$');

  static final RegExp _canonicalIpv4 = RegExp(
    r'^(?:(?:25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.){3}'
    r'(?:25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$',
  );
}
