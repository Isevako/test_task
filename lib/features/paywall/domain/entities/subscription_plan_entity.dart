import 'package:test_task/features/paywall/domain/entities/subscription_type.dart';

class SubscriptionPlanEntity {
  const SubscriptionPlanEntity({
    required this.type,
    required this.title,
    required this.priceInCents,
    required this.periodLabel,
    this.discountLabel,
  });

  final SubscriptionType type;
  final String title;
  final int priceInCents;
  final String periodLabel;
  final String? discountLabel;
}
