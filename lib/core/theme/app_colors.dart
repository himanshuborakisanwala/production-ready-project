import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand
  static const Color primary = Color(0xFF6750A4);
  static const Color primaryLight = Color(0xFF9A82DB);
  static const Color primaryDark = Color(0xFF3F2971);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFFFFBFE);
  static const Color backgroundDark = Color(0xFF1C1B1F);
  static const Color surface = Color(0xFFF7F2FA);
  static const Color surfaceDark = Color(0xFF2B2930);

  // Text
  static const Color textPrimary = Color(0xFF1E293C);
  static const Color textSecondary = Color(0xFF49454F);
  static const Color textHint = Color(0xFF79747E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textPrimaryDark = Color(0xFFE6E1E5);
  static const Color textSecondaryDark = Color(0xFFCAC4D0);

  // Status
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color error = Color(0xFFB3261E);
  static const Color errorLight = Color(0xFFFCE4EC);
  static const Color warning = Color(0xFFFF8F00);
  static const Color warningLight = Color(0xFFFFF8E1);
  static const Color info = Color(0xFF1565C0);
  static const Color infoLight = Color(0xFFE3F2FD);

  // Borders & Dividers
  static const Color border = Color(0xFFCAC4D0);
  static const Color divider = Color(0xFFE7E0EC);

  // Rating
  static const Color star = Color(0xFFFFA000);

  // Stock
  static const Color inStock = Color(0xFF2E7D32);
  static const Color outOfStock = Color(0xFFB3261E);
}
