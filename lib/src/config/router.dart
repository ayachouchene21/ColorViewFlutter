import 'package:go_router/go_router.dart';
import '../features/auth/presentation/pages/welcome_page.dart';
import '../features/auth/presentation/pages/sign_in_page.dart';
import '../features/auth/presentation/pages/sign_up_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/education/presentation/pages/education_page.dart';
import '../features/colorblindness/presentation/pages/colorblindness_selection_page.dart';
import '../features/color_identification/presentation/pages/color_identification_page.dart';

/// Configuration des routes de l'application avec GoRouter
class AppRouter {
  static const String welcome = '/';
  static const String signIn = '/signin';
  static const String signUp = '/signup';
  static const String colorblindnessSelection = '/colorblindness-selection';
  static const String home = '/home';
  static const String education = '/education';
  static const String colorIdentification = '/color-identification';

  static final router = GoRouter(
    initialLocation: welcome,
    routes: [
      // Route de bienvenue (écran d'accueil)
      GoRoute(
        path: welcome,
        name: 'welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      
      // Route de connexion
      GoRoute(
        path: signIn,
        name: 'signin',
        builder: (context, state) => const SignInPage(),
      ),
      
      // Route d'inscription
      GoRoute(
        path: signUp,
        name: 'signup',
        builder: (context, state) => const SignUpPage(),
      ),
      
      // Route de sélection du type de daltonisme
      GoRoute(
        path: colorblindnessSelection,
        name: 'colorblindness-selection',
        builder: (context, state) => const ColorblindnessSelectionPage(),
      ),
      
      // Route de la page d'accueil
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      
      // Route de la page Éducation
      GoRoute(
        path: education,
        name: 'education',
        builder: (context, state) => const EducationPage(),
      ),
      
      // Route de la page Identification des couleurs
      GoRoute(
        path: colorIdentification,
        name: 'color-identification',
        builder: (context, state) => const ColorIdentificationPage(),
      ),
    ],
    
    // Gestion des erreurs de navigation
    errorBuilder: (context, state) => const WelcomePage(),
  );
}
