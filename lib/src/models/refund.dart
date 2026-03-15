class Refund {
  final String refundId;
  final String? paymentId;
  final int amount;
  final String? currency;
  final String status;
  final String? reason;
  final String? createdAt;

  Refund({required this.refundId, this.paymentId, required this.amount, this.currency, required this.status, this.reason, this.createdAt});

  factory Refund.fromJson(Map<String, dynamic> json) => Refund(
    refundId: json['refund_id'] ?? '', paymentId: json['payment_id'], amount: json['amount'] ?? 0,
    currency: json['currency'], status: json['status'] ?? '', reason: json['reason'], createdAt: json['created_at'],
  );
}
