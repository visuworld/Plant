import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.id,
    required this.email,
    this.name,
    this.photo,
  });

  final String email;
  final String id;
  final String? name;
  final String? photo;

  static const empty = AppUser(email: '', id: '', name: null, photo: null);

  @override
  List<Object?> get props => [email, id, name, photo];

  factory AppUser.fromMap(Map<String, dynamic> data) {
    return AppUser(
      id: data['id'] as String? ?? '',
      email: data['email'] as String? ?? '',
      name: data['displayName'] as String?,
      photo: data['photoURL'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'displayName': name,
      'photoURL': photo,
    };
  }
}
