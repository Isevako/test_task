class SubscriptionDto {
  const SubscriptionDto({
    required this.type,
    required this.priceInCents,
    required this.purchasedAtMillis,
  });

  final String type;
  final int priceInCents;
  final int purchasedAtMillis;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'type': type,
      'priceInCents': priceInCents,
      'purchasedAtMillis': purchasedAtMillis,
    };
  }

  factory SubscriptionDto.fromJson(Map<String, dynamic> json) {
    return SubscriptionDto(
      type: json['type'] as String,
      priceInCents: json['priceInCents'] as int,
      purchasedAtMillis: json['purchasedAtMillis'] as int,
    );
  }
}
