import '../../core/utils/text_normalize.dart';

/// Un aliment de la base, tel que decrit dans le document.
class Food {
  final String id;
  final String nameFr;
  final String nameAr;
  final List<String> synonymsFr;
  final List<String> synonymsAr;
  final String categoryId;

  /// essential | daily | weekly | occasional | forbidden | caution | unknown
  final String status;

  /// allowed | forbidden | caution | unknown
  final String authorization;

  final String descriptionFr;
  final String descriptionAr;
  final String recommendationFr;
  final String recommendationAr;
  final List<String> alternativeIds;
  final String image;
  final String source;
  final String confidence;
  final bool medicalWarning;
  final String updatedAt;

  /// Liste de tokens normalises pre-calcules pour la recherche.
  final List<String> searchTokens;

  Food({
    required this.id,
    required this.nameFr,
    required this.nameAr,
    required this.synonymsFr,
    required this.synonymsAr,
    required this.categoryId,
    required this.status,
    required this.authorization,
    required this.descriptionFr,
    required this.descriptionAr,
    required this.recommendationFr,
    required this.recommendationAr,
    required this.alternativeIds,
    required this.image,
    required this.source,
    required this.confidence,
    required this.medicalWarning,
    required this.updatedAt,
  }) : searchTokens = _buildTokens(
          id,
          nameFr,
          nameAr,
          synonymsFr,
          synonymsAr,
        );

  factory Food.fromJson(Map<String, dynamic> json) {
    List<String> list(String key) =>
        (json[key] as List<dynamic>? ?? const []).map((e) => e.toString()).toList();

    return Food(
      id: json['id'] as String,
      nameFr: json['nom_fr'] as String,
      nameAr: json['nom_ar'] as String,
      synonymsFr: list('synonymes_fr'),
      synonymsAr: list('synonymes_ar'),
      categoryId: json['categorie'] as String,
      status: json['statut'] as String? ?? 'unknown',
      authorization: json['autorisation_document'] as String? ?? 'unknown',
      descriptionFr: json['description_fr'] as String? ?? '',
      descriptionAr: json['description_ar'] as String? ?? '',
      recommendationFr: json['recommandation_fr'] as String? ?? '',
      recommendationAr: json['recommandation_ar'] as String? ?? '',
      alternativeIds: list('alternatives_ids'),
      image: json['image'] as String? ?? '',
      source: json['source'] as String? ?? '',
      confidence: json['niveau_confiance'] as String? ?? 'document',
      medicalWarning: json['medical_warning'] as bool? ?? false,
      updatedAt: json['date_mise_a_jour'] as String? ?? '',
    );
  }

  static List<String> _buildTokens(
    String id,
    String fr,
    String ar,
    List<String> synFr,
    List<String> synAr,
  ) {
    final raw = <String>[id.replaceAll('_', ' '), fr, ar, ...synFr, ...synAr];
    return raw.map(normalizeText).where((e) => e.isNotEmpty).toList();
  }

  String name(String lang) => lang == 'ar' ? nameAr : nameFr;
  String description(String lang) => lang == 'ar' ? descriptionAr : descriptionFr;
  String recommendation(String lang) =>
      lang == 'ar' ? recommendationAr : recommendationFr;
}
