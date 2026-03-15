class Dispute {
  final String disputeId;
  final String? paymentId;
  final int? amount;
  final String? currency;
  final String? status;
  final String? stage;
  final String? createdAt;

  Dispute({required this.disputeId, this.paymentId, this.amount, this.currency, this.status, this.stage, this.createdAt});

  factory Dispute.fromJson(Map<String, dynamic> json) => Dispute(
    disputeId: json['dispute_id'] ?? '', paymentId: json['payment_id'], amount: json['amount'],
    currency: json['currency'], status: json['status'], stage: json['stage'], createdAt: json['created_at'],
  );
}
