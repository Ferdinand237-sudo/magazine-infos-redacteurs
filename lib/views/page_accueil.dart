import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/magazine_drawer.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({required this.controller, super.key});

  final RedacteurController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        actions: [
          IconButton(
            tooltip: 'Informations des rédacteurs',
            onPressed: () => Navigator.of(context).pushReplacementNamed(
              '/redacteurs',
            ),
            icon: const Icon(Icons.people_alt_outlined),
          ),
        ],
      ),
      drawer: MagazineDrawer(
        controller: controller,
        destination: DestinationMagazine.accueil,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF182A3A), Color(0xFF304B5B)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'L’ACTUALITÉ, AUTREMENT',
                          style: TextStyle(
                            color: Colors.white,
                            letterSpacing: 1.4,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Les idées qui\nfont avancer.',
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Magazine Infos rassemble des voix singulières et '
                        'des regards éclairés sur le monde qui nous entoure.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.82),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 26),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          FilledButton.icon(
                            onPressed: () => Navigator.of(
                              context,
                            ).pushReplacementNamed('/redacteurs/ajout'),
                            icon: const Icon(Icons.person_add_alt_1),
                            label: const Text('Ajouter un rédacteur'),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFC65D3A),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 15,
                              ),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.of(
                              context,
                            ).pushReplacementNamed('/redacteurs'),
                            icon: const Icon(Icons.arrow_forward),
                            label: const Text('Découvrir l’équipe'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'Un magazine de regards',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Des sujets de société aux nouvelles idées, nos '
                  'rédacteurs racontent les histoires qui comptent.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                const Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _RubriqueCard(
                      icone: Icons.public,
                      titre: 'Société',
                      description: 'Comprendre les évolutions du quotidien.',
                      couleur: Color(0xFFE7F0EE),
                    ),
                    _RubriqueCard(
                      icone: Icons.lightbulb_outline,
                      titre: 'Culture',
                      description: 'Explorer les idées et les créations.',
                      couleur: Color(0xFFF7E9DC),
                    ),
                    _RubriqueCard(
                      icone: Icons.trending_up,
                      titre: 'Économie',
                      description: 'Décrypter les tendances de demain.',
                      couleur: Color(0xFFE9E9F3),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RubriqueCard extends StatelessWidget {
  const _RubriqueCard({
    required this.icone,
    required this.titre,
    required this.description,
    required this.couleur,
  });

  final IconData icone;
  final String titre;
  final String description;
  final Color couleur;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: couleur,
                foregroundColor: const Color(0xFF182A3A),
                child: Icon(icone),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titre, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 5),
                    Text(description),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
