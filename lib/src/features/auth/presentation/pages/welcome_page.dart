import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/secondary_button.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Écran d'accueil (Welcome) de l'application ColorView
/// Affiche le logo et les boutons S'inscrire / Se connecter
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),
              
              // Logo ColorView
              const Center(
                child: AppLogo(
                  size: 120,
                  showText: false,
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Titre de bienvenue
              Text(
                AppLocalizations.welcomeTitle,
                style: AppTextStyles.welcomeTitle,
                textAlign: TextAlign.center,
              ),
              
              const Spacer(flex: 2),
              
              // Bouton S'inscrire (primaire)
              PrimaryButton(
                text: AppLocalizations.signUpButton,
                onPressed: () {
                  // Navigation vers la page d'inscription
                  context.go('/signup');
                },
              ),
              
              const SizedBox(height: 16),
              
              // Bouton Se connecter (secondaire)
              SecondaryButton(
                text: AppLocalizations.signInButton,
                onPressed: () {
                  // Navigation vers la page de connexion
                  context.go('/signin');
                },
              ),
              
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
