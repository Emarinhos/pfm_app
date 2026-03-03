import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppLanguage { en, pt }

// Provider to hold the currently selected language
final appLanguageProvider = StateProvider<AppLanguage>((ref) => AppLanguage.pt);

// A simple dictionary for our localized strings
const _translations = {
  AppLanguage.en: {
    'dashboard': 'Dashboard',
    'transactions': 'Transactions',
    'settings': 'Settings',
    'total_income': 'Total Income',
    'total_expenses': 'Total Expenses',
    'safe_to_spend': 'Safe to Spend',
    'achilles_heel': 'Achilles\' Heel',
    'achilles_insight_prefix': 'Your',
    'achilles_insight_suffix': 'expenses are %d% higher than usual this month.',
    'achilles_tip': 'Insight: Consider skipping one meal out to stay on track.',
    'transactions_title': 'Transactions History',
    'transactions_desc': 'Your imported PDF/CSV data will appear here.',
    'settings_title': 'Settings',
    'settings_desc': 'App configurations and biometric setup will be here.',
    'language': 'Language',
  },
  AppLanguage.pt: {
    'dashboard': 'Painel',
    'transactions': 'Transações',
    'settings': 'Configurações',
    'total_income': 'Receita Total',
    'total_expenses': 'Despesas Totais',
    'safe_to_spend': 'Livre para Gastar',
    'achilles_heel': 'Calcanhar de Aquiles',
    'achilles_insight_prefix': 'Seus gastos com',
    'achilles_insight_suffix': 'estão %d% mais altos que o normal este mês.',
    'achilles_tip': 'Dica: Considere pular uma refeição fora para economizar.',
    'transactions_title': 'Histórico de Transações',
    'transactions_desc': 'Seus dados importados de PDF/CSV aparecerão aqui.',
    'settings_title': 'Configurações',
    'settings_desc': 'Configurações do app e biometria ficarão aqui.',
    'language': 'Idioma',
  }
};

// Extension to easily translate keys
extension LocalizationExtension on AppLanguage {
  String translate(String key) {
    return _translations[this]?[key] ?? key;
  }
}
