enum UserType { citizen, pnp, bfp, mdrrmo }

class User {
  final String id;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? phoneNumber;
  final String? email;
  final bool isVerified;
  final UserType type;
  final String? password;

  User({
    required this.id,
    required this.firstName,
    this.middleName,
    required this.lastName,
    this.phoneNumber,
    this.email,
    this.isVerified = false,
    required this.type,
    this.password,
  });

  User copyWith({
    String? firstName,
    String? middleName,
    String? lastName,
    String? phoneNumber,
    String? email,
    bool? isVerified,
    UserType? type,
  }) {
    return User(
      id: id,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      isVerified: isVerified ?? this.isVerified,
      type: type ?? this.type,
      password: password,
    );
  }

  String get fullName => '$firstName ${middleName ?? ''} $lastName'.trim();
}