import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task/features/paywall/data/data_source/paywall_local_data_source.dart';
import 'package:test_task/features/paywall/data/repository/paywall_repository_impl.dart';
import 'package:test_task/features/paywall/riverpod/paywall_services.dart';

part 'paywall_services_provider.g.dart';

@Riverpod(keepAlive: true)
Future<PaywallServices> paywallServices(Ref ref) async {
  final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();

  final PaywallLocalDataSource localDataSource = PaywallLocalDataSourceImpl(
    sharedPreferences: sharedPreferences,
  );

  final PaywallRepositoryImpl repository = PaywallRepositoryImpl(
    localDataSource: localDataSource,
  );

  return PaywallServices(repository: repository);
}
