import '../http_client.dart';
import '../pagination.dart';
import '../models/misc.dart';

class PayoutsResource {
  final DodoHttpClient _client;
  PayoutsResource(this._client);

  Future<Page<PayoutListResponse>> list({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/payouts', queryParams: q), PayoutListResponse.fromJson);
  }
}
