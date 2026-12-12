import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/contact.dart';
import '../services/api_client.dart';
import '../services/api_endpoints.dart';
import 'auth_provider.dart';

class SyncResult {
  final bool success;
  final String? connectUrl;
  final String? error;

  SyncResult({required this.success, this.connectUrl, this.error});
}

class ContactProvider extends ChangeNotifier {
  AuthProvider? _auth;
  late final AuthedHttpClient _api = AuthedHttpClient(
    accessToken: () => _auth?.accessToken,
    refresh: () async => (await _auth?.refresh()) ?? false,
  );
  List<Contact> _contacts = [];
  bool _isLoading = false;

  ContactProvider(this._auth);

  List<Contact> get contacts => _contacts;
  bool get isLoading => _isLoading;

  void updateAuth(AuthProvider? auth) {
    _auth = auth;
    if (_auth?.accessToken != null && _contacts.isEmpty) {
      fetchContacts();
    }
  }

  Future<void> fetchContacts() async {
    final token = _auth?.accessToken;
    if (token == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await _api.get(Api.coachV1('contacts/'));

      if (response.statusCode == 200) {
        final List<dynamic> data = parseEnvelope(response.body);
        _contacts = data.map((item) => Contact.fromMap(item)).toList();
      }
    } catch (e) {
      debugPrint('Error fetching contacts: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addContact(Contact contact) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.post(
        Api.coachV1('contacts/'),
        body: contact.toJson(),
      );

      if (response.statusCode == 201) {
        final newContact = Contact.fromMap(jsonDecode(response.body));
        _contacts.add(newContact);
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error adding contact: $e');
    }
    return false;
  }

  Future<bool> updateContact(Contact contact) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.put(
        Api.coachV1('contacts/${contact.id}/'),
        body: contact.toJson(),
      );

      if (response.statusCode == 200) {
        final updated = Contact.fromMap(jsonDecode(response.body));
        final idx = _contacts.indexWhere((c) => c.id == contact.id);
        if (idx != -1) {
          _contacts[idx] = updated;
          notifyListeners();
        }
        return true;
      }
    } catch (e) {
      debugPrint('Error updating contact: $e');
    }
    return false;
  }

  Future<bool> deleteContact(String id) async {
    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.delete(Api.coachV1('contacts/$id/'));

      if (response.statusCode == 204 || response.statusCode == 200) {
        _contacts.removeWhere((c) => c.id == id);
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error deleting contact: $e');
    }
    return false;
  }

  Future<SyncResult> syncGoogleContacts() async {
    final token = _auth?.accessToken;
    if (token == null) return SyncResult(success: false, error: 'No access token');

    _isLoading = true;
    notifyListeners();

    try {
      // No transport-level 401 retry here: when Google is not connected the
      // backend answers 401 with a connect_url body and that is returned
      // without attempting a refresh (a failing refresh would log the user
      // out). A plain 401 (expired token) is refreshed and retried once
      // below, as in the original implementation. Two attempts at most,
      // each one handled the same way.
      for (var attempt = 0; ; attempt++) {
        final response = await _api.post(
          Api.coachV1('contacts/sync_google_contacts/'),
          retryOn401: false,
        );

        if (response.statusCode == 200) {
          await fetchContacts();
          return SyncResult(success: true);
        }

        if (response.statusCode != 401) {
          return SyncResult(success: false, error: 'Sync failed: ${response.statusCode}');
        }

        final body = jsonDecode(response.body);
        if (body is Map && body.containsKey('connect_url')) {
          return SyncResult(
            success: false,
            connectUrl: body['connect_url'],
          );
        }

        if (attempt > 0 || !await (_auth?.refresh() ?? false)) {
          return SyncResult(success: false, error: 'Sync failed: ${response.statusCode}');
        }
      }
    } catch (e) {
      debugPrint('Error syncing google contacts: $e');
      return SyncResult(success: false, error: e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
