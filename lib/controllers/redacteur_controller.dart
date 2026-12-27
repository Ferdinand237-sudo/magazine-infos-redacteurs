import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/redacteur.dart';

class RedacteurController {
  RedacteurController({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('redacteurs');

  late final Stream<List<Redacteur>> redacteursStream = _collection
      .orderBy('nom')
      .snapshots()
      .map((snapshot) => snapshot.docs.map(Redacteur.fromFirestore).toList());

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    final nomNettoye = nom.trim();
    final specialiteNettoyee = specialite.trim();
    if (nomNettoye.isEmpty || specialiteNettoyee.isEmpty) {
      throw ArgumentError('Le nom et la spécialité sont obligatoires.');
    }

    await _collection.add({
      'nom': nomNettoye,
      'specialite': specialiteNettoyee,
    });
  }

  Future<void> modifierRedacteur(
    String id,
    String nom,
    String specialite,
  ) async {
    final nomNettoye = nom.trim();
    final specialiteNettoyee = specialite.trim();
    if (id.isEmpty || nomNettoye.isEmpty || specialiteNettoyee.isEmpty) {
      throw ArgumentError('Un identifiant, un nom et une spécialité sont requis.');
    }

    await _collection.doc(id).update({
      'nom': nomNettoye,
      'specialite': specialiteNettoyee,
    });
  }

  Future<void> supprimerRedacteur(String id) async {
    if (id.isEmpty) {
      throw ArgumentError('L’identifiant du rédacteur est obligatoire.');
    }
    await _collection.doc(id).delete();
  }
}
