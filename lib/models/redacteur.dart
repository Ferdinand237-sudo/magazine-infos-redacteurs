import 'package:cloud_firestore/cloud_firestore.dart';

class Redacteur {
  const Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  final String id;
  final String nom;
  final String specialite;

  factory Redacteur.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data() ?? const <String, dynamic>{};
    return Redacteur(
      id: document.id,
      nom: data['nom'] as String? ?? '',
      specialite: data['specialite'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'nom': nom,
    'specialite': specialite,
  };
}
