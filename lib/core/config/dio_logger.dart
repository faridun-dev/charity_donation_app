import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:dio/dio.dart';

class DioLogger {
  final logger = Logger(printer: PrettyPrinter(methodCount: 0));

  void requestLog(RequestOptions options) {
    logger.i("🌍 Request: ${options.method} ${options.uri}");
    logger.i("📒 Headers: ${options.headers}");
    logger.i("⤴️ Body: ${options.data}");
  }

  void responseLog(Response response) {
    logger.i("🐛 Response (${response.statusCode}): ${response.data}");
  }

  String errorLog(DioException err) {
    logger.e("🚨 Error: ${err.message}");

    String errorMessage;
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        errorMessage = "Connection timed out. Please try again.";
        break;
      case DioExceptionType.receiveTimeout:
        errorMessage = "Server took too long to respond.";
        break;
      case DioExceptionType.sendTimeout:
        errorMessage = "Request timed out. Check your internet.";
        break;
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        errorMessage = _handleHttpErrors(statusCode);
        break;
      case DioExceptionType.cancel:
        errorMessage = "Request was cancelled.";
        break;
      case DioExceptionType.unknown:
        errorMessage = "An unexpected error occurred.";
        break;
      default:
        errorMessage = "Something went wrong. Please try again.";
    }

    logger.e("⚠️ Handled Error: $errorMessage");
    return errorMessage;
  }

  String _handleHttpErrors(int? statusCode) {
    switch (statusCode) {
      case 400:
        return "Bad Request. Check your input.";
      case 401:
        return "Unauthorized. Please log in again.";
      case 403:
        return "Forbidden. You don’t have access.";
      case 404:
        return "Not Found. The requested resource doesn’t exist.";
      case 500:
        return "Server error. Please try later.";
      default:
        return "Unknown error occurred. Code: $statusCode";
    }
  }
}

final dioLoggerProvider = Provider<DioLogger>((ref) {
  return DioLogger();
});
