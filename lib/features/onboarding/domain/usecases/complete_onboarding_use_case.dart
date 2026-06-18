import 'package:dartz/dartz.dart';
import 'package:test_task/features/onboarding/domain/failures/onboarding_failure.dart';
import 'package:test_task/features/onboarding/domain/repository/onboarding_repository.dart';

class CompleteOnboardingUseCase {
  const CompleteOnboardingUseCase({required this.repository});

  final OnboardingRepository repository;

  Future<Either<OnboardingFailure, void>> call() {
    return repository.completeOnboarding();
  }
}
