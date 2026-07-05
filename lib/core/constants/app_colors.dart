import 'package:flutter/material.dart';

class AppColors {
  // Global UI Colors
  static const Color creamBackground = Color(0xFFFFFDF9);
  static const Color charcoalBorder = Color(0xFF1E1B18);
  static const Color white = Color(0xFFFFFFFF);
  static const Color greyCard = Color(0xFFEBEAE6);
  static const Color darkGrey = Color(0xFF6E6B64);

  // Topic Specific Colors
  static const Color biology = Color(0xFF4ECCA3);
  static const Color biologyShadow = Color(0xFF2B7A78);

  static const Color mythology = Color(0xFFA855F7);
  static const Color mythologyShadow = Color(0xFF581C87);

  static const Color science = Color(0xFFFF7849);
  static const Color scienceShadow = Color(0xFFC83700);

  static const Color fiction = Color(0xFFFF49DB);
  static const Color fictionShadow = Color(0xFF9E1A7A);

  static const Color space = Color(0xFF3B82F6);
  static const Color spaceShadow = Color(0xFF1D4ED8);

  static const Color mathematics = Color(0xFFFFC82C);
  static const Color mathematicsShadow = Color(0xFFD99B00);

  // Helper mapping to easily fetch colors dynamically
  static Color getTopicColor(String topicId) {
    switch (topicId.toLowerCase()) {
      case 'biology':
        return biology;
      case 'mythology':
        return mythology;
      case 'science':
        return science;
      case 'fiction':
        return fiction;
      case 'space':
        return space;
      case 'mathematics':
        return mathematics;
      default:
        return creamBackground;
    }
  }

  static Color getTopicShadow(String topicId) {
    switch (topicId.toLowerCase()) {
      case 'biology':
        return biologyShadow;
      case 'mythology':
        return mythologyShadow;
      case 'science':
        return scienceShadow;
      case 'fiction':
        return fictionShadow;
      case 'space':
        return spaceShadow;
      case 'mathematics':
        return mathematicsShadow;
      default:
        return charcoalBorder;
    }
  }
}
