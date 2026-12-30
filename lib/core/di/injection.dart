import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../common/const/app_consts.dart';
import '../../common/util/helpers/dio_helper.dart';
import '../../common/util/helpers/logger_interceptor.dart';
import '../../common/util/helpers/shared_preferences_helper.dart';
import '../config/app_config.dart';
import 'injection.config.dart';


final GetIt getIt = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)


Future<GetIt> configureInjection() async {
  SharedPreferencesHelper.init();
  return $initGetIt(getIt);
}

@module
abstract class InjectableModule {
  @singleton
  DioNetwork get dio => DioNetwork(
    baseUrl: AppUrl.appUrl,
    token: SharedPreferencesHelper.getData(key: AppKeys.token) ?? '',
    loggerInterceptor: LoggerInterceptor(),
  );
}