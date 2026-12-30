import 'package:injectable/injectable.dart';

import '../../../../common/util/helpers/api_handler.dart';
import '../../../../common/util/helpers/dio_helper.dart';
import '../../domain/usecases/login_register_use_case.dart';
import '../models/auth_model.dart';

@lazySingleton
class AuthRemoteDataSource with HandlingApiManager {

  final DioNetwork dioNetwork;

  AuthRemoteDataSource({required this.dioNetwork});

  Future<AuthModel> signUp(AuthParams params) {
    return wrapHandlingApi(tryCall: () => dioNetwork.postData(endPoint: params.isLogin ? '/api/auth/login' : '/api/auth/register', data: params.getBody()), jsonConvert: authModelFromJson);
  }

}