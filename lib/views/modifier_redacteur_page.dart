import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/magazine_drawer.dart';

class ModifierRedacteurPage extends StatefulWidget {
  const ModifierRedacteurPage({
    required this.controller,
    required this.redacteur,
    super.key,
  });

  final RedacteurController controller;
  final Redacteur redacteur;

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enregistrementEnCours = false;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(
      text: widget.redacteur.specialite,
    );
  }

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
      await widget.controller.modifierRedacteur(
        widget.redacteur.id,
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (mounted) Navigator.of(context).pop(true);
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Impossible de modifier le rédacteur : '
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
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier le rédacteur')),
      drawer: MagazineDrawer(
        controller: widget.controller,
        destination: DestinationMagazine.redacteurs,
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
                        'Mettre à jour le profil',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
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
                        validator: (value) =>
                            value == null || value.trim().isEmpty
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
                          prefixIcon: Icon(Icons.auto_awesome_outlined),
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Veuillez saisir une spécialité.'
                            : null,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _enregistrementEnCours
                              ? null
                              : _enregistrer,
                          icon: _enregistrementEnCours
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.save_outlined),
                          label: Text(
                            _enregistrementEnCours
                                ? 'Enregistrement...'
                                : 'Enregistrer les modifications',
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
