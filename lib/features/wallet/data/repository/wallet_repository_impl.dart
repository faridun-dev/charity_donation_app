import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/wallet/data/models/deposit_models.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_history_response_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/withdraw_request_model.dart';
import 'package:sadaqa_app/features/wallet/data/sources/remote/wallet_remote_data_source.dart';
import 'package:sadaqa_app/features/wallet/domain/repository/wallet_repository.dart';

class WalletRepositoryImpl implements WalletRepository {
  final WalletRemoteDataSource _remoteDataSource;

  WalletRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, WalletModel>> getBalance() async {
    final result = await _remoteDataSource.getBalance();
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, DepositData>> deposit(DepositRequest request) async {
    final result = await _remoteDataSource.deposit(request);
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, Unit>> withdraw(WithdrawRequest request) => _remoteDataSource.withdraw(request);

  @override
  Future<Either<Failure, TransactionHistoryData>> getTransactions() async {
    final result = await _remoteDataSource.getTransactions();
    return result.map((response) => response.data);
  }
}

final walletRepositoryProvider = FutureProvider<WalletRepository>((ref) async {
  final remoteDataSource = await ref.watch(walletRemoteDataSourceProvider.future);
  return WalletRepositoryImpl(remoteDataSource);
});
