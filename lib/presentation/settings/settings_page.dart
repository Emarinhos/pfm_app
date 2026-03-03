import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/localization/language_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLanguageProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              lang.translate('settings_title'),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 24),
            Card(
              color: const Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.language_rounded, color: Colors.blueAccent),
                title: Text(lang.translate('language'), style: const TextStyle(color: Colors.white)),
                trailing: DropdownButton<AppLanguage>(
                  value: lang,
                  dropdownColor: const Color(0xFF2C2C2C),
                  underline: const SizedBox(),
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  onChanged: (AppLanguage? newLang) {
                    if (newLang != null) {
                      ref.read(appLanguageProvider.notifier).state = newLang;
                    }
                  },
                  items: const [
                    DropdownMenuItem(
                      value: AppLanguage.en,
                      child: Text('English'),
                    ),
                    DropdownMenuItem(
                      value: AppLanguage.pt,
                      child: Text('Português'),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Center(
              child: Column(
                children: [
                  const Icon(Icons.settings_rounded, size: 80, color: Colors.white24),
                  const SizedBox(height: 16),
                  Text(
                    lang.translate('settings_desc'),
                    style: const TextStyle(color: Colors.white54),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

