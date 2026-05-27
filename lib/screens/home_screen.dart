import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../widgets/app_drawer.dart';
import '../widgets/banner_ad_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _buildMainCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          child: Column(
            children: [
              Icon(icon, size: 60, color: color),
              const SizedBox(height: 15),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(loc.appTitle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Text(
              loc.welcome,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            /// COMPASS QIBLA CARD
            _buildMainCard(
              icon: Icons.explore,
              title: loc.compassQibla,
              color: Colors.teal,
              onTap: () {
                Navigator.pushNamed(context, '/compass');
              },
            ),

            const SizedBox(height: 20),

            /// GOOGLE QIBLA FINDER CARD
            _buildMainCard(
              icon: Icons.public,
              title: loc.googleQiblaFinder,
              color: Colors.blue,
              onTap: () {
                Navigator.pushNamed(context, '/google');
              },
            ),
            const Spacer(),

            const BannerAdWidget(),

            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}