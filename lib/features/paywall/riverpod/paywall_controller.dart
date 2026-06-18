import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_type.dart';
import 'package:test_task/features/paywall/domain/usecases/purchase_subscription_use_case.dart';
import 'package:test_task/features/paywall/presentation/constants/paywall_constants.dart';
import 'package:test_task/features/paywall/presentation/state/paywall_page_state.dart';

part 'paywall_controller.g.dart';

@riverpod
class PaywallController extends _$PaywallController {
  @override
  PaywallPageState build() {
    return PaywallPageState(
      plans: PaywallConstants.plans,
      selectedPlanType: SubscriptionType.year,
      isPurchasing: false,
    );
  }

  void selectPlan(SubscriptionType type) {
    state = state.copyWith(selectedPlanType: type);
  }

  void setPurchasing({required bool value}) {
    state = state.copyWith(isPurchasing: value);
  }

  SubscriptionEntity buildSubscriptionEntity() {
    final selectedPlan = state.selectedPlan;

    return SubscriptionEntity(
      type: selectedPlan.type,
      priceInCents: selectedPlan.priceInCents,
      purchasedAt: DateTime.now(),
    );
  }

  PurchaseSubscriptionParams buildPurchaseParams() {
    return PurchaseSubscriptionParams(
      subscription: buildSubscriptionEntity(),
    );
  }
}
