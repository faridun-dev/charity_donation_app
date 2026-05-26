import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/features/auth/data/repository/login_repository_impl.dart';

class LoginState {
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;

  const LoginState({this.isLoading = false, this.errorMessage, this.isSuccess = false});

  bool get hasError => errorMessage != null;

  LoginState copyWith({bool? isLoading, String? errorMessage, bool? isSuccess}) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class LoginViewModel extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null, isSuccess: false);

    final repository = ref.read(loginRepositoryProvider);
    final result = await repository.login(email, password);

    await result.fold(
      (failure) async {
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
      },
      (response) async {
        final appPrefs = await ref.read(appPrefsProvider.future);
        await appPrefs.setToken(response.data.accessToken);
        state = state.copyWith(isLoading: false, isSuccess: true);
      },
    );
  }
}

final loginViewModelProvider = NotifierProvider<LoginViewModel, LoginState>(LoginViewModel.new);
