import '../http_client.dart';

class MiscResource {
  final DodoHttpClient _client;
  MiscResource(this._client);

  Future<Map<String, dynamic>> listSupportedCountries() async => await _client.get('/checkout/supported_countries');
}
