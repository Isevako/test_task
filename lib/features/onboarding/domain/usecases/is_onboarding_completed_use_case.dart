import 'package:dartz/dartz.dart';
import 'package:test_task/features/onboarding/domain/failures/onboarding_failure.dart';
import 'package:test_task/features/onboarding/domain/repository/onboarding_repository.dart';

class IsOnboardingCompletedUseCase {
  const IsOnboardingCompletedUseCase({required this.repository});

  final OnboardingRepository repository;

  Future<Either<OnboardingFailure, bool>> call() {
    return repository.isOnboardingCompleted();
  }
}
