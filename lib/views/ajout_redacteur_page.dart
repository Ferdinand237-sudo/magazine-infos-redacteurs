import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/magazine_drawer.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({required this.controller, super.key});

  final RedacteurController controller;

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  bool _enregistrementEnCours = false;

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _enregistrer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enregistrementEnCours = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      _nomController.clear();
      _specialiteController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rédacteur ajouté avec succès.')),
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Impossible d’ajouter le rédacteur : '
            '${error.message ?? error.code}',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _enregistrementEnCours = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un rédacteur')),
      drawer: MagazineDrawer(
        controller: widget.controller,
        destination: DestinationMagazine.ajout,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bienvenue dans la rédaction',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Renseignez le nom et le domaine de prédilection '
                        'du nouveau membre de l’équipe.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _nomController,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Nom du rédacteur',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (value) => value == null || value.trim().isEmpty
                            ? 'Veuillez saisir un nom.'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _specialiteController,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _enregistrer(),
                        decoration: const InputDecoration(
                          labelText: 'Spécialité',
                          hintText: 'Ex. Culture, société, économie',
                          prefixIcon: Icon(Icons.auto_awesome_outlined),
                        ),
                        validator: (value) => value == null || value.trim().isEmpty
                            ? 'Veuillez saisir une spécialité.'
                            : null,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed:
                              _enregistrementEnCours ? null : _enregistrer,
                          icon: _enregistrementEnCours
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.person_add_alt_1),
                          label: Text(
                            _enregistrementEnCours
                                ? 'Enregistrement...'
                                : 'Enregistrer le rédacteur',
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFC65D3A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
