import 'package:shared_preferences/shared_preferences.dart';
import '../data/mock_data.dart';
import '../models/user_profile.dart';

class AuthService {
  AuthService._privateConstructor();
  static final AuthService instance = AuthService._privateConstructor();

  static const String _keyUserId = 'session_user_id';
  static const String _keyUserEmail = 'session_user_email';
  static const String _keyUserRole = 'session_user_role';

  UserProfile? _currentUser;

  // TODO: Supabase'e gecince Supabase.instance.client.auth.signInWithPassword cagrilacak.
  Future<UserProfile?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final normalizedEmail = email.trim().toLowerCase();

    if (password != '123456') return null;

    try {
      final user = MockData.users.firstWhere(
        (u) => u.email.toLowerCase() == normalizedEmail,
      );
      _currentUser = user;
      await _saveSession(user);
      return user;
    } catch (_) {
      return null;
    }
  }

  // TODO: Supabase'e gecince Supabase.instance.client.auth.signUp ve profiles tablosuna insert yapilacak.
  Future<UserProfile?> register(
    String fullName,
    String email,
    String phone,
    String password,
  ) async {
    await Future.delayed(const Duration(milliseconds: 700));
    final normalizedEmail = email.trim().toLowerCase();

    final alreadyExists = MockData.users
        .any((u) => u.email.toLowerCase() == normalizedEmail);
    if (alreadyExists) return null;

    final newUser = UserProfile(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      email: normalizedEmail,
      phone: phone,
      role: UserRole.customer,
      createdAt: DateTime.now(),
    );
    MockData.users.add(newUser);
    return newUser;
  }

  // TODO: Supabase'e gecince Supabase.instance.client.auth.signOut cagrilacak.
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
    await _clearSession();
  }

  UserProfile? getCurrentUser() => _currentUser;

  UserRole? getCurrentUserRole() => _currentUser?.role;

  Future<UserProfile?> tryRestoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_keyUserId);
    if (userId == null) return null;

    try {
      final user = MockData.users.firstWhere((u) => u.id == userId);
      _currentUser = user;
      return user;
    } catch (_) {
      await _clearSession();
      return null;
    }
  }

  Future<void> _saveSession(UserProfile user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserId, user.id);
    await prefs.setString(_keyUserEmail, user.email);
    await prefs.setString(_keyUserRole, user.role.name);
  }

  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserEmail);
    await prefs.remove(_keyUserRole);
  }
}