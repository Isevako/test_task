import 'package:dartz/dartz.dart';
import 'package:test_task/features/paywall/data/data_source/paywall_local_data_source.dart';
import 'package:test_task/features/paywall/data/mappers/subscription_mapper.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/failures/paywall_failure.dart';
import 'package:test_task/features/paywall/domain/repository/paywall_repository.dart';

class PaywallRepositoryImpl implements PaywallRepository {
  PaywallRepositoryImpl({required this.localDataSource});

  final PaywallLocalDataSource localDataSource;

  @override
  Future<Either<PaywallFailure, SubscriptionEntity?>>
  getActiveSubscription() async {
    try {
      final dto = await localDataSource.getActiveSubscription();
      if (dto == null) {
        return const Right(null);
      }

      return Right(SubscriptionMapper.toEntity(dto));
    } catch (_) {
      return const Left(PaywallStorageFailure());
    }
  }

  @override
  Future<Either<PaywallFailure, SubscriptionEntity>> purchaseSubscription({
    required SubscriptionEntity subscription,
  }) async {
    try {
      await localDataSource.saveSubscription(
        SubscriptionMapper.toDto(subscription),
      );

      return Right(subscription);
    } catch (_) {
      return const Left(PaywallStorageFailure());
    }
  }
}
