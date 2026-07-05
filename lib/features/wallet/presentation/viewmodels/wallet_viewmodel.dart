import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/wallet/data/models/deposit_models.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/withdraw_request_model.dart';
import 'package:sadaqa_app/features/wallet/data/repository/wallet_repository_impl.dart';

part 'wallet_viewmodel.freezed.dart';

@freezed
abstract class WalletState with _$WalletState {
  const factory WalletState({
    WalletModel? wallet,
    @Default([]) List<TransactionModel> transactions,
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    Failure? failure,
  }) = _WalletState;
}

class WalletViewModel extends Notifier<WalletState> {
  @override
  WalletState build() => const WalletState();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, failure: null);
    final repository = await ref.read(walletRepositoryProvider.future);

    final balanceFuture = repository.getBalance();
    final transactionsFuture = repository.getTransactions();
    final balanceResult = await balanceFuture;
    final transactionsResult = await transactionsFuture;

    balanceResult.fold(
      (failure) => state = state.copyWith(failure: failure),
      (wallet) => state = state.copyWith(wallet: wallet),
    );
    transactionsResult.fold(
      (failure) => state = state.copyWith(failure: state.failure ?? failure),
      (data) => state = state.copyWith(transactions: data.transactions),
    );

    state = state.copyWith(isLoading: false);
  }

  Future<bool> deposit(DepositRequest request) async {
    state = state.copyWith(isSubmitting: true, failure: null);
    final repository = await ref.read(walletRepositoryProvider.future);
    final result = await repository.deposit(request);

    return result.fold(
      (failure) {
        state = state.copyWith(isSubmitting: false, failure: failure);
        return false;
      },
      (data) {
        state = state.copyWith(
          isSubmitting: false,
          wallet: WalletModel(balance: data.balance, formattedBalance: data.formattedBalance),
        );
        load();
        return true;
      },
    );
  }

  Future<bool> withdraw(WithdrawRequest request) async {
    state = state.copyWith(isSubmitting: true, failure: null);
    final repository = await ref.read(walletRepositoryProvider.future);
    final result = await repository.withdraw(request);

    return result.fold(
      (failure) {
        state = state.copyWith(isSubmitting: false, failure: failure);
        return false;
      },
      (_) {
        state = state.copyWith(isSubmitting: false);
        load();
        return true;
      },
    );
  }
}

final walletViewModelProvider = NotifierProvider<WalletViewModel, WalletState>(WalletViewModel.new);
