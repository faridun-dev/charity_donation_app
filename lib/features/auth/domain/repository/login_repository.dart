import 'package:dartz/dartz.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/login_response_model.dart';

abstract class LoginRepository {
  Future<Either<Failure, LoginResponseModel>> login(
    String email,
    String password,
  );
}
