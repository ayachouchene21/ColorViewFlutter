# Guide d'Architecture - ColorView

## Vue d'ensemble de l'architecture

Ce document explique les choix d'architecture et la logique derrière la structure du projet ColorView.

## Architecture Feature-Based

### Pourquoi Feature-Based ?

L'architecture feature-based organise le code par fonctionnalités métier plutôt que par types techniques. Chaque feature est autonome et contient tout ce dont elle a besoin.

**Avantages :**
- ✅ Facilite le travail en équipe (chaque développeur peut travailler sur une feature)
- ✅ Améliore la maintenabilité (code lié regroupé ensemble)
- ✅ Simplifie les tests (chaque feature peut être testée indépendamment)
- ✅ Permet une scalabilité (ajout/suppression de features sans impact sur les autres)

### Structure d'une Feature

```
features/
└── auth/                      # Feature d'authentification
    ├── data/                  # Couche de données (à implémenter)
    │   ├── datasources/       # Sources de données (API, local DB)
    │   ├── models/            # Modèles de données
    │   └── repositories/      # Implémentation des repositories
    ├── domain/                # Couche métier (à implémenter)
    │   ├── entities/          # Entités métier
    │   ├── repositories/      # Interfaces des repositories
    │   └── usecases/          # Cas d'utilisation
    └── presentation/          # Couche de présentation
        ├── bloc/              # BLoC pour la gestion d'état
        ├── pages/             # Écrans
        └── widgets/           # Widgets spécifiques
```

## BLoC Pattern pour la gestion d'état

### Pourquoi BLoC ?

Le **Business Logic Component (BLoC)** pattern sépare la logique métier de l'interface utilisateur.

**Avantages :**
- ✅ Séparation claire entre UI et logique métier
- ✅ Testabilité excellente (la logique peut être testée sans UI)
- ✅ Réutilisabilité du code
- ✅ Gestion d'état prévisible via des streams
- ✅ Recommandé par Google pour Flutter

### Structure BLoC

```dart
// Event : Actions utilisateur
abstract class AuthEvent extends Equatable {}

class SignInRequested extends AuthEvent {
  final String email;
  final String password;
  // ...
}

// State : États de l'application
abstract class AuthState extends Equatable {}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {}
class AuthFailure extends AuthState {
  final String error;
  // ...
}

// BLoC : Gestion de la logique
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SignInRequested>(_onSignInRequested);
  }
  
  Future<void> _onSignInRequested(
    SignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      // Logique d'authentification
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }
}
```

## Organisation du code Core

Le dossier `core/` contient tous les éléments partagés entre les features.

### Structure Core

```
core/
├── constants/          # Constantes globales
│   └── routes.dart     # Routes de l'application
├── l10n/              # Localisation/Traductions
│   └── app_localizations.dart
├── theme/             # Thème et styles
│   ├── app_colors.dart
│   ├── app_text_styles.dart
│   └── app_theme.dart
└── widgets/           # Widgets réutilisables
    ├── app_logo.dart
    ├── custom_text_field.dart
    ├── primary_button.dart
    └── secondary_button.dart
```

### Principe de réutilisabilité

Tout widget utilisé dans **2+ features** doit être dans `core/widgets/`.
Tout widget spécifique à **1 feature** reste dans `features/[feature]/presentation/widgets/`.

## Navigation avec GoRouter

### Pourquoi GoRouter ?

GoRouter est la solution de navigation déclarative recommandée pour Flutter.

**Avantages :**
- ✅ Navigation déclarative (plus moderne que Navigator 1.0)
- ✅ Deep linking natif
- ✅ Routes nommées et paramétrées
- ✅ Guards pour la protection de routes
- ✅ Navigation imbriquée (nested routing)
- ✅ Maintenu par l'équipe Flutter

### Configuration Router

```dart
// config/router.dart
final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: '/signin',
      builder: (context, state) => const SignInPage(),
    ),
  ],
);
```

## Thème et Design System

### Centralisation du thème

Tout le thème est centralisé dans `core/theme/` pour garantir la cohérence.

**Structure :**
1. **app_colors.dart** : Toutes les couleurs
2. **app_text_styles.dart** : Tous les styles de texte
3. **app_theme.dart** : Configuration ThemeData

**Avantages :**
- ✅ Cohérence visuelle garantie
- ✅ Changement global facile (une modification = toute l'app)
- ✅ Maintenance simplifiée
- ✅ Support du mode sombre facilité (futur)

### Exemple d'utilisation

```dart
// ❌ Mauvais
Text(
  'Hello',
  style: TextStyle(fontSize: 16, color: Color(0xFF0A2647)),
)

// ✅ Bon
Text(
  'Hello',
  style: AppTextStyles.bodyLarge,
)
```

## Localisation (i18n)

### Approche actuelle

Actuellement, l'application utilise une classe statique `AppLocalizations` pour les traductions.

**Avantages :**
- ✅ Simple à mettre en place
- ✅ Pas de génération de code
- ✅ Adapté pour une seule langue

**Pour ajouter plusieurs langues :**
1. Utiliser le package `intl` avec génération de code
2. Créer des fichiers `.arb` par langue
3. Utiliser `flutter gen-l10n` pour générer les classes

## Gestion des dépendances

### Injection de dépendances (futur)

Pour une architecture complète, utiliser **GetIt** ou **Provider** pour l'injection de dépendances.

```dart
// Exemple avec GetIt
final getIt = GetIt.instance;

void setupDependencies() {
  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(api: getIt()),
  );
  
  // BLoCs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(authRepository: getIt()),
  );
}
```

## Bonnes pratiques

### 1. Naming Conventions

```dart
// Fichiers : snake_case
welcome_page.dart
auth_bloc.dart

// Classes : PascalCase
class WelcomePage extends StatelessWidget {}
class AuthBloc extends Bloc {}

// Variables et fonctions : camelCase
final userEmail = '';
void handleSignIn() {}

// Constantes : lowerCamelCase ou SCREAMING_SNAKE_CASE
const primaryColor = Color(0xFF0A2647);
const API_BASE_URL = 'https://api.example.com';
```

### 2. Organisation des imports

```dart
// 1. Packages Dart
import 'dart:async';

// 2. Packages Flutter
import 'package:flutter/material.dart';

// 3. Packages tiers
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// 4. Imports relatifs (application)
import '../../../../core/widgets/app_logo.dart';
import '../bloc/auth_bloc.dart';
```

### 3. Widgets Stateless vs Stateful

**Règle :** Préférer `StatelessWidget` quand c'est possible.

```dart
// ✅ Bon : Pas d'état local nécessaire
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(...);
  }
}

// ✅ Bon : État local nécessaire (formulaire)
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  
  @override
  State<SignInPage> createState() => _SignInPageState();
}
```

### 4. Utilisation du context

```dart
// ❌ Mauvais : Context utilisé après async
void handleSignIn() async {
  await Future.delayed(Duration(seconds: 1));
  Navigator.pop(context); // Context peut être invalide
}

// ✅ Bon : Vérifier mounted
void handleSignIn() async {
  await Future.delayed(Duration(seconds: 1));
  if (mounted) {
    Navigator.pop(context);
  }
}

// ✅ Meilleur : Extraire le navigator avant async
void handleSignIn() async {
  final navigator = Navigator.of(context);
  await Future.delayed(Duration(seconds: 1));
  navigator.pop();
}
```

## Évolution future de l'architecture

### Phase 1 (Actuel)
- ✅ Structure de base
- ✅ Thème et styles
- ✅ Navigation
- ✅ Écrans de base

### Phase 2 (Court terme)
- [ ] Implémenter BLoC pour auth
- [ ] Ajouter couche data/domain
- [ ] Tests unitaires et widgets
- [ ] Gestion d'erreurs complète

### Phase 3 (Moyen terme)
- [ ] API réelle / Firebase
- [ ] Stockage local (Hive/SQLite)
- [ ] Injection de dépendances
- [ ] Cache et offline mode

### Phase 4 (Long terme)
- [ ] Animations avancées
- [ ] Mode sombre
- [ ] Multi-langue complet
- [ ] Analytics et monitoring

## Ressources

### Documentation Flutter
- [Architecture officielle Flutter](https://docs.flutter.dev/development/data-and-backend/state-mgmt/options)
- [BLoC Library](https://bloclibrary.dev/)
- [GoRouter](https://pub.dev/packages/go_router)

### Patterns et bonnes pratiques
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)
- [Flutter Style Guide](https://dart.dev/guides/language/effective-dart/style)

---

**Note :** Cette architecture est évolutive. Elle est conçue pour commencer simple et s'enrichir au fur et à mesure des besoins.
