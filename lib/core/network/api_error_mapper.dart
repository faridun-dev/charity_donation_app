import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';

Failure mapDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.connectionError:
      return Failure(exception.message ?? "timeout", reason: FailureReason.timeout);
    case DioExceptionType.cancel:
      return Failure(exception.message ?? "cancelled", reason: FailureReason.unknown);
    case DioExceptionType.badResponse:
      return _mapBadResponse(exception);
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return Failure(exception.message ?? "unknown", reason: FailureReason.network);
  }
}

Failure _mapBadResponse(DioException exception) {
  final statusCode = exception.response?.statusCode;
  final data = exception.response?.data;

  if (statusCode == 401) {
    return Failure("unauthorized", reason: FailureReason.unauthorized);
  }
  if (statusCode == 404) {
    return Failure("not_found", reason: FailureReason.notFound);
  }
  if (statusCode == 422) {
    return Failure(_firstValidationMessage(data) ?? "validation_error", reason: FailureReason.validation);
  }
  if (statusCode != null && statusCode >= 500) {
    return Failure("server_error", reason: FailureReason.server);
  }

  final message = data is Map && data["message"] is String ? data["message"] as String : "unknown";
  return Failure(message, reason: FailureReason.unknown);
}

String? _firstValidationMessage(dynamic data) {
  if (data is! Map) return null;

  final errors = data["errors"];
  if (errors is Map && errors.isNotEmpty) {
    final firstFieldErrors = errors.values.first;
    if (firstFieldErrors is List && firstFieldErrors.isNotEmpty) {
      return firstFieldErrors.first.toString();
    }
  }

  return data["message"] is String ? data["message"] as String : null;
}

extension FailureLocalization on Failure {
  String localized(BuildContext context) {
    if (reason == FailureReason.validation) return message;

    final l10n = AppLocalizations.of(context);
    switch (reason) {
      case FailureReason.timeout:
      case FailureReason.network:
        return l10n.errorNetworkTimeout;
      case FailureReason.unauthorized:
        return l10n.errorUnauthorized;
      case FailureReason.notFound:
        return l10n.errorNotFound;
      case FailureReason.server:
        return l10n.errorServer;
      case FailureReason.validation:
      case FailureReason.unknown:
        return l10n.errorUnknown;
    }
  }
}
