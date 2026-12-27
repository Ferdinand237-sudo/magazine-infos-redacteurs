import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/magazine_drawer.dart';
import 'modifier_redacteur_page.dart';

class RedacteurInfoPage extends StatelessWidget {
  const RedacteurInfoPage({required this.controller, super.key});

  final RedacteurController controller;

  Future<void> _modifier(BuildContext context, Redacteur redacteur) async {
    final resultat = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) =>
            ModifierRedacteurPage(controller: controller, redacteur: redacteur),
      ),
    );
    if (resultat == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rédacteur modifié avec succès.')),
      );
    }
  }

  Future<void> _supprimer(BuildContext context, Redacteur redacteur) async {
    final confirmer = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.delete_outline, color: Color(0xFFC65D3A)),
        title: const Text('Supprimer ce rédacteur ?'),
        content: Text(
          'Le profil de ${redacteur.nom} sera supprimé définitivement.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC65D3A),
            ),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmer != true || !context.mounted) return;

    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rédacteur supprimé avec succès.')),
      );
    } on FirebaseException catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Impossible de supprimer le rédacteur : '
            '${error.message ?? error.code}',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Informations des rédacteurs')),
      drawer: MagazineDrawer(
        controller: controller,
        destination: DestinationMagazine.redacteurs,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: StreamBuilder<List<Redacteur>>(
            stream: controller.redacteursStream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _EtatListe(
                  icone: Icons.cloud_off_outlined,
                  titre: 'Impossible de charger les rédacteurs',
                  detail: snapshot.error.toString(),
                );
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final redacteurs = snapshot.data ?? const <Redacteur>[];
              if (redacteurs.isEmpty) {
                return const _EtatListe(
                  icone: Icons.group_outlined,
                  titre: 'Aucun rédacteur pour le moment',
                  detail: 'Ajoutez le premier membre de votre rédaction.',
                );
              }

              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    'La rédaction',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${redacteurs.length} '
                    '${redacteurs.length == 1 ? 'rédacteur' : 'rédacteurs'}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (final redacteur in redacteurs) ...[
                    _RedacteurCard(
                      redacteur: redacteur,
                      onModifier: () => _modifier(context, redacteur),
                      onSupprimer: () => _supprimer(context, redacteur),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RedacteurCard extends StatelessWidget {
  const _RedacteurCard({
    required this.redacteur,
    required this.onModifier,
    required this.onSupprimer,
  });

  final Redacteur redacteur;
  final VoidCallback onModifier;
  final VoidCallback onSupprimer;

  @override
  Widget build(BuildContext context) {
    final initiale = redacteur.nom.trim().isEmpty
        ? '?'
        : redacteur.nom.trim()[0].toUpperCase();
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: const Color(0xFFF4E2D9),
          foregroundColor: const Color(0xFF9B452C),
          child: Text(
            initiale,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        title: Text(
          redacteur.nom,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(redacteur.specialite),
        ),
        trailing: Wrap(
          spacing: 0,
          children: [
            IconButton(
              tooltip: 'Modifier ${redacteur.nom}',
              onPressed: onModifier,
              icon: const Icon(Icons.edit_outlined),
              color: const Color(0xFF365D72),
            ),
            IconButton(
              tooltip: 'Supprimer ${redacteur.nom}',
              onPressed: onSupprimer,
              icon: const Icon(Icons.delete_outline),
              color: const Color(0xFFC65D3A),
            ),
          ],
        ),
      ),
    );
  }
}

class _EtatListe extends StatelessWidget {
  const _EtatListe({
    required this.icone,
    required this.titre,
    required this.detail,
  });

  final IconData icone;
  final String titre;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icone,
              size: 52,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              titre,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(detail, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
