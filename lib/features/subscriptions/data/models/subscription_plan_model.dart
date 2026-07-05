// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_plan_model.freezed.dart';
part 'subscription_plan_model.g.dart';

@freezed
abstract class SubscriptionPlanModel with _$SubscriptionPlanModel {
  const factory SubscriptionPlanModel({
    required int id,
    required String name,
    required String slug,
    String? description,
    required num amount,
    @JsonKey(name: 'formatted_amount') String? formattedAmount,
    @JsonKey(name: 'billing_period') required String billingPeriod,
    @JsonKey(name: 'billing_interval') int? billingInterval,
    @JsonKey(name: 'trial_days') int? trialDays,
    @JsonKey(name: 'is_active') bool? isActive,
  }) = _SubscriptionPlanModel;

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) => _$SubscriptionPlanModelFromJson(json);
}
