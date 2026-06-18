import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_task/core/router/app_router.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/usecases/purchase_subscription_use_case.dart';
import 'package:test_task/features/paywall/riverpod/paywall_controller.dart';
import 'package:test_task/features/paywall/riverpod/paywall_services.dart';
import 'package:test_task/features/paywall/riverpod/paywall_services_provider.dart';

part 'active_subscription_provider.g.dart';

@riverpod
class ActiveSubscription extends _$ActiveSubscription {
  @override
  Future<SubscriptionEntity?> build() async {
    final PaywallServices services = await ref.watch(
      paywallServicesProvider.future,
    );

    final result = await services.getActiveSubscriptionUseCase.call();

    return result.fold(
      (failure) => throw failure,
      (SubscriptionEntity? subscription) => subscription,
    );
  }

  Future<void> purchase(PurchaseSubscriptionParams params) async {
    state = const AsyncValue<SubscriptionEntity?>.loading().copyWithPrevious(
      state,
    );

    state = await AsyncValue.guard(() async {
      final PaywallServices services = await ref.read(
        paywallServicesProvider.future,
      );

      final result = await services.purchaseSubscriptionUseCase.call(params);

      return result.fold(
        (failure) => throw failure,
        (SubscriptionEntity subscription) => subscription,
      );
    });

    if (!state.hasError && state.hasValue) {
      ref.read(appRouterProvider.notifier).refresh();
      ref.invalidateSelf();
    }
  }

  Future<void> purchaseSelectedPlan() async {
    final PurchaseSubscriptionParams params = ref
        .read(paywallControllerProvider.notifier)
        .buildPurchaseParams();

    ref.read(paywallControllerProvider.notifier).setPurchasing(value: true);

    try {
      await purchase(params);
    } finally {
      ref.read(paywallControllerProvider.notifier).setPurchasing(value: false);
    }
  }
}
