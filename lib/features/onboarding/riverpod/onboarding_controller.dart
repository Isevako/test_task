import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_task/features/onboarding/presentation/constants/onboarding_constants.dart';
import 'package:test_task/features/onboarding/presentation/state/onboarding_page_state.dart';

part 'onboarding_controller.g.dart';

@riverpod
class OnboardingController extends _$OnboardingController {
  @override
  OnboardingPageState build() {
    return OnboardingPageState(
      slides: OnboardingConstants.slides,
      currentPageIndex: 0,
    );
  }

  void setCurrentPage(int index) {
    state = state.copyWith(currentPageIndex: index);
  }
}
