import 'package:flutter/material.dart';

/// Couleurs de l'application ColorView
/// Extraites de l'interface fournie
class AppColors {
  // Couleur principale - Bleu marine foncé (background)
  static const Color primaryDark = Color(0xFF0A2647);
  
  // Couleur secondaire - Bleu moyen (pour les boutons et accents)
  static const Color secondaryBlue = Color(0xFF2E5C8A);
  
  // Couleur pour les bordures et contours
  static const Color borderColor = Color(0xFF4A7BA7);
  
  // Couleurs de texte
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textLight = Color(0xFFF5F5F5);
  
  // Couleurs pour les boutons
  static const Color buttonPrimary = Color(0xFFFFFFFF);
  static const Color buttonSecondary = Colors.transparent;
  static const Color buttonTextPrimary = Color(0xFF0A2647);
  static const Color buttonTextSecondary = Color(0xFFFFFFFF);
  
  // Couleur de l'icône/logo
  static const Color iconColor = Color(0xFFFFFFFF);
  
  // Couleurs de fond
  static const Color background = primaryDark;
  static const Color surface = Color(0xFF1A3A5F);
  
  // Couleurs d'état
  static const Color error = Color(0xFFCF6679);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  
  // Opacités
  static const double opacity80 = 0.8;
  static const double opacity60 = 0.6;
  static const double opacity40 = 0.4;
}
