import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dashboard/dashboard_page.dart';
import 'transactions/transactions_page.dart';
import 'settings/settings_page.dart';
import '../core/localization/language_provider.dart';

// Provider to manage the selected tab index
final navigationIndexProvider = StateProvider<int>((ref) => 0);

class MainScaffold extends ConsumerWidget {
  const MainScaffold({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);
    final lang = ref.watch(appLanguageProvider);

    // List of pages to display based on the selected index
    final pages = [
      const DashboardPage(),
      const TransactionsPage(),
      const SettingsPage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF1E1E1E),
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.white54,
          currentIndex: currentIndex,
          onTap: (index) {
            ref.read(navigationIndexProvider.notifier).state = index;
          },
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.dashboard_rounded),
              label: lang.translate('dashboard'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.list_alt_rounded),
              label: lang.translate('transactions'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.settings_rounded),
              label: lang.translate('settings'),
            ),
          ],
        ),
      ),
    );
  }
}

