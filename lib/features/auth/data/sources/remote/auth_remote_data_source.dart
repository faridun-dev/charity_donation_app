import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/core/network/network_service.dart';
import 'package:sadaqa_app/features/auth/data/models/login_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<Either<Failure, LoginResponseModel>> loginUser(
    String email,
    String password,
  );
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<Either<Failure, LoginResponseModel>> loginUser(
    String email,
    String password,
  ) async {
    try {
      final data = {"email": email, "password": password};
      final response = await _dio.post(
        "/login",
        data: data,
        options: Options(contentType: Headers.jsonContentType),
      );

      if (response.statusCode == 200) {
        return Right(LoginResponseModel.fromJson(response.data));
      } else {
        return Left(Failure("Неправильный логин или пароль"));
      }
    } on DioException catch (e) {
      String errorMessage = "Произошла ошибка, попробуйте позже";

      if (e.response?.statusCode == 401) {
        errorMessage = "Неправильный логин или пароль";
      } else if (e.response?.statusCode == 500) {
        errorMessage = "Ошибка сервера, попробуйте позже";
      } else if (e.type == DioExceptionType.connectionTimeout) {
        errorMessage = "Проблемы с интернетом, попробуйте позже";
      }

      return Left(Failure(errorMessage));
    }
  }
}

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dio = ref.watch(networkProvider);
  return AuthRemoteDataSourceImpl(dio);
});
