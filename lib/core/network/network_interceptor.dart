import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/core/config/dio_logger.dart';

final class NetworkServiceInterceptor extends Interceptor {
  final AppPrefs _appPrefs;
  final DioLogger _logger;

  NetworkServiceInterceptor(this._appPrefs, this._logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _appPrefs.getToken();

    options.headers["Content-Type"] = "application/json";
    if (token != null && token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";
    }

    _logger.requestLog(options);
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.responseLog(response);
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final errorMessage = _logger.errorLog(err);

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        message: errorMessage,
      ),
    );

    super.onError(err, handler);
  }
}

final networkInterceptorProvider = FutureProvider<NetworkServiceInterceptor>((
  ref,
) async {
  final appPrefs = await ref.watch(appPrefsProvider.future);
  final dioLogger = ref.watch(dioLoggerProvider);
  return NetworkServiceInterceptor(appPrefs, dioLogger);
});
