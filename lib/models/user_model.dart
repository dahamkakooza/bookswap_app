class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final DateTime createdAt;
  final bool isEmailVerified;
  final bool notificationEnabled;

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.createdAt,
    this.isEmailVerified = false,
    this.notificationEnabled = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'fullName': fullName,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'isEmailVerified': isEmailVerified,
      'notificationEnabled': notificationEnabled,
    };
  }

  static UserModel fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      email: map['email'],
      fullName: map['fullName'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      isEmailVerified: map['isEmailVerified'] ?? false,
      notificationEnabled: map['notificationEnabled'] ?? true,
    );
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? fullName,
    DateTime? createdAt,
    bool? isEmailVerified,
    bool? notificationEnabled,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      createdAt: createdAt ?? this.createdAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
    );
  }
}