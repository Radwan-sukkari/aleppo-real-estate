import 'package:injectable/injectable.dart';

import '../../../../common/const/typedef.dart';
import '../../../../common/util/helpers/error_handeler.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_register_use_case.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/auth_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImplements with HandlingException implements AuthRepository{

  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImplements({required this.authRemoteDataSource});

  @override
  DataResponse<AuthModel> loginRegister(AuthParams params) {
    return wrapHandlingException(tryCall: () => authRemoteDataSource.signUp(params));
  }
}