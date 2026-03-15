import '../http_client.dart';
import '../pagination.dart';
import '../models/payment.dart';

class PaymentsResource {
  final DodoHttpClient _client;
  PaymentsResource(this._client);

  Future<PaymentCreateResponse> create(Map<String, dynamic> params) async {
    final json = await _client.post('/payments', body: params);
    return PaymentCreateResponse.fromJson(json);
  }

  Future<Payment> retrieve(String paymentId) async {
    final json = await _client.get('/payments/$paymentId');
    return Payment.fromJson(json);
  }

  Future<Page<Payment>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    final json = await _client.get('/payments', queryParams: q);
    return Page.fromJson(json, Payment.fromJson);
  }

  Future<Map<String, dynamic>> retrieveLineItems(String paymentId) async {
    return await _client.get('/payments/$paymentId/line-items');
  }
}
