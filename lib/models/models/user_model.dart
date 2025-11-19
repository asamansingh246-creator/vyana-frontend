class UserModel {
  final String phone;
  final String name;
  final String email;
  final String khabarId;
  final String? bio;
  final String? profilePhoto;
  final DateTime createdAt;

  UserModel({
    required this.phone,
    required this.name,
    required this.email,
    required this.khabarId,
    this.bio,
    this.profilePhoto,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      phone: json['phone'],
      name: json['name'],
      email: json['email'],
      khabarId: json['khabarId'],
      bio: json['bio'],
      profilePhoto: json['profilePhoto'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'name': name,
      'email': email,
      'khabarId': khabarId,
      'bio': bio,
      'profilePhoto': profilePhoto,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  UserModel copyWith({
    String? phone,
    String? name,
    String? email,
    String? khabarId,
    String? bio,
    String? profilePhoto,
  }) {
    return UserModel(
      phone: phone ?? this.phone,
      name: name ?? this.name,
      email: email ?? this.email,
      khabarId: khabarId ?? this.khabarId,
      bio: bio ?? this.bio,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      createdAt: this.createdAt,
    );
  }
}
