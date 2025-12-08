import 'package:dio/dio.dart';
import 'package:dio_http_formatter/dio_http_formatter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/network/network_interceptor.dart';

final networkProvider = Provider<Dio>((ref) {
  final options = BaseOptions(
    baseUrl: dotenv.env['API_URL'] ?? "https://mock.com",
    connectTimeout: Duration(seconds: 25),
    receiveTimeout: Duration(seconds: 25),
    sendTimeout: Duration(seconds: 25),
  );

  final Dio dio = Dio(options);

  ref.watch(networkInterceptorProvider).whenData((interceptor) {
    dio.interceptors.add(interceptor);
  });

  dio.interceptors.addAll([
    HttpFormatter(loggingFilter: (request, response, error) => true),
  ]);

  return dio;
});
