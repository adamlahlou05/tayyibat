import 'package:flutter/material.dart';

/// Apparence d'un statut alimentaire : couleurs, icone et libelles bilingues.
class StatusStyle {
  final Color fg;
  final Color bg;
  final IconData icon;
  final String labelFr;
  final String labelAr;

  const StatusStyle({
    required this.fg,
    required this.bg,
    required this.icon,
    required this.labelFr,
    required this.labelAr,
  });

  String label(String lang) => lang == 'ar' ? labelAr : labelFr;
}

/// Retourne le style d'un statut en tenant compte du mode clair/sombre.
StatusStyle statusStyle(String status, Brightness brightness) {
  final dark = brightness == Brightness.dark;

  Color fg, bg;
  IconData icon;
  String fr, ar;

  switch (status) {
    case 'essential':
      fg = const Color(0xFF16432F);
      bg = const Color(0xFFDCEBE2);
      icon = Icons.star_rounded;
      fr = 'Essentiel';
      ar = 'أساسي';
      break;
    case 'daily':
      fg = const Color(0xFF1E5C42);
      bg = const Color(0xFFE8F1EC);
      icon = Icons.wb_sunny_rounded;
      fr = 'Quotidien';
      ar = 'يومي';
      break;
    case 'weekly':
      fg = const Color(0xFF3B6D11);
      bg = const Color(0xFFEAF3DE);
      icon = Icons.event_repeat_rounded;
      fr = 'Hebdomadaire';
      ar = 'أسبوعي';
      break;
    case 'occasional':
      fg = const Color(0xFF8A6314);
      bg = const Color(0xFFFBF1D9);
      icon = Icons.schedule_rounded;
      fr = 'Occasionnel';
      ar = 'أحياناً';
      break;
    case 'forbidden':
      fg = const Color(0xFF8E2A20);
      bg = const Color(0xFFF7E4E1);
      icon = Icons.do_not_disturb_on_rounded;
      fr = 'Interdit';
      ar = 'ممنوع';
      break;
    case 'caution':
      fg = const Color(0xFFA8530A);
      bg = const Color(0xFFFBE6D4);
      icon = Icons.warning_amber_rounded;
      fr = 'À vérifier';
      ar = 'يحتاج تحقق';
      break;
    default: // unknown
      fg = const Color(0xFF4B524D);
      bg = const Color(0xFFECEEEC);
      icon = Icons.help_outline_rounded;
      fr = 'Non renseigné';
      ar = 'غير مذكور';
  }

  if (dark) {
    // En mode sombre : fond translucide colore + texte eclairci.
    bg = Color.alphaBlend(fg.withOpacity(0.28), const Color(0xFF18211C));
    fg = Color.lerp(fg, Colors.white, 0.55)!;
  }

  return StatusStyle(fg: fg, bg: bg, icon: icon, labelFr: fr, labelAr: ar);
}
