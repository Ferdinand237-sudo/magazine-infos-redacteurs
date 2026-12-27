import 'package:flutter_test/flutter_test.dart';
import 'package:magazine_infos/models/redacteur.dart';

void main() {
  test('toMap exposes only the Firestore fields', () {
    const redacteur = Redacteur(
      id: 'doc-1',
      nom: 'Awa Diallo',
      specialite: 'Culture',
    );

    expect(redacteur.toMap(), {'nom': 'Awa Diallo', 'specialite': 'Culture'});
  });
}
