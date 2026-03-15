import '../http_client.dart';
import '../pagination.dart';
import '../models/meter.dart';

class UsageEventsResource {
  final DodoHttpClient _client;
  UsageEventsResource(this._client);

  Future<Event> retrieve(String id) async => Event.fromJson(await _client.get('/events/$id'));
  Future<Page<Event>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/events', queryParams: q), Event.fromJson);
  }
  Future<UsageEventIngestResponse> ingest(Map<String, dynamic> params) async => UsageEventIngestResponse.fromJson(await _client.post('/events/ingest', body: params));
}
