import 'dart:typed_data';

import 'package:docx_creator/docx_creator.dart';
import 'package:resume/src/data/base/common.dart';

import '../../data/models/data_models.dart';
import '../../data/structure_builder/schema_models.dart';

/// Напрямую мапит единую схему [ResumeLayoutScheme] в байты .docx
/// без промежуточных моделей.
Future<Uint8List> buildResumeDocxBytes(ResumeLayoutScheme scheme) async {
  final builder = DocxDocumentBuilder()
    ..h1(scheme.fullName)
    ..p(scheme.position);

  // 1. Контакты и базовая информация (левая колонка)
  for (final slot in scheme.leftColumn) {
    _appendSlot(builder, slot);
  }

  // 2. Статус, образование, языки, хобби и т.д. (правая колонка)
  for (final slot in scheme.rightColumn) {
    _appendSlot(builder, slot);
  }

  // 3. Основные секции резюме
  for (final section in scheme.sections) {
    if (section.title != null && section.title!.isNotEmpty) {
      builder.h2(section.title!);
    }
    _appendSlot(builder, section);
  }

  final doc = builder.build();
  return DocxExporter().exportToBytes(doc);
}

void _appendSlot(DocxDocumentBuilder builder, ResumeSlot slot) {
  // Ссылка / контакт (LinkedText)
  if (slot.link != null) {
    builder.p(_formatLinkedText(slot.link!));
    return;
  }

  // Чипы (например, языки)
  if (slot.asChips && slot.items != null && slot.items!.isNotEmpty) {
    builder.p(slot.items!.join(' • '));
    return;
  }

  // Сгруппированные навыки (категория -> список)
  if (slot.groups != null) {
    for (final entry in slot.groups!.entries) {
      builder
        ..h3(entry.key)
        ..p(entry.value.join(', '));
    }
    return;
  }

  // Опыт работы (подставь/отформатируй поля твоего ExperienceRecord)
  if (slot.experiences != null) {
    for (final exp in slot.experiences!) {
      _appendExperience(builder, exp);
    }
    return;
  }

  // Сертификаты / тренинги
  if (slot.attachments != null) {
    for (final (name, _) in slot.attachments!) {
      builder.p('• $name');
    }
    return;
  }

  // Обычный текст (включая items.join(', ') при asChips == false)
  if (slot.text != null && slot.text!.isNotEmpty) {
    builder.p(slot.text!);
  }
}

String _formatLinkedText(LinkedText link) {
  return switch (link.type) {
    LinkType.email => 'Email: ${link.data}',
    LinkType.phone => 'Tel: ${link.data}',
    LinkType.telegram => 'Telegram: ${link.data}',
    LinkType.link || LinkType.none => link.data,
  };
}

void _appendExperience(DocxDocumentBuilder builder, ExperienceRecord exp) {
  // TODO: если в твоём typedef ExperienceRecord поля называются иначе,
  // подправь обращение к ним ниже (например, exp.company, exp.position, exp.period, exp.description).
  builder.p(exp.toString());
}