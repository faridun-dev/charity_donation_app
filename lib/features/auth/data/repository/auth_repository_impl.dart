import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_request_models.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_response_model.dart';
import 'package:sadaqa_app/features/auth/data/models/current_user_response_model.dart';
import 'package:sadaqa_app/features/auth/data/sources/remote/auth_remote_data_source.dart';
import 'package:sadaqa_app/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, AuthResponseModel>> login(LoginRequest request) => _remoteDataSource.loginUser(request);

  @override
  Future<Either<Failure, AuthResponseModel>> register(RegisterRequest request) =>
      _remoteDataSource.registerUser(request);

  @override
  Future<Either<Failure, Unit>> logout() => _remoteDataSource.logoutUser();

  @override
  Future<Either<Failure, CurrentUserResponseModel>> getCurrentUser() => _remoteDataSource.getCurrentUser();
}

final authRepositoryProvider = FutureProvider<AuthRepository>((ref) async {
  final remoteDataSource = await ref.watch(authRemoteDataSourceProvider.future);
  return AuthRepositoryImpl(remoteDataSource);
});
