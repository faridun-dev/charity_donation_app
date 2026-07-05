import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/network/network_service.dart';
import 'package:sadaqa_app/features/wallet/data/models/deposit_models.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_history_response_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_balance_response_model.dart';
import 'package:sadaqa_app/features/wallet/data/models/withdraw_request_model.dart';

abstract class WalletRemoteDataSource {
  Future<Either<Failure, WalletBalanceResponseModel>> getBalance();

  Future<Either<Failure, DepositResponseModel>> deposit(DepositRequest request);

  Future<Either<Failure, Unit>> withdraw(WithdrawRequest request);

  Future<Either<Failure, TransactionHistoryResponseModel>> getTransactions();
}

class WalletRemoteDataSourceImpl implements WalletRemoteDataSource {
  final Dio _dio;

  WalletRemoteDataSourceImpl(this._dio);

  @override
  Future<Either<Failure, WalletBalanceResponseModel>> getBalance() async {
    try {
      final response = await _dio.get("/wallet/balance");
      return Right(WalletBalanceResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, DepositResponseModel>> deposit(DepositRequest request) async {
    try {
      final response = await _dio.post("/wallet/deposit", data: request.toJson());
      return Right(DepositResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> withdraw(WithdrawRequest request) async {
    try {
      await _dio.post("/wallet/withdraw", data: request.toJson());
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, TransactionHistoryResponseModel>> getTransactions() async {
    try {
      final response = await _dio.get("/wallet/transactions");
      return Right(TransactionHistoryResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }
}

final walletRemoteDataSourceProvider = FutureProvider<WalletRemoteDataSource>((ref) async {
  final dio = await ref.watch(networkProvider.future);
  return WalletRemoteDataSourceImpl(dio);
});
