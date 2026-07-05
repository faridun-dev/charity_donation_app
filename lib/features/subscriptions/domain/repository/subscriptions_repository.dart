import 'package:dartz/dartz.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_plan_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_request_models.dart';

abstract class SubscriptionsRepository {
  Future<Either<Failure, List<SubscriptionPlanModel>>> getPlans();

  Future<Either<Failure, SubscriptionPlanModel>> getPlan(int planId);

  Future<Either<Failure, SubscriptionModel>> subscribe(SubscribeRequest request);

  Future<Either<Failure, List<SubscriptionModel>>> getMySubscriptions();

  Future<Either<Failure, List<SubscriptionModel>>> getActiveSubscriptions();

  Future<Either<Failure, SubscriptionModel>> getSubscription(int subscriptionId);

  Future<Either<Failure, SubscriptionModel>> cancel(int subscriptionId, CancelSubscriptionRequest request);

  Future<Either<Failure, SubscriptionModel>> resume(int subscriptionId);

  Future<Either<Failure, Unit>> changePlan(int subscriptionId, ChangePlanRequest request);

  Future<Either<Failure, SubscriptionModel>> retryCharge(int subscriptionId);
}
