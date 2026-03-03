class RegexCategorizationEngine {
  // Map of Category -> List of Regex Patterns
  static final Map<String, List<RegExp>> _categoryRules = {
    'Transport': [
      RegExp(r'(uber|lyft|cabify|99taxi|bolt)', caseSensitive: false),
      RegExp(r'(mta|metro|transit|train|public transport)', caseSensitive: false),
      RegExp(r'(shell|bp|chevron|exxon|gas|fuel)', caseSensitive: false),
    ],
    'Entertainment': [
      RegExp(r'(netflix|hulu|hbo|disney\+|prime video)', caseSensitive: false),
      RegExp(r'(spotify|apple music|pandora)', caseSensitive: false),
      RegExp(r'(amc|regal|cinema|theater)', caseSensitive: false),
      RegExp(r'(steam|playstation|xbox|nintendo)', caseSensitive: false),
    ],
    'Shopping': [
      RegExp(r'(amazon|amzn|aliexpress|ebay)', caseSensitive: false),
      RegExp(r'(target|walmart|bestbuy|costco)', caseSensitive: false),
      RegExp(r'(zara|h&m|uniqlo|nike)', caseSensitive: false),
    ],
    'Dining Out': [
      RegExp(r'(mcdonald|burger king|wendy|subway)', caseSensitive: false),
      RegExp(r'(starbucks|dunkin|coffee)', caseSensitive: false),
      RegExp(r'(doordash|ubereats|grubhub|postmates)', caseSensitive: false),
      RegExp(r'(restaurant|cafe|diner|pub|bar)', caseSensitive: false),
    ],
    'Groceries': [
      RegExp(r'(whole foods|trader joe|kroger|safeway|aldi)', caseSensitive: false),
      RegExp(r'(supermarket|grocery)', caseSensitive: false),
    ],
  };

  /// Processes a single transaction description and returns the determined category.
  /// Returns 'Uncategorized' if no match is found.
  static String categorizeTransaction(String merchantDescription) {
    if (merchantDescription.isEmpty) return 'Uncategorized';

    for (final entry in _categoryRules.entries) {
      final category = entry.key;
      final patterns = entry.value;

      for (final pattern in patterns) {
        if (pattern.hasMatch(merchantDescription)) {
          return category;
        }
      }
    }

    return 'Uncategorized';
  }

  /// Processes a list of raw transaction strings (e.g., from CSV)
  static List<Map<String, dynamic>> batchCategorize(List<String> rawDescriptions) {
    return rawDescriptions.map((desc) {
      return {
        'original_description': desc,
        'category': categorizeTransaction(desc),
      };
    }).toList();
  }
}
