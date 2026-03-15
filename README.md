# Dodo Payments Flutter SDK

The unofficial Flutter/Dart SDK for [Dodo Payments](https://dodopayments.com). Full API coverage with a native checkout widget.

## Install

```yaml
dependencies:
  dodopayments: ^0.1.0
```

```bash
flutter pub add dodopayments
```

## Quick Start

```dart
import 'package:dodopayments/dodopayments.dart';

final dodo = DodoPayments(
  apiKey: 'your-api-key',
  environment: DodoEnvironment.test, // or .live
);
```

## Checkout

### Create a session

```dart
final session = await dodo.checkoutSessions.create(
  CheckoutSessionCreateParams(
    productCart: [CartItem(productId: 'prod_123', quantity: 1)],
    customer: CustomerRequest(email: 'user@test.com', name: 'John'),
    returnUrl: 'https://yourapp.com/success',
  ),
);
print(session.checkoutUrl);
```

### Flutter checkout button

Drop-in widget that opens checkout in a WebView:

```dart
DodoCheckoutButton(
  client: dodo,
  productCart: [CartItem(productId: 'prod_123', quantity: 1)],
  customer: CustomerRequest(email: 'user@test.com', name: 'John'),
  returnUrl: 'https://yourapp.com/success',
  onSuccess: (paymentId) => print('Paid: $paymentId'),
  onCancel: () => print('Cancelled'),
  child: Text('Buy Now'),
)
```

## Payments

```dart
// List payments
final payments = await dodo.payments.list(pageSize: 20);

// Get a payment
final payment = await dodo.payments.retrieve('pay_123');
```

## Subscriptions

```dart
// List subscriptions
final subs = await dodo.subscriptions.list(pageSize: 20);

// Get a subscription
final sub = await dodo.subscriptions.retrieve('sub_123');

// Update payment method
final result = await dodo.subscriptions.updatePaymentMethod('sub_123');
```

## Products

```dart
// Create a product
final product = await dodo.products.create({
  'name': 'Pro Plan',
  'price': {
    'type': 'one_time_price',
    'price': 2900,
    'currency': 'USD',
  },
  'tax_category': 'digital_products',
});

// List products
final products = await dodo.products.list(pageSize: 50);
```

## Customers

```dart
final customer = await dodo.customers.create({
  'email': 'user@test.com',
  'name': 'John Doe',
});

// Open customer portal
final portal = await dodo.customers.createPortalSession('cus_123');
print(portal.url);
```

## All Resources

| Resource | Methods |
|----------|---------|
| `checkoutSessions` | create, retrieve, preview |
| `payments` | create, retrieve, list, retrieveLineItems |
| `subscriptions` | create, retrieve, update, list, changePlan, charge, previewChangePlan, retrieveCreditUsage, retrieveUsageHistory, updatePaymentMethod |
| `products` | create, retrieve, update, list, archive, unarchive, updateFiles, updateImages, createShortLink, listShortLinks |
| `customers` | create, retrieve, update, list, listCreditEntitlements, retrievePaymentMethods, createPortalSession, listWallets, createLedgerEntry, listLedgerEntries |
| `refunds` | create, retrieve, list |
| `disputes` | retrieve, list |
| `discounts` | create, retrieve, update, list, delete, retrieveByCode |
| `licenses` | activate, deactivate, validate |
| `licenseKeys` | retrieve, update, list |
| `licenseKeyInstances` | retrieve, update, list |
| `addons` | create, retrieve, update, list, updateImages |
| `brands` | create, retrieve, update, list, updateImages |
| `webhooks` | create, retrieve, update, list, delete, retrieveSecret, retrieveHeaders, updateHeaders |
| `meters` | create, retrieve, list, archive, unarchive |
| `usageEvents` | retrieve, list, ingest |
| `creditEntitlements` | create, retrieve, update, list, delete, undelete, retrieveBalance, listBalances, createLedgerEntry, listGrants, listLedger |
| `balances` | retrieveLedger |
| `payouts` | list |
| `invoices` | retrievePayment, retrieveRefund |
| `misc` | listSupportedCountries |

## Environments

```dart
DodoEnvironment.test  // https://test.dodopayments.com
DodoEnvironment.live  // https://live.dodopayments.com
```

## Error Handling

```dart
try {
  await dodo.payments.retrieve('invalid');
} on DodoAuthException {
  print('Invalid API key');
} on DodoRateLimitException {
  print('Rate limited');
} on DodoValidationException catch (e) {
  print('Validation error: ${e.message}');
} on DodoApiException catch (e) {
  print('API error: ${e.statusCode} ${e.message}');
}
```

## License

MIT
