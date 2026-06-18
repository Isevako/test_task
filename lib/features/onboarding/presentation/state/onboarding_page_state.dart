import 'package:test_task/features/onboarding/domain/entities/onboarding_slide_entity.dart';

class OnboardingPageState {
  const OnboardingPageState({
    required this.slides,
    required this.currentPageIndex,
  });

  final List<OnboardingSlideEntity> slides;
  final int currentPageIndex;

  bool get isLastPage => currentPageIndex >= slides.length - 1;

  OnboardingPageState copyWith({
    List<OnboardingSlideEntity>? slides,
    int? currentPageIndex,
  }) {
    return OnboardingPageState(
      slides: slides ?? this.slides,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
    );
  }
}
