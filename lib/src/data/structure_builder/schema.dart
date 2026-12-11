import '../../../assets/app_assets.dart';
import '../models/data_models.dart';

class ResumeSlot {
  const ResumeSlot({
    this.icon,
    this.title,
    this.text,
    this.link,
    this.tags,
    this.groups,
    this.experiences,
    this.attachments,
  });

  final String? icon;
  final String? title;
  final String? text;
  final LinkedText? link;
  final List<String>? tags;
  final Map<String, List<String>>? groups;
  final List<ExperienceRecord>? experiences;
  final List<(String name, String? asset)>? attachments;
}

List<ResumeSlot> buildResumeSlots(ResumeRecord data, {required String status}) {
  return [
    ResumeSlot(icon: AppAssets.cell, link: data.contacts.phone),
    ResumeSlot(icon: AppAssets.email, link: data.contacts.email),
    ResumeSlot(icon: AppAssets.marrital, text: data.profile.maritalStatus),
    ResumeSlot(icon: AppAssets.language, tags: data.profile.spokenLanguages),
    ResumeSlot(title: 'Опыт', icon: AppAssets.workExperience, experiences: data.experience),
    ResumeSlot(title: 'Навыки', icon: AppAssets.skills, groups: data.skills.skillsData),
  ];
}