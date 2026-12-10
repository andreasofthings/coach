import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/workshop.dart';
import '../services/api_client.dart';
import '../services/api_endpoints.dart';
import 'auth_provider.dart';

enum WorkshopSort {
  dateNewest,
  dateOldest,
}

class WorkshopProvider extends ChangeNotifier {
  AuthProvider? _auth;
  late final AuthedHttpClient _api = AuthedHttpClient(
    accessToken: () => _auth?.accessToken,
    refresh: () async => (await _auth?.refresh()) ?? false,
  );
  List<Workshop> _allWorkshops = [];
  List<Workshop> _filteredWorkshops = [];
  bool _isLoading = false;
  WorkshopStatus? _statusFilter;
  LocationMode? _locationFilter;
  WorkshopSort _currentSort = WorkshopSort.dateNewest;
  Database? _database;

  WorkshopProvider(this._auth) {
    _initDatabase().then((_) => fetchWorkshops());
  }

  List<Workshop> get workshops => _filteredWorkshops;
  bool get isLoading => _isLoading;
  WorkshopStatus? get statusFilter => _statusFilter;
  LocationMode? get locationFilter => _locationFilter;
  WorkshopSort get currentSort => _currentSort;

  Future<void> updateAuth(AuthProvider? auth) async {
    _auth = auth;
    if (_auth?.accessToken != null) {
      await fetchWorkshops();
    } else {
      _allWorkshops = [];
      _applyFiltersAndSort();
    }
  }

  Future<void> _initDatabase() async {
    if (kIsWeb) return;
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, 'workshops.db');

      _database = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) {
          return db.execute(
            'CREATE TABLE workshops(id TEXT PRIMARY KEY, data TEXT)',
          );
        },
      );
      await _loadFromLocal();
    } catch (e) {
      debugPrint('Database initialization error: ');
    }
  }

  Future<void> _loadFromLocal() async {
    if (_database == null) return;
    try {
      final List<Map<String, dynamic>> maps = await _database!.query('workshops');
      _allWorkshops = maps.map((item) {
        return Workshop.fromJson(jsonDecode(item['data']));
      }).toList();
      _applyFiltersAndSort();
    } catch (e) {
      debugPrint('Error loading from local: ');
    }
  }

  Future<void> _saveToLocal() async {
    if (_database == null) return;
    try {
      await _database!.transaction((txn) async {
        await txn.delete('workshops');
        for (var workshop in _allWorkshops) {
          await txn.insert('workshops', {
            'id': workshop.id,
            'data': jsonEncode(workshop.toJson()),
          });
        }
      });
    } catch (e) {
      debugPrint('Error saving to local: ');
    }
  }

  Future<void> fetchWorkshops() async {
    final token = _auth?.accessToken;
    if (token == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await _api.get(Api.coachV1('workshops/'));

      if (response.statusCode == 200) {
        final List<dynamic> data = parseEnvelope(response.body);
        _allWorkshops = data.map((item) => Workshop.fromJson(item)).toList();
        await _saveToLocal();
        _applyFiltersAndSort();
      }
    } catch (e) {
      debugPrint('Error fetching workshops: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addWorkshop(Workshop workshop) async {
    // Optimistic update. Happens before the token guard: without a token the
    // temp workshop stays in the list until a later successful fetch replaces
    // it (pre-existing behavior, preserved deliberately).
    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    final tempWorkshop = Workshop(
      id: tempId,
      title: workshop.title,
      locationMode: workshop.locationMode,
      workshopType: workshop.workshopType,
      status: workshop.status,
      date: workshop.date,
      durationValue: workshop.durationValue,
      durationUnit: workshop.durationUnit,
      participantCount: workshop.participantCount,
    );

    _allWorkshops.add(tempWorkshop);
    _applyFiltersAndSort();

    final token = _auth?.accessToken;
    if (token == null) return false;

    try {
      final response = await _api.post(
        Api.coachV1('workshops/'),
        body: workshop.toJson()..remove('id'),
      );

      if (response.statusCode == 201) {
        // Update with actual ID from server
        final newWorkshop = Workshop.fromJson(jsonDecode(response.body));
        _allWorkshops.remove(tempWorkshop);
        _allWorkshops.add(newWorkshop);
        await _saveToLocal();
        _applyFiltersAndSort();
        return true;
      }
    } catch (e) {
      debugPrint('Error adding workshop: $e');
    }

    // Revert on failure
    _allWorkshops.remove(tempWorkshop);
    _applyFiltersAndSort();

    return false;
  }

  Future<bool> deleteWorkshop(String id) async {
    final originalWorkshops = List<Workshop>.from(_allWorkshops);

    _allWorkshops.removeWhere((w) => w.id == id);
    _applyFiltersAndSort();

    final token = _auth?.accessToken;
    if (token == null) {
      await _saveToLocal();
      return true; // Offline delete
    }

    try {
      final response = await _api.delete(Api.coachV1('workshops/$id/'));

      if (response.statusCode == 204) {
        await _saveToLocal();
        return true;
      }
    } catch (e) {
      debugPrint('Error deleting workshop: $e');
    }

    // If it's a temp ID (not on server yet), we just delete it locally
    if (id.length > 10 && int.tryParse(id) != null) {
      await _saveToLocal();
      return true;
    }

    // Revert on failure
    _allWorkshops = originalWorkshops;
    _applyFiltersAndSort();
    return false;
  }

  void setStatusFilter(WorkshopStatus? status) {
    _statusFilter = status;
    _applyFiltersAndSort();
  }

  void setLocationFilter(LocationMode? mode) {
    _locationFilter = mode;
    _applyFiltersAndSort();
  }

  void setSort(WorkshopSort sort) {
    _currentSort = sort;
    _applyFiltersAndSort();
  }

  void clearFilters() {
    _statusFilter = null;
    _locationFilter = null;
    _applyFiltersAndSort();
  }

  void _applyFiltersAndSort() {
    _filteredWorkshops = _allWorkshops.where((workshop) {
      final matchesStatus = _statusFilter == null || workshop.status == _statusFilter;
      final matchesLocation = _locationFilter == null || workshop.locationMode == _locationFilter;
      return matchesStatus && matchesLocation;
    }).toList();

    switch (_currentSort) {
      case WorkshopSort.dateNewest:
        _filteredWorkshops.sort((a, b) => b.date.compareTo(a.date));
        break;
      case WorkshopSort.dateOldest:
        _filteredWorkshops.sort((a, b) => a.date.compareTo(b.date));
        break;
    }

    notifyListeners();
  }
}
