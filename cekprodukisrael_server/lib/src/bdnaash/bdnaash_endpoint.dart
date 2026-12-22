import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Proxies brand lookup requests to bdnaash.com for the Cek Produk Israel app.
class BdnaashEndpoint extends Endpoint {
  static final Uri _searchUri = Uri.parse('https://bdnaash.com/home/search');
  static final Uri _suggestionsUri = Uri.parse(
    'https://bdnaash.com/home/searchSuggestions',
  );

  /// Fetches search suggestions from bdnaash.com for [query].
  Future<BdnaashSuggestionsResult> searchSuggestions(
    Session session,
    String query,
  ) async {
    final json = await _postForm(_suggestionsUri, {'query': query});
    return BdnaashSuggestionsResult(
      status: json['status'] as bool?,
      msg: json['msg'] as String?,
      html: json['html'] as String?,
    );
  }

  /// Searches bdnaash.com for brand affiliation status matching [query].
  Future<BdnaashSearchResult> search(Session session, String query) async {
    final json = await _postForm(_searchUri, {
      'query': query,
      'type': 'Keyword',
    });
    return BdnaashSearchResult(
      status: json['status'] as bool?,
      msg: json['msg'] as String?,
      html: json['html'] as String?,
      statusClass: json['statusClass'] as String?,
    );
  }

  Future<Map<String, dynamic>> _postForm(
    Uri uri,
    Map<String, String> fields,
  ) async {
    final client = HttpClient();
    try {
      final request = await client.postUrl(uri);
      request.headers.contentType = ContentType(
        'application',
        'x-www-form-urlencoded',
        charset: 'utf-8',
      );
      request.headers.set(
        HttpHeaders.acceptHeader,
        'application/json, text/javascript, */*; q=0.01',
      );
      request.headers.set('X-Requested-With', 'XMLHttpRequest');

      final body = fields.entries
          .map(
            (e) =>
                '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value)}',
          )
          .join('&');
      request.write(body);

      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException(
          'bdnaash.com returned HTTP ${response.statusCode}',
          uri: uri,
        );
      }

      final decoded = jsonDecode(responseBody);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      throw const FormatException('Unexpected response format from bdnaash.com');
    } finally {
      client.close();
    }
  }
}
