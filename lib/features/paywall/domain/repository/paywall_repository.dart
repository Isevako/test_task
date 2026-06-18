import 'package:dartz/dartz.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/failures/paywall_failure.dart';

abstract class PaywallRepository {
  Future<Either<PaywallFailure, SubscriptionEntity?>> getActiveSubscription();

  Future<Either<PaywallFailure, SubscriptionEntity>> purchaseSubscription({
    required SubscriptionEntity subscription,
  });
}
