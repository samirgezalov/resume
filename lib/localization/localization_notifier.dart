part of 'localization.dart';



/// Класс для управления локализацией приложения
/// Использует ValueNotifier для уведомления об изменениях языка
class _LocalizationStateNotifier extends ValueNotifier<int> {
  factory _LocalizationStateNotifier() => _instance;

  _LocalizationStateNotifier._() : super(0);

  static final _LocalizationStateNotifier _instance = _LocalizationStateNotifier._();
  int _changeCounter = 0;

  /// Текущий выбранный язык
  String? _selectedLanguage;

  /// Текущие контактные данные
  ContactRecord _contactData = _contactDataEn;

  List<ExperienceRecord>  _experience = _experienceEn;

  /// Загрузка и инициализация переводов
  /// [langCode] - код языка для начальной установки
  Future<_LocalizationStateNotifier> _ensureInitialized({
    String? langCode,
  }) async {
    // Logger.debug('Localization Service Initialization started');
    try {
      await _setRuntimeUILanguage(langCode: langCode);
    } on Exception catch (_) {
      // Logger.error('Error loading translations:', error: e);
      await _loadFallback();
    }
    // Logger.debug('Localization Service Initialization completed');
    return this;
  }

  /// Установка языка
  /// [langCode] - код языка для установки
  /// Если [langCode] не указан, используется системный язык
  Future<void> _setRuntimeUILanguage({String? langCode}) async {
    try {
      final code = langCode ?? WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      
      // Load experience data based on language
      switch (code) {
        case 'en':
          _experience = _experienceEn;
          _contactData = _contactDataEn;
          break;
        case 'ru':
          _experience = _experienceRU;
          _contactData = _contactDataRU;
          break;
        case 'az':
          _experience = _experienceAZ;
          _contactData = _contactDataAZ;
          break;
        default:
          _experience = _experienceEn;
          _contactData = _contactDataEn;
          break;
      }
      
      final lang = _findBestLanguageMatch(code);

      // Применяем язык через Languages enum
      _LanguagesEnum.values.firstWhere(
            (_LanguagesEnum l) => l.code == lang,
        orElse: () => _LanguagesEnum.english,
      ).apply();
      _selectedLanguage = lang;

      // Уведомляем слушателей о смене языка
      value = ++_changeCounter;
      
      // Обновляем данные в DataProvider при смене языка
      if (DataProvider.instance?.isInitialized == true) {
        DataProvider.instance!.refreshData();
      }
    } on Exception catch (e) {
      // Logger.error('Error setting language:', error: e);
      await _loadFallback();
    }
  }

  /// Поиск ближайшего соответствия языка
  /// [code] - код языка для поиска
  /// Возвращает ближайший доступный код языка
  String _findBestLanguageMatch(String code) {
    final availableCodes = _LanguagesEnum.values.map((l) => l.code).toSet();

    // Проверяем точное совпадение
    if (availableCodes.contains(code)) return code;

    // Пробуем найти основной язык (например, 'ru' для 'ru_RU')
    final mainLang = code.split('_').first;
    if (availableCodes.contains(mainLang)) return mainLang;

    // Возвращаем английский как fallback
    return 'en';
  }

  /// Загрузка fallback (английский) при ошибках
  Future<void> _loadFallback() async {
    try {
      await _LanguagesEnum.english.apply();
      _selectedLanguage = 'en';
      value = ++_changeCounter;
    } on Exception catch (e) {
      // Logger.error('Critical error loading fallback:', error: e);
    }
  }

  /// Геттер для выбранного языка
  String? get selectedLanguage => _selectedLanguage;

  /// Геттер для контактных данных
  ContactRecord get contactData => _contactData;
}
