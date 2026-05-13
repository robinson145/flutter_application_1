enum UserType { citizen, pnp, bfp, mdrrmo }

class User {
  final String id;
  final String firstName;
  final String? middleName; // Added
  final String lastName;
  final String phoneNumber;
  final bool isVerified; // Added
  final UserType type;
  final String? password;

  User({
    required this.id,
    required this.firstName,
    this.middleName, // Fixed: added to constructor
    required this.lastName,
    required this.phoneNumber,
    this.isVerified = false, // Fixed: added to constructor
    required this.type,
    this.password,
  });

  User copyWith({
    String? firstName,
    String? middleName, // Added
    String? lastName,
    bool? isVerified, // Added
    UserType? type,
  }) {
    return User(
      id: id,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber,
      isVerified: isVerified ?? this.isVerified,
      type: type ?? this.type,
      password: password,
    );
  }
}
