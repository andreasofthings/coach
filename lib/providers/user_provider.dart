import 'package:flutter/foundation.dart';
import '../models/user_profile.dart';
import '../services/api_client.dart';
import '../services/api_endpoints.dart';
import 'auth_provider.dart';

class UserProvider extends ChangeNotifier {
  AuthProvider? _auth;
  late final AuthedHttpClient _api = AuthedHttpClient(
    accessToken: () => _auth?.accessToken,
    refresh: () async => (await _auth?.refresh()) ?? false,
  );
  UserProfile? _profile;
  bool _isLoading = false;
  bool _hasError = false;

  UserProvider(this._auth) {
    if (_auth?.accessToken != null) {
      fetchProfile();
    }
  }

  UserProfile? get profile => _profile;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;

  Future<void> updateAuth(AuthProvider? auth) async {
    final oldToken = _auth?.accessToken;
    _auth = auth;
    final newToken = _auth?.accessToken;

    if (newToken != null && oldToken != newToken) {
      await fetchProfile();
    } else if (newToken == null) {
      _profile = null;
      _hasError = false;
      notifyListeners();
    }
  }

  Future<void> fetchProfile() async {
    final token = _auth?.accessToken;
    if (token == null) return;

    _isLoading = true;
    _hasError = false;
    notifyListeners();

    try {
      final response = await _api.get(Api.profileV2());

      if (response.statusCode == 200) {
        _profile = UserProfile.fromJson(response.body);
        _hasError = false;
      } else {
        debugPrint('Failed to fetch profile: ${response.statusCode} ${response.body}');
        _hasError = true;
        _profile ??= _getDefaultProfile();
      }
    } catch (e) {
      debugPrint('Error fetching profile: $e');
      _hasError = true;
      _profile ??= _getDefaultProfile();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  UserProfile _getDefaultProfile() {
    return UserProfile(
      language: 'en',
      confidence: 0.5,
      defaultWorkshopLength: 60,
      defaultWorkshopSetting: 'on-site',
      defaultGroupSize: 10,
      isGoogleConnected: false,
      color: '#25AFF4',
      icon: 'person',
      country: '',
      name: 'User',
      email: '',
      level: 1,
    );
  }

  /// Updates the profile. If [optimistic] is true, it updates the local state immediately.
  Future<bool> updateProfile(UserProfile profile, {bool optimistic = true}) async {
    final originalProfile = _profile;
    if (optimistic) {
      _profile = profile;
      notifyListeners();
    }

    final token = _auth?.accessToken;
    if (token == null) {
      debugPrint('Update failed: Missing access token');
      if (optimistic) {
        _profile = originalProfile;
        notifyListeners();
      }
      return false;
    }

    try {
      final response = await _api.patch(Api.profileV2(), body: profile.toJson());

      if (response.statusCode == 200) {
        _profile = UserProfile.fromJson(response.body);
        notifyListeners();
        return true;
      } else {
        debugPrint('Failed to update profile: ${response.statusCode} ${response.body}');
        if (optimistic) {
          _profile = originalProfile;
          notifyListeners();
        }
        return false;
      }
    } catch (e) {
      debugPrint('Error updating profile: $e');
      if (optimistic) {
        _profile = originalProfile;
        notifyListeners();
      }
      return false;
    }
  }

  Future<void> toggleFavorite(int methodId) async {
    if (_profile == null) return;

    final updatedFavorites = List<int>.from(_profile!.favorites);
    if (updatedFavorites.contains(methodId)) {
      updatedFavorites.remove(methodId);
    } else {
      updatedFavorites.add(methodId);
    }

    final updatedProfile = _profile!.copyWith(favorites: updatedFavorites);
    await updateProfile(updatedProfile, optimistic: true);
  }

  bool isFavorite(int methodId) {
    return _profile?.favorites.contains(methodId) ?? false;
  }
}
