import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../l10n/app_localizations.dart';

/// Widget pour afficher le logo ColorView avec l'icône œil
class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const AppLogo({
    super.key,
    this.size = 120,
    this.showText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Conteneur avec bordure arrondie et icône œil
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.secondaryBlue,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.borderColor,
              width: 3,
            ),
          ),
          child: Center(
            child: Icon(
              Icons.remove_red_eye_outlined,
              size: size * 0.5,
              color: AppColors.iconColor,
              semanticLabel: AppLocalizations.logoSemanticLabel,
            ),
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 16),
          Text(
            AppLocalizations.appName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
            ),
          ),
        ],
      ],
    );
  }
}
