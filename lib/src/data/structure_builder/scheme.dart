import 'package:flutter/cupertino.dart';
import 'package:resume/src/data/structure_builder/scheme_models.dart';

import '../../../assets/app_assets.dart';
import '../../../localization/localization.dart';
import '../base/common.dart';

final ValueNotifier<ResumeLayoutScheme> _schemeNotifier = ValueNotifier(_buildResumeLayoutScheme());

ResumeLayoutScheme get scheme => _schemeNotifier.value;
void updateScheme() => _schemeNotifier.value = _buildResumeLayoutScheme();
/// Собирает полную схему резюме из текущих локализованных данных [Strings].
ResumeLayoutScheme _buildResumeLayoutScheme() {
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
        icon: AppAssets.preferredWorkFormat,
        text: profile.preferredWorkFormat,
      ),
      ResumeSlot(
        icon: AppAssets.status,
        text: profile.availabilityStatus,
      ),
    ],
    sections: [
      ResumeSlot(
        icon: AppAssets.personalAssessment,
        title: Strings.softSkills(),
        text: profile.selfEvaluationData,
      ),
      ResumeSlot(
        icon: AppAssets.selfAssessment,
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