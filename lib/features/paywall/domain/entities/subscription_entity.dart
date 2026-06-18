import 'package:test_task/features/paywall/domain/entities/subscription_type.dart';

class SubscriptionEntity {
  const SubscriptionEntity({
    required this.type,
    required this.priceInCents,
    required this.purchasedAt,
  });

  final SubscriptionType type;
  final int priceInCents;
  final DateTime purchasedAt;
}
