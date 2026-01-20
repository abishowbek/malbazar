import 'package:flutter/material.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = {
    'ru': {
      'appName': 'MalBazar',
      'onboardingTitle1': 'Маркетплейс для скота в Кыргызстане',
      'onboardingTitle2': 'Покупайте и продавайте быстро',
      'onboardingTitle3': 'Безопасные сделки и проверенные контакты',
      'onboardingCta': 'Начать',
      'selectLanguage': 'Выберите язык',
      'languageRu': 'Русский',
      'languageKy': 'Кыргызча',
      'skip': 'Пропустить',
      'feedTitle': 'Лента объявлений',
      'filters': 'Фильтры',
      'search': 'Поиск',
      'newest': 'Новые',
      'priceLow': 'Дешевле',
      'priceHigh': 'Дороже',
      'call': 'Позвонить',
      'whatsapp': 'WhatsApp',
      'loginToContinue': 'Войдите, чтобы продолжить',
      'signIn': 'Вход',
      'signOut': 'Выйти',
      'addListing': 'Подать объявление',
      'favorites': 'Избранное',
      'profile': 'Профиль',
      'myListings': 'Мои объявления',
      'editListing': 'Редактировать',
      'deleteListing': 'Удалить',
      'report': 'Пожаловаться',
      'animalType': 'Тип животного',
      'breed': 'Порода',
      'gender': 'Пол',
      'age': 'Возраст',
      'weight': 'Вес (опционально)',
      'price': 'Цена (KGS)',
      'region': 'Регион',
      'settlement': 'Город/село',
      'description': 'Описание',
      'save': 'Сохранить',
      'addPhotos': 'Добавить фото',
      'phone': 'Телефон',
      'whatsAppNumber': 'WhatsApp',
      'name': 'Имя',
      'smsCode': 'SMS код',
      'authError': 'Ошибка входа',
      'openFailed': 'Не удалось открыть',
      'phoneHint': '+996 700 000 000',
      'codeHint': '123456',
      'validationRequired': 'Заполните обязательные поля',
      'loading': 'Загрузка...',
      'offlineCache': 'Показываем сохранённые данные',
      'noListings': 'Объявлений пока нет',
      'favoritesHint': 'Войдите, чтобы сохранять избранное',
      'reportSent': 'Жалоба отправлена',
    },
    'ky': {
      'appName': 'MalBazar',
      'onboardingTitle1': 'Кыргызстандагы мал базар',
      'onboardingTitle2': 'Тез сатып алыңыз жана сатыңыз',
      'onboardingTitle3': 'Коопсуз байланыш жана ишенимдүү сатуучулар',
      'onboardingCta': 'Баштоо',
      'selectLanguage': 'Тилди тандаңыз',
      'languageRu': 'Орусча',
      'languageKy': 'Кыргызча',
      'skip': 'Өткөрүү',
      'feedTitle': 'Жарнамалар',
      'filters': 'Фильтрлер',
      'search': 'Издөө',
      'newest': 'Жаңы',
      'priceLow': 'Арзаныраак',
      'priceHigh': 'Кымбатыраак',
      'call': 'Чалуу',
      'whatsapp': 'WhatsApp',
      'loginToContinue': 'Улантуу үчүн кириңиз',
      'signIn': 'Кирүү',
      'signOut': 'Чыгуу',
      'addListing': 'Жарнама берүү',
      'favorites': 'Тандалгандар',
      'profile': 'Профиль',
      'myListings': 'Менин жарнамаларым',
      'editListing': 'Оңдоо',
      'deleteListing': 'Өчүрүү',
      'report': 'Арыз калтыруу',
      'animalType': 'Малдын түрү',
      'breed': 'Тукуму',
      'gender': 'Жынысы',
      'age': 'Жашы',
      'weight': 'Салмагы (милдеттүү эмес)',
      'price': 'Баасы (KGS)',
      'region': 'Регион',
      'settlement': 'Шаар/айыл',
      'description': 'Сүрөттөмө',
      'save': 'Сактоо',
      'addPhotos': 'Сүрөт кошуу',
      'phone': 'Телефон',
      'whatsAppNumber': 'WhatsApp',
      'name': 'Аты',
      'smsCode': 'SMS код',
      'authError': 'Кирүү катасы',
      'openFailed': 'Ачуу мүмкүн болбоду',
      'phoneHint': '+996 700 000 000',
      'codeHint': '123456',
      'validationRequired': 'Милдеттүү талааларды толтуруңуз',
      'loading': 'Жүктөлүүдө...',
      'offlineCache': 'Кэштен көрсөтүлүүдө',
      'noListings': 'Азырынча жарнама жок',
      'favoritesHint': 'Тандалгандар үчүн кириңиз',
      'reportSent': 'Арыз жөнөтүлдү',
    },
  };

  String _t(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['ru']![key]!;
  }

  String get appName => _t('appName');
  String get onboardingTitle1 => _t('onboardingTitle1');
  String get onboardingTitle2 => _t('onboardingTitle2');
  String get onboardingTitle3 => _t('onboardingTitle3');
  String get onboardingCta => _t('onboardingCta');
  String get selectLanguage => _t('selectLanguage');
  String get languageRu => _t('languageRu');
  String get languageKy => _t('languageKy');
  String get skip => _t('skip');
  String get feedTitle => _t('feedTitle');
  String get filters => _t('filters');
  String get search => _t('search');
  String get newest => _t('newest');
  String get priceLow => _t('priceLow');
  String get priceHigh => _t('priceHigh');
  String get call => _t('call');
  String get whatsapp => _t('whatsapp');
  String get loginToContinue => _t('loginToContinue');
  String get signIn => _t('signIn');
  String get signOut => _t('signOut');
  String get addListing => _t('addListing');
  String get favorites => _t('favorites');
  String get profile => _t('profile');
  String get myListings => _t('myListings');
  String get editListing => _t('editListing');
  String get deleteListing => _t('deleteListing');
  String get report => _t('report');
  String get animalType => _t('animalType');
  String get breed => _t('breed');
  String get gender => _t('gender');
  String get age => _t('age');
  String get weight => _t('weight');
  String get price => _t('price');
  String get region => _t('region');
  String get settlement => _t('settlement');
  String get description => _t('description');
  String get save => _t('save');
  String get addPhotos => _t('addPhotos');
  String get phone => _t('phone');
  String get whatsAppNumber => _t('whatsAppNumber');
  String get name => _t('name');
  String get smsCode => _t('smsCode');
  String get authError => _t('authError');
  String get openFailed => _t('openFailed');
  String get phoneHint => _t('phoneHint');
  String get codeHint => _t('codeHint');
  String get validationRequired => _t('validationRequired');
  String get loading => _t('loading');
  String get offlineCache => _t('offlineCache');
  String get noListings => _t('noListings');
  String get favoritesHint => _t('favoritesHint');
  String get reportSent => _t('reportSent');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['ru', 'ky'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
