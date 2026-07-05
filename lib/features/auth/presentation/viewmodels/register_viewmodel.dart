import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/core/config/auth_change_notifier.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_request_models.dart';
import 'package:sadaqa_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/session_viewmodel.dart';

class RegisterState {
  final bool isLoading;
  final Failure? failure;
  final bool isSuccess;

  const RegisterState({this.isLoading = false, this.failure, this.isSuccess = false});

  bool get hasError => failure != null;

  RegisterState copyWith({bool? isLoading, Failure? failure, bool? isSuccess}) {
    return RegisterState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class RegisterViewModel extends Notifier<RegisterState> {
  @override
  RegisterState build() => const RegisterState();

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    state = state.copyWith(isLoading: true, failure: null, isSuccess: false);

    final repository = await ref.read(authRepositoryProvider.future);
    final result = await repository.register(
      RegisterRequest(name: name, email: email, password: password, passwordConfirmation: passwordConfirmation),
    );

    await result.fold((failure) async => state = state.copyWith(isLoading: false, failure: failure), (response) async {
      final appPrefs = await ref.read(appPrefsProvider.future);
      await appPrefs.setToken(response.data.accessToken);
      ref.read(sessionViewModelProvider.notifier).setFromAuthData(response.data);
      ref.read(authChangeNotifierProvider).notifyAuthChanged();
      state = state.copyWith(isLoading: false, isSuccess: true);
    });
  }
}

final registerViewModelProvider = NotifierProvider<RegisterViewModel, RegisterState>(RegisterViewModel.new);
