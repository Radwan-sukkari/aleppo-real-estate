import '../../../../common/const/typedef.dart';
import '../../data/models/auth_model.dart';
import '../usecases/login_register_use_case.dart';

abstract class AuthRepository{

  DataResponse<AuthModel> loginRegister(AuthParams params);

}