import 'package:flutter_test/flutter_test.dart';
import '../../lib/domain/usecases/achilles_heel_analysis_usecase.dart';

void main() {
  group('AchillesHeelAnalysisUseCase', () {
    late AchillesHeelAnalysisUseCase useCase;

    setUp(() {
      useCase = AchillesHeelAnalysisUseCase();
    });

    test('returns null if no transactions are provided', () {
      final result = useCase.execute([], DateTime.now());
      expect(result, isNull);
    });

    test('identifies Dining Out as Achilles Heel when > 15% above average', () {
      final currentMonth = DateTime(2023, 10, 15);
      
      final transactions = [
        // Historical data: Month 8 ($100), Month 9 ($100). Average = $100
        Transaction('Dining Out', 100, DateTime(2023, 8, 15)),
        Transaction('Dining Out', 100, DateTime(2023, 9, 15)),
        
        // Current Month Data: Month 10 ($120). 20% above average.
        Transaction('Dining Out', 120, DateTime(2023, 10, 5)),
        
        // Unrelated category (Shopping staying consistent at $50/mo)
        Transaction('Shopping', 50, DateTime(2023, 8, 10)),
        Transaction('Shopping', 50, DateTime(2023, 9, 10)),
        Transaction('Shopping', 50, DateTime(2023, 10, 10)),
      ];

      final result = useCase.execute(transactions, currentMonth);

      expect(result, isNotNull);
      expect(result!.category, 'Dining Out');
      expect(result.historicalAverage, 100.0);
      expect(result.currentMonthSpending, 120.0);
      expect(result.percentageAbove, 20.0);
      expect(result.actionableInsight, contains('skip')); // Checks insight string
    });

    test('returns null if spending is below the 15% threshold', () {
      final currentMonth = DateTime(2023, 10, 15);
      
      final transactions = [
        // Historical average = $100
        Transaction('Transport', 100, DateTime(2023, 8, 15)),
        Transaction('Transport', 100, DateTime(2023, 9, 15)),
        
        // Current month = $110 (only 10% above average, threshold is 15%)
        Transaction('Transport', 110, DateTime(2023, 10, 5)),
      ];

      final result = useCase.execute(transactions, currentMonth);

      expect(result, isNull);
    });
  });
}
