import '../http_client.dart';
import '../pagination.dart';
import '../models/discount.dart';

class DiscountsResource {
  final DodoHttpClient _client;
  DiscountsResource(this._client);

  Future<Discount> create(Map<String, dynamic> params) async => Discount.fromJson(await _client.post('/discounts', body: params));
  Future<Discount> retrieve(String id) async => Discount.fromJson(await _client.get('/discounts/$id'));
  Future<Discount> update(String id, Map<String, dynamic> params) async => Discount.fromJson(await _client.patch('/discounts/$id', body: params));
  Future<Page<Discount>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/discounts', queryParams: q), Discount.fromJson);
  }
  Future<void> delete(String id) async => await _client.delete('/discounts/$id');
  Future<Discount> retrieveByCode(String code) async => Discount.fromJson(await _client.get('/discounts/code/$code'));
}
