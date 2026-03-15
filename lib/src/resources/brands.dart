import '../http_client.dart';
import '../models/brand.dart';

class BrandsResource {
  final DodoHttpClient _client;
  BrandsResource(this._client);

  Future<Brand> create(Map<String, dynamic> params) async => Brand.fromJson(await _client.post('/brands', body: params));
  Future<Brand> retrieve(String id) async => Brand.fromJson(await _client.get('/brands/$id'));
  Future<Brand> update(String id, Map<String, dynamic> params) async => Brand.fromJson(await _client.patch('/brands/$id', body: params));
  Future<List<Brand>> list() async {
    final json = await _client.get('/brands');
    return (json['items'] as List?)?.map((e) => Brand.fromJson(e)).toList() ?? [];
  }
  Future<Map<String, dynamic>> updateImages(String id, Map<String, dynamic> params) async => await _client.put('/brands/$id/images', body: params);
}
