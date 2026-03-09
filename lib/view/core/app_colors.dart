import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFFF6B35);
  static const Color primaryDark = Color(0xFFE55A25);
  static const Color secondary = Color(0xFF1565C0);
  static const Color accent = Color(0xFFFFD600);
  static const Color success = Color(0xFF00C853);
  static const Color error = Color(0xFFE53935);

  static const Color background = Color(0xFFFFF8F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color albumBackground = Color(0xFFFFF3E0);

  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFFFFFFFF);

  // Each challenge card gets a gradient based on its index
  static const List<List<Color>> cardGradients = [
    [Color(0xFFFF6B35), Color(0xFFFF8E53)],   // Laranja vibrante
    [Color(0xFF1565C0), Color(0xFF1E88E5)],   // Azul royal
    [Color(0xFF00897B), Color(0xFF26A69A)],   // Verde turquesa
    [Color(0xFF8E24AA), Color(0xFFAB47BC)],   // Roxo cultural
    [Color(0xFFFF7043), Color(0xFFFF8A65)],   // Coral tropical
  ];

  // Border/accent color for each sticker slot
  static const List<Color> stickerAccents = [
    Color(0xFFFF6B35),
    Color(0xFF1565C0),
    Color(0xFF00897B),
    Color(0xFF8E24AA),
    Color(0xFFFF7043),
  ];

  static Color cardGradientStart(int index) =>
      cardGradients[index % cardGradients.length][0];

  static Color cardGradientEnd(int index) =>
      cardGradients[index % cardGradients.length][1];

  static Color stickerAccent(int index) =>
      stickerAccents[index % stickerAccents.length];
}
