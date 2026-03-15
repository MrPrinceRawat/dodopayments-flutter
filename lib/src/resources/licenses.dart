import '../http_client.dart';
import '../models/license.dart';

class LicensesResource {
  final DodoHttpClient _client;
  LicensesResource(this._client);

  Future<LicenseActivateResponse> activate(Map<String, dynamic> params) async => LicenseActivateResponse.fromJson(await _client.post('/licenses/activate', body: params));
  Future<void> deactivate(Map<String, dynamic> params) async => await _client.post('/licenses/deactivate', body: params);
  Future<LicenseValidateResponse> validate(Map<String, dynamic> params) async => LicenseValidateResponse.fromJson(await _client.post('/licenses/validate', body: params));
}
