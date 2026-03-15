import '../http_client.dart';
import '../pagination.dart';
import '../models/subscription.dart';

class SubscriptionsResource {
  final DodoHttpClient _client;
  SubscriptionsResource(this._client);

  Future<SubscriptionCreateResponse> create(Map<String, dynamic> params) async {
    final json = await _client.post('/subscriptions', body: params);
    return SubscriptionCreateResponse.fromJson(json);
  }

  Future<Subscription> retrieve(String id) async {
    final json = await _client.get('/subscriptions/$id');
    return Subscription.fromJson(json);
  }

  Future<Subscription> update(String id, Map<String, dynamic> params) async {
    final json = await _client.patch('/subscriptions/$id', body: params);
    return Subscription.fromJson(json);
  }

  Future<Page<Subscription>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    final json = await _client.get('/subscriptions', queryParams: q);
    return Page.fromJson(json, Subscription.fromJson);
  }

  Future<Map<String, dynamic>> changePlan(String id, Map<String, dynamic> params) async {
    return await _client.post('/subscriptions/$id/change-plan', body: params);
  }

  Future<SubscriptionChargeResponse> charge(String id, Map<String, dynamic> params) async {
    final json = await _client.post('/subscriptions/$id/charge', body: params);
    return SubscriptionChargeResponse.fromJson(json);
  }

  Future<SubscriptionPreviewChangePlanResponse> previewChangePlan(String id, Map<String, dynamic> params) async {
    final json = await _client.post('/subscriptions/$id/change-plan/preview', body: params);
    return SubscriptionPreviewChangePlanResponse.fromJson(json);
  }

  Future<Map<String, dynamic>> retrieveCreditUsage(String id) async {
    return await _client.get('/subscriptions/$id/credit-usage');
  }

  Future<Map<String, dynamic>> retrieveUsageHistory(String id, {int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return await _client.get('/subscriptions/$id/usage-history', queryParams: q);
  }

  Future<SubscriptionUpdatePaymentMethodResponse> updatePaymentMethod(String id) async {
    final json = await _client.post('/subscriptions/$id/update-payment-method');
    return SubscriptionUpdatePaymentMethodResponse.fromJson(json);
  }
}
