import 'package:dartz/dartz.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/failures/paywall_failure.dart';
import 'package:test_task/features/paywall/domain/repository/paywall_repository.dart';

class GetActiveSubscriptionUseCase {
  const GetActiveSubscriptionUseCase({required this.repository});

  final PaywallRepository repository;

  Future<Either<PaywallFailure, SubscriptionEntity?>> call() {
    return repository.getActiveSubscription();
  }
}
