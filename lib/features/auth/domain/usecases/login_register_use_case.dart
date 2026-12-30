import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../data/models/auth_model.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class LoginRegisterUseCase implements UseCase<AuthModel, AuthParams> {
  final AuthRepository authRepository;

  LoginRegisterUseCase({required this.authRepository});

  @override
  DataResponse<AuthModel> call(AuthParams params) {
    return authRepository.loginRegister(params);
  }
}

class AuthParams with Params {
  final String name;
  final String password;

  final bool isLogin;

  AuthParams({
    required this.name,
    required this.password,
    required this.isLogin,
  });

  @override
  BodyMap getBody() => {
        "userName": name,
        "password": password,
      };
}
