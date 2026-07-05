import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sadaqa_app/core/errors/failure.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_plan_model.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_request_models.dart';
import 'package:sadaqa_app/features/subscriptions/data/repository/subscriptions_repository_impl.dart';
import 'package:sadaqa_app/features/subscriptions/domain/repository/subscriptions_repository.dart';

part 'subscriptions_viewmodel.freezed.dart';

@freezed
abstract class SubscriptionsState with _$SubscriptionsState {
  const factory SubscriptionsState({
    @Default([]) List<SubscriptionPlanModel> plans,
    @Default([]) List<SubscriptionModel> subscriptions,
    SubscriptionModel? activeSubscription,
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    Failure? failure,
  }) = _SubscriptionsState;
}

class SubscriptionsViewModel extends Notifier<SubscriptionsState> {
  @override
  SubscriptionsState build() => const SubscriptionsState();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, failure: null);
    final repository = await ref.read(subscriptionsRepositoryProvider.future);

    final plansFuture = repository.getPlans();
    final subscriptionsFuture = repository.getMySubscriptions();
    final activeFuture = repository.getActiveSubscriptions();

    (await plansFuture).fold(
      (failure) => state = state.copyWith(failure: failure),
      (plans) => state = state.copyWith(plans: plans),
    );
    (await subscriptionsFuture).fold(
      (failure) => state = state.copyWith(failure: state.failure ?? failure),
      (subscriptions) => state = state.copyWith(subscriptions: subscriptions),
    );
    (await activeFuture).fold(
      (failure) => state = state.copyWith(failure: state.failure ?? failure),
      (active) => state = state.copyWith(activeSubscription: active.isEmpty ? null : active.first),
    );

    state = state.copyWith(isLoading: false);
  }

  Future<bool> subscribe(int planId) =>
      _runAction((repository) => repository.subscribe(SubscribeRequest(planId: planId)));

  Future<bool> cancel(int subscriptionId, {String? reason}) =>
      _runAction((repository) => repository.cancel(subscriptionId, CancelSubscriptionRequest(reason: reason)));

  Future<bool> resume(int subscriptionId) => _runAction((repository) => repository.resume(subscriptionId));

  Future<bool> retryCharge(int subscriptionId) => _runAction((repository) => repository.retryCharge(subscriptionId));

  Future<bool> _runAction(
    Future<Either<Failure, SubscriptionModel>> Function(SubscriptionsRepository repository) action,
  ) async {
    state = state.copyWith(isSubmitting: true, failure: null);
    final repository = await ref.read(subscriptionsRepositoryProvider.future);
    final result = await action(repository);

    return result.fold(
      (failure) {
        state = state.copyWith(isSubmitting: false, failure: failure);
        return false;
      },
      (_) {
        state = state.copyWith(isSubmitting: false);
        load();
        return true;
      },
    );
  }
}

final subscriptionsViewModelProvider = NotifierProvider<SubscriptionsViewModel, SubscriptionsState>(
  SubscriptionsViewModel.new,
);
