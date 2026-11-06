import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const _token = '@obaby:authToken';
  static const _user = '@obaby:user';
  static const _baby = '@obaby:baby';
  static const _lang = '@obaby:lang';
  static const _theme = '@obaby:theme';
  static const _tracker = '@obaby:tracker';
  static const _reminders = '@obaby:reminders';
  static const _memories = '@obaby:memories';
  static const _hiddenTools = '@obaby:hidden_tools';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  static const _secureStorage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  Future<void> saveToken(String token) async =>
      await _secureStorage.write(key: _token, value: token);
  Future<String?> getToken() async =>
      await _secureStorage.read(key: _token);
  Future<void> removeToken() async =>
      await _secureStorage.delete(key: _token);

  Future<void> saveUser(Map<String, dynamic> user) async =>
      (await _prefs).setString(_user, jsonEncode(user));
  Future<Map<String, dynamic>?> getUser() async {
    final s = (await _prefs).getString(_user);
    if (s == null) return null;
    return jsonDecode(s) as Map<String, dynamic>;
  }

  Future<void> removeUser() async => (await _prefs).remove(_user);

  Future<void> saveLanguage(String code) async =>
      (await _prefs).setString(_lang, code);
  Future<String?> getLanguage() async => (await _prefs).getString(_lang);

  Future<void> saveTheme(String mode) async =>
      (await _prefs).setString(_theme, mode);
  Future<String?> getTheme() async => (await _prefs).getString(_theme);

  Future<void> saveBaby(Map<String, dynamic> baby) async =>
      (await _prefs).setString(_baby, jsonEncode(baby));
  Future<Map<String, dynamic>?> getBaby() async {
    final s = (await _prefs).getString(_baby);
    if (s == null) return null;
    return jsonDecode(s) as Map<String, dynamic>;
  }

  Future<void> removeBaby() async => (await _prefs).remove(_baby);

  Future<void> saveTrackerEntries(List<Map<String, dynamic>> entries) async =>
      (await _prefs).setString(_tracker, jsonEncode(entries));
  Future<List<Map<String, dynamic>>> getTrackerEntries() async {
    final s = (await _prefs).getString(_tracker);
    if (s == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(s));
  }

  Future<void> saveReminders(List<Map<String, dynamic>> reminders) async =>
      (await _prefs).setString(_reminders, jsonEncode(reminders));
  Future<List<Map<String, dynamic>>> getReminders() async {
    final s = (await _prefs).getString(_reminders);
    if (s == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(s));
  }

  Future<void> saveMemories(List<Map<String, dynamic>> memories) async =>
      (await _prefs).setString(_memories, jsonEncode(memories));
  Future<List<Map<String, dynamic>>> getMemories() async {
    final s = (await _prefs).getString(_memories);
    if (s == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(s));
  }

  Future<void> saveHiddenTools(List<String> tools) async =>
      (await _prefs).setStringList(_hiddenTools, tools);
  Future<List<String>> getHiddenTools() async =>
      (await _prefs).getStringList(_hiddenTools) ?? [];

  Future<void> clearSession() async {
    await removeToken();
    final p = await _prefs;
    await p.remove(_user);
    await p.remove(_baby);
  }

  Future<void> clearAllExceptDeviceSettings() async {
    await removeToken();
    final p = await _prefs;
    final theme = p.getString(_theme);
    final themeAlt = p.getString('obaby:theme');
    final lang = p.getString(_lang);
    await p.clear();
    if (theme != null) await p.setString(_theme, theme);
    if (themeAlt != null) await p.setString('obaby:theme', themeAlt);
    if (lang != null) await p.setString(_lang, lang);
  }

  Future<void> clearAll() async {
    await removeToken();
    await (await _prefs).clear();
  }
}
