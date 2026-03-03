import 'dart:math';

class Transaction {
  final String category;
  final double amount;
  final DateTime date;

  Transaction(this.category, this.amount, this.date);
}

class AchillesHeelResult {
  final String category;
  final double currentMonthSpending;
  final double historicalAverage;
  final double percentageAbove;
  final String actionableInsight;

  AchillesHeelResult({
    required this.category,
    required this.currentMonthSpending,
    required this.historicalAverage,
    required this.percentageAbove,
    required this.actionableInsight,
  });
}

class AchillesHeelAnalysisUseCase {
  final double _thresholdPercentage = 15.0; // Highlight if >= 15% above avg

  /// Analyzes transactions and returns the worst offending category, if any.
  AchillesHeelResult? execute(List<Transaction> allTransactions, DateTime currentMonth) {
    if (allTransactions.isEmpty) return null;

    final sixMonthsAgo = DateTime(currentMonth.year, currentMonth.month - 6, 1);
    
    // 1. Filter out transactions older than 6 months
    final relevantTransactions = allTransactions.where((t) => t.date.isAfter(sixMonthsAgo) || t.date.isAtSameMomentAs(sixMonthsAgo)).toList();

    // 2. Group expenses by category
    Map<String, List<Transaction>> categoryData = {};
    for (var tx in relevantTransactions) {
      categoryData.putIfAbsent(tx.category, () => []).add(tx);
    }

    AchillesHeelResult? worstOffender;
    double maxPercentageAbove = 0.0;

    // 3. Compute 6-month average and compare with current month
    for (var entry in categoryData.entries) {
      final category = entry.key;
      final txs = entry.value;

      // Current month total
      final currentMonthTotal = txs
          .where((t) => t.date.year == currentMonth.year && t.date.month == currentMonth.month)
          .fold<double>(0, (sum, item) => sum + item.amount);

      // Past 6 months total (excluding current month)
      final pastTxs = txs.where((t) => t.date.year != currentMonth.year || t.date.month != currentMonth.month);
      
      // If we don't have historical data, skip.
      if (pastTxs.isEmpty) continue;

      // Calculate distinct historical months
      final Set<String> historicalMonths = pastTxs.map((t) => '${t.date.year}-${t.date.month}').toSet();
      int monthDivisor = max(historicalMonths.length, 1);

      final historicalTotal = pastTxs.fold<double>(0, (sum, item) => sum + item.amount);
      final historicalAverage = historicalTotal / monthDivisor;

      if (historicalAverage <= 0) continue;

      // 4. Calculate Percentage Diff
      final double percentageAbove = ((currentMonthTotal - historicalAverage) / historicalAverage) * 100;

      // 5. Check Threshold
      if (percentageAbove >= _thresholdPercentage) {
        if (percentageAbove > maxPercentageAbove) {
          maxPercentageAbove = percentageAbove;
          worstOffender = AchillesHeelResult(
            category: category,
            currentMonthSpending: currentMonthTotal,
            historicalAverage: historicalAverage,
            percentageAbove: percentageAbove,
            actionableInsight: _generateInsight(category, percentageAbove),
          );
        }
      }
    }

    return worstOffender;
  }

  String _generateInsight(String category, double percentage) {
    if (category == 'Dining Out') {
      return "Your spending is ${percentage.toStringAsFixed(1)}% higher. Consider skipping one meal out this week to stay on track.";
    } else if (category == 'Shopping') {
      return "Online shopping is adding up (${percentage.toStringAsFixed(1)}% higher). Try enforcing a 24-hour rule before buying!";
    } else if (category == 'Entertainment') {
      return "Entertainment expenses spiked by ${percentage.toStringAsFixed(1)}%. Check for duplicated subscriptions or opt for a free weekend activity.";
    } else if (category == 'Transport') {
      return "Ride-sharing costs are ${percentage.toStringAsFixed(1)}% up. Consider public transit for the rest of the month.";
    }
    return "You're spending ${percentage.toStringAsFixed(1)}% more than usual on $category. Keep an eye on these expenses.";
  }
}
