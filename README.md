# Streaming MVC
Application mobile Flutter permettant d'afficher une liste d'émissions de streaming, de consulter leurs détails et de naviguer entre les différents écrans.
Ce projet a été réalisé dans le cadre de l'**Activité n°1 – Niveau Approfondi**, avec une organisation du code basée sur le modèle **MVC (Model – View – Controller)**.

## 1. Objectif de l'application
L'application permet de :
- Afficher une grille responsive d'émissions de streaming.
- Afficher l'image, le nom et la chaîne de chaque émission.
- Sélectionner une émission.
- Consulter les détails d'une émission.
- Afficher une animation `Hero` lors du passage de la grille à la page de détail.
- Afficher une liste de diffusions pour chaque émission.
- Afficher la date et la durée de chaque diffusion.
- Afficher une barre de navigation inférieure avec :
  - Accueil
  - Recherche
  - Profil

## 2. Architecture MVC
Le projet est organisé selon trois responsabilités principales :

                         APPLICATION
                              │
                              ▼
                    ┌──────────────────┐
                    │       VIEW       │
                    │                  │
                    │ HomePage         │
                    │ DetailPage       │
                    │ GrilleEmissions  │
                    │ CarteEmission    │
                    └────────┬─────────┘
                             │
                       actions utilisateur
                             │
                             ▼
                    ┌──────────────────┐
                    │   CONTROLLER     │
                    │                  │
                    │EmissionController│
                    └────────┬─────────┘
                             │
                       données / logique
                             │
                             ▼
                    ┌──────────────────┐
                    │      MODEL       │
                    │                  │
                    │ Emission         │
                    │ Diffusion        │
                    └──────────────────┘
```

### Model
Le **Model** représente les données de l'application.
Il contient :
- `Emission`
- `Diffusion`
Le Model ne contient aucun widget Flutter et ne dépend pas de l'interface graphique.
### Controller
Le **Controller** assure la coordination entre les données et les vues.
La classe principale est :
```text
EmissionController
```
Elle permet notamment de :
- charger les émissions ;
- récupérer la liste des émissions ;
- sélectionner une émission ;
- générer les diffusions fictives avec leurs dates et durées.
Le Controller ne contient pas de code d'affichage Flutter et ne réalise pas directement la navigation avec `Navigator`.

### View
La **View** contient les éléments visibles par l'utilisateur.
Elle comprend :

views/
├── home_page.dart
├── detail_page.dart
└── widgets/
    ├── carte_emission.dart
    └── grille_emissions.dart

Les responsabilités sont :
- `HomePage` : écran principal et navigation.
- `DetailPage` : affichage des détails d'une émission.
- `GrilleEmissions` : affichage de la grille responsive.
- `CarteEmission` : affichage visuel d'une émission.

## 3. Organisation du projet

streaming_mvc/
│
├── assets/
│   └── images/
│       ├── documentaires.jpg
│       ├── mode.jpg
│       ├── enquetes.jpg
│       ├── football.jpg
│       ├── music.jpg
│       └── news.jpg
│
├── lib/
│   │
│   ├── main.dart
│   │
│   ├── controllers/
│   │   └── emission_controller.dart
│   │
│   ├── models/
│   │   ├── emission.dart
│   │   └── diffusion.dart
│   │
│   └── views/
│       ├── home_page.dart
│       ├── detail_page.dart
│       └── widgets/
│           ├── carte_emission.dart
│           └── grille_emissions.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
└── README.md

## 4. Package utilisé
Le projet utilise le package :

responsive_grid
Il est utilisé pour construire la grille responsive des émissions.

Installation :
```bash
flutter pub add responsive_grid
```

## 5. Installation du projet
### Prérequis
- Flutter SDK
- Dart SDK
- Android Studio ou Visual Studio Code
- Un émulateur Android ou un appareil Android physique

### Installation
Cloner ou récupérer le projet puis se placer dans son dossier :

```bash
cd streaming_mvc
```
Installer les dépendances :

```bash
flutter pub get
```
## 6. Exécution de l'application
Pour lancer l'application :

```bash
flutter run
```
L'application peut également être lancée directement depuis Android Studio ou Visual Studio Code.

## 7. Vérification du code
Pour analyser le projet :

```bash
flutter analyze
```
Résultat attendu :
No issues found!

Pour exécuter les tests :
```bash
flutter test
```

## 8. Fonctionnement de la navigation
Depuis la page d'accueil :

HomePage
    │
    │ clic sur une émission
    ▼
EmissionController
    │
    │ émission sélectionnée
    ▼
DetailPage

La navigation elle-même est effectuée par la View.
L'image de l'émission utilise une animation `Hero` afin d'assurer une transition fluide entre la grille et la page de détail.

## 9. Génération des diffusions
Les diffusions sont générées de manière aléatoire par le `EmissionController`.
Chaque diffusion possède :
- une date ;
- une durée.
Ces informations sont ensuite transmises à la `DetailPage`, qui se contente de les afficher.

## 10. Tests effectués
Les vérifications suivantes ont été réalisées :

- [x] Affichage de la grille des émissions
- [x] Affichage des images
- [x] Affichage des noms des émissions
- [x] Affichage des chaînes radio
- [x] Navigation vers la page de détail
- [x] Animation Hero
- [x] Affichage des diffusions
- [x] Affichage des dates
- [x] Affichage des durées
- [x] BottomNavigationBar
- [x] `flutter analyze`
- [x] `flutter test`

## 11. Résumé de l'architecture
MODEL
  │
  ├── Emission
  └── Diffusion
        │
        ▼
CONTROLLER
  │
  └── EmissionController
        │
        ▼
VIEW
  │
  ├── HomePage
  ├── GrilleEmissions
  ├── CarteEmission
  └── DetailPage

Cette séparation permet de rendre le code plus lisible, maintenable et évolutif en séparant les données, la logique de contrôle et l'interface utilisateur.

## 12. Auteur
Projet réalisé dans le cadre de la formation **Développement Mobile – Niveau Approfondi**.
**Technologie principale :** Flutter / Dart
**Architecture :** MVC (Model – View – Controller)