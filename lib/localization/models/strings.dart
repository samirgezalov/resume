part of '../localization.dart';

/// Diagnostic not neccesary for this file
// ignore_for_file: public_member_api_docs

enum Strings {
  about('About'),
  aboutMe('About Me'),
  achievements('Achievements'),
  additional('Additional Information'),
  address('Address'),
  age('Age'),
  awards('Awards'),
  basic('Basic'),
  bachelor('Bachelor\'s Degree'),
  careerObjective('Career Objective'),
  certificate('Certificate'),
  certificates('Certificates'),
  company('Company'),
  content('Content'),
  contact('Contact'),
  customSection('Custom Section'),
  databases('Databases'),
  date('Date'),
  description('Description'),
  document('Document'),
  download('Download'),
  downloaded('Downloaded'),
  duration('Duration'),
  educationLevel('Education Level'),
  errorGenerating('Error Generating'),
  errorSave('Error saving'),
  experience('Experience'),
  fluency('Fluency'),
  fluent('Fluent'),
  frameworks('Frameworks'),
  fullStack('Full Stack'),
  gender('Gender'),
  generating('Gerenating'),
  github('GitHub'),
  highSchool('High School'),
  hobbies('Hobbies'),
  honors('Honors'),
  icon('Icon'),
  interests('Interests'),
  intermediate('Intermediate'),
  item('Item'),
  items('Items'),
  jobTitle('Job Title'),
  languages('Languages'),
  language('Language'),
  languageName('English'),
  linkedin('LinkedIn'),
  location('Location'),
  major('Major'),
  master('Master\'s Degree'),
  methodologies('Methodologies'),
  name('Name'),
  native('Native'),
  nationality('Nationality'),
  operatingSystems('Operating Systems'),
  personal('Personal Information'),
  phone('Phone'),
  portfolio('Portfolio'),
  position('Position'),
  present('Present'),
  professionalSummary('Professional Summary'),
  profile('Profile'),
  project('Project'),
  projects('Projects'),
  publications('Publications'),
  qualifications('Qualifications'),
  references('References'),
  resume('Resume'),
  responsibilities('Responsibilities'),
  section('Section'),
  sections('Sections'),
  single('Single'),
  skills('Skills'),
  softSkills('Soft Skills'),
  technicalSkills('Technical Skills'),
  tools('Tools'),
  title('Title'),
  university('University'),
  website('Website'),
  workExperience('Work Experience'),
  fullName('Full Name'),
  status('Status'),
  statusData('Available for work'),
  selfEvaluation('Self Evaluation'),
  hobby('Hobby'),
  trainings('Trainings'),
  development('Development'),
  changeAppearance('Change Apperance'),
  expandCollapseAll('Expand or Collapse all'),
  saveAsImage('Save As Image'),
  saveCV('Save CV'),
  fileSaved('File was saved'),
  ok('Ok'),
  durationLabel('Duration:'),
  updated('updated {date}'),
  languageChange('Change Language');

  const Strings(this._def);

  /// Контактные данные
  static ResumeRecord get contactData =>
      _LocalizationStateNotifier()._resumeRecord;

  final String _def;
  static Map<Strings, String> _cache = {};

  static bool _isDefault = true;
  static String? Function(Strings, {num? count})? _translator;

  // _load теперь async — поддерживает подгрузку с сервера
  static Future<void> _load({
    String? Function(Strings, {num? count})? translator,
    Future<Map<Strings, String>?> Function()? loader,
  }) async {
    _translator = translator;
    _cache = {};

    if (loader != null) {
      _cache = await loader() ?? {};
    }

    _isDefault = translator == null && loader == null;
  }

  /// Strings.welcome()
  /// Strings.apples(count: 3)
  /// Strings.welcome(params: {'name': 'Samir'})
  String call({num? count, Map<String, String>? params}) {
    String? translated;

    try {
      // 1. Кеш (серверные/JSON языки)
      // 2. Switch (хардкод языки — exhaustive check компилятора)
      // 3. Дефолт — приложение никогда не сломается
      translated = _cache[this] ?? _translator?.call(this, count: count);
    } catch (e) {
      // Logger.error('⚠️ [Localization Error]: Exception for key "$name": $e');
    }

    if (translated == null && !_isDefault) {
      // Logger.error(
      //   '⚠️ [Localization Error]: Key "$name" not found for "${languageName.call() ?? 'unknown'}"',
      // );
      // Logger.info('📝 Falling back to default: "$_def"');
    }

    var text = translated ?? _def;

    if (count != null) {
      text = text.replaceAll('{count}', count.toString());
    }

    params?.forEach((key, value) {
      text = text.replaceAll('{$key}', value);
    });

    return text;
  }
}
