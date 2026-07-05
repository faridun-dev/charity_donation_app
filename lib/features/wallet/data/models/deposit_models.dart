// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'deposit_models.freezed.dart';
part 'deposit_models.g.dart';

@freezed
abstract class DepositRequest with _$DepositRequest {
  const factory DepositRequest({
    required num amount,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'transaction_reference') String? transactionReference,
    String? description,
  }) = _DepositRequest;

  factory DepositRequest.fromJson(Map<String, dynamic> json) => _$DepositRequestFromJson(json);
}

@freezed
abstract class DepositData with _$DepositData {
  const factory DepositData({
    required num balance,
    @JsonKey(name: 'formatted_balance') required String formattedBalance,
    @JsonKey(name: 'amount_deposited') required num amountDeposited,
  }) = _DepositData;

  factory DepositData.fromJson(Map<String, dynamic> json) => _$DepositDataFromJson(json);
}

@freezed
abstract class DepositResponseModel with _$DepositResponseModel {
  const factory DepositResponseModel({required bool success, required String message, required DepositData data}) =
      _DepositResponseModel;

  factory DepositResponseModel.fromJson(Map<String, dynamic> json) => _$DepositResponseModelFromJson(json);
}
