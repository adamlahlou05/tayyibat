import 'package:flutter/material.dart';

/// Convertit la cle d'icone d'une categorie (depuis categories.json)
/// en IconData Material.
IconData categoryIconData(String key) {
  switch (key) {
    case 'grain':
      return Icons.grain;
    case 'bakery_dining':
      return Icons.bakery_dining;
    case 'eco':
      return Icons.eco;
    case 'kebab_dining':
      return Icons.kebab_dining;
    case 'set_meal':
      return Icons.set_meal;
    case 'egg':
      return Icons.egg;
    case 'water_drop':
      return Icons.water_drop;
    case 'opacity':
      return Icons.opacity;
    case 'local_cafe':
      return Icons.local_cafe;
    case 'lunch_dining':
      return Icons.lunch_dining;
    case 'cookie':
      return Icons.cookie;
    case 'icecream':
      return Icons.icecream;
    case 'ramen_dining':
      return Icons.ramen_dining;
    case 'local_drink':
      return Icons.local_drink;
    case 'spa':
      return Icons.spa;
    case 'medication':
      return Icons.medication;
    default:
      return Icons.restaurant;
  }
}
