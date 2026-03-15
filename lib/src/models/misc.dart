class CreditEntitlement {
  final String id;
  final String? name;
  final String? productId;
  final String? createdAt;

  CreditEntitlement({required this.id, this.name, this.productId, this.createdAt});

  factory CreditEntitlement.fromJson(Map<String, dynamic> json) => CreditEntitlement(
    id: json['id'] ?? '', name: json['name'], productId: json['product_id'], createdAt: json['created_at'],
  );
}

class BalanceLedgerEntry {
  final String? id;
  final int? amount;
  final String? type;
  final String? createdAt;

  BalanceLedgerEntry({this.id, this.amount, this.type, this.createdAt});

  factory BalanceLedgerEntry.fromJson(Map<String, dynamic> json) => BalanceLedgerEntry(
    id: json['id'], amount: json['amount'], type: json['type'], createdAt: json['created_at'],
  );
}

class PayoutListResponse {
  final String? payoutId;
  final int? amount;
  final String? currency;
  final String? status;
  final String? createdAt;

  PayoutListResponse({this.payoutId, this.amount, this.currency, this.status, this.createdAt});

  factory PayoutListResponse.fromJson(Map<String, dynamic> json) => PayoutListResponse(
    payoutId: json['payout_id'], amount: json['amount'], currency: json['currency'],
    status: json['status'], createdAt: json['created_at'],
  );
}
