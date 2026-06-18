import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_task/features/onboarding/riverpod/onboarding_services.dart';
import 'package:test_task/features/onboarding/riverpod/onboarding_services_provider.dart';

part 'onboarding_completed_provider.g.dart';

@riverpod
class OnboardingCompleted extends _$OnboardingCompleted {
  @override
  Future<bool> build() async {
    final OnboardingServices services = await ref.watch(
      onboardingServicesProvider.future,
    );

    final result = await services.isOnboardingCompletedUseCase.call();

    return result.fold(
      (failure) => throw failure,
      (bool completed) => completed,
    );
  }

  Future<void> markCompletedOnVisit() async {
    if (state.valueOrNull == true) {
      return;
    }

    state = await AsyncValue.guard(() async {
      final OnboardingServices services = await ref.read(
        onboardingServicesProvider.future,
      );

      final result = await services.completeOnboardingUseCase.call();

      return result.fold(
        (failure) => throw failure,
        (_) => true,
      );
    });
  }
}
