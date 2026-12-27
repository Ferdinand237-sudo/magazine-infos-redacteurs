# Magazine Infos

Application Flutter Android de gestion des rédacteurs de **Magazine Infos**.
Le projet reprend l’interface de gestion existante et suit l’architecture MVC
décrite dans l’activité : modèles, contrôleur Firestore et vues séparées.

## Fonctionnalités

- Page d’accueil avec menu de navigation.
- Ajout d’un rédacteur avec validation de formulaire.
- Liste Firestore actualisée en temps réel.
- Modification préremplie et suppression avec confirmation.
- Affichage des états de chargement, de liste vide et des erreurs Firestore.

Chaque document de la collection `redacteurs` contient les champs texte
`nom` et `specialite`. Son identifiant Firestore constitue l’identifiant du
rédacteur.

## Configuration Firebase Android

Les paramètres Firebase sont propres à votre projet et ne sont pas inclus dans
ce dépôt public.

1. Créez un projet Firebase et activez Cloud Firestore.
2. Ajoutez une application Android avec l’identifiant :
   `com.magazineinfos.magazine_infos`.
3. Téléchargez `google-services.json` et placez-le dans
   `android/app/google-services.json`.
4. Configurez les règles Firestore pour votre application. N’utilisez pas de
   règles ouvertes en production.
5. Lancez `flutter pub get`, puis `flutter run`.

Le plugin Google Services Android est activé automatiquement lorsque le fichier
`google-services.json` existe. Ce fichier est ignoré par Git. Sans lui,
l’application affiche un écran expliquant la configuration manquante.

## Architecture

```text
lib/
  controllers/redacteur_controller.dart
  models/redacteur.dart
  views/
    ajout_redacteur_page.dart
    modifier_redacteur_page.dart
    page_accueil.dart
    redacteur_info_page.dart
  widgets/magazine_drawer.dart
  main.dart
```

Les vues utilisent `RedacteurController`; seul le contrôleur communique avec
Cloud Firestore. Le modèle `Redacteur` convertit les documents en objets Dart.

## Vérification et compilation

GitHub Actions exécute le formatage, l’analyse, les tests et la compilation de
l’APK Android de production sur un runner hébergé par GitHub. Le binaire est
publié comme artefact `magazine-infos-android` dans chaque exécution réussie du
workflow.

Pour les exécuter localement :

```sh
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze --fatal-infos
flutter test
flutter build apk --release
```
