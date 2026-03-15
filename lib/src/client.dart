import 'http_client.dart';
import 'resources/checkout_sessions.dart';
import 'resources/payments.dart';
import 'resources/subscriptions.dart';
import 'resources/products.dart';
import 'resources/customers.dart';
import 'resources/refunds.dart';
import 'resources/disputes.dart';
import 'resources/discounts.dart';
import 'resources/licenses.dart';
import 'resources/license_keys.dart';
import 'resources/license_key_instances.dart';
import 'resources/addons.dart';
import 'resources/brands.dart';
import 'resources/webhooks.dart';
import 'resources/meters.dart';
import 'resources/usage_events.dart';
import 'resources/credit_entitlements.dart';
import 'resources/balances.dart';
import 'resources/payouts.dart';
import 'resources/invoices.dart';
import 'resources/misc.dart';

class DodoPayments {
  final DodoHttpClient _httpClient;

  DodoPayments({
    required String apiKey,
    DodoEnvironment environment = DodoEnvironment.test,
  }) : _httpClient = DodoHttpClient(apiKey: apiKey, environment: environment);

  late final checkoutSessions = CheckoutSessionsResource(_httpClient);
  late final payments = PaymentsResource(_httpClient);
  late final subscriptions = SubscriptionsResource(_httpClient);
  late final products = ProductsResource(_httpClient);
  late final customers = CustomersResource(_httpClient);
  late final refunds = RefundsResource(_httpClient);
  late final disputes = DisputesResource(_httpClient);
  late final discounts = DiscountsResource(_httpClient);
  late final licenses = LicensesResource(_httpClient);
  late final licenseKeys = LicenseKeysResource(_httpClient);
  late final licenseKeyInstances = LicenseKeyInstancesResource(_httpClient);
  late final addons = AddonsResource(_httpClient);
  late final brands = BrandsResource(_httpClient);
  late final webhooks = WebhooksResource(_httpClient);
  late final meters = MetersResource(_httpClient);
  late final usageEvents = UsageEventsResource(_httpClient);
  late final creditEntitlements = CreditEntitlementsResource(_httpClient);
  late final balances = BalancesResource(_httpClient);
  late final payouts = PayoutsResource(_httpClient);
  late final invoices = InvoicesResource(_httpClient);
  late final misc = MiscResource(_httpClient);
}
