import '../http_client.dart';
import '../pagination.dart';
import '../models/meter.dart';

class MetersResource {
  final DodoHttpClient _client;
  MetersResource(this._client);

  Future<Meter> create(Map<String, dynamic> params) async => Meter.fromJson(await _client.post('/meters', body: params));
  Future<Meter> retrieve(String id) async => Meter.fromJson(await _client.get('/meters/$id'));
  Future<Page<Meter>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/meters', queryParams: q), Meter.fromJson);
  }
  Future<void> archive(String id) async => await _client.delete('/meters/$id');
  Future<Meter> unarchive(String id) async => Meter.fromJson(await _client.post('/meters/$id/unarchive'));
}
