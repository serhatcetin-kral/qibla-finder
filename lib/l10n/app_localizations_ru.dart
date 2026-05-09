// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Кибла Finder';

  @override
  String get chooseLanguage => 'Выберите язык';

  @override
  String get continueText => 'Продолжить';

  @override
  String get english => 'Английский';

  @override
  String get turkish => 'Турецкий';

  @override
  String get arabic => 'Арабский';

  @override
  String get french => 'Французский';

  @override
  String get welcome => 'Добро пожаловать';

  @override
  String get home => 'Главная';

  @override
  String get compassQibla => 'Компас Киблы';

  @override
  String get googleQiblaFinder => 'Google Кибла Finder';

  @override
  String get settings => 'Настройки';

  @override
  String get about => 'О приложении';

  @override
  String get language => 'Язык';

  @override
  String get changeLanguage => 'Изменить язык';

  @override
  String get appSettings => 'Настройки приложения';

  @override
  String get aboutApp => 'О приложении';

  @override
  String get developer => 'Разработчик';

  @override
  String get version => 'Версия';

  @override
  String get disclaimer =>
      'Точность компаса может зависеть от устройства и окружающей среды.';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String get headingLabel => 'Направление';

  @override
  String get qiblaDirectionLabel => 'Направление Киблы';

  @override
  String get facingQibla => 'Вы смотрите в сторону Киблы';

  @override
  String get adjustDirection => 'Скорректируйте направление';

  @override
  String get locationPermissionDenied =>
      'Доступ к местоположению запрещен или GPS отключен.';

  @override
  String get compassNotAvailable => 'Компас недоступен на этом устройстве';

  @override
  String get readyStatus => 'Готово';

  @override
  String get loadingStatus => 'Загрузка...';

  @override
  String get latLabel => 'Широта';

  @override
  String get lngLabel => 'Долгота';

  @override
  String get calibrationMessage =>
      'Двигайте телефон в форме восьмерки для калибровки компаса.\nДержитесь подальше от металлических предметов.';

  @override
  String get qibla => 'Кибла';
}
