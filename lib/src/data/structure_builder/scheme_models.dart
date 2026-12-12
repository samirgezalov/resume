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
    this.items,
    this.asChips = false,
    this.groups,
    this.experiences,
    this.attachments,
  }) : _text = text;

  final String? icon;
  final String? title;
  final String? _text;
  final LinkedText? link;
  final List<String>? items;
  final bool asChips;
  final Map<String, List<String>>? groups;
  final List<ExperienceRecord>? experiences;
  final List<(String name, String? asset)>? attachments;

  String? get text {
    if (_text != null) return _text;
    if (!asChips && items != null) return items!.join(', ');
    return null;
  }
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
