import 'shared.dart';

class CheckoutSessionResponse {
  final String sessionId;
  final String checkoutUrl;

  CheckoutSessionResponse({required this.sessionId, required this.checkoutUrl});

  factory CheckoutSessionResponse.fromJson(Map<String, dynamic> json) => CheckoutSessionResponse(
    sessionId: json['session_id'] ?? '', checkoutUrl: json['checkout_url'] ?? '',
  );
}

class CheckoutSessionCreateParams {
  final List<CartItem> productCart;
  final CustomerRequest? customer;
  final String? returnUrl;
  final String? discountCode;
  final BillingAddress? billing;
  final Map<String, String>? metadata;

  CheckoutSessionCreateParams({required this.productCart, this.customer, this.returnUrl, this.discountCode, this.billing, this.metadata});

  Map<String, dynamic> toJson() => {
    'product_cart': productCart.map((e) => e.toJson()).toList(),
    if (customer != null) 'customer': customer!.toJson(),
    if (returnUrl != null) 'return_url': returnUrl,
    if (discountCode != null) 'discount_code': discountCode,
    if (billing != null) 'billing': billing!.toJson(),
    if (metadata != null) 'metadata': metadata,
  };
}

class CheckoutSessionPreviewResponse {
  final Map<String, dynamic> raw;
  CheckoutSessionPreviewResponse({required this.raw});
  factory CheckoutSessionPreviewResponse.fromJson(Map<String, dynamic> json) => CheckoutSessionPreviewResponse(raw: json);
}
