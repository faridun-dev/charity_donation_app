import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeState {
  const HomeState();
}

class HomeViewModel extends Notifier<HomeState> {
  @override
  HomeState build() => const HomeState();
}

final homeViewModelProvider = NotifierProvider<HomeViewModel, HomeState>(HomeViewModel.new);
