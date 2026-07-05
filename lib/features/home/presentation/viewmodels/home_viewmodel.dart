import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/session_viewmodel.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/viewmodels/subscriptions_viewmodel.dart';
import 'package:sadaqa_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';

class HomeState {
  const HomeState();
}

class HomeViewModel extends Notifier<HomeState> {
  @override
  HomeState build() => const HomeState();

  Future<void> refreshAll() async {
    await Future.wait([
      ref.read(sessionViewModelProvider.notifier).refresh(),
      ref.read(walletViewModelProvider.notifier).load(),
      ref.read(subscriptionsViewModelProvider.notifier).load(),
    ]);
  }
}

final homeViewModelProvider = NotifierProvider<HomeViewModel, HomeState>(HomeViewModel.new);
