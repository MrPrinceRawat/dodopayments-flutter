import '../http_client.dart';
import '../pagination.dart';
import '../models/product.dart';

class ProductsResource {
  final DodoHttpClient _client;
  ProductsResource(this._client);

  Future<Product> create(Map<String, dynamic> params) async => Product.fromJson(await _client.post('/products', body: params));
  Future<Product> retrieve(String id) async => Product.fromJson(await _client.get('/products/$id'));
  Future<Product> update(String id, Map<String, dynamic> params) async => Product.fromJson(await _client.patch('/products/$id', body: params));
  Future<Page<Product>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/products', queryParams: q), Product.fromJson);
  }
  Future<void> archive(String id) async => await _client.delete('/products/$id');
  Future<Product> unarchive(String id) async => Product.fromJson(await _client.post('/products/$id/unarchive'));
  Future<Map<String, dynamic>> updateFiles(String id, Map<String, dynamic> params) async => await _client.put('/products/$id/files', body: params);
  Future<Map<String, dynamic>> updateImages(String id, Map<String, dynamic> params) async => await _client.put('/products/$id/images', body: params);
  Future<Map<String, dynamic>> createShortLink(String id) async => await _client.post('/products/$id/short_links');
  Future<Map<String, dynamic>> listShortLinks() async => await _client.get('/products/short_links');
}
