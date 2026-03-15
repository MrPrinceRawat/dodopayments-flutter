class Subscription {
  final String subscriptionId;
  final String status;
  final int? recurringPreTaxAmount;
  final String? currency;
  final String? customerId;
  final String? productId;
  final String? createdAt;
  final String? currentPeriodStart;
  final String? currentPeriodEnd;
  final String? cancelledAt;
  final Map<String, dynamic>? metadata;

  Subscription({required this.subscriptionId, required this.status, this.recurringPreTaxAmount, this.currency, this.customerId, this.productId, this.createdAt, this.currentPeriodStart, this.currentPeriodEnd, this.cancelledAt, this.metadata});

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
    subscriptionId: json['subscription_id'] ?? '', status: json['status'] ?? '',
    recurringPreTaxAmount: json['recurring_pre_tax_amount'], currency: json['currency'],
    customerId: json['customer_id'], productId: json['product_id'], createdAt: json['created_at'],
    currentPeriodStart: json['current_period_start'], currentPeriodEnd: json['current_period_end'],
    cancelledAt: json['cancelled_at'], metadata: json['metadata'] != null ? Map<String, dynamic>.from(json['metadata']) : null,
  );
}

class SubscriptionCreateResponse {
  final String subscriptionId;
  final String? paymentLink;
  final String? clientSecret;
  final String? customerId;

  SubscriptionCreateResponse({required this.subscriptionId, this.paymentLink, this.clientSecret, this.customerId});

  factory SubscriptionCreateResponse.fromJson(Map<String, dynamic> json) => SubscriptionCreateResponse(
    subscriptionId: json['subscription_id'] ?? '', paymentLink: json['payment_link'],
    clientSecret: json['client_secret'], customerId: json['customer_id'],
  );
}

class SubscriptionChargeResponse {
  final String? paymentId;
  SubscriptionChargeResponse({this.paymentId});
  factory SubscriptionChargeResponse.fromJson(Map<String, dynamic> json) => SubscriptionChargeResponse(paymentId: json['payment_id']);
}

class SubscriptionPreviewChangePlanResponse {
  final Map<String, dynamic> raw;
  SubscriptionPreviewChangePlanResponse({required this.raw});
  factory SubscriptionPreviewChangePlanResponse.fromJson(Map<String, dynamic> json) => SubscriptionPreviewChangePlanResponse(raw: json);
}

class SubscriptionUpdatePaymentMethodResponse {
  final String? url;
  SubscriptionUpdatePaymentMethodResponse({this.url});
  factory SubscriptionUpdatePaymentMethodResponse.fromJson(Map<String, dynamic> json) => SubscriptionUpdatePaymentMethodResponse(url: json['url']);
}
