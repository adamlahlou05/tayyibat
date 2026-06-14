import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/l10n/app_strings.dart';
import '../data/repositories/food_repository.dart';

/// Fourni par une surcharge dans main() (apres initialisation de SharedPreferences).
final sharedPrefsProvider = Provider<SharedPreferences>(
  (_) => throw UnimplementedError('sharedPrefsProvider doit etre surcharge dans main()'),
);

/// Base alimentaire (chargee une fois depuis les assets JSON).
final foodRepositoryProvider =
    FutureProvider<FoodRepository>((ref) => FoodRepository.load());

// ---------------------------------------------------------------------------
// Langue
// ---------------------------------------------------------------------------
class LocaleController extends Notifier<Locale?> {
  static const _key = 'app_lang';

  @override
  Locale? build() {
    final code = ref.read(sharedPrefsProvider).getString(_key);
    return code == null ? null : Locale(code);
  }

  Future<void> set(String code) async {
    await ref.read(sharedPrefsProvider).setString(_key, code);
    state = Locale(code);
  }
}

final localeControllerProvider =
    NotifierProvider<LocaleController, Locale?>(LocaleController.new);

final langProvider = Provider<String>(
    (ref) => ref.watch(localeControllerProvider)?.languageCode ?? 'fr');

final stringsProvider =
    Provider<AppStrings>((ref) => AppStrings(ref.watch(langProvider)));

// ---------------------------------------------------------------------------
// Theme
// ---------------------------------------------------------------------------
class ThemeController extends Notifier<ThemeMode> {
  static const _key = 'theme_mode';

  @override
  ThemeMode build() {
    final v = ref.read(sharedPrefsProvider).getString(_key);
    return switch (v) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  Future<void> set(ThemeMode mode) async {
    await ref.read(sharedPrefsProvider).setString(_key, mode.name);
    state = mode;
  }
}

final themeControllerProvider =
    NotifierProvider<ThemeController, ThemeMode>(ThemeController.new);

// ---------------------------------------------------------------------------
// Favoris
// ---------------------------------------------------------------------------
class FavoritesController extends Notifier<Set<String>> {
  static const _key = 'favorites';

  @override
  Set<String> build() =>
      (ref.read(sharedPrefsProvider).getStringList(_key) ?? const []).toSet();

  Future<void> toggle(String id) async {
    final next = {...state};
    if (!next.add(id)) next.remove(id);
    await ref.read(sharedPrefsProvider).setStringList(_key, next.toList());
    state = next;
  }

  Future<void> clear() async {
    await ref.read(sharedPrefsProvider).remove(_key);
    state = {};
  }

  bool contains(String id) => state.contains(id);
}

final favoritesControllerProvider =
    NotifierProvider<FavoritesController, Set<String>>(FavoritesController.new);

// ---------------------------------------------------------------------------
// Historique (aliments consultes + recherches)
// ---------------------------------------------------------------------------
class HistoryState {
  final List<String> viewed;
  final List<String> searches;
  const HistoryState(this.viewed, this.searches);
}

class HistoryController extends Notifier<HistoryState> {
  static const _kViewed = 'hist_viewed';
  static const _kSearch = 'hist_search';

  @override
  HistoryState build() {
    final p = ref.read(sharedPrefsProvider);
    return HistoryState(
      p.getStringList(_kViewed) ?? const [],
      p.getStringList(_kSearch) ?? const [],
    );
  }

  Future<void> addViewed(String id) async {
    final list = [id, ...state.viewed.where((e) => e != id)];
    if (list.length > 50) list.removeRange(50, list.length);
    await ref.read(sharedPrefsProvider).setStringList(_kViewed, list);
    state = HistoryState(list, state.searches);
  }

  Future<void> addSearch(String query) async {
    final q = query.trim();
    if (q.length < 2) return;
    final list = [q, ...state.searches.where((e) => e.toLowerCase() != q.toLowerCase())];
    if (list.length > 20) list.removeRange(20, list.length);
    await ref.read(sharedPrefsProvider).setStringList(_kSearch, list);
    state = HistoryState(state.viewed, list);
  }

  Future<void> clear() async {
    final p = ref.read(sharedPrefsProvider);
    await p.remove(_kViewed);
    await p.remove(_kSearch);
    state = const HistoryState([], []);
  }
}

final historyControllerProvider =
    NotifierProvider<HistoryController, HistoryState>(HistoryController.new);
