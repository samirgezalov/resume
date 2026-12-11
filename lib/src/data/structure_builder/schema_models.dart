import 'package:resume/assets/app_assets.dart';
import 'package:resume/localization/localization.dart';
import 'package:resume/src/data/base/common.dart';

import '../models/data_models.dart';

/// Универсальный элемент схемы резюме (единый источник для UI и DOCX).
class ResumeSlot {
  ResumeSlot({
    this.icon,
    this.title,
    String? text,
    this.link,
    List<String>? items,
    this.asChips = false,
    this.groups,
    this.experiences,
    this.attachments,
  })  : items = asChips ? items : null,
        text = text ?? (!asChips && items != null ? items.join(', ') : null);

  final String? icon;
  final String? title;
  final String? text;
  final LinkedText? link;
  final List<String>? items;
  final bool asChips;
  final Map<String, List<String>>? groups;
  final List<ExperienceRecord>? experiences;
  final List<(String name, String? asset)>? attachments;
}

/// Полная схема резюме: шапка с аватарами, две верхние колонки и секции.
class ResumeLayoutScheme {
  const ResumeLayoutScheme({
    required this.avatarPreviewAsset,
    required this.avatarFullAsset,
    required this.fullName,
    required this.position,
    required this.leftColumn,
    required this.rightColumn,
    required this.sections,
  });

  final String avatarPreviewAsset;
  final String avatarFullAsset;
  final String fullName;
  final String position;
  final List<ResumeSlot> leftColumn;
  final List<ResumeSlot> rightColumn;
  final List<ResumeSlot> sections;
}

/// Собирает полную схему резюме из текущих локализованных данных [Strings].
ResumeLayoutScheme buildResumeLayoutScheme() {
  final data = Strings.contactData;
  final contacts = data.contacts;
  final profile = data.profile;
  final skills = data.skills;

  return ResumeLayoutScheme(
    avatarPreviewAsset: AppAssets.photo_micro,
    avatarFullAsset: AppAssets.photo_mini,
    fullName: profile.myName,
    position: profile.myPosition,
    leftColumn: [
      ResumeSlot(
        icon: AppAssets.cell,
        link: contacts.phone,
      ),
      ResumeSlot(
        icon: AppAssets.email,
        link: contacts.email,
      ),
      ResumeSlot(
        icon: AppAssets.linkedin,
        link: contacts.linkedin,
      ),
      ResumeSlot(
        icon: AppAssets.github,
        link: contacts.github,
      ),
      ResumeSlot(
        icon: AppAssets.telegram,
        link: contacts.telegram,
      ),
      ResumeSlot(
        icon: AppAssets.backlink,
        link: contacts.thisResume,
      ),
      ResumeSlot(
        icon: AppAssets.based,
        text: profile.myLocation,
      ),
      ResumeSlot(
        icon: AppAssets.born,
        text: profile.birthDate,
      ),
    ],
    rightColumn: [
      ResumeSlot(
        icon: AppAssets.marrital,
        text: profile.maritalStatus,
      ),
      ResumeSlot(
        icon: AppAssets.education,
        text: profile.degree,
      ),
      ResumeSlot(
        icon: AppAssets.academy,
        text: profile.education,
      ),
      ResumeSlot(
        icon: AppAssets.language,
        items: profile.spokenLanguages,
        asChips: true,
      ),
      ResumeSlot(
        icon: AppAssets.hobby,
        items: profile.hobbiesData,
        asChips: false,
      ),
      ResumeSlot(
        icon: AppAssets.personalAssessment,
        text: profile.selfEvaluationData,
      ),
      ResumeSlot(
        icon: AppAssets.preferredWorkFormat,
        text: profile.preferredWorkFormat,
      ),
      ResumeSlot(
        icon: AppAssets.status,
        text: Strings.statusData(),
      ),
    ],
    sections: [
      ResumeSlot(
        icon: AppAssets.personalAssessment,
        title: Strings.selfEvaluation(),
        text: profile.welcomingLetter,
      ),
      ResumeSlot(
        icon: AppAssets.workExperience,
        title: Strings.workExperience(),
        experiences: data.experience,
      ),
      ResumeSlot(
        icon: AppAssets.skills,
        title: Strings.skills(),
        groups: skills.skillsData,
      ),
      ResumeSlot(
        icon: AppAssets.achievement,
        title: Strings.honors(),
        items: skills.honorsData,
        asChips: false,
      ),
      ResumeSlot(
        icon: AppAssets.training,
        title: Strings.trainings(),
        attachments: skills.trainings,
      ),
    ],
  );
}