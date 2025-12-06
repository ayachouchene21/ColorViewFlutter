import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

/// Page d'accueil principale après connexion/inscription
/// Affiche les 4 fonctionnalités principales de ColorView
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                
                // Logo en haut
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.secondaryBlue,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.remove_red_eye_outlined,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Titre ColorView
                const Text(
                  'ColorView',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),
                
                // Sous-titre "Bienvenue"
                const Text(
                  'Bienvenue',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 16),
                
                // Description "Choisissez une fonctionnalité"
                Text(
                  'Choisissez une fonctionnalité',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 40),
                
                // Grille des fonctionnalités (2x2)
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85,
                  children: [
                    // Carte 1: Caméra correction
                    _buildFeatureCard(
                      context: context,
                      icon: Icons.camera_alt_outlined,
                      title: 'Caméra correction',
                      description: 'Visualisez les vraies couleurs instantanément',
                      onTap: () {
                        // TODO: Navigation vers caméra correction
                      },
                    ),
                    
                    // Carte 2: Identifier les couleurs
                    _buildFeatureCard(
                      context: context,
                      icon: Icons.remove_red_eye_outlined,
                      title: 'Identifier les couleurs',
                      description: 'Comparaison vision normale vs daltonisme',
                      onTap: () {
                        context.go('/color-identification');
                      },
                    ),
                    
                    // Carte 3: Progression
                    _buildFeatureCard(
                      context: context,
                      icon: Icons.credit_card_outlined,
                      title: 'Progression',
                      description: 'Suivez vos statistiques et votre évolution',
                      onTap: () {
                        // TODO: Navigation vers progression
                      },
                    ),
                    
                    // Carte 4: Éducation
                    _buildFeatureCard(
                      context: context,
                      icon: Icons.info_outline,
                      title: 'Éducation',
                      description: 'Exercez-vous avec des quiz interactifs',
                      onTap: () {
                        context.go('/education');
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Construit une carte de fonctionnalité
  Widget _buildFeatureCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.secondaryBlue.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.secondaryBlue.withOpacity(0.5),
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône dans un conteneur
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.secondaryBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 32,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Titre
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 8),
            
            // Description
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
