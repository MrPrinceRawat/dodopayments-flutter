import '../http_client.dart';
import '../pagination.dart';
import '../models/addon.dart';

class AddonsResource {
  final DodoHttpClient _client;
  AddonsResource(this._client);

  Future<AddonResponse> create(Map<String, dynamic> params) async => AddonResponse.fromJson(await _client.post('/addons', body: params));
  Future<AddonResponse> retrieve(String id) async => AddonResponse.fromJson(await _client.get('/addons/$id'));
  Future<AddonResponse> update(String id, Map<String, dynamic> params) async => AddonResponse.fromJson(await _client.patch('/addons/$id', body: params));
  Future<Page<AddonResponse>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/addons', queryParams: q), AddonResponse.fromJson);
  }
  Future<Map<String, dynamic>> updateImages(String id, Map<String, dynamic> params) async => await _client.put('/addons/$id/images', body: params);
}
