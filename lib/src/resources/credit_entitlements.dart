import '../http_client.dart';
import '../pagination.dart';
import '../models/misc.dart';

class CreditEntitlementsResource {
  final DodoHttpClient _client;
  CreditEntitlementsResource(this._client);

  Future<CreditEntitlement> create(Map<String, dynamic> params) async => CreditEntitlement.fromJson(await _client.post('/credit-entitlements', body: params));
  Future<CreditEntitlement> retrieve(String id) async => CreditEntitlement.fromJson(await _client.get('/credit-entitlements/$id'));
  Future<CreditEntitlement> update(String id, Map<String, dynamic> params) async => CreditEntitlement.fromJson(await _client.patch('/credit-entitlements/$id', body: params));
  Future<Page<CreditEntitlement>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/credit-entitlements', queryParams: q), CreditEntitlement.fromJson);
  }
  Future<void> delete(String id) async => await _client.delete('/credit-entitlements/$id');
  Future<CreditEntitlement> undelete(String id) async => CreditEntitlement.fromJson(await _client.post('/credit-entitlements/$id/undelete'));
  Future<Map<String, dynamic>> retrieveBalance(String entitlementId, String customerId) async => await _client.get('/credit-entitlements/$entitlementId/balances/$customerId');
  Future<Map<String, dynamic>> listBalances(String entitlementId) async => await _client.get('/credit-entitlements/$entitlementId/balances');
  Future<Map<String, dynamic>> createLedgerEntry(String entitlementId, String customerId, Map<String, dynamic> params) async => await _client.post('/credit-entitlements/$entitlementId/balances/$customerId/ledger-entries', body: params);
  Future<Map<String, dynamic>> listGrants(String entitlementId, String customerId) async => await _client.get('/credit-entitlements/$entitlementId/balances/$customerId/grants');
  Future<Map<String, dynamic>> listLedger(String entitlementId, String customerId) async => await _client.get('/credit-entitlements/$entitlementId/balances/$customerId/ledger');
}
