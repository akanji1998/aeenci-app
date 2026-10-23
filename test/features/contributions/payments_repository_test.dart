import 'package:aeenci_app/core/api/api_client.dart';
import 'package:aeenci_app/core/api/token_store.dart';
import 'package:aeenci_app/features/contributions/data/contributions_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_http_adapter.dart';

const _payment = {
  'id': 1,
  'receipt_number': 'REC-TEST-00001',
  'paid_on': '2026-10-09',
  'purpose': 'contribution',
  'contribution_year': '2026-2027',
  'amount': 3000,
  'method': 'wave',
};

void main() {
  Future<ApiContributionsRepository> repo(Object body) async {
    final adapter = FakeHttpAdapter((_) => FakeResponse(200, body));
    final api = ApiClient(
      baseUrl: 'https://api.test/api/v1',
      tokens: MemoryTokenStore('jeton'),
      adapter: adapter,
    );
    addTearDown(api.dispose);
    return ApiContributionsRepository(api);
  }

  test(
    'paiements sans pagination (réponse du backend) : une seule page',
    () async {
      final page = await (await repo({
        'data': [_payment, _payment],
      })).fetchPayments();
      expect(page.items, hasLength(2));
      expect(page.hasMore, isFalse);
    },
  );

  test('paiements paginés : acceptés aussi', () async {
    final page = await (await repo({
      'data': [_payment],
      'meta': {'current_page': 1, 'last_page': 2, 'per_page': 1, 'total': 2},
    })).fetchPayments();
    expect(page.hasMore, isTrue);
  });
}
