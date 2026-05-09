// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Chercheur de Qibla';

  @override
  String get chooseLanguage => 'Choisissez votre langue';

  @override
  String get continueText => 'Continuer';

  @override
  String get english => 'English';

  @override
  String get turkish => 'Türkçe';

  @override
  String get arabic => 'العربية';

  @override
  String get french => 'Français';

  @override
  String get welcome => 'Bienvenue';

  @override
  String get home => 'Accueil';

  @override
  String get compassQibla => 'Boussole Qibla';

  @override
  String get googleQiblaFinder => 'Google Chercheur de Qibla';

  @override
  String get settings => 'Paramètres';

  @override
  String get about => 'À propos';

  @override
  String get language => 'Langue';

  @override
  String get changeLanguage => 'Changer la langue';

  @override
  String get appSettings => 'Paramètres de l\'application';

  @override
  String get aboutApp => 'À propos de l\'application';

  @override
  String get developer => 'Développeur';

  @override
  String get version => 'Version';

  @override
  String get disclaimer =>
      'La précision de la boussole peut varier selon votre appareil et votre environnement.';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get headingLabel => 'Direction';

  @override
  String get qiblaDirectionLabel => 'Direction de la Qibla';

  @override
  String get facingQibla => 'Vous êtes face à la Qibla';

  @override
  String get adjustDirection => 'Ajustez la direction';

  @override
  String get locationPermissionDenied =>
      'Autorisation de localisation refusée ou GPS désactivé.';

  @override
  String get compassNotAvailable => 'Boussole non disponible sur cet appareil';

  @override
  String get readyStatus => 'Prêt';

  @override
  String get loadingStatus => 'Chargement...';

  @override
  String get latLabel => 'Lat';

  @override
  String get lngLabel => 'Lng';

  @override
  String get calibrationMessage =>
      'Déplacez votre téléphone en forme de 8 pour calibrer la boussole.\nGardez-le éloigné des objets métalliques.';

  @override
  String get qibla => 'Qibla';
}
