import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
//import 'services/purchase_service.dart';
import 'screens/splash_screen.dart';
import 'screens/language_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/about_screen.dart';
import 'screens/qibla_compass_screen.dart';
import 'screens/google_qibla_screen.dart';
import 'services/settings_service.dart';

import 'l10n/app_localizations.dart';
// import 'screens/support_screen.dart';
void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  // 🔒 LOCK APP TO PORTRAIT ONLY
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  final savedLanguageCode = await SettingsService.getLanguageCode();
  // await PurchaseService.init();
  runApp(MyApp(savedLanguageCode: savedLanguageCode));
}

class MyApp extends StatefulWidget {
  final String? savedLanguageCode;

  const MyApp({super.key, this.savedLanguageCode});

  static void setLocale(BuildContext context, Locale newLocale) {
    final state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _locale;

  @override
  void initState() {
    super.initState();
    _locale = Locale(widget.savedLanguageCode ?? 'en');
  }

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Qibla Finder',
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('tr'),
        Locale('ar'),
        Locale('fr'),
        Locale('ur'),
        Locale('id'),
        Locale('ms'),
        Locale('bn'),
        Locale('es'),
        Locale('hi'),
        Locale('ru'),
        Locale('zh'),
        Locale('de'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/language': (context) => const LanguageScreen(),
        '/home': (context) => const HomeScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/about': (context) => const AboutScreen(),
        '/compass': (context) => const QiblaCompassScreen(),
        '/google': (context) => const GoogleQiblaScreen(),
        // '/support': (context) => const SupportScreen(),
      },
    );
  }
}