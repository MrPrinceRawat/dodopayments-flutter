import '../http_client.dart';
import '../pagination.dart';
import '../models/license.dart';

class LicenseKeysResource {
  final DodoHttpClient _client;
  LicenseKeysResource(this._client);

  Future<LicenseKey> retrieve(String id) async => LicenseKey.fromJson(await _client.get('/license_keys/$id'));
  Future<LicenseKey> update(String id, Map<String, dynamic> params) async => LicenseKey.fromJson(await _client.patch('/license_keys/$id', body: params));
  Future<Page<LicenseKey>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/license_keys', queryParams: q), LicenseKey.fromJson);
  }
}
