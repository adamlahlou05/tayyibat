import 'dart:convert';

import 'package:flutter/services.dart';

import '../../core/utils/text_normalize.dart';
import '../models/food.dart';
import '../models/food_category.dart';

/// Charge et expose la base alimentaire locale (JSON embarque).
class FoodRepository {
  final List<Food> foods;
  final List<FoodCategory> categories;
  final Map<String, Food> _byId;
  final Map<String, FoodCategory> _catById;

  FoodRepository._(this.foods, this.categories)
      : _byId = {for (final f in foods) f.id: f},
        _catById = {for (final c in categories) c.id: c};

  static Future<FoodRepository> load() async {
    final foodsRaw = await rootBundle.loadString('assets/data/foods.json');
    final catsRaw = await rootBundle.loadString('assets/data/categories.json');

    final foods = (json.decode(foodsRaw) as List)
        .map((e) => Food.fromJson(e as Map<String, dynamic>))
        .toList();
    final cats = (json.decode(catsRaw) as List)
        .map((e) => FoodCategory.fromJson(e as Map<String, dynamic>))
        .toList();

    return FoodRepository._(foods, cats);
  }

  Food? byId(String id) => _byId[id];
  FoodCategory? categoryById(String id) => _catById[id];

  List<Food> byCategory(String categoryId) =>
      foods.where((f) => f.categoryId == categoryId).toList();

  int countByCategory(String categoryId) =>
      foods.where((f) => f.categoryId == categoryId).length;

  List<Food> byAuthorization(String authorization) =>
      foods.where((f) => f.authorization == authorization).toList();

  List<Food> resolveAlternatives(Food food) =>
      food.alternativeIds.map((id) => _byId[id]).whereType<Food>().toList();

  List<Food> byIds(Iterable<String> ids) =>
      ids.map((id) => _byId[id]).whereType<Food>().toList();

  /// Recherche tolerante : sous-chaine d'abord, puis distance de Levenshtein
  /// pour gerer les fautes simples. Fonctionne en FR et en AR.
  List<Food> search(String query) {
    final q = normalizeText(query);
    if (q.isEmpty) return const [];

    final scores = <String, int>{};
    final results = <Food>[];

    for (final f in foods) {
      var best = 999;
      var matched = false;

      for (final token in f.searchTokens) {
        if (token.contains(q)) {
          matched = true;
          best = 0;
          break;
        }
      }

      if (!matched && q.length >= 3) {
        final maxDist = q.length <= 5 ? 1 : 2;
        for (final token in f.searchTokens) {
          for (final word in token.split(' ')) {
            final d = levenshtein(q, word, max: maxDist);
            if (d <= maxDist && d < best) {
              best = d;
              matched = true;
            }
          }
        }
      }

      if (matched) {
        results.add(f);
        scores[f.id] = best;
      }
    }

    results.sort((a, b) {
      final c = scores[a.id]!.compareTo(scores[b.id]!);
      return c != 0 ? c : a.nameFr.compareTo(b.nameFr);
    });
    return results;
  }
}
