import '../http_client.dart';
import '../pagination.dart';
import '../models/misc.dart';

class BalancesResource {
  final DodoHttpClient _client;
  BalancesResource(this._client);

  Future<Page<BalanceLedgerEntry>> retrieveLedger({int? pageSize, int? pageNumber}) async {
    final q = <String, String>{};
    if (pageSize != null) q['page_size'] = '$pageSize';
    if (pageNumber != null) q['page_number'] = '$pageNumber';
    return Page.fromJson(await _client.get('/balances/ledger', queryParams: q), BalanceLedgerEntry.fromJson);
  }
}
