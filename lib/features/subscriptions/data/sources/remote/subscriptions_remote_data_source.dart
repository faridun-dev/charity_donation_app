import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/network/network_service.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_request_models.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_response_models.dart';

abstract class SubscriptionsRemoteDataSource {
  Future<Either<Failure, SubscriptionPlansResponseModel>> getPlans();

  Future<Either<Failure, SubscriptionPlanResponseModel>> getPlan(int planId);

  Future<Either<Failure, SubscriptionActionResponseModel>> subscribe(SubscribeRequest request);

  Future<Either<Failure, SubscriptionsListResponseModel>> getMySubscriptions();

  Future<Either<Failure, SubscriptionsListResponseModel>> getActiveSubscriptions();

  Future<Either<Failure, SubscriptionDetailResponseModel>> getSubscription(int subscriptionId);

  Future<Either<Failure, SubscriptionActionResponseModel>> cancel(
    int subscriptionId,
    CancelSubscriptionRequest request,
  );

  Future<Either<Failure, SubscriptionActionResponseModel>> resume(int subscriptionId);

  Future<Either<Failure, Unit>> changePlan(int subscriptionId, ChangePlanRequest request);

  Future<Either<Failure, SubscriptionActionResponseModel>> retryCharge(int subscriptionId);
}

class SubscriptionsRemoteDataSourceImpl implements SubscriptionsRemoteDataSource {
  final Dio _dio;

  SubscriptionsRemoteDataSourceImpl(this._dio);

  @override
  Future<Either<Failure, SubscriptionPlansResponseModel>> getPlans() async {
    try {
      final response = await _dio.get("/subscriptions/plans");
      return Right(SubscriptionPlansResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionPlanResponseModel>> getPlan(int planId) async {
    try {
      final response = await _dio.get("/subscriptions/plans/$planId");
      return Right(SubscriptionPlanResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionActionResponseModel>> subscribe(SubscribeRequest request) async {
    try {
      final response = await _dio.post("/subscriptions/subscribe", data: request.toJson());
      return Right(SubscriptionActionResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionsListResponseModel>> getMySubscriptions() async {
    try {
      final response = await _dio.get("/subscriptions");
      return Right(SubscriptionsListResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionsListResponseModel>> getActiveSubscriptions() async {
    try {
      final response = await _dio.get("/subscriptions/active");
      return Right(SubscriptionsListResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionDetailResponseModel>> getSubscription(int subscriptionId) async {
    try {
      final response = await _dio.get("/subscriptions/$subscriptionId");
      return Right(SubscriptionDetailResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionActionResponseModel>> cancel(
    int subscriptionId,
    CancelSubscriptionRequest request,
  ) async {
    try {
      final response = await _dio.post("/subscriptions/$subscriptionId/cancel", data: request.toJson());
      return Right(SubscriptionActionResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionActionResponseModel>> resume(int subscriptionId) async {
    try {
      final response = await _dio.post("/subscriptions/$subscriptionId/resume");
      return Right(SubscriptionActionResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> changePlan(int subscriptionId, ChangePlanRequest request) async {
    try {
      await _dio.post("/subscriptions/$subscriptionId/change-plan", data: request.toJson());
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionActionResponseModel>> retryCharge(int subscriptionId) async {
    try {
      final response = await _dio.post("/subscriptions/$subscriptionId/retry-charge");
      return Right(SubscriptionActionResponseModel.fromJson(response.data));
    } on DioException catch (e) {
      return Left(mapDioException(e));
    }
  }
}

final subscriptionsRemoteDataSourceProvider = FutureProvider<SubscriptionsRemoteDataSource>((ref) async {
  final dio = await ref.watch(networkProvider.future);
  return SubscriptionsRemoteDataSourceImpl(dio);
});
