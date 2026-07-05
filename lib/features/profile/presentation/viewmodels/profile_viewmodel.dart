import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/core/config/auth_change_notifier.dart';
import 'package:sadaqa_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/session_viewmodel.dart';

class ProfileState {
  final bool isLoggingOut;

  const ProfileState({this.isLoggingOut = false});

  ProfileState copyWith({bool? isLoggingOut}) => ProfileState(isLoggingOut: isLoggingOut ?? this.isLoggingOut);
}

class ProfileViewModel extends Notifier<ProfileState> {
  @override
  ProfileState build() => const ProfileState();

  Future<void> logout() async {
    state = state.copyWith(isLoggingOut: true);

    final repository = await ref.read(authRepositoryProvider.future);
    await repository.logout();

    final appPrefs = await ref.read(appPrefsProvider.future);
    await appPrefs.removeToken();

    ref.read(sessionViewModelProvider.notifier).clear();
    ref.read(authChangeNotifierProvider).notifyAuthChanged();

    state = state.copyWith(isLoggingOut: false);
  }
}

final profileViewModelProvider = NotifierProvider<ProfileViewModel, ProfileState>(ProfileViewModel.new);
