// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_request_models.freezed.dart';
part 'subscription_request_models.g.dart';

@freezed
abstract class SubscribeRequest with _$SubscribeRequest {
  const factory SubscribeRequest({@JsonKey(name: 'plan_id') required int planId}) = _SubscribeRequest;

  factory SubscribeRequest.fromJson(Map<String, dynamic> json) => _$SubscribeRequestFromJson(json);
}

@freezed
abstract class CancelSubscriptionRequest with _$CancelSubscriptionRequest {
  const factory CancelSubscriptionRequest({String? reason}) = _CancelSubscriptionRequest;

  factory CancelSubscriptionRequest.fromJson(Map<String, dynamic> json) => _$CancelSubscriptionRequestFromJson(json);
}

@freezed
abstract class ChangePlanRequest with _$ChangePlanRequest {
  const factory ChangePlanRequest({@JsonKey(name: 'new_plan_id') required int newPlanId}) = _ChangePlanRequest;

  factory ChangePlanRequest.fromJson(Map<String, dynamic> json) => _$ChangePlanRequestFromJson(json);
}
