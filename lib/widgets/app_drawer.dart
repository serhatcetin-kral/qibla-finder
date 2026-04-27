import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.teal,
            ),
            child: Center(
              child: Text(
                loc.appTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          /// HOME
          ListTile(
            leading: const Icon(Icons.home),
            title: Text(loc.home),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),

          /// COMPASS QIBLA
          ListTile(
            leading: const Icon(Icons.explore),
            title: Text(loc.compassQibla),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/compass');
            },
          ),

          /// GOOGLE QIBLA FINDER
          ListTile(
            leading: const Icon(Icons.public),
            title: Text(loc.googleQiblaFinder),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/google');
            },
          ),

          const Divider(),
          // ListTile(
          //   leading: const Icon(Icons.favorite),
          //   title: const Text('Support the App'),
          //   onTap: () {
          //     Navigator.pushReplacementNamed(context, '/support');
          //   },
          // ),
          /// SETTINGS
          ListTile(
            leading: const Icon(Icons.settings),
            title: Text(loc.settings),
            onTap: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),

          /// ABOUT
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(loc.about),
            onTap: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
        ],
      ),
    );
  }
}