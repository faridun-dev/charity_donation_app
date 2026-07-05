// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_model.dart';

part 'transaction_history_response_model.freezed.dart';
part 'transaction_history_response_model.g.dart';

@freezed
abstract class TransactionHistoryData with _$TransactionHistoryData {
  const factory TransactionHistoryData({
    @JsonKey(name: 'current_balance') required num currentBalance,
    required List<TransactionModel> transactions,
  }) = _TransactionHistoryData;

  factory TransactionHistoryData.fromJson(Map<String, dynamic> json) => _$TransactionHistoryDataFromJson(json);
}

@freezed
abstract class TransactionHistoryResponseModel with _$TransactionHistoryResponseModel {
  const factory TransactionHistoryResponseModel({required bool success, required TransactionHistoryData data}) =
      _TransactionHistoryResponseModel;

  factory TransactionHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionHistoryResponseModelFromJson(json);
}
