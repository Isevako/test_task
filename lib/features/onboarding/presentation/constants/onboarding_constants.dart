import 'package:test_task/features/onboarding/domain/entities/onboarding_slide_entity.dart';

abstract final class OnboardingConstants {
  static const String nextButtonLabel = 'Далее';
  static const String continueButtonLabel = 'Продолжить';

  static const List<OnboardingSlideEntity> slides = <OnboardingSlideEntity>[
    OnboardingSlideEntity(
      emoji: '👋',
      title: 'Показываем один раз',
      description:
          'Это онбординг — вы увидите его только при первом запуске приложения.',
    ),
    OnboardingSlideEntity(
      emoji: '💎',
      title: 'Дальше — подписка',
      description:
          'После онбординга вы попадёте на экран с тарифами. Выберите план и продолжите.',
    ),
  ];
}
