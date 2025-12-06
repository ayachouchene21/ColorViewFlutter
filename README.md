# ColorView - Application Flutter

Application mobile développée avec Flutter pour la visualisation et gestion des couleurs.

## 📱 Aperçu

ColorView est une application mobile moderne avec une interface élégante en bleu marine. L'application comprend :
- Un écran d'accueil avec logo personnalisé
- Un système d'authentification (inscription et connexion)
- Une architecture propre et maintenable

## 🎨 Design

### Couleurs
- **Couleur principale** : `#0A2647` (Bleu marine foncé)
- **Couleur secondaire** : `#2E5C8A` (Bleu moyen)
- **Couleur de bordure** : `#4A7BA7` (Bleu clair)
- **Texte** : `#FFFFFF` (Blanc)

### Interface
L'interface respecte les maquettes fournies avec :
- Logo personnalisé (icône œil dans un carré arrondi)
- Boutons avec coins arrondis (12px)
- Espacement et marges cohérents
- Design responsive

## 🏗️ Architecture

L'application suit une **architecture Feature-based avec BLoC** pour la gestion d'état :

```
lib/
├── main.dart                          # Point d'entrée de l'application
├── src/
    ├── config/                        # Configuration globale
    │   └── router.dart                # Configuration des routes (GoRouter)
    ├── core/                          # Éléments partagés
    │   ├── constants/                 # Constantes
    │   │   └── routes.dart            # Constantes de routes
    │   ├── l10n/                      # Localisation
    │   │   └── app_localizations.dart # Traductions françaises
    │   ├── theme/                     # Thème
    │   │   ├── app_colors.dart        # Couleurs de l'app
    │   │   ├── app_text_styles.dart   # Styles de texte
    │   │   └── app_theme.dart         # Configuration du thème
    │   └── widgets/                   # Widgets réutilisables
    │       ├── app_logo.dart          # Logo de l'application
    │       ├── custom_text_field.dart # Champ de texte personnalisé
    │       ├── primary_button.dart    # Bouton primaire
    │       └── secondary_button.dart  # Bouton secondaire
    └── features/                      # Fonctionnalités
        └── auth/                      # Fonctionnalité d'authentification
            └── presentation/          # Couche de présentation
                ├── bloc/              # BLoC (à implémenter)
                ├── pages/             # Pages/Écrans
                │   ├── welcome_page.dart    # Écran d'accueil
                │   ├── sign_in_page.dart    # Écran de connexion
                │   └── sign_up_page.dart    # Écran d'inscription
                └── widgets/           # Widgets spécifiques à l'auth
```

### Choix d'architecture

**Feature-based + BLoC** a été choisi pour :
1. **Séparation claire des responsabilités** : Chaque fonctionnalité est isolée
2. **Scalabilité** : Facile d'ajouter de nouvelles fonctionnalités
3. **Testabilité** : Architecture facilitant les tests unitaires
4. **Gestion d'état robuste** : BLoC pattern pour une gestion d'état prévisible
5. **Maintenabilité** : Code organisé et facile à maintenir

## 📦 Dépendances

Les principales dépendances utilisées :

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: any
  
  # State Management
  flutter_bloc: ^8.1.6
  equatable: ^2.0.5
  
  # Navigation
  go_router: ^14.6.2
  
  cupertino_icons: ^1.0.8
```

## 🚀 Installation et Lancement

### Prérequis
- Flutter SDK (>=3.10.3)
- Dart SDK
- Android Studio / Xcode (pour émulateurs)
- VS Code ou Android Studio avec extensions Flutter

### Étapes d'installation

1. **Cloner le projet** (si applicable)
   ```bash
   git clone <url-du-repo>
   cd flutter_application_1
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Vérifier l'installation Flutter**
   ```bash
   flutter doctor
   ```

4. **Lancer l'application**
   ```bash
   # Sur un émulateur/appareil connecté
   flutter run
   
   # En mode release
   flutter run --release
   
   # Sur un appareil spécifique
   flutter devices
   flutter run -d <device-id>
   ```

### Commandes utiles

```bash
# Nettoyer le build
flutter clean

# Obtenir les dépendances
flutter pub get

# Analyser le code
flutter analyze

# Formater le code
dart format lib/

# Exécuter les tests
flutter test

# Générer l'APK (Android)
flutter build apk --release

# Générer l'IPA (iOS)
flutter build ios --release
```

## 🎯 Assets

### Images
Placez vos images dans `assets/images/` et déclarez-les dans `pubspec.yaml` :

```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
```

### Logo
Le logo actuel utilise l'icône Material `remove_red_eye_outlined`. Pour utiliser un logo personnalisé :

1. Ajoutez votre logo dans `assets/images/logo.png`
2. Modifiez `lib/src/core/widgets/app_logo.dart` pour utiliser `Image.asset()`

```dart
// Remplacer l'icône par :
Image.asset(
  'assets/images/logo.png',
  width: size * 0.5,
  height: size * 0.5,
)
```

## 🌐 Localisation

L'application est configurée en **français (FR)** par défaut.

Les traductions se trouvent dans : `lib/src/core/l10n/app_localizations.dart`

Pour ajouter d'autres langues :
1. Utiliser le package `flutter_localizations`
2. Créer des fichiers de traduction supplémentaires
3. Configurer les locales dans `main.dart`

## 🧪 Tests

Structure des tests (à compléter) :

```
test/
├── unit/                    # Tests unitaires
│   ├── core/
│   └── features/
├── widget/                  # Tests de widgets
│   └── auth/
└── integration/             # Tests d'intégration
```

### Exemple de test de widget

```dart
// test/widget/auth/welcome_page_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/features/auth/presentation/pages/welcome_page.dart';

void main() {
  testWidgets('WelcomePage displays logo and buttons', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: WelcomePage(),
      ),
    );

    // Vérifie la présence du logo
    expect(find.byType(AppLogo), findsOneWidget);
    
    // Vérifie la présence des boutons
    expect(find.text("S'inscrire"), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });
}
```

## 🔀 Navigation

La navigation utilise **GoRouter** pour une gestion déclarative des routes.

### Routes disponibles

| Route | Nom | Description |
|-------|-----|-------------|
| `/` | welcome | Écran d'accueil |
| `/signin` | signin | Écran de connexion |
| `/signup` | signup | Écran d'inscription |

### Utilisation

```dart
// Navigation vers une route
context.go('/signin');

// Navigation avec nom
context.goNamed('signin');

// Retour arrière
context.pop();

// Remplacement de route
context.pushReplacement('/home');
```

## 🎨 Personnalisation du thème

Le thème est centralisé dans `lib/src/core/theme/app_theme.dart`.

Pour modifier les couleurs :
1. Éditez `lib/src/core/theme/app_colors.dart`
2. Les changements seront appliqués automatiquement dans toute l'app

Pour modifier les styles de texte :
1. Éditez `lib/src/core/theme/app_text_styles.dart`

## 📱 Responsive Design

L'application est responsive et s'adapte aux différentes tailles d'écran :
- Utilisation de `MediaQuery` pour les dimensions
- Widgets flexibles (`Flexible`, `Expanded`)
- Marges et espacements relatifs

## ♿ Accessibilité

Fonctionnalités d'accessibilité intégrées :
- Labels sémantiques pour les icônes
- Contrastes de couleurs respectés (WCAG AA)
- Taille minimale de texte : 12px
- Taille minimale des boutons : 44x44 (iOS) / 48x48 (Android)
- Support du mode sombre (à implémenter)

## 📋 Prochaines étapes

Pour étendre l'application :

1. **Implémenter BLoC pour l'authentification**
   - Créer AuthBloc, AuthEvent, AuthState
   - Gérer les états de chargement, succès, erreur

2. **Ajouter la couche de données**
   - Créer des repositories
   - Implémenter des services API
   - Gérer le stockage local (SharedPreferences, SQLite)

3. **Écrans supplémentaires**
   - Écran principal (home)
   - Profil utilisateur
   - Paramètres
   - Récupération de mot de passe

4. **Fonctionnalités**
   - Authentification réelle (Firebase, API REST)
   - Gestion des erreurs réseau
   - Cache et offline mode
   - Animations et transitions

## 🐛 Débogage

### Problèmes courants

**Erreur : "Pub get failed"**
```bash
flutter clean
flutter pub get
```

**Erreur : "No devices found"**
```bash
# Android
flutter emulators
flutter emulators --launch <emulator-id>

# iOS
open -a Simulator
```

**Erreur de build**
```bash
flutter clean
rm -rf build/
flutter pub get
flutter run
```

## 📄 Licence

Ce projet est un projet de démonstration.

## 👥 Contribution

Pour contribuer :
1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📞 Support

Pour toute question ou problème :
- Créer une issue sur le repository
- Consulter la documentation Flutter : https://flutter.dev/docs

---

**Version** : 1.0.0+1  
**Dernière mise à jour** : Décembre 2025
