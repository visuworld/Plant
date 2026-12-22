import 'package:farmassist/data/user/repositories/user_repository.dart';

/// No-op messaging handler for localhost/web preview.
class MessageHandler {
  MessageHandler(this._userRepository);

  final UserRepository _userRepository;
  String? _token;

  Future<void> generateToken() async {
    _token = 'local-web-token-${_userRepository.uid}';
  }

  Future<void> deleteToken() async {
    await _userRepository.deleteToken(_token);
  }
}
