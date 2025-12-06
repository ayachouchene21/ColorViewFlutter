# 🚀 Guide de Démarrage Rapide - ColorView

## ⚡ Lancement immédiat

```bash
# Ouvrir un terminal dans le dossier du projet
cd "c:\Users\ayach\OneDrive\Bureau\ColorViewFlutter\flutter_application_1"

# Lancer l'application
flutter run
```

## 📱 Choisir un appareil

Si vous avez plusieurs appareils/émulateurs :

```bash
# Lister les appareils disponibles
flutter devices

# Lancer sur un appareil spécifique
flutter run -d <device-id>

# Exemples :
flutter run -d windows        # Windows
flutter run -d chrome          # Navigateur Chrome
flutter run -d emulator-5554   # Émulateur Android
```

## 🔧 Résolution de problèmes

### Si "No devices found"

**Pour Windows :**
```bash
# L'app est déjà configurée pour Windows
flutter run -d windows
```

**Pour Android :**
```bash
# Démarrer un émulateur Android
flutter emulators
flutter emulators --launch <emulator-name>
```

**Pour Web (Chrome) :**
```bash
flutter run -d chrome
```

### Si erreur de dépendances

```bash
flutter clean
flutter pub get
flutter run
```

## 📖 Navigation dans l'application

1. **Écran d'accueil (/)** 
   - Logo ColorView
   - Bouton "S'inscrire" → Va vers /signup
   - Bouton "Se connecter" → Va vers /signin

2. **Écran d'inscription (/signup)**
   - Formulaire complet
   - Validation automatique
   - Retour avec flèche ←

3. **Écran de connexion (/signin)**
   - Formulaire simplifié
   - Lien "Mot de passe oublié"
   - Retour avec flèche ←

## 🎨 Personnalisation rapide

### Changer les couleurs

Éditez `lib/src/core/theme/app_colors.dart` :

```dart
static const Color primaryDark = Color(0xFF0A2647);  // Votre couleur
```

### Changer les textes

Éditez `lib/src/core/l10n/app_localizations.dart` :

```dart
static const String welcomeTitle = 'Votre texte';
```

### Ajouter un logo personnalisé

1. Ajoutez `logo.png` dans `assets/images/`
2. Éditez `lib/src/core/widgets/app_logo.dart` (instructions dans le fichier)

## 📚 Documentation complète

- **README.md** - Guide complet d'utilisation et installation
- **ARCHITECTURE.md** - Explication de l'architecture et choix techniques
- **PROJECT_SUMMARY.md** - Récapitulatif de ce qui a été créé

## ✨ Hot Reload

Une fois l'app lancée, vous pouvez modifier le code et voir les changements instantanément :

1. Modifiez un fichier
2. Sauvegardez (Ctrl+S)
3. Les changements apparaissent automatiquement !

**Raccourcis utiles :**
- `r` dans le terminal → Hot reload
- `R` dans le terminal → Hot restart
- `q` dans le terminal → Quitter

## 🎯 Prochaines étapes

1. **Lancer l'app** : `flutter run`
2. **Tester la navigation** : Cliquez sur les boutons
3. **Tester les formulaires** : Essayez de vous inscrire/connecter
4. **Lire la doc** : Consultez README.md pour plus de détails

## 💡 Astuces

- Utilisez VS Code ou Android Studio avec l'extension Flutter
- Activez le hot reload pour un développement rapide
- Consultez les logs du terminal pour les erreurs
- Les validations de formulaire sont déjà implémentées

## 🐛 Logs et débogage

Pour voir plus de logs :
```bash
flutter run -v  # Mode verbose
```

Pour déboguer dans VS Code :
1. Ouvrez le projet dans VS Code
2. F5 ou "Run → Start Debugging"
3. Utilisez les points d'arrêt

---

**L'application est prête ! Lancez simplement `flutter run` 🚀**
