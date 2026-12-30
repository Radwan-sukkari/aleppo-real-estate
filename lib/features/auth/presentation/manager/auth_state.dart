part of 'auth_bloc.dart';

class AuthState {
  String? errorMessage;
  BlocStatus? loginRegister;
  AuthModel? loginRegisterResponse;

  AuthState({
    this.loginRegister = BlocStatus.init,
    this.loginRegisterResponse,
    this.errorMessage,
  });

  AuthState copyWith({
    BlocStatus? loginRegister,
    String? errorMessage,
    AuthModel? loginRegisterResponse,
  }) =>
      AuthState(
        loginRegister: loginRegister ?? this.loginRegister,
        loginRegisterResponse: loginRegisterResponse ?? this.loginRegisterResponse,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
