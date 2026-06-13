# Photos des voitures

Remplacez les fichiers `.jpg` par de vraies photos HD depuis les galeries officielles :

| Fichier | Véhicule | Source recommandée |
|---------|----------|-------------------|
| `toyota_corolla_cross.jpg` | Toyota Corolla Cross | Galerie Toyota |
| `tesla_model_3.jpg` | Tesla Model 3 | Galerie officielle Tesla |
| `hyundai_i10.jpg` | Hyundai i10 | Galerie Hyundai |
| `kia_sportage.jpg` | Kia Sportage | Galerie Kia |
| `mercedes_c200.jpg` | Mercedes Classe C | Galerie Mercedes |
| `toyota_hilux.jpg` | Toyota Hilux | Galerie Toyota |
| `nissan_patrol.jpg` | Nissan Patrol | Galerie Nissan |
| `hyundai_staria.jpg` | Hyundai Staria | Galerie Hyundai |
| `toyota_land_cruiser.jpg` | Toyota Land Cruiser | Galerie Toyota |
| `bmw_x5.jpg` | BMW X5 | Galerie BMW |

## Conseils

- **Format** : `.jpg`
- **Résolution** : 1600×900 px (ratio 16:9)
- **Taille** : < 500 Ko par image
- **Angle** : 3/4 avant, fond propre et lumineux
- **Idéal** : photographier les véhicules réels disponibles à Nouakchott

## Méthode

1. Téléchargez la photo depuis la galerie du constructeur
2. Enregistrez-la ici avec le nom exact du tableau
3. Relancez l'application (`flutter run`)

Les chemins sont déjà configurés dans `lib/services/car_service.dart` :

```dart
imageUrl: 'assets/images/toyota_corolla_cross.jpg',
```
