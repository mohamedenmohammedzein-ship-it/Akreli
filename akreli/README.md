# Akreli

Akreli est une application mobile Flutter de reservation de voitures. Elle permet a un utilisateur de rechercher une voiture disponible, filtrer les resultats, consulter les details du vehicule, choisir les dates de location et confirmer une reservation avec un prix calcule automatiquement.

## Objectif du projet

Le projet vise a simplifier le parcours de location de voiture. Au lieu d'appeler une agence pour demander les prix et verifier les disponibilites, l'utilisateur peut tout faire depuis une seule application mobile.

## Fonctionnalites

- Recherche par localisation, marque ou modele.
- Filtre par categorie: Eco, SUV, Premium ou Electrique.
- Filtre par budget maximum en MRU par jour.
- Liste des voitures disponibles avec image, prix, note et caracteristiques.
- Page detail avec image, disponibilite, avis, equipements et dates.
- Calcul automatique du prix total selon la duree de reservation.
- Confirmation de reservation avec message de succes.
- Profil utilisateur simple affiche depuis l'accueil.

## Technologies utilisees

- Flutter
- Dart
- Material 3
- Architecture simple avec separation entre modeles, services, ecrans et widgets

## Structure du projet

```text
lib/
  main.dart
  models/
    booking.dart
    car.dart
    user_profile.dart
  screens/
    home_screen.dart
    car_details_screen.dart
  services/
    booking_service.dart
    car_service.dart
    user_service.dart
  widgets/
    car_card.dart
```

## Lancement du projet

Entrer dans le dossier du projet Flutter:

```bash
cd akreli
```

Installer les dependances:

```bash
flutter pub get
```

Lancer l'application:

```bash
flutter run
```

Analyser le code:

```bash
flutter analyze
```

Lancer les tests:

```bash
flutter test
```

## Parcours utilisateur

1. L'utilisateur arrive sur l'ecran d'accueil.
2. Il recherche une voiture par marque, modele ou localisation.
3. Il ajuste les filtres de categorie et de budget.
4. Il ouvre la page detail d'une voiture.
5. Il choisit la date de prise en charge et la date de retour.
6. L'application calcule le prix total.
7. Il confirme la reservation.

## Donnees actuelles

Cette version utilise des donnees locales dans le code pour la demonstration. Les voitures, le profil utilisateur et les reservations sont geres par des services simples dans le dossier `services`.

## Ameliorations possibles

- Ajouter une authentification utilisateur.
- Connecter l'application a Firebase ou a une API.
- Enregistrer les reservations dans une vraie base de donnees.
- Ajouter un paiement reel.
- Creer un espace administrateur pour gerer les voitures.
- Ajouter un historique des reservations.

## Presentation

Un fichier de presentation est disponible ici:

```text
PRESENTATION_JURY.md
```

Il contient le pitch, la demonstration conseillee, l'architecture technique et les questions probables pour une soutenance.
