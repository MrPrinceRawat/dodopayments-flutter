class Discount {
  final String discountId;
  final String? code;
  final String? type;
  final int? amount;
  final String? expiresAt;
  final int? usageLimit;
  final int? timesUsed;
  final List<String>? restrictedProductIds;
  final int? subscriptionCycleLimit;
  final String? createdAt;

  Discount({required this.discountId, this.code, this.type, this.amount, this.expiresAt, this.usageLimit, this.timesUsed, this.restrictedProductIds, this.subscriptionCycleLimit, this.createdAt});

  factory Discount.fromJson(Map<String, dynamic> json) => Discount(
    discountId: json['discount_id'] ?? '', code: json['code'], type: json['type'],
    amount: json['amount'], expiresAt: json['expires_at'], usageLimit: json['usage_limit'],
    timesUsed: json['times_used'], restrictedProductIds: (json['restricted_product_ids'] as List?)?.cast<String>(),
    subscriptionCycleLimit: json['subscription_cycle_limit'], createdAt: json['created_at'],
  );
}
