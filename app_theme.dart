// ============================================================
// 📄 theme/app_theme.dart — THÈME (couleurs et styles globaux)
// ============================================================
// On centralise ici l'apparence : si on change la couleur ici,
// toute l'application change. (Exigence : "thèmes de styles")
// ============================================================

import 'package:flutter/material.dart';

class AppTheme {
  // Couleur principale de la boutique (rose cadeau 🎀)
  static const Color primary = Color.fromARGB(255, 188, 20, 82);

  // ThemeData = ensemble des styles de l'application.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      // fromSeed génère automatiquement toute une palette depuis 1 couleur.
      colorScheme: ColorScheme.fromSeed(seedColor: primary),
      scaffoldBackgroundColor: const Color(0xFFFFF5F8), // fond des écrans
      // Style de toutes les AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white, // couleur du texte et des icônes
        centerTitle: true,
      ),
      // Style de tous les ElevatedButton
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // Styles de texte réutilisables partout (TextStyle)
  static const TextStyle title = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle price = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: primary,
  );
}
