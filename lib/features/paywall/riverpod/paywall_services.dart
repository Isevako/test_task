import 'package:test_task/features/paywall/domain/repository/paywall_repository.dart';
import 'package:test_task/features/paywall/domain/usecases/get_active_subscription_use_case.dart';
import 'package:test_task/features/paywall/domain/usecases/purchase_subscription_use_case.dart';

class PaywallServices {
  PaywallServices({required PaywallRepository repository})
      : getActiveSubscriptionUseCase =
            GetActiveSubscriptionUseCase(repository: repository),
        purchaseSubscriptionUseCase =
            PurchaseSubscriptionUseCase(repository: repository);

  final GetActiveSubscriptionUseCase getActiveSubscriptionUseCase;
  final PurchaseSubscriptionUseCase purchaseSubscriptionUseCase;
}
