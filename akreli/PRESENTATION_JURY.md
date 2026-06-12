# Presentation  - Akreli

## Pitch de 30 secondes

Bonjour, je vous presente **Akreli**, une application mobile Flutter pour reserver une voiture rapidement.  
L'objectif est simple: permettre a un client de chercher une voiture disponible, filtrer selon son budget et son besoin, consulter les details, choisir les dates, puis confirmer la reservation avec un prix calcule automatiquement.

## Probleme

Dans beaucoup de locations de voitures, le client doit appeler, demander les prix, verifier la disponibilite et attendre une confirmation.  
Ce processus prend du temps et manque souvent de transparence.

## Solution proposee

Akreli centralise ce parcours dans une seule application:

- recherche par localisation, marque ou modele;
- filtres par categorie: Eco, SUV, Premium, Electrique;
- filtre par budget maximum en MRU par jour;
- affichage des voitures disponibles avec prix, avis, nombre de places, transmission et carburant;
- page detail avec image, options, dates de reservation et prix total;
- confirmation de reservation avec un message de succes.

## Demonstration en 2 minutes

1. **Accueil**
   - Je montre le titre "Reservez votre voiture".
   - J'explique que l'utilisateur voit directement les voitures disponibles.

2. **Recherche et filtres**
   - Je tape une marque, par exemple "Toyota", ou une localisation comme "Nouakchott".
   - Je montre les categories: Eco, SUV, Premium, Electrique.
   - Je bouge le slider du budget pour montrer que la liste change automatiquement.

3. **Liste des voitures**
   - Je montre une carte voiture: image, nom, localisation, prix par jour, places, transmission, carburant et note.
   - J'appuie sur "Reserver maintenant".

4. **Detail et reservation**
   - Je montre les caracteristiques de la voiture.
   - Je choisis la date de prise en charge et la date de retour.
   - Je montre que le prix total est calcule selon le nombre de jours.
   - Je clique sur "Confirmer et payer".
   - Je montre le message de confirmation avec l'identifiant de reservation.

## Architecture technique

Le projet est organise en plusieurs parties:

- `models`: definition des donnees principales comme `Car`, `Booking` et `UserProfile`;
- `services`: logique metier comme la recherche de voitures, la creation de reservation et le profil utilisateur;
- `screens`: les ecrans principaux de l'application;
- `widgets`: composants reutilisables, par exemple la carte d'une voiture.

Cette separation rend le code plus lisible, plus facile a tester et plus simple a faire evoluer.

## Technologies utilisees

- **Flutter** pour developper une application mobile multiplateforme.
- **Dart** comme langage principal.
- **Material 3** pour une interface moderne et claire.
- Une structure preparee pour connecter plus tard Firebase, l'authentification, le paiement et une vraie base de donnees.

## Points forts du projet

- Interface simple et rapide a comprendre.
- Parcours utilisateur complet: recherche, selection, dates, prix, confirmation.
- Code organise avec separation entre interface, donnees et logique.
- Possibilite d'evolution vers une vraie plateforme de location.

## Limites actuelles

Pour cette version de demonstration, les donnees sont locales dans le code.  
La prochaine etape serait d'ajouter:

- authentification utilisateur;
- base de donnees Firebase;
- paiement reel;
- espace administrateur pour ajouter ou modifier les voitures;
- historique des reservations.

## Conclusion de 20 secondes

Akreli montre comment digitaliser la location de voitures avec une experience simple, rapide et transparente.  
Le prototype contient deja le parcours principal d'un client, et son architecture permet de l'etendre facilement vers une application complete.

## Questions probables du 

**Pourquoi Flutter ?**  
Parce qu'il permet de creer une application Android et iOS avec un seul code source, tout en gardant une interface fluide.

**Est-ce que les donnees sont reelles ?**  
Pour la demonstration, les donnees sont locales. Mais la structure du projet permet de remplacer facilement ces donnees par Firebase ou une API.

**Comment le prix est-il calcule ?**  
Le prix total = nombre de jours x prix par jour de la voiture.

**Quelle est la prochaine amelioration la plus importante ?**  
Connecter l'application a une base de donnees et ajouter l'authentification pour gerer de vrais utilisateurs et de vraies reservations.

## Phrase courte a memoriser

**Akreli est une application mobile de reservation de voitures qui rend la recherche, le choix et la confirmation plus rapides et plus transparents pour le client.**
