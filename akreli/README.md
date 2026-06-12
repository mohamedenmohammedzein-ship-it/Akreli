# Akreli

Akreli est une application mobile Flutter de reservation de voitures. Elle permet a un utilisateur de rechercher une voiture disponible, filtrer les resultats, consulter les details du vehicule, choisir les dates de location et confirmer une reservation avec un prix calcule automatiquement.

## Objectif du projet

Le projet vise a simplifier le parcours de location de voiture. Au lieu d'appeler une agence pour demander les prix et verifier les disponibilites, l'utilisateur peut tout faire depuis une seule application mobile.

## Fonctionnalites

- Recherche par localisation, marque ou modele.
- Filtre par categorie: Eco, SUV, Premium ou Electrique.
- Filtre par zone de retrait et option pour afficher les voitures indisponibles.
- Filtre par budget maximum en MRU par jour.
- Catalogue enrichi de voitures avec image, prix, note et caracteristiques.
- Favoris avec ecran dedie et compteur depuis l'accueil.
- Page detail avec image, disponibilite, avis, equipements et dates.
- Calcul automatique du prix total selon la duree de reservation.
- Confirmation de reservation avec message de succes.
- Ecran "Mes reservations" avec annulation d'une reservation.
- Historique detaille des reservations avec statuts: en attente, confirmee, annulee et terminee.
- Sauvegarde locale des reservations dans SQLite.
- Synchronisation des reservations avec une API distante simulee.
- Paiement Bankili simule avec validation API et reference de paiement.
- Recu de reservation partageable depuis l'historique.
- Rappels in-app avant la date de prise en charge.
- Espace administrateur pour ajouter une voiture et modifier sa disponibilite.
- Ecran de statistiques: voitures, reservations, revenus et synchronisation.
- Interface disponible en francais et en arabe.
- Mode sombre sauvegarde localement.
- Authentification via API simulee avec connexion, inscription, token et deconnexion.
- Profil utilisateur editable avec nom, telephone, langue, theme et deconnexion.

## Technologies utilisees

- Flutter
- Dart
- Material 3
- Provider pour la gestion d'etat
- SQLite avec Sqflite pour la base de donnees locale des reservations
- SharedPreferences pour sauvegarder la langue, la session et les donnees API simulees
- HTTP pour preparer la connexion a une vraie API
- Architecture simple avec separation entre modeles, services, providers, ecrans et widgets

## Structure du projet

```text
lib/
  main.dart
  l10n/
    app_localizations.dart
  models/
    booking.dart
    car.dart
    user_profile.dart
  providers/
    auth_provider.dart
    booking_provider.dart
    car_provider.dart
    favorites_provider.dart
    locale_provider.dart
    theme_provider.dart
  screens/
    admin_screen.dart
    auth_screen.dart
    bookings_screen.dart
    car_details_screen.dart
    favorites_screen.dart
    home_screen.dart
    profile_screen.dart
    stats_screen.dart
  services/
    booking_service.dart
    car_api_service.dart
    car_service.dart
    database_service.dart
    payment_service.dart
    remote_api_service.dart
    reminder_service.dart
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
2. Il se connecte ou cree un compte.
3. Il recherche une voiture par marque, modele ou localisation.
4. Il ajuste les filtres de categorie et de budget.
5. Il ouvre la page detail d'une voiture.
6. Il choisit la date de prise en charge et la date de retour.
7. L'application calcule le prix total.
8. Il paie avec Bankili.
9. L'application valide le paiement, cree la reservation et la synchronise avec l'API simulee.
10. Il retrouve sa reservation dans l'ecran "Mes reservations".
11. Il peut consulter le recu, annuler la reservation ou la marquer comme terminee.

## Donnees actuelles

Cette version utilise principalement des donnees locales et des services simules pour la demonstration. Les voitures sont chargees localement, avec une structure prete pour une API.

Les reservations sont conservees dans une base de donnees locale SQLite avec `sqflite`, ce qui permet de les retrouver apres la fermeture de l'application. Quand une reservation est annulee, elle reste dans l'historique avec le statut `annulee`.

Les comptes utilisateurs passent par une API simulee dans `RemoteApiService`. Cette API retourne un token de session et permet de synchroniser les reservations. Un compte demo est disponible:

```text
Email: ahmed@example.com
Mot de passe: 123456
```

## Ameliorations possibles

- Remplacer `RemoteApiService` par une vraie API REST ou Firebase Auth/Firestore.
- Remplacer le paiement Bankili simule par les vrais endpoints Bankili.
- Remplacer les rappels in-app par des notifications systeme avec un plugin mobile.
- Ajouter des roles serveur pour limiter l'espace administrateur aux vrais administrateurs.

## Presentation

Un fichier de presentation est disponible ici:

```text
PRESENTATION_JURY.md
```

Il contient le pitch, la demonstration conseillee, l'architecture technique et les questions probables pour une soutenance.
