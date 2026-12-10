import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/session.dart';
import '../services/api_client.dart';
import '../services/api_endpoints.dart';
import 'auth_provider.dart';

class SessionProvider extends ChangeNotifier {
  AuthProvider? _auth;
  late final AuthedHttpClient _api = AuthedHttpClient(
    accessToken: () => _auth?.accessToken,
    refresh: () async => (await _auth?.refresh()) ?? false,
  );
  Map<String, List<WorkshopSession>> _workshopSessions = {};
  bool _isLoading = false;

  SessionProvider(this._auth);

  List<WorkshopSession> getSessions(String workshopId) => _workshopSessions[workshopId] ?? [];
  bool get isLoading => _isLoading;

  void updateAuth(AuthProvider? auth) {
    _auth = auth;
  }

  Future<void> fetchSessions(String workshopId) async {
    final token = _auth?.accessToken;
    if (token == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await _api.get(Api.coachV1('workshops/$workshopId/sessions/'));

      if (response.statusCode == 200) {
        final List<dynamic> data = parseEnvelope(response.body);
        _workshopSessions[workshopId] = data.map((item) => WorkshopSession.fromJson(item)).toList();
      }
    } catch (e) {
      debugPrint('Error fetching sessions: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addSession(WorkshopSession session) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.post(
        Api.coachV1('workshops/${session.workshop}/sessions/'),
        body: session.toJson()..remove('id'),
      );

      if (response.statusCode == 201) {
        final newSession = WorkshopSession.fromJson(jsonDecode(response.body));
        _workshopSessions[session.workshop] = [...getSessions(session.workshop), newSession];
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error adding session: $e');
    }
    return false;
  }

  Future<bool> deleteSession(String workshopId, String sessionId) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.delete(Api.coachV1('workshops/$workshopId/sessions/$sessionId/'));

      if (response.statusCode == 204) {
        _workshopSessions[workshopId]?.removeWhere((s) => s.id == sessionId);
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error deleting session: $e');
    }
    return false;
  }
}
