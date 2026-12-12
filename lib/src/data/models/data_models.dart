
/// Тип ссылки для интерактивных или обычных текстовых элементов.
enum LinkType {
  link,
  email,
  phone,
  telegram,
  none;
}

/// Текст с типом действия при нажатии.
typedef LinkedText = ({
String data,
LinkType type,
});

/// Универсальное расширяемое поле (вайлдкард) для любого рекорда.
/// [items] позволяет передать как одно значение, так и список текстов/ссылок.
// typedef WildcardRecord = ({
// String label,
// List<String> items,
// String? asset,
// });

/// Только контакты и ссылки для связи (не зависят от языка локализации).
typedef ContactsRecord = ({
LinkedText phone,
LinkedText email,
LinkedText github,
LinkedText linkedin,
LinkedText telegram,
LinkedText thisResume,
LinkedText habr,
// List<WildcardRecord> wildcards,
});

/// Общая информация о кандидате, локации, образовании и условиях работы.
typedef ProfileInfoRecord = ({
String myName,
String myPosition,
String myLocation,
// String timeZone,
String degree,
String education,
String maritalStatus,
String selfEvaluationData,
String welcomingLetter,
List<String> hobbiesData,
List<String> spokenLanguages,
String preferredWorkFormat,
String availabilityStatus,
// String? expectedFullTimeSalary,
// String? expectedHourlyRate,
// bool openToRelocation,
// List<WildcardRecord> wildcards,
});

/// Навыки, достижения и пройденные тренинги/сертификации.
typedef SkillRecord = ({
List<String> honorsData,
Map<String, List<String>> skillsData,
List<(String name, String? asset)> trainings,
// List<WildcardRecord> wildcards,
});

/// Запись об опыте работы или проекте.
typedef ExperienceRecord = ({
String company,
String position,
String period,
String duration,
List<String> responsibilities,
List<String> skills,
String? iconAsset,
// List<WildcardRecord> wildcards,
});

/// Единый корневой рекорд резюме, объединяющий все секции.
typedef ResumeRecord = ({
ContactsRecord contacts,
ProfileInfoRecord profile,
SkillRecord skills,
List<ExperienceRecord> experience,
});

/// Удобные геттеры для быстрого создания LinkedText из String.
extension StringToLinkedText on String {
  LinkedText get plain => (data: this, type: LinkType.none);
  LinkedText get asLink => (data: this, type: LinkType.link);
  LinkedText get asEmail => (data: this, type: LinkType.email);
  LinkedText get asPhone => (data: this, type: LinkType.phone);
  LinkedText get asTelegram => (data: this, type: LinkType.telegram);
}


/// Содержимое секции — не завязано на конкретное имя секции.
typedef SectionContent = ({
String? text,
Map<String, List<String>>? groups,
List<ExperienceRecord>? items,
List<(String title, String? assetPath)>? attachments,
});

/// Универсальный блок документа без лишнего `id`.
typedef DocumentBlock = ({
String title,
String? iconAsset,
SectionContent content,
});

/// Общая форма входной секции из данных/локализаций.
typedef RawSectionRecord = ({
String title,
String? iconAsset,
String? text,
Map<String, List<String>>? groups,
List<ExperienceRecord>? items,
List<(String title, String? assetPath)>? attachments,
});

extension DocumentSchemaMapper on Iterable<RawSectionRecord> {
  List<DocumentBlock> toDocumentBlocks() {
    return map(
          (section) => (
      title: section.title,
      iconAsset: section.iconAsset,
      content: (
      text: section.text,
      groups: section.groups,
      items: section.items,
      attachments: section.attachments,
      ),
      ),
    ).toList();
  }
}