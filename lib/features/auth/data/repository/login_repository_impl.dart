import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/login_response_model.dart';
import 'package:sadaqa_app/features/auth/data/sources/remote/auth_remote_data_source.dart';
import 'package:sadaqa_app/features/auth/domain/repository/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final AuthRemoteDataSource _remoteDataSource;

  LoginRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, LoginResponseModel>> login(
    String email,
    String password,
  ) async {
    return await _remoteDataSource.loginUser(email, password);
  }
}

final loginRepositoryProvider = Provider<LoginRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return LoginRepositoryImpl(remoteDataSource);
});
