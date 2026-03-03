import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:ui';
import '../../core/localization/language_provider.dart';

// Dummy Providers for demonstration
final isPrivacyModeProvider = StateProvider<bool>((ref) => false);
final incomeProvider = Provider<double>((ref) => 5200.0);
final expensesProvider = Provider<double>((ref) => 3100.0);
final fixedCostProvider = Provider<double>((ref) => 1500.0);
final safeToSpendProvider = Provider<double>((ref) {
  return ref.watch(incomeProvider) - ref.watch(expensesProvider) - ref.watch(fixedCostProvider);
});

// Achilles' Heel Data
final achillesHeelCategoryProvider = Provider<String>((ref) => 'Dining Out');
final achillesHeelPercentageProvider = Provider<double>((ref) => 20.0); // 20% higher

class DashboardPage extends ConsumerWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPrivacyOn = ref.watch(isPrivacyModeProvider);
    final lang = ref.watch(appLanguageProvider);
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(lang.translate('dashboard'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
                IconButton(
                  icon: Icon(isPrivacyOn ? Icons.visibility_off : Icons.visibility, color: Colors.white),
                  onPressed: () {
                    ref.read(isPrivacyModeProvider.notifier).state = !isPrivacyOn;
                  },
                )
              ],
            ),
            const SizedBox(height: 24),
            _buildMonthAtGlance(ref, isPrivacyOn, lang),
            const SizedBox(height: 32),
            Text(
              lang.translate('achilles_heel'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            _buildAchillesHeelCard(ref, lang),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthAtGlance(WidgetRef ref, bool isPrivacyOn, AppLanguage lang) {
    final income = ref.watch(incomeProvider);
    final expenses = ref.watch(expensesProvider);
    final safeToSpend = ref.watch(safeToSpendProvider);

    return Column(
      children: [
        _MetricRow(title: lang.translate('total_income'), amount: income, isPrivacyOn: isPrivacyOn, color: Colors.greenAccent),
        const SizedBox(height: 12),
        _MetricRow(title: lang.translate('total_expenses'), amount: expenses, isPrivacyOn: isPrivacyOn, color: Colors.redAccent),
        const Divider(color: Colors.white24, height: 32),
        _MetricRow(
          title: lang.translate('safe_to_spend'),
          amount: safeToSpend,
          isPrivacyOn: isPrivacyOn,
          color: Colors.blueAccent,
          isHero: true,
        ),
      ],
    );
  }

  Widget _buildAchillesHeelCard(WidgetRef ref, AppLanguage lang) {
    final category = ref.watch(achillesHeelCategoryProvider);
    final percentage = ref.watch(achillesHeelPercentageProvider);

    // Dynamic category translation workaround for the example
    final translatedCategory = lang == AppLanguage.pt && category == 'Dining Out' ? 'Restaurantes' : category;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orangeAccent.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.orangeAccent.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.orangeAccent, size: 28),
              const SizedBox(width: 8),
              Text(
                translatedCategory,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            "${lang.translate('achilles_insight_prefix')} '$translatedCategory' ${lang.translate('achilles_insight_suffix').replaceAll('%d', percentage.toInt().toString())}",
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.orangeAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              lang.translate('achilles_tip'),
              style: const TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          )
        ],
      ),
    );
  }
}


class _MetricRow extends StatelessWidget {
  final String title;
  final double amount;
  final bool isPrivacyOn;
  final Color color;
  final bool isHero;

  const _MetricRow({
    required this.title,
    required this.amount,
    required this.isPrivacyOn,
    required this.color,
    this.isHero = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white70,
            fontSize: isHero ? 18 : 16,
            fontWeight: isHero ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        isPrivacyOn
            ? ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: _buildAmount(context),
              )
            : _buildAmount(context),
      ],
    );
  }

  Widget _buildAmount(BuildContext context) {
    return Text(
      '\$${amount.toStringAsFixed(2)}',
      style: TextStyle(
        color: color,
        fontSize: isHero ? 24 : 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
