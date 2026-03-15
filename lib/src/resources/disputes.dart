import '../http_client.dart';
import '../pagination.dart';
import '../models/dispute.dart';

class DisputesResource {
  final DodoHttpClient _client;
  DisputesResource(this._client);

  Future<Dispute> retrieve(String id) async => Dispute.fromJson(await _client.get('/disputes/$id'));
  Future<Page<Dispute>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/disputes', queryParams: q), Dispute.fromJson);
  }
}
