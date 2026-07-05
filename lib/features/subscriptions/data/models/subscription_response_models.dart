import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_plan_model.dart';

part 'subscription_response_models.freezed.dart';
part 'subscription_response_models.g.dart';

@freezed
abstract class SubscriptionPlansResponseModel with _$SubscriptionPlansResponseModel {
  const factory SubscriptionPlansResponseModel({required bool success, required List<SubscriptionPlanModel> data}) =
      _SubscriptionPlansResponseModel;

  factory SubscriptionPlansResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlansResponseModelFromJson(json);
}

@freezed
abstract class SubscriptionPlanResponseModel with _$SubscriptionPlanResponseModel {
  const factory SubscriptionPlanResponseModel({required bool success, required SubscriptionPlanModel data}) =
      _SubscriptionPlanResponseModel;

  factory SubscriptionPlanResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanResponseModelFromJson(json);
}

@freezed
abstract class SubscriptionsListResponseModel with _$SubscriptionsListResponseModel {
  const factory SubscriptionsListResponseModel({required bool success, required List<SubscriptionModel> data}) =
      _SubscriptionsListResponseModel;

  factory SubscriptionsListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionsListResponseModelFromJson(json);
}

@freezed
abstract class SubscriptionDetailResponseModel with _$SubscriptionDetailResponseModel {
  const factory SubscriptionDetailResponseModel({required bool success, required SubscriptionModel data}) =
      _SubscriptionDetailResponseModel;

  factory SubscriptionDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDetailResponseModelFromJson(json);
}

@freezed
abstract class SubscriptionActionResponseModel with _$SubscriptionActionResponseModel {
  const factory SubscriptionActionResponseModel({
    required bool success,
    required String message,
    required SubscriptionModel data,
  }) = _SubscriptionActionResponseModel;

  factory SubscriptionActionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionActionResponseModelFromJson(json);
}
