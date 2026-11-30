import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../assets/app_assets.dart';
import '../data.dart';

part 'data/az_records.dart';
part 'data/en_records.dart';
part 'data/ru_records.dart';
part 'data/az.dart';
part 'data/ru.dart';
part 'models/contact_record.dart';
part 'models/strings.dart';
part 'locale_builder_wrapper.dart';
part 'languages_enum.dart';
part 'localization_notifier.dart';

/// Отдаем данные для DI
mixin LanguagesMixin
// on Root
{
  /// Загрузка и инициализация переводов
  /// [langCode] - код языка для начальной установки
  @protected
  Future<void> ensureLanguageInitialized(String? langCode) =>
      _LocalizationStateNotifier()._ensureInitialized(langCode: langCode);

  /// Установка языка
  /// [langCode] - код языка для установки
  /// Если [langCode] не указан, используется системный язык
  Future<void> setRuntimeUILanguage({String? langCode}) =>
      _LocalizationStateNotifier()._setRuntimeUILanguage(langCode: langCode);

  /// Словарь названий языков из Languages enum
  late final Map<String, String> languageNames = {
    for (final lang in _LanguagesEnum.values) lang.code: lang.nativeName,
  };

  /// Выбранный язык
  String? get selectedLanguage => _LocalizationStateNotifier()._selectedLanguage;

}

