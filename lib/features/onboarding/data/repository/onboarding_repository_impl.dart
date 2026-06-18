import 'package:dartz/dartz.dart';
import 'package:test_task/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:test_task/features/onboarding/domain/failures/onboarding_failure.dart';
import 'package:test_task/features/onboarding/domain/repository/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl({required this.localDataSource});

  final OnboardingLocalDataSource localDataSource;

  @override
  Future<Either<OnboardingFailure, bool>> isOnboardingCompleted() async {
    try {
      final bool completed = await localDataSource.isOnboardingCompleted();
      return Right(completed);
    } catch (_) {
      return const Left(OnboardingStorageFailure());
    }
  }

  @override
  Future<Either<OnboardingFailure, void>> completeOnboarding() async {
    try {
      await localDataSource.setOnboardingCompleted(value: true);
      return const Right(null);
    } catch (_) {
      return const Left(OnboardingStorageFailure());
    }
  }
}
