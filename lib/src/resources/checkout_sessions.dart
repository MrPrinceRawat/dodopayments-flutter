import '../http_client.dart';
import '../models/checkout_session.dart';

class CheckoutSessionsResource {
  final DodoHttpClient _client;
  CheckoutSessionsResource(this._client);

  Future<CheckoutSessionResponse> create(CheckoutSessionCreateParams params) async {
    final json = await _client.post('/checkouts', body: params.toJson());
    return CheckoutSessionResponse.fromJson(json);
  }

  Future<CheckoutSessionResponse> retrieve(String id) async {
    final json = await _client.get('/checkouts/$id');
    return CheckoutSessionResponse.fromJson(json);
  }

  Future<CheckoutSessionPreviewResponse> preview(Map<String, dynamic> params) async {
    final json = await _client.post('/checkouts/preview', body: params);
    return CheckoutSessionPreviewResponse.fromJson(json);
  }
}
