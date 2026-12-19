/// Whether [uri] names this device or the network it sits on rather than
/// the open web: `localhost`, a name under `.localhost`, `.local`,
/// `.internal`, `.lan` or `.home.arpa`, a bare one-word host, or an address
/// literal that is loopback, private, link-local, carrier-shared or
/// unspecified.
///
/// A board is written by other members and by agents. An address like this
/// one, loaded the moment a board opens, would have every viewer's device
/// call a service only that viewer can reach. So a board loads it only when
/// its viewer asks. A public name that resolves to a private address is not
/// caught here: nothing on the client can see that.
bool canvasIsLocalAddress(Uri uri) {
  var host = uri.host.toLowerCase();
  if (host.endsWith('.')) {
    host = host.substring(0, host.length - 1);
  }
  if (host.isEmpty) {
    return true;
  }
  if (host.contains(':')) {
    return _isLocalV6(host);
  }
  final v4 = _v4(host);
  if (v4 != null) {
    return _isLocalV4(v4);
  }
  // A host whose last label is a number is an address to a browser, dotted
  // quad or not (`2130706433`, `0x7f.1`, `0177.0.0.1`): no site on the open
  // web is named that way, since no top-level domain is a number.
  if (RegExp(r'^(0x[0-9a-f]*|[0-9]+)$').hasMatch(host.split('.').last)) {
    return true;
  }
  return !host.contains('.') ||
      const [
        '.localhost',
        '.local',
        '.internal',
        '.lan',
        '.home.arpa',
      ].any(host.endsWith);
}

List<int>? _v4(String host) {
  final parts = host.split('.');
  if (parts.length != 4) {
    return null;
  }
  final out = <int>[];
  for (final part in parts) {
    final n = RegExp(r'^[0-9]{1,3}$').hasMatch(part) ? int.parse(part) : 256;
    if (n > 255 || (part.length > 1 && part.startsWith('0'))) {
      return null;
    }
    out.add(n);
  }
  return out;
}

bool _isLocalV4(List<int> a) =>
    a[0] == 0 ||
    a[0] == 10 ||
    a[0] == 127 ||
    (a[0] == 100 && a[1] >= 64 && a[1] <= 127) ||
    (a[0] == 169 && a[1] == 254) ||
    (a[0] == 172 && a[1] >= 16 && a[1] <= 31) ||
    (a[0] == 192 && a[1] == 168) ||
    a[0] >= 224;

bool _isLocalV6(String host) {
  final mapped = RegExp(r'^::ffff:([0-9.]+)$').firstMatch(host);
  if (mapped != null) {
    final v4 = _v4(mapped.group(1)!);
    return v4 == null || _isLocalV4(v4);
  }
  final first = int.tryParse(host.split(':').first, radix: 16);
  return host == '::' ||
      host == '::1' ||
      host.startsWith('::') ||
      first == null ||
      // fc00::/7 (unique local), fe80::/10 (link-local), ff00::/8.
      (first & 0xfe00) == 0xfc00 ||
      (first & 0xffc0) == 0xfe80 ||
      (first & 0xff00) == 0xff00;
}
