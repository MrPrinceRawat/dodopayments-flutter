import '../http_client.dart';
import '../pagination.dart';
import '../models/webhook.dart';

class WebhooksResource {
  final DodoHttpClient _client;
  WebhooksResource(this._client);

  Future<WebhookDetails> create(Map<String, dynamic> params) async => WebhookDetails.fromJson(await _client.post('/webhooks', body: params));
  Future<WebhookDetails> retrieve(String id) async => WebhookDetails.fromJson(await _client.get('/webhooks/$id'));
  Future<WebhookDetails> update(String id, Map<String, dynamic> params) async => WebhookDetails.fromJson(await _client.patch('/webhooks/$id', body: params));
  Future<Page<WebhookDetails>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/webhooks', queryParams: q), WebhookDetails.fromJson);
  }
  Future<void> delete(String id) async => await _client.delete('/webhooks/$id');
  Future<Map<String, dynamic>> retrieveSecret(String id) async => await _client.get('/webhooks/$id/secret');
  Future<Map<String, dynamic>> retrieveHeaders(String id) async => await _client.get('/webhooks/$id/headers');
  Future<Map<String, dynamic>> updateHeaders(String id, Map<String, dynamic> params) async => await _client.patch('/webhooks/$id/headers', body: params);
}
