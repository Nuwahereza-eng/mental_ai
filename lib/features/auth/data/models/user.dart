class User {
  final String id;
  final String name;
  final String email;
  final DateTime? dateOfBirth;
  final String? phoneNumber;
  final String preferredLanguage;
  final bool isPremiumUser;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.dateOfBirth,
    this.phoneNumber,
    required this.preferredLanguage,
    this.isPremiumUser = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'])
          : null,
      phoneNumber: json['phoneNumber'],
      preferredLanguage: json['preferredLanguage'] ?? 'en',
      isPremiumUser: json['isPremiumUser'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'phoneNumber': phoneNumber,
      'preferredLanguage': preferredLanguage,
      'isPremiumUser': isPremiumUser,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    DateTime? dateOfBirth,
    String? phoneNumber,
    String? preferredLanguage,
    bool? isPremiumUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      isPremiumUser: isPremiumUser ?? this.isPremiumUser,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, preferredLanguage: $preferredLanguage, isPremiumUser: $isPremiumUser)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.name == name &&
        other.email == email &&
        other.dateOfBirth == dateOfBirth &&
        other.phoneNumber == phoneNumber &&
        other.preferredLanguage == preferredLanguage &&
        other.isPremiumUser == isPremiumUser &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      email,
      dateOfBirth,
      phoneNumber,
      preferredLanguage,
      isPremiumUser,
      createdAt,
      updatedAt,
    );
  }
}