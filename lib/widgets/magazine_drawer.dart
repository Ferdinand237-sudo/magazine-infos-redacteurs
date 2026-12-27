import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';

enum DestinationMagazine { accueil, ajout, redacteurs }

extension on DestinationMagazine {
  String get routeName => switch (this) {
    DestinationMagazine.accueil => '/',
    DestinationMagazine.ajout => '/redacteurs/ajout',
    DestinationMagazine.redacteurs => '/redacteurs',
  };
}

class MagazineDrawer extends StatelessWidget {
  const MagazineDrawer({
    required this.controller,
    required this.destination,
    super.key,
  });

  final RedacteurController controller;
  final DestinationMagazine destination;

  void _ouvrir(BuildContext context, DestinationMagazine cible) {
    Navigator.pop(context);
    if (cible == destination) return;

    Navigator.of(context).pushReplacementNamed(cible.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      selectedIndex: destination.index,
      onDestinationSelected: (index) {
        _ouvrir(context, DestinationMagazine.values[index]);
      },
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 24, 20, 20),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.auto_stories, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MAGAZINE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Infos',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: Text('Accueil'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.person_add_alt_1_outlined),
          selectedIcon: Icon(Icons.person_add_alt_1),
          label: Text('Ajouter un rédacteur'),
        ),
        const NavigationDrawerDestination(
          icon: Icon(Icons.people_outline),
          selectedIcon: Icon(Icons.people),
          label: Text('Informations des rédacteurs'),
        ),
      ],
    );
  }
}
