// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required int id,
    required String type,
    num? amount,
    num? balance,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);
}

extension TransactionTypeX on TransactionModel {
  bool get isDeposit => type.toLowerCase() == "deposit";

  bool get isWithdrawal => !isDeposit;
}
