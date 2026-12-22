import 'dart:async';

import 'package:farmassist/data/authentication/models/user.dart';

class SignUpFailure implements Exception {}

class LogInWithEmailAndPasswordFailure implements Exception {}

class LogInWithGoogleFailure implements Exception {}

class LogOutFailure implements Exception {}

/// Local demo authentication repository for running Farmassist on localhost
/// without requiring Firebase web credentials.
class AuthenticationRepository {
  AuthenticationRepository() {
    // Emit a demo authenticated user immediately on localhost so all
    // screens can be explored right away (users can still log out & sign in).
    Future.microtask(() => _emit(defaultDemoUser));
  }

  static const AppUser defaultDemoUser = AppUser(
    id: 'demo-user-001',
    email: 'khusi@farmassist.local',
    name: 'khusi',
    photo: null,
  );

  final StreamController<AppUser> _controller =
      StreamController<AppUser>.broadcast();
  AppUser _currentUser = AppUser.empty;

  AppUser get currentUser => _currentUser;

  void _emit(AppUser user) {
    _currentUser = user;
    if (!_controller.isClosed) {
      _controller.add(user);
    }
  }

  Stream<AppUser> get appUser async* {
    yield _currentUser;
    yield* _controller.stream;
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _emit(AppUser(
      id: 'local-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      name: name,
    ));
  }

  Future<void> logInWithGoogle() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _emit(defaultDemoUser);
  }

  Future<void> logInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final displayName = email.contains('@') ? email.split('@').first : 'Farmer';
    _emit(AppUser(
      id: 'local-user',
      email: email,
      name: displayName,
    ));
  }

  Future<void> logOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _emit(AppUser.empty);
  }
}
