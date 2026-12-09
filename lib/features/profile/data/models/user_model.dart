class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String wilaya;
  final String role;
  final String orgName;
  final String about;
  final String avatar;

  const UserModel({
    required this.id,
    required this.name,
    this.email = '',
    this.phone = '',
    this.wilaya = '',
    this.role = 'adopter',
    this.orgName = '',
    this.about = '',
    this.avatar = 'assets/images/profile.png',
  });

  static const empty = UserModel(id: '', name: '');

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? wilaya,
    String? role,
    String? orgName,
    String? about,
    String? avatar,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      wilaya: wilaya ?? this.wilaya,
      role: role ?? this.role,
      orgName: orgName ?? this.orgName,
      about: about ?? this.about,
      avatar: avatar ?? this.avatar,
    );
  }

  factory UserModel.fromMap(Map<String, Object?> map) {
    return UserModel(
      id: map['id'] as String,
      name: (map['name'] as String?) ?? '',
      email: (map['email'] as String?) ?? '',
      phone: (map['phone'] as String?) ?? '',
      wilaya: (map['wilaya'] as String?) ?? '',
      role: (map['role'] as String?) ?? 'adopter',
      orgName: (map['org_name'] as String?) ?? '',
      about: (map['about'] as String?) ?? '',
      avatar: (map['avatar'] as String?) ?? 'assets/images/profile.png',
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'wilaya': wilaya,
      'role': role,
      'org_name': orgName,
      'about': about,
      'avatar': avatar,
    };
  }
}
