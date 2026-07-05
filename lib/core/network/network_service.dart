import 'package:dio/dio.dart';
import 'package:dio_http_formatter/dio_http_formatter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/network/network_interceptor.dart';

final networkProvider = FutureProvider<Dio>((ref) async {
  final options = BaseOptions(
    baseUrl: dotenv.env['API_URL'] ?? "https://mock.com",
    connectTimeout: const Duration(seconds: 25),
    receiveTimeout: const Duration(seconds: 25),
    sendTimeout: const Duration(seconds: 25),
  );

  final dio = Dio(options);
  final interceptor = await ref.watch(networkInterceptorProvider.future);

  dio.interceptors.addAll([interceptor, HttpFormatter(loggingFilter: (request, response, error) => true)]);

  return dio;
});
