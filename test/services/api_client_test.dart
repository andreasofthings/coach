import 'package:coach/services/api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  group('AuthedHttpClient', () {
    test('attaches the current token as Bearer header', () async {
      http.Request? captured;
      final client = AuthedHttpClient(
        accessToken: () => 'token-1',
        refresh: () async => false,
        inner: MockClient((request) async {
          captured = request;
          return http.Response('{"ok": true}', 200);
        }),
      );

      final response = await client.get(Uri.parse('https://example.test/x/'));

      expect(response.statusCode, 200);
      expect(captured!.headers['Authorization'], 'Bearer token-1');
    });

    test('retries once with the new token after a successful refresh',
        () async {
      final tokens = ['stale', 'fresh'];
      var tokenIndex = 0;
      var refreshCalls = 0;
      final authHeaders = <String?>[];

      final client = AuthedHttpClient(
        accessToken: () => tokens[tokenIndex],
        refresh: () async {
          refreshCalls++;
          tokenIndex = 1;
          return true;
        },
        inner: MockClient((request) async {
          authHeaders.add(request.headers['Authorization']);
          if (authHeaders.length == 1) {
            return http.Response('expired', 401);
          }
          return http.Response('{"ok": true}', 200);
        }),
      );

      final response = await client.get(Uri.parse('https://example.test/x/'));

      expect(response.statusCode, 200);
      expect(refreshCalls, 1);
      expect(authHeaders, ['Bearer stale', 'Bearer fresh']);
    });

    test('returns the original 401 when refresh fails, without a second request',
        () async {
      var requests = 0;
      var refreshCalls = 0;
      final client = AuthedHttpClient(
        accessToken: () => 'stale',
        refresh: () async {
          refreshCalls++;
          return false;
        },
        inner: MockClient((request) async {
          requests++;
          return http.Response('expired', 401);
        }),
      );

      final response = await client.get(Uri.parse('https://example.test/x/'));

      expect(response.statusCode, 401);
      expect(requests, 1);
      expect(refreshCalls, 1);
    });

    test('returns the original 401 when refresh succeeds but no token is available',
        () async {
      var requests = 0;
      // A token is present for the first request and disappears after the
      // refresh; starting without one is the missing-token case instead.
      String? token = 'stale';
      final client = AuthedHttpClient(
        accessToken: () => token,
        refresh: () async {
          token = null;
          return true;
        },
        inner: MockClient((request) async {
          requests++;
          return http.Response('expired', 401);
        }),
      );

      final response = await client.get(Uri.parse('https://example.test/x/'));

      // The missing-token StateError only guards the initial send; on the
      // retry path the client falls back to the original 401 response.
      expect(response.statusCode, 401);
      expect(requests, 1);
    });

    test('retryOn401: false never invokes refresh', () async {
      var refreshCalls = 0;
      final client = AuthedHttpClient(
        accessToken: () => 'token',
        refresh: () async {
          refreshCalls++;
          return true;
        },
        inner: MockClient((request) async =>
            http.Response('{"connect_url": "https://example.test/connect"}', 401)),
      );

      final response = await client.post(
        Uri.parse('https://example.test/sync/'),
        body: '{"a": 1}',
        retryOn401: false,
      );

      expect(response.statusCode, 401);
      expect(refreshCalls, 0);
    });

    test('json-encodes Map bodies and sets the JSON content type', () async {
      http.Request? captured;
      final client = AuthedHttpClient(
        accessToken: () => 'token',
        refresh: () async => false,
        inner: MockClient((request) async {
          captured = request;
          return http.Response('{"id": "1"}', 201);
        }),
      );

      final response = await client.post(
        Uri.parse('https://example.test/x/'),
        body: {'title': 'Kickoff'},
      );

      expect(response.statusCode, 201);
      expect(captured!.headers['Content-Type'], 'application/json');
      expect(captured!.body, '{"title":"Kickoff"}');
    });

    test('passes pre-encoded String bodies through without double-encoding',
        () async {
      http.Request? captured;
      final client = AuthedHttpClient(
        accessToken: () => 'token',
        refresh: () async => false,
        inner: MockClient((request) async {
          captured = request;
          return http.Response('{"id": "1"}', 201);
        }),
      );

      await client.post(
        Uri.parse('https://example.test/x/'),
        body: '{"first_name":"Ada"}',
      );

      expect(captured!.body, '{"first_name":"Ada"}');
    });

    test('throws StateError when no access token is available', () async {
      final client = AuthedHttpClient(
        accessToken: () => null,
        refresh: () async => false,
        inner: MockClient((request) async => http.Response('nope', 200)),
      );

      await expectLater(
        client.get(Uri.parse('https://example.test/x/')),
        throwsStateError,
      );
    });
  });

  group('parseEnvelope', () {
    test('parses a results envelope', () {
      expect(parseEnvelope('{"results": [1, 2, 3]}'), [1, 2, 3]);
    });

    test('parses an items envelope', () {
      expect(parseEnvelope('{"items": ["a"]}'), ['a']);
    });

    test('parses a bare list', () {
      expect(parseEnvelope('[true, false]'), [true, false]);
    });

    test('returns an empty list for envelopes without results or items', () {
      expect(parseEnvelope('{"count": 0}'), isEmpty);
    });
  });
}
