import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/login_response_model.dart';
import 'package:sadaqa_app/features/auth/data/repository/login_repository_impl.dart';
import 'package:sadaqa_app/features/auth/domain/repository/login_repository.dart';

abstract class LoginUseCase {
  Future<Either<Failure, LoginResponseModel>> call(
    String email,
    String password,
  );
}

class LoginUseCaseImpl implements LoginUseCase {
  final LoginRepository _repository;

  LoginUseCaseImpl(this._repository);

  @override
  Future<Either<Failure, LoginResponseModel>> call(
    String email,
    String password,
  ) {
    return _repository.login(email, password);
  }
}

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(loginRepositoryProvider);
  return LoginUseCaseImpl(repository);
});
