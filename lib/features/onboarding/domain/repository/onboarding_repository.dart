import 'package:dartz/dartz.dart';
import 'package:test_task/features/onboarding/domain/failures/onboarding_failure.dart';

abstract class OnboardingRepository {
  Future<Either<OnboardingFailure, bool>> isOnboardingCompleted();

  Future<Either<OnboardingFailure, void>> completeOnboarding();
}
