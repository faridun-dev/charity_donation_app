import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/wallet/data/models/wallet_model.dart';

part 'wallet_balance_response_model.freezed.dart';
part 'wallet_balance_response_model.g.dart';

@freezed
abstract class WalletBalanceResponseModel with _$WalletBalanceResponseModel {
  const factory WalletBalanceResponseModel({required bool success, required WalletModel data}) =
      _WalletBalanceResponseModel;

  factory WalletBalanceResponseModel.fromJson(Map<String, dynamic> json) => _$WalletBalanceResponseModelFromJson(json);
}
