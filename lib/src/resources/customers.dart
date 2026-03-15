import '../http_client.dart';
import '../pagination.dart';
import '../models/customer.dart';

class CustomersResource {
  final DodoHttpClient _client;
  CustomersResource(this._client);

  Future<Customer> create(Map<String, dynamic> params) async => Customer.fromJson(await _client.post('/customers', body: params));
  Future<Customer> retrieve(String id) async => Customer.fromJson(await _client.get('/customers/$id'));
  Future<Customer> update(String id, Map<String, dynamic> params) async => Customer.fromJson(await _client.patch('/customers/$id', body: params));
  Future<Page<Customer>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/customers', queryParams: q), Customer.fromJson);
  }
  Future<Map<String, dynamic>> listCreditEntitlements(String id) async => await _client.get('/customers/$id/credit-entitlements');
  Future<Map<String, dynamic>> retrievePaymentMethods(String id) async => await _client.get('/customers/$id/payment-methods');
  Future<CustomerPortalSession> createPortalSession(String id) async => CustomerPortalSession.fromJson(await _client.post('/customers/$id/customer-portal/session'));
  Future<Map<String, dynamic>> listWallets(String id) async => await _client.get('/customers/$id/wallets');
  Future<Map<String, dynamic>> createLedgerEntry(String id, Map<String, dynamic> params) async => await _client.post('/customers/$id/wallets/ledger-entries', body: params);
  Future<Map<String, dynamic>> listLedgerEntries(String id) async => await _client.get('/customers/$id/wallets/ledger-entries');
}
