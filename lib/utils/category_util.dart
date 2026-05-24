class CategoryUtil {
  static const Map<String, List<String>> _keywords = {
    'food': [
      'pizza',
      'coffee',
      'restaurant',
      'cafe',
      'lunch',
      'dinner',
      'breakfast',
      'groceries',
    ],
    'entertainment': [
      'movie',
      'cinema',
      'concert',
      'game',
      'netflix',
      'spotify',
    ],
    'transport': [
      'uber',
      'taxi',
      'bus',
      'metro',
      'train',
      'fuel',
      'gas',
      'parking',
    ],
    'rent': ['rent', 'mortgage', 'lease'],
    'health': ['pharmacy', 'doctor', 'hospital', 'medicine', 'gym'],
  };

  /// Very simple keyword‑based categorisation.
  static String autoCategory(String description) {
    final lower = description.toLowerCase();

    for (final entry in _keywords.entries) {
      for (final word in entry.value) {
        if (lower.contains(word)) return entry.key;
      }
    }
    return 'misc';
  }
}
