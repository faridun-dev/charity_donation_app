import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/core/config/auth_change_notifier.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_request_models.dart';
import 'package:sadaqa_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/session_viewmodel.dart';

class LoginState {
  final bool isLoading;
  final Failure? failure;
  final bool isSuccess;

  const LoginState({this.isLoading = false, this.failure, this.isSuccess = false});

  bool get hasError => failure != null;

  LoginState copyWith({bool? isLoading, Failure? failure, bool? isSuccess}) {
    return LoginState(isLoading: isLoading ?? this.isLoading, failure: failure, isSuccess: isSuccess ?? this.isSuccess);
  }
}

class LoginViewModel extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, failure: null, isSuccess: false);

    final repository = await ref.read(authRepositoryProvider.future);
    final result = await repository.login(LoginRequest(email: email, password: password));

    await result.fold((failure) async => state = state.copyWith(isLoading: false, failure: failure), (response) async {
      final appPrefs = await ref.read(appPrefsProvider.future);
      await appPrefs.setToken(response.data.accessToken);
      ref.read(sessionViewModelProvider.notifier).setFromAuthData(response.data);
      ref.read(authChangeNotifierProvider).notifyAuthChanged();
      state = state.copyWith(isLoading: false, isSuccess: true);
    });
  }
}

final loginViewModelProvider = NotifierProvider<LoginViewModel, LoginState>(LoginViewModel.new);
