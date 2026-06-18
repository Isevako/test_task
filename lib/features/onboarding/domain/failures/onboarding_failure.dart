import 'package:test_task/core/failures/failure.dart';

sealed class OnboardingFailure extends Failure {
  const OnboardingFailure(super.message);
}

final class OnboardingStorageFailure extends OnboardingFailure {
  const OnboardingStorageFailure([super.message = 'Failed to access local storage']);
}

final class OnboardingUnknownFailure extends OnboardingFailure {
  const OnboardingUnknownFailure([super.message = 'Unknown onboarding error']);
}
