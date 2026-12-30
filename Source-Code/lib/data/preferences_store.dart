import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/checklist_state.dart';

class PreferencesStore {
  PreferencesStore({Map<String, String>? memoryStore})
      : _memoryStore = memoryStore;

  static const String stateKey = 'claimora_state_v1';

  final Map<String, String>? _memoryStore;

  Future<ChecklistState> load() async {
    final String? raw = await _read(stateKey);
    if (raw == null || raw.isEmpty) {
      return const ChecklistState();
    }
    try {
      final Map<String, dynamic> decoded =
          jsonDecode(raw) as Map<String, dynamic>;
      return ChecklistState.fromJson(decoded);
    } catch (_) {
      return const ChecklistState();
    }
  }

  Future<void> save(ChecklistState state) async {
    final String raw = jsonEncode(state.toJson());
    await _write(stateKey, raw);
  }

  Future<String?> _read(String key) async {
    if (_memoryStore != null) {
      return _memoryStore[key];
    }
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString(key);
    } catch (_) {
      return null;
    }
  }

  Future<void> _write(String key, String value) async {
    if (_memoryStore != null) {
      _memoryStore[key] = value;
      return;
    }
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    } catch (_) {
      return;
    }
  }
}
