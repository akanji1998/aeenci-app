import 'package:aeenci_app/core/api/api_client.dart';
import 'package:aeenci_app/core/api/token_store.dart';
import 'package:aeenci_app/features/profile/data/profile_repository.dart';
import 'package:aeenci_app/features/profile/domain/profile_inputs.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_http_adapter.dart';

/// Réponse de création du contrat : 201 `{"data": {"id", "created_at"}}`.
const _created = {
  'data': {'id': 42, 'created_at': '2026-11-20T15:34:33+00:00'},
};

void main() {
  late FakeHttpAdapter adapter;

  ApiProfileRepository repo() {
    adapter = FakeHttpAdapter((_) => const FakeResponse(201, _created));
    final api = ApiClient(
      baseUrl: 'https://api.test/api/v1',
      tokens: MemoryTokenStore('jeton'),
      adapter: adapter,
    );
    addTearDown(api.dispose);
    return ApiProfileRepository(api);
  }

  test('formation créée : seul l\'id est lu dans la réponse', () async {
    final id = await repo().createEducation(
      const EducationInput(
        level: 'licence',
        school: 'École factice',
        fieldOfStudy: 'Filière factice',
      ),
    );
    expect(id, 42);
    expect(adapter.requests.single.path, endsWith('/me/educations'));
  });

  test('expérience créée : seul l\'id est lu dans la réponse', () async {
    final id = await repo().createExperience(
      ExperienceInput(
        title: 'Poste factice',
        organization: 'Organisation factice',
        startedOn: DateTime(2025),
      ),
    );
    expect(id, 42);
  });

  test('réalisation créée : seul l\'id est lu dans la réponse', () async {
    final id = await repo().createPortfolioItem(
      const PortfolioInput(title: 'Réalisation factice'),
    );
    expect(id, 42);
  });
}
