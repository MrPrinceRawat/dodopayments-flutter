# dodopayments

Dodo Payments SDK for Flutter.

20 resources. 60+ methods. Typed models. Drop-in checkout widget. One import.

```bash
flutter pub add dodopayments
```

## 4 lines to a checkout

```dart
import 'package:dodopayments/dodopayments.dart';

final dodo = DodoPayments(apiKey: 'your-key', environment: DodoEnvironment.test);

final session = await dodo.checkoutSessions.create(
  CheckoutSessionCreateParams(
    productCart: [CartItem(productId: 'prod_123', quantity: 1)],
    customer: CustomerRequest(email: 'user@test.com', name: 'John'),
    returnUrl: 'https://yourapp.com/success',
  ),
);
// session.checkoutUrl → redirect your user here
```

## Or use the widget

One widget. Tap to pay. WebView handles the rest.

```dart
DodoCheckoutButton(
  client: dodo,
  productCart: [CartItem(productId: 'prod_123', quantity: 1)],
  customer: CustomerRequest(email: 'user@test.com'),
  onSuccess: (paymentId) => print('paid: $paymentId'),
  onCancel: () => print('cancelled'),
  child: Text('Pay Now'),
)
```

Creates checkout → opens WebView → listens for return → calls your callback. No browser redirect. Native.

## Everything works

```dart
// payments
await dodo.payments.list(pageSize: 20);
await dodo.payments.retrieve('pay_123');

// subscriptions
await dodo.subscriptions.list();
await dodo.subscriptions.changePlan('sub_123', {...});
await dodo.subscriptions.updatePaymentMethod('sub_123');

// products
await dodo.products.create({...});
await dodo.products.archive('prod_123');

// customers
await dodo.customers.create({...});
await dodo.customers.createPortalSession('cus_123');

// refunds, disputes, discounts, licenses...
await dodo.refunds.create({...});
await dodo.discounts.retrieveByCode('LAUNCH20');
await dodo.licenses.validate({...});
```

## Full API coverage

| Resource | What you can do |
|----------|----------------|
| **checkoutSessions** | create, retrieve, preview |
| **payments** | create, retrieve, list, line items |
| **subscriptions** | create, retrieve, update, list, change plan, charge, preview change, credit usage, usage history, update payment method |
| **products** | create, retrieve, update, list, archive, unarchive, files, images, short links |
| **customers** | create, retrieve, update, list, credit entitlements, payment methods, portal session, wallets, ledger |
| **refunds** | create, retrieve, list |
| **disputes** | retrieve, list |
| **discounts** | create, retrieve, update, list, delete, by code |
| **licenses** | activate, deactivate, validate |
| **licenseKeys** | retrieve, update, list |
| **licenseKeyInstances** | retrieve, update, list |
| **addons** | create, retrieve, update, list, images |
| **brands** | create, retrieve, update, list, images |
| **webhooks** | create, retrieve, update, list, delete, secret, headers |
| **meters** | create, retrieve, list, archive, unarchive |
| **usageEvents** | retrieve, list, ingest |
| **creditEntitlements** | full CRUD + balances + ledger + grants |
| **balances** | ledger |
| **payouts** | list |
| **invoices** | payment, refund |
| **misc** | supported countries |

## Errors are typed

```dart
try {
  await dodo.payments.retrieve('bad_id');
} on DodoAuthException {
  // 401 — bad API key
} on DodoRateLimitException {
  // 429 — slow down
} on DodoValidationException catch (e) {
  // 422 — bad request
} on DodoApiException catch (e) {
  // everything else
}
```

## Setup

1. Get your API key from [app.dodopayments.com](https://app.dodopayments.com)
2. Add the package:

```yaml
dependencies:
  dodopayments: ^0.1.0
```

3. Use test mode while building, switch to live when ready:

```dart
final dodo = DodoPayments(
  apiKey: 'your-key',
  environment: DodoEnvironment.test, // or .live
);
```

That's it.

## License

MIT
