// Test de l'écran d'accueil ColorView
// 
// Ce test vérifie que l'écran d'accueil affiche correctement
// le logo, le titre et les boutons de navigation.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/src/features/auth/presentation/pages/welcome_page.dart';
import 'package:flutter_application_1/src/core/widgets/app_logo.dart';
import 'package:flutter_application_1/src/core/l10n/app_localizations.dart';

void main() {
  group('WelcomePage Tests', () {
    testWidgets('WelcomePage affiche le logo', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: WelcomePage(),
        ),
      );

      expect(find.byType(AppLogo), findsOneWidget);
    });

    testWidgets('WelcomePage affiche le titre', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: WelcomePage(),
        ),
      );

      expect(find.text(AppLocalizations.welcomeTitle), findsOneWidget);
    });

    testWidgets('WelcomePage affiche les boutons', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: WelcomePage(),
        ),
      );

      expect(find.text(AppLocalizations.signUpButton), findsOneWidget);
      expect(find.text(AppLocalizations.signInButton), findsOneWidget);
    });
  });
}
