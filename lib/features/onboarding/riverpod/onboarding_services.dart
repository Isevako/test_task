import 'package:test_task/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:test_task/features/onboarding/domain/usecases/complete_onboarding_use_case.dart';
import 'package:test_task/features/onboarding/domain/usecases/is_onboarding_completed_use_case.dart';

class OnboardingServices {
  OnboardingServices({required OnboardingRepository repository})
      : isOnboardingCompletedUseCase =
            IsOnboardingCompletedUseCase(repository: repository),
        completeOnboardingUseCase =
            CompleteOnboardingUseCase(repository: repository);

  final IsOnboardingCompletedUseCase isOnboardingCompletedUseCase;
  final CompleteOnboardingUseCase completeOnboardingUseCase;
}
