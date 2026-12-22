import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:farmassist/data/authentication/models/user.dart';
import 'package:farmassist/data/authentication/repositories/authentication_repository.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc({
    required AuthenticationRepository authenticationRepository,
  })  : _authenticationRepository = authenticationRepository,
        super(const AuthenticationState.unknown()) {
    on<AuthenticationUserChanged>(_onUserChanged);
    on<AuthenticationLogoutRequested>(_onLogoutRequested);
    _appUserSubscription = _authenticationRepository.appUser.listen(
      (appUser) => add(AuthenticationUserChanged(appUser)),
    );
  }

  final AuthenticationRepository _authenticationRepository;
  StreamSubscription<AppUser>? _appUserSubscription;

  void _onUserChanged(
    AuthenticationUserChanged event,
    Emitter<AuthenticationState> emit,
  ) {
    emit(
      event.appUser != AppUser.empty
          ? AuthenticationState.authenticated(event.appUser)
          : const AuthenticationState.unauthenticated(),
    );
  }

  void _onLogoutRequested(
    AuthenticationLogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) {
    unawaited(_authenticationRepository.logOut());
  }

  @override
  Future<void> close() {
    _appUserSubscription?.cancel();
    return super.close();
  }
}
