import 'package:flutter/material.dart';

import '../core/theme/status_style.dart';
import '../core/utils/category_icon.dart';
import '../data/models/food.dart';
import '../data/models/food_category.dart';

/// Passe a `true` quand tu auras ajoute de vraies photos dans
/// assets/images/foods/ et declare ce dossier dans pubspec.yaml.
/// (Voir le README, section "Ajouter / remplacer une image".)
const bool kUseRealPhotos = false;

/// Vignette d'un aliment.
///
/// V1 : affiche une icone generee a partir de la categorie, teintee selon
/// le statut. Sert aussi d'image par defaut si une photo manque.
class FoodImage extends StatelessWidget {
  final Food food;
  final FoodCategory? category;
  final double size;

  const FoodImage({
    super.key,
    required this.food,
    this.category,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    final st = statusStyle(food.status, Theme.of(context).brightness);
    final radius = BorderRadius.circular(size * 0.28);
    final icon = category != null
        ? categoryIconData(category!.icon)
        : Icons.restaurant;

    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: st.bg, borderRadius: radius),
      alignment: Alignment.center,
      child: Icon(icon, color: st.fg, size: size * 0.5),
    );

    if (!kUseRealPhotos || food.image.isEmpty) {
      return fallback;
    }

    return ClipRRect(
      borderRadius: radius,
      child: Image.asset(
        'assets/images/foods/${food.image}',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback,
      ),
    );
  }
}
