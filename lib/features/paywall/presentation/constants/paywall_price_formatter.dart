abstract final class PaywallPriceFormatter {
  static String formatPrice(int priceInCents) {
    final int rubles = priceInCents ~/ 100;
    return '$rubles ₽';
  }
}
