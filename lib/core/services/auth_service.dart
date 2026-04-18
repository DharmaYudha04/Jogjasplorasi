import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  static const _sessionKey = 'session_user_id';

  Future<void> init() async {
    if (!Hive.isBoxOpen('usersBox')) {
      await Hive.openBox('usersBox');
    }
    if (!Hive.isBoxOpen('appBox')) {
      await Hive.openBox('appBox');
    }
  }

  Box get _usersBox => Hive.box('usersBox');
  Box get _appBox => Hive.box('appBox');

  String hashPassword(String password) => sha256.convert(utf8.encode(password)).toString();

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await init();
    final normalizedEmail = email.trim().toLowerCase();
    if (_usersBox.containsKey(normalizedEmail)) return false;

    final userData = {
      'id': const Uuid().v4(),
      'name': name.trim(),
      'email': normalizedEmail,
      'passwordHash': hashPassword(password),
      'photoUrl': '',
      'favorites': <String>[],
      'createdAt': DateTime.now().toIso8601String(),
    };
    await _usersBox.put(normalizedEmail, userData);
    await login(email: normalizedEmail, password: password);
    return true;
  }

  Future<bool> login({required String email, required String password}) async {
    await init();
    final normalizedEmail = email.trim().toLowerCase();
    final user = _usersBox.get(normalizedEmail);
    if (user == null) return false;
    if (user['passwordHash'] != hashPassword(password)) return false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, user['id'] as String);
    await _secureStorage.write(key: _sessionKey, value: user['id'] as String);
    return true;
  }

  Future<Map<String, dynamic>?> currentUser() async {
    await init();
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_sessionKey) ?? await _secureStorage.read(key: _sessionKey);
    if (userId == null) return null;
    for (final key in _usersBox.keys) {
      final user = Map<String, dynamic>.from(_usersBox.get(key));
      if (user['id'] == userId) return user;
    }
    return null;
  }

  Future<bool> hasSession() async => (await currentUser()) != null;

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
    await _secureStorage.delete(key: _sessionKey);
  }

  Future<void> updateUser(Map<String, dynamic> user) async {
    await _usersBox.put(user['email'], user);
  }

  Future<void> saveFeedback({required String name, required String message, required double rating}) async {
    final feedbacks = List<Map<String, dynamic>>.from(_appBox.get('feedbacks', defaultValue: <Map<String, dynamic>>[]));
    feedbacks.add({
      'name': name,
      'message': message,
      'rating': rating,
      'createdAt': DateTime.now().toIso8601String(),
    });
    await _appBox.put('feedbacks', feedbacks);
  }
}
