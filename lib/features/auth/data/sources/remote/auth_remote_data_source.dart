import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/network/network_service.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_request_models.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_response_model.dart';
import 'package:sadaqa_app/features/auth/data/models/current_user_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<Either<Failure, AuthResponseModel>> loginUser(LoginRequest request);

  Future<Either<Failure, AuthResponseModel>> registerUser(RegisterRequest request);

  Future<Either<Failure, Unit>> logoutUser();

  Future<Either<Failure, CurrentUserResponseModel>> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<Either<Failure, AuthResponseModel>> loginUser(LoginRequest request) async {
    try {
      final response = await _dio.post("/login", data: request.toJson());
      return Right(AuthResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> registerUser(RegisterRequest request) async {
    try {
      final response = await _dio.post("/register", data: request.toJson());
      return Right(AuthResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> logoutUser() async {
    try {
      await _dio.post("/logout");
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, CurrentUserResponseModel>> getCurrentUser() async {
    try {
      final response = await _dio.get("/user");
      return Right(CurrentUserResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }
}

final authRemoteDataSourceProvider = FutureProvider<AuthRemoteDataSource>((ref) async {
  final dio = await ref.watch(networkProvider.future);
  return AuthRemoteDataSourceImpl(dio);
});
