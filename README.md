# Atlas Géographique 🌍

Application mobile Flutter présentant un atlas géographique interactif permettant de consulter les informations de différents pays du monde.

## 📱 Fonctionnalités

- **🚀 Splash Screen** : Écran de démarrage animé avec logo et chargement
- **🏠 Page d'accueil** : Écran de bienvenue avec globe terrestre interactif
- **📋 Liste des pays** : Affichage de 9 pays avec drapeaux et navigation fluide
- **📄 Détails des pays** : Informations complètes (capitale, population, superficie, langue)
- **🎨 Menu latéral (Drawer)** : Navigation intuitive (Accueil, À propos, Quitter)
- **☁️ Intégration Appwrite** : Chargement dynamique des données depuis le cloud
- **🔄 Actualisation** : Bouton refresh pour recharger les données
- **⚡ Animations fluides** : Transitions et animations optimisées
- **📱 Design responsive** : Interface adaptée à tous les écrans

## 🏗️ Architecture

### Structure du Projet

```
lib/
├── main.dart                    # Point d'entrée + initialisation Appwrite
├── models/
│   └── country.dart            # Modèle de données Country (avec JSON)
├── screens/
│   ├── splash_screen.dart      # Écran 0 : Splash animé (3 secondes)
│   ├── welcome_page.dart       # Écran 1 : Page d'accueil
│   ├── country_list_page.dart  # Écran 2 : Liste des pays (StatefulWidget)
│   ├── country_detail_page.dart # Écran 3 : Détails du pays
│   └── about_page.dart         # Page À propos
├── services/
│   └── appwrite_service.dart   # Service Singleton Appwrite
├── data/
│   ├── countries_data.dart     # Données locales de secours
│   └── country_repository.dart # Repository avec formatage auto
└── assets/
    └── images/                 # 9 drapeaux + globe.png
```

### Pattern Architectural

- **Repository Pattern** : Séparation logique données/UI
- **Singleton** : AppwriteService unique instance
- **State Management** : StatefulWidget avec FutureBuilder
- **Error Handling** : Gestion des erreurs avec fallback local

## 🗄️ Base de Données Appwrite

### Configuration Cloud
- **Endpoint** : `https://cloud.appwrite.io/v1`
- **Project ID** : `6928045f0024e039d31a`
- **Database ID** : `692804c5000853fa9508`
- **Database Name** : `AtlasGeo`
- **Collection ID** : `pays_info`
- **Collection Name** : `countries`

### Structure de la Collection `countries`

| Champ | Type | Description |
|-------|------|-------------|
| `name` | String | Nom du pays |
| `capital` | String | Capitale du pays |
| `population` | Integer | Population (en nombre d'habitants) |
| `area` | Integer | Superficie (en km²) |
| `language` | String | Langue(s) officielle(s) |
| `flag` | String | Chemin vers l'image du drapeau |

### Exemple de Document

```json
{
  "$id": "692880abcc5316d5cc36",
  "name": "France",
  "capital": "Paris",
  "population": 67000000,
  "area": 643801,
  "language": "Français",
  "flag": "assets/images/france-flag-png-large.png"
}
```

## 🚀 Installation

### Prérequis
- Flutter SDK (^3.10.0)
- Dart SDK (^3.10.0)
- Compte Appwrite Cloud (gratuit)
- Navigateur Chrome ou Windows Desktop

### Étapes d'Installation

1. **Cloner le repository**
```bash
git clone https://github.com/KhaledEssghaier/AtlasGeo.git
cd atlas_geo_khaled
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Configurer Appwrite (Important)**
   - Voir le fichier `APPWRITE_SETUP.md` pour la configuration complète
   - Configurer les permissions de lecture publique sur la collection
   - Ou ajouter une API Key dans `lib/services/appwrite_service.dart`

4. **Vérifier les assets**
```bash
# Les drapeaux doivent être dans assets/images/
ls assets/images/
```

5. **Lancer l'application**

```bash
# Web (Chrome)
flutter run -d chrome

# Windows Desktop
flutter run -d windows

# Avec hot reload
flutter run -d chrome --hot
```

### 🔧 Configuration Appwrite

Si vous rencontrez une erreur **401 Unauthorized** :

1. Allez dans Appwrite Console > Databases > countries
2. Onglet **Settings** > Section **Permissions**
3. Ajoutez : **Role: Any** | **Permission: Read**
4. Sauvegardez et relancez l'application

## 📦 Dépendances

### Dépendances Principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8    # Icônes iOS
  appwrite: ^12.0.3          # SDK Appwrite Cloud

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0      # Règles de qualité code
```

### Packages Utilisés

- **appwrite** : Client SDK pour Appwrite (base de données cloud)
- **cupertino_icons** : Collection d'icônes Material Design
- **flutter_lints** : Analyse statique et bonnes pratiques

### Assets Configurés

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/  # Tous les drapeaux et images
```

## 🌐 Pays Disponibles

1. France 🇫🇷 - Paris
2. Tunisie 🇹🇳 - Tunis
3. Brésil 🇧🇷 - Brasília
4. Italie 🇮🇹 - Rome
5. Canada 🇨🇦 - Ottawa
6. Australie 🇦🇺 - Canberra
7. Allemagne 🇩🇪 - Berlin
8. Espagne 🇪🇸 - Madrid
9. Afrique du Sud 🇿🇦 - Pretoria

## 🎨 Écrans de l'Application

### 0️⃣ Splash Screen (3 secondes)
- Animation fade-in du logo globe
- Animation scale avec effet bounce
- Gradient bleu foncé arrière-plan
- Indicateur de chargement
- Transition fluide vers Welcome Page

### 1️⃣ Welcome Page
- Fond bleu foncé (#1A1F2E)
- Globe dans cercle beige (#F5EFE0)
- Texte "Découvrez les pays du monde"
- Bouton "Explorer" avec navigation

### 2️⃣ Country List Page
- AppBar avec menu hamburger
- Drawer (Accueil, À propos, Quitter)
- ListView avec 9 pays
- Drapeaux circulaires + noms
- Bouton refresh pour actualiser
- États : Loading, Error, Success

### 3️⃣ Country Detail Page
- Drapeau grand format (220px)
- 4 cartes d'information :
  - 📍 Capitale
  - 👥 Population (formatée)
  - 🗺️ Superficie (formatée)
  - 🗣️ Langue(s)
- Icônes colorées par catégorie

### 4️⃣ About Page
- Icône application
- Nom et version
- Description
- Fonctionnalités
- Informations développeur

## 🔐 Sécurité et Permissions

### Permissions Appwrite
```
Role: Any (utilisateurs non authentifiés)
Permissions: Read (lecture seule)
```

### Données Sensibles
- ❌ Pas d'API Key en dur dans le code
- ✅ Configuration via variables d'environnement (recommandé)
- ✅ Permissions publiques pour données non sensibles uniquement

## 🧪 Tests et Validation

### Tests Fonctionnels
- ✅ Navigation entre tous les écrans
- ✅ Chargement des données depuis Appwrite
- ✅ Affichage des drapeaux (9 pays)
- ✅ Formatage population et superficie
- ✅ Gestion erreurs et fallback local
- ✅ Menu drawer fonctionnel
- ✅ Bouton actualiser opérationnel

### Commandes de Test

```bash
# Analyser le code
flutter analyze

# Vérifier les erreurs
flutter doctor

# Build pour production
flutter build web
flutter build windows
```

## 📊 Statistiques du Projet

- **Lignes de code** : ~1500 lignes
- **Écrans** : 5 (Splash, Welcome, List, Detail, About)
- **Widgets** : 15+ composants réutilisables
- **Assets** : 10 images (9 drapeaux + 1 globe)
- **Pays** : 9 pays du monde

## 🚀 Fonctionnalités Avancées

### Gestion des États
- **StatefulWidget** pour CountryListPage
- **FutureBuilder** implicite via setState
- **Loading states** : isLoading, error, success

### Animations
- **Splash Screen** : FadeTransition + ScaleTransition
- **Navigation** : PageRouteBuilder avec FadeTransition
- **Durées** : 800ms-1500ms pour fluidité optimale

### Formatage Automatique
- **Population** : Conversion en millions (ex: 67.0 millions)
- **Superficie** : Formatage avec espaces (ex: 643 801 km²)
- **Robustesse** : Gestion des valeurs nulles et types divers

### Gestion d'Erreurs
- **Try-Catch** sur toutes les requêtes réseau
- **Messages détaillés** dans la console
- **Fallback** vers données locales en cas d'échec
- **UI adaptative** : Loading, Error, Empty states

## 🛠️ Maintenance et Mise à Jour

### Ajouter un Nouveau Pays

1. **Dans Appwrite Console** :
   - Créer un nouveau document dans la collection `countries`
   - Remplir tous les champs requis

2. **Ajouter le drapeau** :
   - Placer l'image dans `assets/images/`
   - Format recommandé : PNG, 1024x512px

3. **Mettre à jour les données locales** (optionnel) :
   - Ajouter l'entrée dans `lib/data/countries_data.dart`

### Modifier la Configuration Appwrite

Éditer `lib/services/appwrite_service.dart` :

```dart
static const String projectId = 'VOTRE_PROJECT_ID';
static const String databaseId = 'VOTRE_DATABASE_ID';
static const String collectionId = 'VOTRE_COLLECTION_ID';
```

## 📚 Ressources et Documentation

- **Flutter Documentation** : https://flutter.dev/docs
- **Appwrite Documentation** : https://appwrite.io/docs
- **Configuration Appwrite** : Voir `APPWRITE_SETUP.md`
- **Material Design** : https://m3.material.io/

## 🐛 Résolution de Problèmes

### Erreur 401 (Unauthorized)
**Cause** : Permissions Appwrite mal configurées  
**Solution** : Voir `APPWRITE_SETUP.md` section permissions

### Images ne s'affichent pas
**Cause** : Assets non déclarés dans pubspec.yaml  
**Solution** : Vérifier la section `flutter > assets`

### Erreur "databases not initialized"
**Cause** : Appwrite non initialisé dans main()  
**Solution** : Vérifier `AppwriteService().initialize()` dans main.dart

### Application lente
**Cause** : Trop de données ou animations lourdes  
**Solution** : Activer le mode release `flutter run --release`

## 👨‍💻 Développeur

Développé avec ❤️ par **Khaled**

**Contact** : [Ajouter votre email]

## 🤝 Contribution

Les contributions sont les bienvenues !

1. Fork le projet
2. Créez une branche (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrez une Pull Request

## 📄 Licence

© 2025 Atlas Géographique - Tous droits réservés

Ce projet est à usage éducatif uniquement.

---

## 📋 Changelog

### Version 1.0.0 (27 novembre 2025)
- ✅ Implémentation complète de l'application
- ✅ Intégration Appwrite Cloud
- ✅ 4 écrans fonctionnels + Splash Screen
- ✅ 9 pays avec données complètes
- ✅ Animations et transitions fluides
- ✅ Gestion d'erreurs robuste
- ✅ Documentation complète

---

**Version** : 1.0.0  
**Date** : 27 novembre 2025  
**Framework** : Flutter 3.10.0+  
**Plateformes** : Web (Chrome), Windows Desktop
