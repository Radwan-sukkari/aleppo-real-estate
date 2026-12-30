import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';
import 'package:real_estate_v2/common/util/helpers/logger_interceptor.dart';

/// Answers a sign-in with a token, or turns it down.
class _SignInServer implements HttpClientAdapter {
  _SignInServer(this.status);

  final int status;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? body, Future<void>? cancel) async =>
      ResponseBody.fromString('{"token":"the-new-token"}', status, headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      });

  @override
  void close({bool force = false}) {}
}

void main() {
  for (final status in [200, 401]) {
    test('a sign-in answered with $status leaves no password or token in the log', () async {
      final log = <String>[];
      void listen(LogEvent event) => log.add('${event.message} ${event.error ?? ''}');
      Logger.addLogListener(listen);
      addTearDown(() => Logger.removeLogListener(listen));

      final dio = Dio(BaseOptions(baseUrl: 'https://example.com/'))
        ..httpClientAdapter = _SignInServer(status)
        ..interceptors.add(LoggerInterceptor());
      try {
        await dio.post(
          'login',
          data: {'phone': '0900000000', 'password': 'the-password'},
          options: Options(headers: {'Authorization': 'Bearer the-old-token'}),
        );
      } on DioException {
        // The 401 case.
      }

      final text = log.join('\n');
      expect(text, contains('POST login'));
      expect(text, contains('$status'));
      for (final secret in ['the-password', 'the-new-token', 'the-old-token', '0900000000']) {
        expect(text, isNot(contains(secret)));
      }
    });
  }
}
