import '../http_client.dart';
import '../pagination.dart';
import '../models/license.dart';

class LicenseKeyInstancesResource {
  final DodoHttpClient _client;
  LicenseKeyInstancesResource(this._client);

  Future<LicenseKeyInstance> retrieve(String id) async => LicenseKeyInstance.fromJson(await _client.get('/license_key_instances/$id'));
  Future<LicenseKeyInstance> update(String id, Map<String, dynamic> params) async => LicenseKeyInstance.fromJson(await _client.patch('/license_key_instances/$id', body: params));
  Future<Page<LicenseKeyInstance>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/license_key_instances', queryParams: q), LicenseKeyInstance.fromJson);
  }
}
