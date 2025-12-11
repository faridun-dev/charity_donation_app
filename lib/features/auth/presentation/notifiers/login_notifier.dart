import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/features/auth/data/models/login_response_model.dart';
import 'package:sadaqa_app/features/auth/domain/usecases/login_usecase.dart';

class LoginNotifier extends AsyncNotifier<LoginResponseModel?> {
  @override
  FutureOr<LoginResponseModel?> build() {
    return null;
  }

  Future<void> login(String email, String password) async {
    final loginUseCase = ref.read(loginUseCaseProvider);

    state = const AsyncValue.loading();
    final result = await loginUseCase.call(email, password);

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (accessToken) => AsyncValue.data(accessToken),
    );
  }
}

final loginNotifierProvider =
    AsyncNotifierProvider<LoginNotifier, LoginResponseModel?>(
      () => LoginNotifier(),
    );
