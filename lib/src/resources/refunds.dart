import '../http_client.dart';
import '../pagination.dart';
import '../models/refund.dart';

class RefundsResource {
  final DodoHttpClient _client;
  RefundsResource(this._client);

  Future<Refund> create(Map<String, dynamic> params) async => Refund.fromJson(await _client.post('/refunds', body: params));
  Future<Refund> retrieve(String id) async => Refund.fromJson(await _client.get('/refunds/$id'));
  Future<Page<Refund>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/refunds', queryParams: q), Refund.fromJson);
  }
}
