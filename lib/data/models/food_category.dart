/// Une categorie d'aliments (ex: fruits autorises, viandes...).
class FoodCategory {
  final String id;
  final String nameFr;
  final String nameAr;

  /// Cle d'icone (mappee vers une IconData dans core/utils/category_icon.dart).
  final String icon;

  /// "allowed" | "forbidden" | "caution" : pilote la couleur d'accent.
  final String group;

  const FoodCategory({
    required this.id,
    required this.nameFr,
    required this.nameAr,
    required this.icon,
    required this.group,
  });

  factory FoodCategory.fromJson(Map<String, dynamic> json) {
    return FoodCategory(
      id: json['id'] as String,
      nameFr: json['nom_fr'] as String,
      nameAr: json['nom_ar'] as String,
      icon: json['icon'] as String? ?? 'restaurant',
      group: json['group'] as String? ?? 'allowed',
    );
  }

  /// Nom dans la langue demandee ('fr' ou 'ar').
  String name(String lang) => lang == 'ar' ? nameAr : nameFr;
}
