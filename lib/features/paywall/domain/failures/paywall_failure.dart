import 'package:test_task/core/failures/failure.dart';

sealed class PaywallFailure extends Failure {
  const PaywallFailure(super.message);
}

final class PaywallStorageFailure extends PaywallFailure {
  const PaywallStorageFailure([super.message = 'Failed to access local storage']);
}

final class PaywallUnknownFailure extends PaywallFailure {
  const PaywallUnknownFailure([super.message = 'Unknown paywall error']);
}
