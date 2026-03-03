import 'package:flutter_test/flutter_test.dart';
import '../../lib/data/data_sources/regex_categorization_engine.dart';

void main() {
  group('RegexCategorizationEngine', () {
    test('categorizes transport merchants correctly', () {
      expect(RegexCategorizationEngine.categorizeTransaction('UBER TRIP 123'), 'Transport');
      expect(RegexCategorizationEngine.categorizeTransaction('Lyft *Ride'), 'Transport');
      expect(RegexCategorizationEngine.categorizeTransaction('Shell Oil'), 'Transport');
    });

    test('categorizes entertainment merchants correctly', () {
      expect(RegexCategorizationEngine.categorizeTransaction('Netflix.com/charge'), 'Entertainment');
      expect(RegexCategorizationEngine.categorizeTransaction('Spotify Premium'), 'Entertainment');
    });

    test('categorizes dining out merchants correctly', () {
      expect(RegexCategorizationEngine.categorizeTransaction('STARBUCKS STORE'), 'Dining Out');
      expect(RegexCategorizationEngine.categorizeTransaction('DOORDASH*BurgerKing'), 'Dining Out');
    });

    test('returns Uncategorized for unknown merchants', () {
      expect(RegexCategorizationEngine.categorizeTransaction('Local Mom and Pop Shop'), 'Uncategorized');
      expect(RegexCategorizationEngine.categorizeTransaction(''), 'Uncategorized');
    });

    test('batchCategorize processes multiple transactions', () {
      final descriptions = ['UBER', 'Netflix', 'Unknown Shop'];
      final results = RegexCategorizationEngine.batchCategorize(descriptions);

      expect(results.length, 3);
      expect(results[0]['category'], 'Transport');
      expect(results[1]['category'], 'Entertainment');
      expect(results[2]['category'], 'Uncategorized');
    });
  });
}
