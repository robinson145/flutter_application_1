import '../models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Mock database for prototype - Used for the panelist demonstration
  final Map<String, User> _users = {
    // MDRRMO - Central Command (Super Admin)
    '09000000000': User(
      id: 'admin-1',
      firstName: 'Admin',
      lastName: 'MDRRMO',
      phoneNumber: '09000000000',
      password: 'admin',
      type: UserType.mdrrmo,
      isVerified: true,
    ),
    // PNP - Police Responders
    '09111111111': User(
      id: 'pnp-1',
      firstName: 'PNP',
      lastName: 'Officer',
      phoneNumber: '09111111111',
      password: 'pnp',
      type: UserType.pnp,
      isVerified: true,
    ),
    // BFP - Fire Responders
    '09222222222': User(
      id: 'bfp-1',
      firstName: 'BFP',
      lastName: 'Officer',
      phoneNumber: '09222222222',
      password: 'bfp',
      type: UserType.bfp,
      isVerified: true,
    ),
    // Citizen - Robinson Mateo Quinday
    '09637265724': User(
      id: 'user-1',
      firstName: 'Robinson',
      lastName: 'Quinday',
      phoneNumber: '09637265724',
      password: 'password123',
      type: UserType.citizen,
      isVerified: false,
    ),
  };

  User? _currentUser;

  // Global getter to check who is currently logged in
  User? get currentUser => _currentUser;

  /// Handles login logic for the prototype flow
  Future<User?> login(String phone, String password) async {
    // Artificial delay to simulate server response for the panelists
    await Future.delayed(const Duration(milliseconds: 500));

    final user = _users[phone];
    if (user != null && user.password == password) {
      _currentUser = user;
      return user;
    }
    return null;
  }

  /// Updates local user data during the session
  Future<void> updateUserProfile(User updatedUser) async {
    _users[updatedUser.phoneNumber] = updatedUser;
    _currentUser = updatedUser;
  }

  /// Clears the session for the next demo role
  void logout() {
    _currentUser = null;
  }
}
