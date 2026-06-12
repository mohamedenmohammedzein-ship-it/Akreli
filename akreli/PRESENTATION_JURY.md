# Presentation Jury - Akreli

## Phrase d'ouverture

Bonjour, je vous presente **Akreli**, une application mobile Flutter de reservation de voitures.

L'idee est simple: remplacer les appels, les messages et les confirmations manuelles par un parcours clair dans une seule application. L'utilisateur se connecte, cherche une voiture, filtre selon son budget, choisit ses dates, paie avec Bankili, puis retrouve sa reservation et son recu dans son historique.

## Pitch de 30 secondes

**Akreli digitalise le parcours de location de voitures.**

Aujourd'hui, un client doit souvent appeler une agence, demander les prix, verifier la disponibilite, attendre une confirmation, puis organiser le paiement a part. Avec Akreli, tout est centralise:

- recherche rapide;
- filtres par categorie et budget;
- details du vehicule;
- calcul automatique du prix;
- paiement Bankili simule;
- reservation sauvegardee en base locale SQLite;
- synchronisation avec une API distante simulee;
- historique, recu et rappels.

Le resultat: une experience plus rapide, plus transparente et plus professionnelle.

## Probleme

Dans le parcours classique de location de voiture, il y a trois difficultes principales:

- **manque de transparence**: le client ne voit pas toujours les prix et disponibilites clairement;
- **perte de temps**: il faut appeler, attendre une reponse, comparer manuellement;
- **suivi difficile**: les reservations, paiements et recus sont souvent disperses.

Akreli repond a ces problemes avec une application mobile simple, structuree et evolutive.

## Solution

Akreli propose un parcours complet:

1. L'utilisateur se connecte ou cree un compte.
2. Il cherche une voiture par localisation, marque ou modele.
3. Il filtre par categorie: Eco, SUV, Premium ou Electrique.
4. Il ajuste son budget maximum en MRU par jour.
5. Il consulte les details du vehicule.
6. Il choisit les dates de location.
7. L'application calcule automatiquement le prix total.
8. Il paie avec Bankili.
9. La reservation est creee, sauvegardee et synchronisee.
10. Il consulte son historique, son recu et les statuts.

## Fonctionnalites a montrer

- Authentification avec connexion, inscription, token et deconnexion.
- Recherche et filtrage des voitures.
- Detail voiture avec image, avis, equipements et disponibilite.
- Calcul automatique du prix selon la duree.
- Paiement Bankili simule avec validation API.
- Reservation sauvegardee dans SQLite.
- Synchronisation avec une API distante simulee.
- Historique avec statuts: en attente, confirmee, annulee, terminee.
- Recu partageable.
- Rappels in-app avant la prise en charge.
- Espace administrateur pour ajouter une voiture et changer sa disponibilite.
- Interface disponible en francais et en arabe.

## Demonstration conseillee - 4 minutes

### 1. Connexion - 30 secondes

Je lance l'application et je montre l'ecran de connexion.

Compte demo:

```text
Email: ahmed@example.com
Mot de passe: 123456
```

Message a dire:

> Ici, l'application utilise une API simulee qui retourne un token de session. Dans un vrai deploiement, ce service peut etre remplace par Firebase Auth ou une API REST securisee.

### 2. Recherche et filtres - 45 secondes

Sur l'accueil, je montre:

- la recherche par marque, modele ou localisation;
- les filtres Eco, SUV, Premium, Electrique;
- le budget maximum;
- les cartes voitures avec image, prix, note et caracteristiques.

Message a dire:

> L'objectif est de donner au client une reponse immediate: quelles voitures sont disponibles, a quel prix, et avec quelles caracteristiques.

### 3. Detail et reservation - 1 minute

J'ouvre une voiture, puis je montre:

- l'image;
- la localisation;
- les places;
- la transmission;
- le carburant;
- les avis;
- les equipements;
- les dates de prise en charge et de retour;
- le prix total calcule automatiquement.

Message a dire:

> Le prix n'est pas saisi manuellement. Il est calcule a partir du prix journalier et du nombre de jours. Cela reduit les erreurs et rend le parcours plus transparent.

### 4. Paiement Bankili - 45 secondes

Je clique sur confirmer, puis je montre:

- l'ecran de paiement Bankili;
- le numero Bankili;
- la validation API simulee;
- la reference de paiement;
- le message de confirmation.

Message a dire:

> Bankili est simule ici pour ne pas exposer de vrais secrets API. Mais le code est organise dans un service dedie, donc on peut remplacer la simulation par les vrais endpoints.

### 5. Historique, recu et synchronisation - 45 secondes

J'ouvre "Mes reservations" et je montre:

- la reservation creee;
- le statut;
- le statut du paiement;
- la synchronisation API;
- le recu partageable;
- l'annulation;
- le passage en statut terminee.

Message a dire:

> L'historique ne supprime pas les reservations annulees. Il garde une trace, comme dans une vraie application metier.

### 6. Administration - 30 secondes

J'ouvre l'espace administrateur et je montre:

- la liste des voitures;
- le changement de disponibilite;
- l'ajout d'une nouvelle voiture.

Message a dire:

> Cette partie montre comment l'application peut servir a la fois le client et l'agence. Dans une version production, cet ecran serait limite aux utilisateurs avec un role administrateur.

## Architecture technique

Le projet est separe en couches simples:

```text
lib/
  models/      Donnees principales: Car, Booking, UserProfile
  providers/   Etat de l'application: auth, voitures, reservations, langue
  services/    Logique metier, SQLite, API simulee, paiement, rappels
  screens/     Ecrans: auth, accueil, detail, reservations, admin
  widgets/     Composants reutilisables
```

Cette organisation permet de faire evoluer le projet facilement:

- remplacer l'API simulee par une vraie API;
- remplacer Bankili simule par Bankili reel;
- remplacer les rappels in-app par des notifications systeme;
- securiser l'espace admin avec des roles serveur.

## Technologies

- **Flutter**: application mobile multiplateforme.
- **Dart**: logique applicative.
- **Material 3**: interface moderne.
- **Provider**: gestion d'etat.
- **SQLite / sqflite**: base locale des reservations.
- **SharedPreferences**: session, langue et donnees simulees.
- **HTTP**: base pour une future connexion API.

## Choix techniques importants

### Pourquoi Provider ?

Provider est simple, stable et adapte a ce projet. Il separe l'interface de la logique et permet de mettre a jour l'ecran automatiquement quand les donnees changent.

### Pourquoi SQLite ?

SQLite permet de garder les reservations meme apres la fermeture de l'application. C'est plus solide qu'une simple liste en memoire.

### Pourquoi une API simulee ?

Parce qu'une vraie API demande un serveur, des cles, une securite et des comptes developpeur. Ici, l'objectif est de demontrer l'architecture et le parcours complet sans exposer de secrets.

### Pourquoi un service Bankili separe ?

Le paiement est isole dans `PaymentService`. Cela permet de remplacer facilement la simulation par une vraie integration Bankili sans changer tout le reste de l'application.

## Points forts

- Parcours client complet de bout en bout.
- Interface claire et rapide.
- Reservation avec paiement, historique et recu.
- Base locale SQLite.
- Synchronisation distante simulee.
- Espace administrateur.
- Code organise par responsabilite.
- Projet pret a evoluer vers une vraie application commerciale.

## Limites assumees

Cette version est une demonstration avancee, pas encore une application de production.

Limites actuelles:

- l'API distante est simulee;
- Bankili est simule;
- les notifications sont in-app, pas encore systeme;
- l'espace administrateur n'a pas encore de controle de role serveur;
- les donnees voitures sont principalement locales.

Ces limites sont volontaires: elles permettent de presenter un projet complet sans dependre de services externes ou de cles secretes.

## Evolution vers production

Pour passer en production, les prochaines etapes seraient:

- connecter Firebase Auth ou une API REST securisee;
- stocker les voitures et reservations dans Firestore, PostgreSQL ou MySQL;
- utiliser les vrais endpoints Bankili;
- ajouter des roles utilisateur: client, agent, administrateur;
- ajouter des notifications push;
- ajouter des tests d'integration;
- publier l'application sur Android.

## Ameliorations possibles

### Backend reel

La premiere evolution consiste a remplacer `RemoteApiService` par un vrai backend. Cela peut etre une API REST, Firebase Firestore ou un serveur dedie.

L'avantage du projet actuel est que l'interface est deja separee: les ecrans passent par les providers, et les providers passent par les services. Il suffit donc de remplacer l'implementation du service sans changer tout le code de l'application.

Exemple d'evolution:

```dart
final response = await http.post(
  Uri.parse('https://api.akreli.mr/auth/signin'),
  body: jsonEncode({'email': email, 'password': password}),
  headers: {'Content-Type': 'application/json'},
);
```

Message a dire au jury:

> Aujourd'hui, l'API est simulee pour la demonstration. Mais l'architecture est deja preparee pour brancher un vrai backend.

### API Bankili reelle

Le paiement Bankili est simule dans `PaymentService`. En production, il faudrait remplacer cette simulation par les endpoints officiels Bankili.

Le parcours cible serait:

- envoyer une demande de paiement avec le montant et le numero du client;
- recevoir une reference de transaction;
- verifier le statut du paiement;
- confirmer la reservation seulement si le paiement est valide;
- gerer les erreurs: numero invalide, solde insuffisant, paiement refuse ou delai expire.

Message a dire au jury:

> Le paiement est isole dans un service dedie. Cela permet de connecter Bankili reel sans modifier toute la logique de reservation.

### Notifications push

Les rappels sont actuellement affiches dans l'application. Une amelioration importante serait d'ajouter des notifications push avec `firebase_messaging`.

Cas d'utilisation:

- rappel J-1 avant la prise en charge;
- confirmation de paiement;
- confirmation ou annulation de reservation;
- rappel de retour du vehicule;
- notification lorsqu'une voiture devient disponible.

Message a dire au jury:

> Les notifications rendraient l'application plus utile meme lorsque l'utilisateur ne l'a pas ouverte.

### Deploiement Play Store

Pour publier Akreli sur Android, les etapes principales seraient:

1. Generer une version release:

```bash
flutter build apk --release
```

2. Signer l'application avec une cle de production.
3. Creer un compte Google Play Developer.
4. Preparer les captures d'ecran, l'icone et la description.
5. Renseigner les informations de confidentialite.
6. Soumettre l'application pour revision.

Message a dire au jury:

> Le projet est deja structure comme une vraie application Flutter. La prochaine etape serait la configuration release, la signature et la publication.

## Questions probables du jury

### Pourquoi avoir choisi Flutter ?

Flutter permet de creer une application Android et iOS avec un seul code source. C'est rapide pour developper, tester et maintenir une application mobile moderne.

### Est-ce que les donnees sont reelles ?

Les donnees voitures sont locales pour la demonstration. Les reservations sont sauvegardees dans SQLite. L'API distante est simulee, mais le code est organise pour etre remplace par une vraie API.

### Est-ce que le paiement Bankili est reel ?

Non, il est simule. C'est un choix de securite et de demonstration. Le paiement est isole dans `PaymentService`, donc on peut brancher les vrais endpoints Bankili plus tard.

### Comment le prix est-il calcule ?

Le prix total est calcule ainsi:

```text
prix total = nombre de jours x prix par jour
```

Si l'utilisateur choisit une date de retour invalide, l'application force au minimum une journee de location.

### Comment les reservations sont-elles conservees ?

Elles sont sauvegardees dans une base locale SQLite avec `sqflite`. Cela permet de les retrouver apres la fermeture de l'application.

### Pourquoi garder les reservations annulees ?

Dans une vraie application metier, on ne supprime pas l'historique. Une reservation annulee reste utile pour le suivi, les statistiques, le support client et les audits.

### Comment fonctionne la synchronisation ?

Le provider des reservations envoie les donnees vers `RemoteApiService`. Aujourd'hui ce service est simule avec `SharedPreferences`, mais son role correspond a une vraie couche API.

### Comment securiser l'espace administrateur ?

En production, il faut ajouter des roles cote serveur. Par exemple: un utilisateur normal ne peut pas acceder a l'admin, tandis qu'un administrateur peut ajouter ou modifier les voitures.

## Conclusion de 20 secondes

Akreli n'est pas seulement une liste de voitures. C'est un parcours complet de reservation: connexion, recherche, choix, paiement, sauvegarde, synchronisation, recu, historique et administration.

Le projet montre une base solide pour digitaliser une agence de location de voitures, avec une architecture claire et prete pour une vraie API.

## Phrase finale a memoriser

**Akreli transforme la location de voitures en un parcours mobile simple, rapide et transparent, depuis la recherche jusqu'au paiement et au suivi de la reservation.**
