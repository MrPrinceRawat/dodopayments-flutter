class Payment {
  final String paymentId;
  final int totalAmount;
  final String currency;
  final String status;
  final String? customerId;
  final String? createdAt;
  final String? updatedAt;
  final Map<String, dynamic>? metadata;
  final List<PaymentCartItem>? productCart;

  Payment({required this.paymentId, required this.totalAmount, required this.currency, required this.status, this.customerId, this.createdAt, this.updatedAt, this.metadata, this.productCart});

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
    paymentId: json['payment_id'] ?? '', totalAmount: json['total_amount'] ?? 0,
    currency: json['currency'] ?? 'USD', status: json['status'] ?? '',
    customerId: json['customer_id'], createdAt: json['created_at'], updatedAt: json['updated_at'],
    metadata: json['metadata'] != null ? Map<String, dynamic>.from(json['metadata']) : null,
    productCart: (json['product_cart'] as List?)?.map((e) => PaymentCartItem.fromJson(e)).toList(),
  );
}

class PaymentCartItem {
  final String? productId;
  final int? quantity;
  final int? amount;

  PaymentCartItem({this.productId, this.quantity, this.amount});

  factory PaymentCartItem.fromJson(Map<String, dynamic> json) => PaymentCartItem(
    productId: json['product_id'], quantity: json['quantity'], amount: json['amount'],
  );
}

class PaymentCreateResponse {
  final String paymentId;
  final String? paymentLink;
  final String? clientSecret;

  PaymentCreateResponse({required this.paymentId, this.paymentLink, this.clientSecret});

  factory PaymentCreateResponse.fromJson(Map<String, dynamic> json) => PaymentCreateResponse(
    paymentId: json['payment_id'] ?? '', paymentLink: json['payment_link'], clientSecret: json['client_secret'],
  );
}

class RefundListItem {
  final String refundId;
  final int amount;
  final String currency;
  final String status;
  final String? createdAt;

  RefundListItem({required this.refundId, required this.amount, required this.currency, required this.status, this.createdAt});

  factory RefundListItem.fromJson(Map<String, dynamic> json) => RefundListItem(
    refundId: json['refund_id'] ?? '', amount: json['amount'] ?? 0,
    currency: json['currency'] ?? '', status: json['status'] ?? '', createdAt: json['created_at'],
  );
}
