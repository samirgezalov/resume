import 'package:resume/assets/app_assets.dart';

import '../models/data_models.dart';
import 'common.dart';

ResumeRecord resumeRecordEn = (
contacts: defaultContacts(),
profile: _profileInfoDataEN,
skills: _skillDataEN,
experience: _experienceEN,
);

/// Static contact data for English
const ProfileInfoRecord _profileInfoDataEN = (
myName: 'Samir Gozalov',
myPosition: 'Senior Flutter Developer',
myLocation: 'Baku, Azerbaijan',
maritalStatus: 'Single',
degree: 'Bachelor (Oil and Gas Well Drilling)',
education:
'Azerbaijan State Oil Academy (ASOA) 2002-2006',
selfEvaluationData: 'positive, cheerful, honest, reliable, helpful, responsible, team-oriented, hardworking.',
welcomingLetter:
'Senior Flutter Developer with over five years of commercial experience. I design reliable cross-platform applications, native integrations, mixin-based modular architecture, and context-free localization. I value my own and others\' time, and can work both in a team and independently.',
hobbiesData: ['Philosophy', 'Games', 'Self-development'],
preferredWorkFormat: 'Remote work',
spokenLanguages: [
  'English (C2)',
  'Russian (Native)',
  'Azerbaijani (B2)',
],
availabilityStatus: 'Available for work',
);

const SkillRecord _skillDataEN = (
honorsData: [
  'Created a daily reporting tool with instant chart generation and minimal data entry — a practical solution that replaced a commercial alternative costing \$1M per year',
  'Designed and implemented a custom localization system with no BuildContext dependency and heavy external libraries: no file duplication, minimal steps to add a string and each translation, clean code, and predictable behavior (only telepathy is next)',
  'Built anti-fraud protection for the Rigla project under tight deadlines at the request of the backend team, who trusted the task outside standard scope — implemented a custom captcha and integrated Google reCAPTCHA, closing a critical vulnerability',
],
skillsData: {
  'Flutter and Dart': [
    'Cross-platform development',
    'Mixin-based modular architecture',
    'Dependency isolation via wrapper packages',
    'Context-free localization',
  ],
  'Native Integrations': [
    'Android and iOS native modules',
    'Streaming video recording and media handling',
    'Picture-in-Picture mode',
    'Background services and task schedulers',
  ],
  'Architecture': [
    'Clean Architecture',
    'SOLID principles',
    'MVVM',
    'MWWM',
    'Elementary',
  ],
  'State Management': [
    'BLoC',
    'Cubit',
    'Provider',
    'Riverpod',
    'ValueNotifier',
    'Freezed',
  ],
  'Networking and Cloud': [
    'REST API',
    'GraphQL',
    'WebSocket',
    'MQTT',
    'Dio and Retrofit',
    'Cloud functions and storage',
  ],
  'Databases and Tools': [
    'PostgreSQL',
    'Firestore',
    'Conduit (Aqueduct)',
    'Git',
    'Melos',
    'Dart build pipelines',
    'WebView and mini-apps',
  ],
},
trainings: [
  (
  'Certified Flutter Application Developer (ID: ATCW10000205)',
  AppAssets.flutterdev
  ),
  (
  'Android Development — From Zero to Pro. Complete Course',
  AppAssets.android
  ),
  ('Java for Beginners: From Zero to Oracle Certification', AppAssets.java),
  ('Flutter & Dart — The Complete Guide', null),
  (
  'STEPit Academy — Java / JavaScript / HTML / CSS / JQuery / MS SQL / Native Android Development',
  null
  ),
],
);

const List<ExperienceRecord> _experienceEN = [
  (
  company: 'Own Projects and Consulting',
  iconAsset: 'assets/img/dev.png',
  position: 'Senior Flutter Developer',
  period: 'Jan 2025 – Present',
  duration: '1 year 11 months',
  responsibilities: [
    'Developing own cross-platform applications and architectural consulting',
    'Implementing native integrations for Android and iOS: segmented streaming video recording, media handling, Picture-in-Picture mode, and background tasks',
    'Setting up fast upload of data chunks to cloud storage and cloud triggers',
    'Introducing mixin-based modular architecture, isolation of third-party libraries via wrapper packages, and context-free localization',
    'Developing applications with client-side data encryption and Flutter web versions',
  ],
  skills: [
    'Flutter and Dart',
    'Native Integrations',
    'Video and Media',
    'Mixin-based Architecture',
    'Context-free Localization',
    'Cloud Storage',
    'Riverpod',
    'BLoC',
  ],
  ),
  (
  company: 'Atom',
  iconAsset: 'assets/img/atomlogo.png',
  position: 'Senior Flutter Developer',
  period: 'July 2023 – Jan 2025',
  duration: '1 year 7 months',
  responsibilities: [
    'Developing mobile applications for electric vehicles from concept to MVP',
    'Participating in the full development cycle of five applications: design, implementation, and testing',
    'Working with a multi-module structure and Melos for dependency management',
    'Integrating BLoC, Cubit, and Freezed for state management and data models',
    'Working with REST API, WebSocket (Dio), caching, and error handling',
    'Optimizing device interaction and integrating the MQTT protocol',
  ],
  skills: [
    'Flutter and Dart',
    'Clean Architecture',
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
  position: 'Flutter Developer / Team Lead',
  period: 'Oct 2021 – May 2023',
  duration: '1 year 8 months',
  responsibilities: [
    'Maintaining and evolving high-load projects and new services (including a multi-brand application for a pharmacy chain with a shared codebase across multiple brands and token authentication)',
    'Setting up automated Dart build pipelines',
    'Migrating projects to Null Safety and Flutter 3',
    'Implementing Clean Architecture, SOLID, MVVM, and Elementary',
    'Developing anti-fraud protection and secure authentication',
    'Launching projects from scratch to MVP, integrating GraphQL, and working with WebView and markup',
    'State management via Provider, Cubit, and BLoC',
  ],
  skills: [
    'Flutter and Dart',
    'Clean Architecture',
    'MVVM',
    'SOLID',
    'GraphQL',
    'Token Authentication',
    'Build Pipelines',
    'BLoC',
    'Cubit',
    'Provider',
  ],
  ),
  (
  company: 'SaFaRiCo',
  iconAsset: 'assets/img/safarico.png',
  position: 'Full Stack Developer',
  period: 'Sept 2020 – Oct 2021',
  duration: '1 year 2 months',
  responsibilities: [
    'Full-cycle development of a startup application: backend and client interface',
    'Developing backend services using PostgreSQL and Conduit (Aqueduct)',
    'Implementing token authentication, geolocation, calendar, localization, and data synchronization',
    'Developing an admin panel and optimizing the database',
  ],
  skills: [
    'Flutter and Dart',
    'PostgreSQL',
    'Conduit (Aqueduct)',
    'Token Authentication',
    'Backend Development',
    'Full-cycle Development',
  ],
  ),
  (
  company: 'BP',
  iconAsset: 'assets/img/bp.png',
  position: 'Drilling Engineer',
  period: 'June 2005 – August 2012',
  duration: '7 years 2 months',
  responsibilities: [
    'Working in an international English-speaking environment within distributed engineering teams and contractors',
    'Analyzing large volumes of technical and operational data, preparing daily reports and documentation in English',
    'Working under high cost of error with strict adherence to corporate standards, regulations, and safety protocols',
    'Cross-functional collaboration with stakeholders, structuring processes, and optimizing field data collection',
    'At the next company, designed and implemented a daily reporting automation tool for supervisors with database recording, replacing a commercial equivalent costing \$1M per year',
  ],
  skills: [
    'English (C2)',
    'Systems and Technical Analysis',
    'Data and Reporting',
    'Cross-functional Communication',
    'Safety and Quality Standards',
    'Technical Documentation',
    'Process Automation',
  ],
  ),
];