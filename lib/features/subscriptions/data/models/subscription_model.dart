// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

@freezed
abstract class EmbeddedSubscriptionPlan with _$EmbeddedSubscriptionPlan {
  const factory EmbeddedSubscriptionPlan({required String name, required num amount}) = _EmbeddedSubscriptionPlan;

  factory EmbeddedSubscriptionPlan.fromJson(Map<String, dynamic> json) => _$EmbeddedSubscriptionPlanFromJson(json);
}

@freezed
abstract class SubscriptionModel with _$SubscriptionModel {
  const factory SubscriptionModel({
    required int id,
    @JsonKey(name: 'user_id') int? userId,
    required String status,
    @JsonKey(name: 'next_billing_date') String? nextBillingDate,
    @JsonKey(name: 'started_at') String? startedAt,
    @JsonKey(name: 'cancelled_at') String? cancelledAt,
    EmbeddedSubscriptionPlan? plan,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) => _$SubscriptionModelFromJson(json);
}

extension SubscriptionStatusX on SubscriptionModel {
  bool get isActive => status.toLowerCase() == "active";

  bool get isCancelled => status.toLowerCase() == "cancelled";
}
