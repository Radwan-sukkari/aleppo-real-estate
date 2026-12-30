import 'package:dio/dio.dart';
import 'package:real_estate_v2/common/util/helpers/shared_preferences_helper.dart';

import '../../const/app_consts.dart';

class TokenInterceptor extends Interceptor {
  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = SharedPreferencesHelper.getData<String>(key: AppKeys.token);
    // if (token != null) {}
      options.headers['Authorization'] = 'Bearer $token';

    super.onRequest(options, handler);
  }
}