import 'package:test_task/features/paywall/domain/entities/subscription_plan_entity.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_type.dart';

class PaywallPageState {
  const PaywallPageState({
    required this.plans,
    required this.selectedPlanType,
    required this.isPurchasing,
  });

  final List<SubscriptionPlanEntity> plans;
  final SubscriptionType selectedPlanType;
  final bool isPurchasing;

  SubscriptionPlanEntity get selectedPlan => plans.firstWhere(
        (SubscriptionPlanEntity plan) => plan.type == selectedPlanType,
      );

  PaywallPageState copyWith({
    List<SubscriptionPlanEntity>? plans,
    SubscriptionType? selectedPlanType,
    bool? isPurchasing,
  }) {
    return PaywallPageState(
      plans: plans ?? this.plans,
      selectedPlanType: selectedPlanType ?? this.selectedPlanType,
      isPurchasing: isPurchasing ?? this.isPurchasing,
    );
  }
}
