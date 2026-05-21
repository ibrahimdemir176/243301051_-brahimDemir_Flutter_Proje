import '../data/mock_data.dart';
import '../models/user_profile.dart';

class AuthService {
  UserProfile? _currentUser;

  // TODO: Supabase'e gecince Supabase.instance.client.auth.signInWithPassword cagrilacak.
  Future<UserProfile?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final normalizedEmail = email.trim().toLowerCase();
    try {
      final user = MockData.users.firstWhere(
        (u) => u.email.toLowerCase() == normalizedEmail,
      );
      _currentUser = user;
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
    final newUser = UserProfile(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      email: email,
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
  }

  UserProfile? getCurrentUser() => _currentUser;

  UserRole? getCurrentUserRole() => _currentUser?.role;
}