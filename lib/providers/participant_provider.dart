import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/participant.dart';
import '../services/api_client.dart';
import '../services/api_endpoints.dart';
import 'auth_provider.dart';

class ParticipantProvider extends ChangeNotifier {
  AuthProvider? _auth;
  late final AuthedHttpClient _api = AuthedHttpClient(
    accessToken: () => _auth?.accessToken,
    refresh: () async => (await _auth?.refresh()) ?? false,
  );
  Map<String, List<WorkshopParticipant>> _workshopParticipants = {};
  bool _isLoading = false;

  ParticipantProvider(this._auth);

  List<WorkshopParticipant> getParticipants(String workshopId) => _workshopParticipants[workshopId] ?? [];
  bool get isLoading => _isLoading;

  void updateAuth(AuthProvider? auth) {
    _auth = auth;
  }

  Future<void> fetchParticipants(String workshopId) async {
    final token = _auth?.accessToken;
    if (token == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await _api.get(Api.coachV1('workshops/$workshopId/participants/'));

      if (response.statusCode == 200) {
        final List<dynamic> data = parseEnvelope(response.body);
        _workshopParticipants[workshopId] = data.map((item) => WorkshopParticipant.fromJson(item)).toList();
      }
    } catch (e) {
      debugPrint('Error fetching participants: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addParticipant(WorkshopParticipant participant) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.post(
        Api.coachV1('workshops/${participant.workshop}/participants/'),
        body: participant.toJson()..remove('id'),
      );

      if (response.statusCode == 201) {
        final newParticipant = WorkshopParticipant.fromJson(jsonDecode(response.body));
        _workshopParticipants[participant.workshop] = [...getParticipants(participant.workshop), newParticipant];
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error adding participant: $e');
    }
    return false;
  }

  Future<bool> deleteParticipant(String workshopId, String participantId) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.delete(Api.coachV1('workshops/$workshopId/participants/$participantId/'));

      if (response.statusCode == 204) {
        _workshopParticipants[workshopId]?.removeWhere((p) => p.id == participantId);
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error deleting participant: $e');
    }
    return false;
  }
}
