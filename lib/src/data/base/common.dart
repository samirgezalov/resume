import '../models/data_models.dart';

/// Статические данные, не требующие перевода.
extension ProfileStaticExtension on ProfileInfoRecord {
  String get birthDate => '20.09.1985';
}

const String updateDate = '13.12.26';

/// Дефолтные контакты без локализации.
ContactsRecord defaultContacts() =>
    (
    phone: '+994 70 272 13 13'.asPhone,
    email: 'samirgozalov@outlook.com'.asEmail,
    github: 'github.com/samirgezalov'.asLink,
    linkedin: 'linkedin.com/in/samirgezalov'.asLink,
    telegram: '@itiSamiRacle113'.asTelegram,
    thisResume: 'https://samirgezalov.github.io/resume/'.asLink,
    habr: 'https://samirgezalov.github.io/resume/'.asLink,
    );