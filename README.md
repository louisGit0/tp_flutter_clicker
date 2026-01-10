# TP Flutter – Energy Clicker

## Description
Energy Clicker est une application Flutter de type *clicker* développée dans le cadre d’un TP.
Le joueur produit des canettes d’énergie en cliquant, peut améliorer la valeur du clic et acheter
des frigos automatiques générant des points de manière périodique.

## Fonctionnalités
- Page Options :
  - Choix de l’identifiant joueur
  - Affichage des statistiques principales
- Page Jeu :
  - Incrémentation manuelle du score
  - Amélioration de la valeur du clic
  - Achat de frigos automatiques
  - Production automatique toutes les 5 secondes
  - Réinitialisation de la partie
- Partage de l’état entre les pages via Provider

## Architecture
- `lib/pages/` : écrans de l’application
- `lib/providers/` : gestion de l’état global avec ChangeNotifier
- Navigation par routes nommées

## Technologies
- Flutter
- Dart
- Provider

## Lancement
```bash
flutter pub get
flutter run
