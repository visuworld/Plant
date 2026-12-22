import 'package:farmassist/data/authentication/models/user.dart';
import 'package:farmassist/data/authentication/repositories/authentication_repository.dart';

/// In-memory user repository for local web preview.
class UserRepository {
  UserRepository() {
    _user = AuthenticationRepository.defaultDemoUser;
  }

  late AppUser _user;

  AppUser get currentUser => _user;
  String get uid => _user.id;
  String get email => _user.email;
  String? get displayName => _user.name;

  Future<void> saveToken(String? token) async {}

  Future<void> deleteToken(String? token) async {}

  Future<void> update(AppUser appUser) async {
    _user = appUser;
  }

  Future<void> delete() async {
    _user = AppUser.empty;
  }
}
