import 'dart:io';

import 'package:dio/dio.dart';
import 'package:real_estate_v2/common/util/helpers/token_interceptor.dart';

import 'logger_interceptor.dart';

class DioNetwork {
  final LoggerInterceptor loggerInterceptor;
  final String baseUrl;
  final String token;
  static late Dio dio;

  DioNetwork({required this.loggerInterceptor, required this.baseUrl, required this.token}) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
    dio.options.headers = {'Accept': 'application/json'};
    dio.interceptors.addAll([loggerInterceptor, TokenInterceptor()]);
  }

  // Future<Response> postData({
  //   required String endPoint,
  //   required Map<String, dynamic> data,
  //   Map<String, dynamic>? headers,
  //   Map<String, dynamic>? params,
  // }) async {
  //   dio.options.headers = headers;
  //   return await dio.post(endPoint, data: data, queryParameters: params);
  // }

  Future<Response> postData({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) async {
    dio.options.headers.addAll(headers ?? {});
    bool hasFile = data.values.any((value) => value is File);
    dynamic requestData;
    if (hasFile) {
      FormData formData = FormData();
      data.forEach((key, value) async {
        if (value is File) {
          String fileName = value.path.split('/').last;
          formData.files.add(MapEntry(
            key,
            await MultipartFile.fromFile(value.path, filename: fileName),
          ));
        } else {
          formData.fields.add(MapEntry(key, value.toString()));
        }
      });
      requestData = formData;
    }
    else {
      requestData = data;
    }
    return await dio.post(endPoint, data: requestData, queryParameters: params);
  }

  Future<Response> deleteData({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) async {
    dio.options.headers.addAll(headers ?? {});
    return await dio.delete(endPoint, data: data, queryParameters: params);
  }

  Future<Response> putData({
    required String endPoint,
    required Map<String, dynamic> data,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
  }) async {
    dio.options.headers.addAll(headers ?? {});
    return await dio.put(endPoint, data: data, queryParameters: params);
  }

  Future<Response> getData({
    required String endPoint,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? params,
    Map<String, dynamic>? data,
  }) async {
    dio.options.headers.addAll(headers ?? {});
    return await dio.get(endPoint, queryParameters: params, data: data);
  }
}
