import 'package:dartz/dartz.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_request_models.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_response_model.dart';
import 'package:sadaqa_app/features/auth/data/models/current_user_response_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponseModel>> login(LoginRequest request);

  Future<Either<Failure, AuthResponseModel>> register(RegisterRequest request);

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, CurrentUserResponseModel>> getCurrentUser();
}
