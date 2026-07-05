import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_plan_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_request_models.dart';
import 'package:sadaqa_app/features/subscriptions/data/sources/remote/subscriptions_remote_data_source.dart';
import 'package:sadaqa_app/features/subscriptions/domain/repository/subscriptions_repository.dart';

class SubscriptionsRepositoryImpl implements SubscriptionsRepository {
  final SubscriptionsRemoteDataSource _remoteDataSource;

  SubscriptionsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<SubscriptionPlanModel>>> getPlans() async {
    final result = await _remoteDataSource.getPlans();
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, SubscriptionPlanModel>> getPlan(int planId) async {
    final result = await _remoteDataSource.getPlan(planId);
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, SubscriptionModel>> subscribe(SubscribeRequest request) async {
    final result = await _remoteDataSource.subscribe(request);
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, List<SubscriptionModel>>> getMySubscriptions() async {
    final result = await _remoteDataSource.getMySubscriptions();
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, List<SubscriptionModel>>> getActiveSubscriptions() async {
    final result = await _remoteDataSource.getActiveSubscriptions();
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, SubscriptionModel>> getSubscription(int subscriptionId) async {
    final result = await _remoteDataSource.getSubscription(subscriptionId);
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, SubscriptionModel>> cancel(int subscriptionId, CancelSubscriptionRequest request) async {
    final result = await _remoteDataSource.cancel(subscriptionId, request);
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, SubscriptionModel>> resume(int subscriptionId) async {
    final result = await _remoteDataSource.resume(subscriptionId);
    return result.map((response) => response.data);
  }

  @override
  Future<Either<Failure, Unit>> changePlan(int subscriptionId, ChangePlanRequest request) =>
      _remoteDataSource.changePlan(subscriptionId, request);

  @override
  Future<Either<Failure, SubscriptionModel>> retryCharge(int subscriptionId) async {
    final result = await _remoteDataSource.retryCharge(subscriptionId);
    return result.map((response) => response.data);
  }
}

final subscriptionsRepositoryProvider = FutureProvider<SubscriptionsRepository>((ref) async {
  final remoteDataSource = await ref.watch(subscriptionsRemoteDataSourceProvider.future);
  return SubscriptionsRepositoryImpl(remoteDataSource);
});
