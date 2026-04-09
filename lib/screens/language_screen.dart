import 'package:flutter/material.dart';

import '../main.dart';
import '../services/settings_service.dart';
import '../l10n/app_localizations.dart';

class LanguageScreen extends StatefulWidget {
  final bool fromSettings;

  const LanguageScreen({super.key, this.fromSettings = false});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selectedLanguage = 'en';

  Future<void> _saveAndContinue() async {
    await SettingsService.saveLanguageCode(_selectedLanguage);

    if (!mounted) return;

    // Update app locale
    MyApp.setLocale(context, Locale(_selectedLanguage));

    // VERY IMPORTANT:
    // Clear old pages and go fresh to Home
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/home',
          (route) => false,
    );
  }

  Widget _buildLanguageTile({
    required String code,
    required String title,
    required String emoji,
  }) {
    final isSelected = _selectedLanguage == code;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: isSelected ? Colors.teal.shade100 : Colors.white,
      child: ListTile(
        leading: Text(
          emoji,
          style: const TextStyle(fontSize: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: Colors.teal)
            : null,
        onTap: () {
          setState(() {
            _selectedLanguage = code;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.chooseLanguage),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              loc.chooseLanguage,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            _buildLanguageTile(
              code: 'en',
              title: 'English',
              emoji: '🇺🇸',
            ),
            _buildLanguageTile(
              code: 'tr',
              title: 'Türkçe',
              emoji: '🇹🇷',
            ),
            _buildLanguageTile(
              code: 'ar',
              title: 'العربية',
              emoji: '🇸🇦',
            ),
            _buildLanguageTile(
              code: 'fr',
              title: 'Français',
              emoji: '🇫🇷',
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _saveAndContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  loc.continueText,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}