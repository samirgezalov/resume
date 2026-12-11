import 'package:resume/assets/app_assets.dart';

import '../models/data_models.dart';
import 'common.dart';

ResumeRecord resumeRecordAz = (
contacts: defaultContacts(),
profile: _profileInfoDataAZ,
skills: _skillDataAZ,
experience: _experienceAZ,
);

/// Static contact data for Azerbaijani
const ProfileInfoRecord _profileInfoDataAZ = (
myName: 'Samir Gözəlov',
myPosition: 'Baş Flutter Tərtibatçısı',
myLocation: 'Bakı, Azərbaycan',
maritalStatus: 'Subay',
degree: 'Bakalavr (Neft və qaz quyularının qazılması)',
education:
'Azərbaycan Dövlət Neft Akademiyası (ADNA) 2002-2006',
selfEvaluationData:
'pozitiv, şən, dürüst, etibarlı, yardımsevər, məsuliyyətli, komanda yönümlü, işgüzar.',
welcomingLetter:
'Beş ildən artıq kommersiya təcrübəsinə malik Baş Flutter Tərtibatçısı. Etibarlı krossplatform tətbiqlər, nativ inteqrasiyalar, mixin-lər əsasında modul arxitektura və kontekstdən asılı olmayan lokalizasiya layihələndirirəm. Özümün və başqalarının vaxtını qiymətləndirir, həm komandada, həm də müstəqil şəkildə işləməyi bacarıram.',
hobbiesData: ['Fəlsəfə', 'Oyunlar', 'Özünüinkişaf'],
preferredWorkFormat: 'Uzaqdan iş',
spokenLanguages: [
  'İngilis dili (C2)',
  'Rus dili (doğma)',
  'Azərbaycan dili (B2)',
],
availabilityStatus: 'İş üçün açıqdır',
);

const SkillRecord _skillDataAZ = (
honorsData: [
  'Minimal məlumat daxil edilməsi və qrafiklərin ani qurulması ilə gündəlik hesabat aləti yaratdım — ildə \$1 mln dəyərində kommersiya analoqunu əvəz edən praktik həll',
  'Kontekstdən asılılığı və ağır xarici asılılıqları olmayan öz lokalizasiya sistemimi layihələndirdim və tətbiq etdim: faylların dublikasiyası olmadan, sətrin və hər tərcümənin əlavə edilməsi üçün minimal sayda əməliyyatla, təmiz kod və proqnozlaşdırıla bilən işlə (bundan o yana ancaq telepatiya)',
  'Backend komandasının müraciəti və standart profildən kənar tapşırığa etimadı əsasında qısa müddətdə «Rigla» layihəsi üçün antifrod müdafiəsi hazırladım — öz kaptçamı reallaşdırdım və Google reCAPTCHA-nı inteqrasiya edərək kritik boşluğu bağladım',
],
skillsData: {
  'Flutter və Dart': [
    'Krossplatform işləmə',
    'Mixin-lər əsasında modul arxitektura',
    'Wrapper paketlər vasitəsilə asılılıqların izolyasiyası',
    'Kontekstdən asılı olmayan lokalizasiya',
  ],
  'Nativ inteqrasiyalar': [
    'Android və iOS üçün nativ modullar',
    'Axınlı videoçəkiliş və media ilə iş',
    'Şəkil içində şəkil (PiP) rejimi',
    'Fon servisləri və tapşırıq planlaşdırıcıları',
  ],
  'Arxitektura': [
    'Təmiz arxitektura',
    'SOLID prinsipləri',
    'MVVM',
    'MWWM',
    'Elementary',
  ],
  'Vəziyyətin idarə olunması': [
    'BLoC',
    'Cubit',
    'Provider',
    'Riverpod',
    'ValueNotifier',
    'Freezed',
  ],
  'Şəbəkə və bulud': [
    'REST API',
    'GraphQL',
    'WebSocket',
    'MQTT',
    'Dio və Retrofit',
    'Bulud funksiyaları və anbarları',
  ],
  'Verilənlər bazaları və alətlər': [
    'PostgreSQL',
    'Firestore',
    'Conduit (Aqueduct)',
    'Git',
    'Melos',
    'Dart üzərində yığım konveyerləri',
    'WebView və mini-tətbiqlər',
  ],
},
trainings: [
  (
  'Sertifikatlaşdırılmış Flutter tətbiqlər tərtibatçısı (ID: ATCW10000205)',
  AppAssets.flutterdev
  ),
  (
  'Android tərtibatı — sıfırdan peşəkara. Tam kurs',
  AppAssets.android
  ),
  ('Başlayanlar üçün Java: sıfırdan Oracle sertifikatına qədər', AppAssets.java),
  ('Flutter & Dart — Tam təlimat', null),
  (
  'STEPit Academy — Java / JavaScript / HTML / CSS / JQuery / MS SQL / nativ Android tərtibatı',
  null
  ),
],
);

const List<ExperienceRecord> _experienceAZ = [
  (
  company: 'Şəxsi layihələr və konsaltinq',
  iconAsset: 'assets/img/dev.png',
  position: 'Baş Flutter Tərtibatçısı',
  period: 'Yan 2025 – İndiki vaxt',
  duration: '1 il 11 ay',
  responsibilities: [
    'Şəxsi krossplatform tətbiqlərin hazırlanması və memarlıq konsaltinqi',
    'Android və iOS üçün nativ inteqrasiyaların reallaşdırılması: axınlı seqmentləşdirilmiş videoçəkiliş, media ilə iş, şəkil içində şəkil rejimi və fon tapşırıqları',
    'Verilənlər fraqmentlərinin bulud anbarlarına sürətli göndərilməsinin və bulud trigger-lərinin qurulması',
    'Mixin-lər əsasında modul arxitekturanın, wrapper paketlər vasitəsilə kənar kitabxanaların izolyasiyasının və kontekstdən asılı olmayan lokalizasiyanın tətbiqi',
    'Client tərəfində verilənlərin şifrələnməsi ilə tətbiqlərin və Flutter üzərində veb-versiyaların hazırlanması',
  ],
  skills: [
    'Flutter və Dart',
    'Nativ inteqrasiyalar',
    'Video və media',
    'Mixin-lər üzərində arxitektura',
    'Kontekstsiz lokalizasiya',
    'Bulud anbarları',
    'Riverpod',
    'BLoC',
  ],
  ),
  (
  company: 'Atom',
  iconAsset: 'assets/img/atomlogo.png',
  position: 'Baş Flutter Tərtibatçısı',
  period: 'İyul 2023 – Yan 2025',
  duration: '1 il 7 ay',
  responsibilities: [
    'Elektromobillər üçün mobil tətbiqlərin konsepsiyadan MVP-yə qədər hazırlanması',
    'Beş tətbiqin tam işləmə dövründə iştirak: layihələndirmə, reallaşdırma və testləmə',
    'Çoxmodullu struktur və asılılıqların idarə olunması üçün Melos ilə iş',
    'Vəziyyətin və verilənlər modellərinin idarə olunması üçün BLoC, Cubit və Freezed inteqrasiyası',
    'REST API, WebSocket (Dio), keşləmə və səhvlərin emalı ilə iş',
    'Cihazlarla qarşılıqlı əlaqənin optimallaşdırılması və MQTT protokolunun inteqrasiyası',
  ],
  skills: [
    'Flutter və Dart',
    'Təmiz arxitektura',
    'REST API',
    'WebSocket',
    'MQTT',
    'BLoC',
    'Cubit',
    'Freezed',
    'Melos',
  ],
  ),
  (
  company: 'Surf / Rigla',
  iconAsset: 'assets/img/surflight.jpeg',
  position: 'Flutter Tərtibatçısı / Team Lead',
  period: 'Okt 2021 – May 2023',
  duration: '1 il 8 ay',
  responsibilities: [
    'Yüksək yüklü layihələrin və yeni servislərin dəstəklənməsi və inkişafı (o cümlədən bir neçə brend üçün vahid bazalı və token əsaslı avtorizasiyalı aptek şəbəkəsinin multibrand tətbiqi)',
    'Dart üzərində avtomatlaşdırılmış yığım konveyerlərinin qurulması',
    'Layihələrin Null Safety və Flutter-in üçüncü versiyasına miqrasiyası',
    'Təmiz arxitektura, SOLID, MVVM və Elementary tətbiqi',
    'Dələduzluqdan müdafiənin və təhlükəsiz autentifikasiyanın hazırlanması',
    'Layihələrin sıfırdan MVP-yə buraxılması, GraphQL inteqrasiyası, WebView və nişanlama ilə iş',
    'Provider, Cubit və BLoC vasitəsilə vəziyyətin idarə olunması',
  ],
  skills: [
    'Flutter və Dart',
    'Təmiz arxitektura',
    'MVVM',
    'SOLID',
    'GraphQL',
    'Token əsaslı avtorizasiya',
    'Yığım konveyerləri',
    'BLoC',
    'Cubit',
    'Provider',
  ],
  ),
  (
  company: 'SaFaRiCo',
  iconAsset: 'assets/img/safarico.png',
  position: 'Full-cycle Tərtibatçı',
  period: 'Sent 2020 – Okt 2021',
  duration: '1 il 2 ay',
  responsibilities: [
    'Startap tətbiqinin tam işləmə dövrü: server hissəsi və client interfeysi',
    'PostgreSQL və Conduit (Aqueduct) istifadə etməklə server hissəsinin hazırlanması',
    'Token avtorizasiyası, geolokasiya, təqvim, multidilli dəstək və verilənlərin sinxronizasiyasının reallaşdırılması',
    'Admin panelinin hazırlanması və verilənlər bazasının optimallaşdırılması',
  ],
  skills: [
    'Flutter və Dart',
    'PostgreSQL',
    'Conduit (Aqueduct)',
    'Token avtorizasiyası',
    'Server tərtibatı',
    'Full-cycle tərtibat',
  ],
  ),
  (
  company: 'BP',
  iconAsset: 'assets/img/bp.png',
  position: 'Qazma mühəndisi',
  period: 'İyun 2005 – Avqust 2012',
  duration: '7 il 2 ay',
  responsibilities: [
    'Paylanmış mühəndis komandaları və podratçılar tərkibində beynəlxalq ingilisdilli mühitdə iş',
    'Böyük texniki və əməliyyat məlumat massivlərinin təhlili, ingilis dilində gündəlik hesabatların və sənədlərin hazırlanması',
    'Səhvin qiymətinin yüksək olduğu şəraitdə korporativ standartlara, reqlamentlərə və təhlükəsizlik protokollarına ciddi riayət olunması',
    'StEykhHolder-lərlə kross-funksional qarşılıqlı əlaqə, proseslərin strukturlaşdırılması və sahə məlumatlarının toplanmasının optimallaşdırılması',
    'Növbəti şirkətdə məlumatları bazaya yazan supervayzerlər üçün gündəlik hesabatların avtomatlaşdırılması alətini layihələndirdim və tətbiq etdim — ildə \$1 mln dəyərində kommersiya analoqunu əvəz edərək',
  ],
  skills: [
    'İngilis dili (C2)',
    'Sistem və texniki təhlil',
    'Məlumatlar və hesabatlılıqla iş',
    'Kross-funksional kommunikasiya',
    'Təhlükəsizlik və keyfiyyət standartları',
    'Texniki sənədləşdirmə',
    'Proseslərin avtomatlaşdırılması',
  ],
  ),
];