import 'dart:convert';

import 'package:http/http.dart' as http;

/// Authenticated HTTP transport for the Coach backend.
///
/// Owns the two cross-cutting concerns every provider used to hand-roll:
/// 1. Attaching `Authorization: Bearer <token>` (and JSON content type on
///    bodied requests).
/// 2. The 401 -> token refresh -> retry-once flow. Exactly one retry, and
///    only after a successful refresh; concurrent 401s collapse into a single
///    refresh because `AuthProvider.refresh()` is single-flight.
///
/// The client is a transport only: it returns the raw [http.Response] and
/// never decides what a status code means for app state. Providers keep all
/// status-code handling, optimistic updates, and offline behavior.
///
/// Token access and refresh are injected as callbacks rather than a direct
/// `AuthProvider` dependency, so this class is unit-testable without
/// platform channels (see design D1).
class AuthedHttpClient {
  AuthedHttpClient({
    required String? Function() accessToken,
    required Future<bool> Function() refresh,
    http.Client? inner,
  })  : _accessToken = accessToken,
        _refresh = refresh,
        _inner = inner ?? http.Client();

  final String? Function() _accessToken;
  final Future<bool> Function() _refresh;
  final http.Client _inner;

  Future<http.Response> get(Uri url, {bool retryOn401 = true}) =>
      send('GET', url, retryOn401: retryOn401);

  Future<http.Response> post(Uri url, {Object? body, bool retryOn401 = true}) =>
      send('POST', url, body: body, retryOn401: retryOn401);

  Future<http.Response> put(Uri url, {Object? body, bool retryOn401 = true}) =>
      send('PUT', url, body: body, retryOn401: retryOn401);

  Future<http.Response> patch(Uri url, {Object? body, bool retryOn401 = true}) =>
      send('PATCH', url, body: body, retryOn401: retryOn401);

  Future<http.Response> delete(Uri url, {bool retryOn401 = true}) =>
      send('DELETE', url, retryOn401: retryOn401);

  Future<http.Response> send(
    String method,
    Uri url, {
    Object? body,
    bool retryOn401 = true,
  }) async {
    final token = _accessToken();
    if (token == null || token.isEmpty) {
      // Programmer error: callers guard for the missing-token case themselves
      // because the desired behavior differs per call site (silent no-op,
      // `return false`, offline delete...). See design D4.
      throw StateError(
          'AuthedHttpClient used without an access token for $method $url');
    }

    // `Client.send` yields a StreamedResponse; the body is buffered so callers
    // get a plain Response with a readable `body`.
    final response =
        await http.Response.fromStream(await _inner.send(_request(method, url, token, body)));
    if (response.statusCode != 401 || !retryOn401) {
      return response;
    }

    final refreshed = await _refresh();
    if (!refreshed) {
      return response;
    }

    final newToken = _accessToken();
    if (newToken == null || newToken.isEmpty) {
      return response;
    }
    return http.Response.fromStream(
        await _inner.send(_request(method, url, newToken, body)));
  }

  http.Request _request(String method, Uri url, String token, Object? body) {
    final request = http.Request(method, url);
    request.headers['Authorization'] = 'Bearer $token';
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = body is String ? body : jsonEncode(body);
    }
    return request;
  }
}

/// Parses a JSON list body that may arrive in any of the envelopes the
/// backend has used over time: `{"results": [...]}`, `{"items": [...]}`, or
/// a bare `[...]`.
List<dynamic> parseEnvelope(String body) {
  final decoded = jsonDecode(body);
  if (decoded is Map) {
    return (decoded['results'] ?? decoded['items'] ?? <dynamic>[]) as List<dynamic>;
  }
  return decoded as List<dynamic>;
}
