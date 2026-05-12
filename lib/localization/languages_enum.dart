part of 'localization.dart';

/// Available application languages
///
/// Usage:
/// ```dart
/// // Apply English (default)
/// Languages.english.apply();
///
/// // Apply Russian
/// Languages.russian.apply();
///
/// // Get language info
/// final code = Languages.english.code; // 'en'
/// final name = Languages.english.nativeName; // 'English'
/// ```
///
/// To iterate over all languages:
/// ```dart
/// for (final lang in Languages.values) {
///   print('${lang.code}: ${lang.nativeName}');
/// }
/// ```
enum _LanguagesEnum {
  /// English language (default)
  /// Code: 'en'
  /// Native name: 'English'
  english('en', 'English', _translateToEn, null),

  /// Russian language
  /// Code: 'ru'
  /// Native name: 'Русский'
  /// Includes Russian translations from _translateToRu
  russian('ru', 'Русский', _translateToRu, null),

  /// Azerbaijani language
  /// Code: 'az'
  /// Native name: 'Azərbaycan'
  azerbaijani('az', 'Azərbaycan', _translateToAz, null);

  /// Creates a language entry
  ///
  /// [code] - ISO 639-1 language code (e.g., 'en', 'ru')
  /// [nativeName] - Language name in that language
  /// [translator] - Map of translation keys to translated strings
  /// [loader] - Method to load translations from a server or JSON file
  const _LanguagesEnum(this.code, this.nativeName, this.translator, this.loader);

  /// ISO 639-1 language code
  final String code;

  /// Native name of the language
  final String nativeName;

  /// Translation map for this language
  /// null means using default (English) strings
  final String? Function(Strings, {num? count})? translator;

  /// Серверные/JSON языки — async loader, результат кешируется
  final Future<Map<Strings, String>?> Function()? loader;

  /// Applies this language to the application
  ///
  /// Loads the translations into the Strings enum
  /// and notifies all listeners to rebuild
  ///
  /// Example:
  /// ```dart
  /// await languageSettingsBox.setLanguage('ru'); // Saves preference
  /// Languages.russian.apply(); // Actually loads translations
  /// ```
  Future<void> apply() => Strings._load(
    translator: translator,
    loader: loader,
  );
}
// ============================================================
// ПРИМЕР loader для JSON/сервера (добавить в отдельный файл
// i18n/arabic.dart по аналогии с ru.dart)
// ============================================================

// Future<Map<Strings, String>?> _loadAr() async {
//   final json = await fetchTranslations('ar'); // ваш HTTP/assets запрос
//   // Strings.values как registry — одна строка для fromJson
//   return {
//     for (final s in Strings.values)
//       if (json[s.name] != null) s: json[s.name] as String,
//   };
// }