/// Normalise un texte FR/AR pour la recherche :
/// minuscules, suppression des accents latins, oe/ae, diacritiques arabes,
/// unification des variantes de alef, etc.
String normalizeText(String input) {
  var s = input.toLowerCase().trim();

  const latin = <String, String>{
    'à': 'a', 'â': 'a', 'ä': 'a', 'á': 'a', 'ã': 'a', 'å': 'a',
    'ç': 'c',
    'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
    'î': 'i', 'ï': 'i', 'í': 'i', 'ì': 'i',
    'ô': 'o', 'ö': 'o', 'ó': 'o', 'ò': 'o', 'õ': 'o',
    'ù': 'u', 'û': 'u', 'ü': 'u', 'ú': 'u',
    'ÿ': 'y', 'ñ': 'n',
    'œ': 'oe', 'æ': 'ae',
  };

  final sb = StringBuffer();
  for (final ch in s.split('')) {
    sb.write(latin[ch] ?? ch);
  }
  s = sb.toString();

  // Diacritiques arabes (tashkeel) + tatweel
  s = s.replaceAll(RegExp('[ً-ْـ]'), '');
  // Variantes de alef -> ا
  s = s.replaceAll(RegExp('[آأإٱ]'), 'ا');
  // alef maqsura -> ya
  s = s.replaceAll('ى', 'ي');
  // ta marbuta -> ha
  s = s.replaceAll('ة', 'ه');

  // Espaces multiples
  s = s.replaceAll(RegExp(r'\s+'), ' ').trim();
  return s;
}

/// Distance de Levenshtein bornee (pour la tolerance aux fautes simples).
int levenshtein(String a, String b, {int max = 3}) {
  if (a == b) return 0;
  if (a.isEmpty) return b.length;
  if (b.isEmpty) return a.length;
  if ((a.length - b.length).abs() > max) return max + 1;

  final prev = List<int>.generate(b.length + 1, (i) => i);
  final curr = List<int>.filled(b.length + 1, 0);

  for (var i = 0; i < a.length; i++) {
    curr[0] = i + 1;
    var rowMin = curr[0];
    for (var j = 0; j < b.length; j++) {
      final cost = a[i] == b[j] ? 0 : 1;
      curr[j + 1] = [
        curr[j] + 1,
        prev[j + 1] + 1,
        prev[j] + cost,
      ].reduce((x, y) => x < y ? x : y);
      if (curr[j + 1] < rowMin) rowMin = curr[j + 1];
    }
    if (rowMin > max) return max + 1;
    for (var k = 0; k <= b.length; k++) {
      prev[k] = curr[k];
    }
  }
  return prev[b.length];
}
