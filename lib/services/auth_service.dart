import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import '../models/user.dart' as app;

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final _supabase = Supabase.instance.client;

  final Map<String, app.User> _users = {
    'mdrrmo@oas.gov.ph': app.User(
      id: 'admin-1',
      firstName: 'Admin',
      lastName: 'MDRRMO',
      phoneNumber: '09000000000',
      password: 'admin',
      type: app.UserType.mdrrmo,
      isVerified: true,
    ),
    'pnp@oas.gov.ph': app.User(
      id: 'pnp-1',
      firstName: 'PNP',
      lastName: 'Officer',
      phoneNumber: '09111111111',
      password: 'pnp',
      type: app.UserType.pnp,
      isVerified: true,
    ),
    'bfp@oas.gov.ph': app.User(
      id: 'bfp-1',
      firstName: 'BFP',
      lastName: 'Officer',
      phoneNumber: '09222222222',
      password: 'bfp',
      type: app.UserType.bfp,
      isVerified: true,
    ),
    'robinson@email.com': app.User(
      id: 'user-1',
      firstName: 'Robinson',
      middleName: 'Mateo',
      lastName: 'Quinday',
      phoneNumber: '09637265724',
      password: 'password123',
      type: app.UserType.citizen,
      isVerified: false,
    ),
  };

  app.User? _currentUser;
  app.User? get currentUser => _currentUser;

  Future<app.User?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final meta = response.user!.userMetadata;
        _currentUser = app.User(
          id: response.user!.id,
          firstName: meta?['first_name'] ?? 'User',
          middleName: meta?['middle_name'],
          lastName: meta?['last_name'] ?? '',
          phoneNumber: meta?['phone'] ?? '',
          email: email,
          type: _parseUserType(meta?['user_type']),
          isVerified: true,
        );
        return _currentUser;
      }
    } catch (e) {
      debugPrint('Supabase login failed, using mock: $e');
    }

    final user = _users[email.toLowerCase().trim()];
    if (user != null && user.password == password) {
      _currentUser = user;
      return user;
    }
    return null;
  }

  Future<app.User?> register({
    required String firstName,
    String? middleName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'first_name': firstName,
          'middle_name': middleName,
          'last_name': lastName,
          'user_type': 'citizen',
        },
      );

      if (response.user != null) {
        _currentUser = app.User(
          id: response.user!.id,
          firstName: firstName,
          middleName: middleName,
          lastName: lastName,
          email: email,
          type: app.UserType.citizen,
          isVerified: false,
        );
        return _currentUser;
      }
    } catch (e) {
      debugPrint('Registration error: $e');
    }
    return null;
  }

  Future<void> updateUserProfile(app.User updatedUser) async {
    if (updatedUser.email != null) {
      _users[updatedUser.email!] = updatedUser;
    }
    _currentUser = updatedUser;
  }

  void logout() {
    try {
      _supabase.auth.signOut();
    } catch (e) {
      debugPrint('Supabase logout error: $e');
    }
    _currentUser = null;
  }

  app.UserType _parseUserType(String? type) {
    switch (type?.toLowerCase()) {
      case 'mdrrmo':
        return app.UserType.mdrrmo;
      case 'pnp':
        return app.UserType.pnp;
      case 'bfp':
        return app.UserType.bfp;
      default:
        return app.UserType.citizen;
    }
  }
}