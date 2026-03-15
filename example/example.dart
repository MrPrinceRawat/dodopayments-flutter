import 'package:dodopayments/dodopayments.dart';

void main() async {
  final dodo = DodoPayments(
    apiKey: 'your-api-key',
    environment: DodoEnvironment.test,
  );

  // Create a checkout session
  final session = await dodo.checkoutSessions.create(
    CheckoutSessionCreateParams(
      productCart: [CartItem(productId: 'prod_123', quantity: 1)],
      customer: CustomerRequest(email: 'user@test.com', name: 'John'),
      returnUrl: 'https://yourapp.com/success',
    ),
  );
  print('Checkout URL: ${session.checkoutUrl}');

  // List payments
  final payments = await dodo.payments.list(pageSize: 10);
  for (final payment in payments.items) {
    print('${payment.paymentId}: ${payment.totalAmount} ${payment.currency}');
  }

  // List products
  final products = await dodo.products.list(pageSize: 10);
  for (final product in products.items) {
    print('${product.name}: ${product.price?.price}');
  }

  // List subscriptions
  final subs = await dodo.subscriptions.list(pageSize: 10);
  for (final sub in subs.items) {
    print('${sub.subscriptionId}: ${sub.status}');
  }
}
