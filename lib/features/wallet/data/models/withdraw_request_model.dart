import 'package:freezed_annotation/freezed_annotation.dart';

part 'withdraw_request_model.freezed.dart';
part 'withdraw_request_model.g.dart';

@freezed
abstract class WithdrawRequest with _$WithdrawRequest {
  const factory WithdrawRequest({required num amount, String? description}) = _WithdrawRequest;

  factory WithdrawRequest.fromJson(Map<String, dynamic> json) => _$WithdrawRequestFromJson(json);
}
