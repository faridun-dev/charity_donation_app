import 'package:dartz/dartz.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/wallet/data/models/deposit_models.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_history_response_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/withdraw_request_model.dart';

abstract class WalletRepository {
  Future<Either<Failure, WalletModel>> getBalance();

  Future<Either<Failure, DepositData>> deposit(DepositRequest request);

  Future<Either<Failure, Unit>> withdraw(WithdrawRequest request);

  Future<Either<Failure, TransactionHistoryData>> getTransactions();
}
