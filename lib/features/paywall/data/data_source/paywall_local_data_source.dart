import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_task/features/paywall/data/dto/subscription_dto.dart';

abstract class PaywallLocalDataSource {
  Future<SubscriptionDto?> getActiveSubscription();

  Future<void> saveSubscription(SubscriptionDto subscription);
}

class PaywallLocalDataSourceImpl implements PaywallLocalDataSource {
  PaywallLocalDataSourceImpl({required this._sharedPreferences});

  static const String _subscriptionKey = 'active_subscription';

  final SharedPreferences _sharedPreferences;

  @override
  Future<SubscriptionDto?> getActiveSubscription() async {
    final String? raw = _sharedPreferences.getString(_subscriptionKey);
    if (raw == null) {
      return null;
    }

    return SubscriptionDto.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  @override
  Future<void> saveSubscription(SubscriptionDto subscription) async {
    await _sharedPreferences.setString(
      _subscriptionKey,
      jsonEncode(subscription.toJson()),
    );
  }
}
