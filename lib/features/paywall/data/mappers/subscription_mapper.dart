import 'package:test_task/features/paywall/data/dto/subscription_dto.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_type.dart';

abstract final class SubscriptionMapper {
  static SubscriptionEntity toEntity(SubscriptionDto dto) {
    return SubscriptionEntity(
      type: _parseType(dto.type),
      priceInCents: dto.priceInCents,
      purchasedAt: DateTime.fromMillisecondsSinceEpoch(dto.purchasedAtMillis),
    );
  }

  static SubscriptionDto toDto(SubscriptionEntity entity) {
    return SubscriptionDto(
      type: entity.type.name,
      priceInCents: entity.priceInCents,
      purchasedAtMillis: entity.purchasedAt.millisecondsSinceEpoch,
    );
  }

  static SubscriptionType _parseType(String value) {
    return SubscriptionType.values.firstWhere(
      (SubscriptionType type) => type.name == value,
    );
  }
}
