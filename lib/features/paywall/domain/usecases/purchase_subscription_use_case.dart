import 'package:dartz/dartz.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/failures/paywall_failure.dart';
import 'package:test_task/features/paywall/domain/repository/paywall_repository.dart';

class PurchaseSubscriptionParams {
  const PurchaseSubscriptionParams({required this.subscription});

  final SubscriptionEntity subscription;
}

class PurchaseSubscriptionUseCase {
  const PurchaseSubscriptionUseCase({required this.repository});

  final PaywallRepository repository;

  Future<Either<PaywallFailure, SubscriptionEntity>> call(
    PurchaseSubscriptionParams params,
  ) {
    return repository.purchaseSubscription(
      subscription: params.subscription,
    );
  }
}
