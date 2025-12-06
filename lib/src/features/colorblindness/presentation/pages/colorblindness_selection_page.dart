import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

/// Modèle pour un type de daltonisme
class ColorblindnessType {
  final String name;
  final String description;
  final String subtitle;
  final Color color;

  ColorblindnessType({
    required this.name,
    required this.description,
    required this.subtitle,
    required this.color,
  });
}

/// Page de sélection du type de daltonisme
class ColorblindnessSelectionPage extends StatefulWidget {
  const ColorblindnessSelectionPage({super.key});

  @override
  State<ColorblindnessSelectionPage> createState() => _ColorblindnessSelectionPageState();
}

class _ColorblindnessSelectionPageState extends State<ColorblindnessSelectionPage> {
  String? _selectedType;

  final List<ColorblindnessType> _types = [
    ColorblindnessType(
      name: 'Protanopie',
      description: 'Difficulté à percevoir le rouge',
      subtitle: 'Rouge-Vert',
      color: const Color(0xFFFF5252),
    ),
    ColorblindnessType(
      name: 'Deutéranopie',
      description: 'Difficulté à percevoir le vert',
      subtitle: 'Rouge-Vert',
      color: const Color(0xFF4CAF50),
    ),
    ColorblindnessType(
      name: 'Tritanopie',
      description: 'Difficulté à percevoir le bleu',
      subtitle: 'Bleu-Jaune',
      color: const Color(0xFF2196F3),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              
              // Titre
              const Text(
                'Sélectionnez votre type de daltonisme',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 40),
              
              // Liste des types de daltonisme
              Expanded(
                child: ListView.builder(
                  itemCount: _types.length,
                  itemBuilder: (context, index) {
                    final type = _types[index];
                    final isSelected = _selectedType == type.name;
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedType = type.name;
                          });
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? AppColors.secondaryBlue : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Cercle de couleur
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: type.color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              
                              const SizedBox(width: 16),
                              
                              // Informations
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      type.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryDark,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      type.description,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      type.subtitle,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Indicateur de sélection
                              if (isSelected)
                                Icon(
                                  Icons.check_circle,
                                  color: AppColors.secondaryBlue,
                                  size: 32,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Message informatif
              Text(
                'Vous pourrez modifier ce choix dans les paramètres',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 24),
              
              // Bouton Confirmer
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _selectedType == null
                      ? null
                      : () {
                          // Sauvegarder le type sélectionné (à implémenter avec SharedPreferences)
                          // Pour l'instant, on navigue directement vers home
                          context.go('/home');
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primaryDark,
                    disabledBackgroundColor: Colors.white.withOpacity(0.3),
                    disabledForegroundColor: Colors.white.withOpacity(0.5),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Confirmer',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
