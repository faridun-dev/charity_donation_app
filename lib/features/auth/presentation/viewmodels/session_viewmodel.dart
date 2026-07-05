import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/auth/data/models/auth_data_model.dart';
import 'package:sadaqa_app/features/auth/data/models/user_model.dart';
import 'package:sadaqa_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';

part 'session_viewmodel.freezed.dart';

@freezed
abstract class SessionState with _$SessionState {
  const factory SessionState({UserModel? user, WalletModel? wallet, @Default(false) bool isLoading}) = _SessionState;
}

class SessionViewModel extends Notifier<SessionState> {
  @override
  SessionState build() => const SessionState();

  void setFromAuthData(AuthData data) {
    state = state.copyWith(user: data.user, wallet: data.wallet);
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true);
    final repository = await ref.read(authRepositoryProvider.future);
    final result = await repository.getCurrentUser();

    result.fold(
      (failure) => state = state.copyWith(isLoading: false),
      (response) => state = state.copyWith(user: response.data.user, wallet: response.data.wallet, isLoading: false),
    );
  }

  void clear() => state = const SessionState();
}

final sessionViewModelProvider = NotifierProvider<SessionViewModel, SessionState>(SessionViewModel.new);
