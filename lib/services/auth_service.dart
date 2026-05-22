import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/user_profile.dart';

class AuthService {
  AuthService._privateConstructor();
  static final AuthService instance = AuthService._privateConstructor();

  final SupabaseClient _supabase = Supabase.instance.client;

  UserProfile? _currentUser;

  Future<UserProfile?> login(String email, String password) async {
    final normalizedEmail = email.trim().toLowerCase();

    try {
      print('LOGIN BASLADI: $normalizedEmail');

      final response = await _supabase.auth.signInWithPassword(
        email: normalizedEmail,
        password: password,
      );

      final userId = response.user?.id;
      print('LOGIN USER ID: $userId');

      if (userId == null) return null;

      final profile = await _getProfileById(userId);
      _currentUser = profile;

      print('LOGIN BASARILI: ${profile.email}');
      return profile;
    } catch (e) {
      print('LOGIN ERROR: $e');
      rethrow;
    }
  }

  Future<UserProfile?> register(
    String fullName,
    String email,
    String phone,
    String password,
  ) async {
    final normalizedEmail = email.trim().toLowerCase();

    try {
      print('REGISTER BASLADI: $normalizedEmail');

      final response = await _supabase.auth.signUp(
        email: normalizedEmail,
        password: password,
      );

      final userId = response.user?.id;
      print('REGISTER USER ID: $userId');

      if (userId == null) return null;

      final profileData = {
        'id': userId,
        'full_name': fullName.trim(),
        'email': normalizedEmail,
        'phone': phone.trim(),
        'role': 'customer',
      };

      print('PROFILE INSERT BASLADI: $profileData');

      await _supabase.from('profiles').insert(profileData);

      print('PROFILE INSERT BASARILI');

      final profile = UserProfile(
        id: userId,
        fullName: fullName.trim(),
        email: normalizedEmail,
        phone: phone.trim(),
        role: UserRole.customer,
        createdAt: DateTime.now(),
      );

      _currentUser = profile;

      print('REGISTER BASARILI: ${profile.email}');
      return profile;
    } catch (e) {
      print('REGISTER ERROR: $e');
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      print('LOGOUT BASLADI');
      await _supabase.auth.signOut();
      print('LOGOUT BASARILI');
    } catch (e) {
      print('LOGOUT ERROR: $e');
    }

    _currentUser = null;
  }

  UserProfile? getCurrentUser() => _currentUser;

  UserRole? getCurrentUserRole() => _currentUser?.role;

  Future<UserProfile?> tryRestoreSession() async {
    try {
      final user = _supabase.auth.currentUser;
      print('RESTORE USER ID: ${user?.id}');

      if (user == null) return null;

      final profile = await _getProfileById(user.id);
      _currentUser = profile;

      print('RESTORE BASARILI: ${profile.email}');
      return profile;
    } catch (e) {
      print('RESTORE SESSION ERROR: $e');
      return null;
    }
  }

  Future<UserProfile> _getProfileById(String userId) async {
    print('PROFILE GET BASLADI: $userId');

    final data = await _supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();

    print('PROFILE GET DATA: $data');

    return UserProfile.fromMap(data);
  }
}