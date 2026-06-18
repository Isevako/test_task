import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:test_task/features/onboarding/data/repository/onboarding_repository_impl.dart';
import 'package:test_task/features/onboarding/riverpod/onboarding_services.dart';

part 'onboarding_services_provider.g.dart';

@Riverpod(keepAlive: true)
Future<OnboardingServices> onboardingServices(Ref ref) async {
  final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();

  final OnboardingLocalDataSource localDataSource =
      OnboardingLocalDataSourceImpl(sharedPreferences: sharedPreferences);

  final OnboardingRepositoryImpl repository = OnboardingRepositoryImpl(
    localDataSource: localDataSource,
  );

  return OnboardingServices(repository: repository);
}
