import '../http_client.dart';

class InvoicesResource {
  final DodoHttpClient _client;
  InvoicesResource(this._client);

  Future<Map<String, dynamic>> retrievePayment(String paymentId) async => await _client.get('/invoices/payments/$paymentId');
  Future<Map<String, dynamic>> retrieveRefund(String refundId) async => await _client.get('/invoices/refunds/$refundId');
}
