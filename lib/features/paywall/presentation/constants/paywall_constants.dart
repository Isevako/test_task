import 'package:test_task/features/paywall/domain/entities/subscription_plan_entity.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_type.dart';

abstract final class PaywallConstants {
  static const String title = 'Выберите подписку';
  static const String subtitle = 'Полный доступ ко всем функциям приложения';
  static const String continueButtonLabel = 'Продолжить';
  static const String purchaseErrorFallback = 'Не удалось оформить подписку';

  static const int monthPriceInCents = 29900;
  static const int yearPriceInCents = 199000;

  static const List<SubscriptionPlanEntity> plans = <SubscriptionPlanEntity>[
    SubscriptionPlanEntity(
      type: SubscriptionType.month,
      title: 'Месяц',
      priceInCents: monthPriceInCents,
      periodLabel: '/ мес',
    ),
    SubscriptionPlanEntity(
      type: SubscriptionType.year,
      title: 'Год',
      priceInCents: yearPriceInCents,
      periodLabel: '/ год',
      discountLabel: '−44%',
    ),
  ];
}
