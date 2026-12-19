import 'dart:convert';

import 'package:http/http.dart' as http;

/// Reads how many pages a stored PDF has from [url], the server's
/// `/blob?…&pages=1` answer. Null when the server has no answer: the file
/// is not a PDF, or the request did not get through.
Future<int?> fetchPdfPageCount(Uri url) async {
  try {
    final response = await http.get(url).timeout(const Duration(seconds: 60));
    if (response.statusCode != 200) {
      return null;
    }
    final body = jsonDecode(response.body);
    final pages = body is Map<String, dynamic> ? body['pages'] : null;
    return pages is int && pages > 0 ? pages : null;
  } on Object {
    return null;
  }
}
