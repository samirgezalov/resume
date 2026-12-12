import 'dart:math' as math;
import 'dart:ui';

import 'package:docx_creator/docx_creator.dart';
import 'package:flutter/services.dart';
import 'package:resume/src/data/base/common.dart';

import '../../data/models/data_models.dart';
import '../../data/structure_builder/scheme_models.dart';

class _DocxLayoutMetrics {
  static const double avatarSize = 84;
  static const double columnIconSize = 14;
  static const double sectionIconSize = 16;
  static const double experienceIconSize = 16;
  static const double attachmentMaxWidth = 180;
  static const double attachmentMaxHeight = 120;
}

({double width, double height}) _fitBounds({
  required double sourceW,
  required double sourceH,
  required double maxW,
  required double maxH,
}) {
  final w = sourceW > 0 ? sourceW : maxW;
  final h = sourceH > 0 ? sourceH : maxH;
  final scale = math.min(maxW / w, maxH / h).clamp(0.0, 1.0);
  return (
  width: math.max(1, w * scale),
  height: math.max(1, h * scale),
  );
}

String _imageExtensionFromPath(String assetPath) {
  final lower = assetPath.toLowerCase();
  if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'jpg';
  if (lower.endsWith('.gif')) return 'gif';
  if (lower.endsWith('.bmp')) return 'bmp';
  return 'png';
}

Future<({Uint8List bytes, String ext, double width, double height})?>
_loadNormalizedImage(
    String assetPath, {
      required double maxWidth,
      required double maxHeight,
    }) async {
  try {
    final data = await rootBundle.load(assetPath);
    final bytes =
    data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    if (bytes.isEmpty) return null;

    final codec = await instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final srcW = frame.image.width.toDouble();
    final srcH = frame.image.height.toDouble();
    frame.image.dispose();
    codec.dispose();

    final fitted = _fitBounds(
      sourceW: srcW,
      sourceH: srcH,
      maxW: maxWidth,
      maxH: maxHeight,
    );

    return (
    bytes: bytes,
    ext: _imageExtensionFromPath(assetPath),
    width: fitted.width,
    height: fitted.height,
    );
  } catch (_) {
    return null;
  }
}

List<DocxInline> _buildChipRuns(
    List<String> items, {
      List<DocxInline> prefix = const [],
    }) {
  final filtered =
  items.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
  if (filtered.isEmpty) return [];

  final runs = <DocxInline>[...prefix];
  for (var i = 0; i < filtered.length; i++) {
    if (i > 0) runs.add(DocxText('  '));
    // TODO: подставь свой цвет/стиль чипа вместо дефолтного оформления
    runs.add(
      DocxText(
        ' ${filtered[i]} ',
        fontWeight: DocxFontWeight.bold,
      ),
    );
  }
  return runs;
}

Future<Uint8List> buildResumeDocxBytes(ResumeLayoutScheme scheme) async {
  final builder = DocxDocumentBuilder();

  final avatarPath = scheme.avatarFullAsset.isNotEmpty
      ? scheme.avatarFullAsset
      : scheme.avatarPreviewAsset;
  final avatar = avatarPath.isNotEmpty
      ? await _loadNormalizedImage(
    avatarPath,
    maxWidth: _DocxLayoutMetrics.avatarSize,
    maxHeight: _DocxLayoutMetrics.avatarSize,
  )
      : null;

  final headerLeftChildren = <DocxBlock>[];
  if (avatar != null) {
    headerLeftChildren.add(
      DocxImage(
        bytes: avatar.bytes,
        extension: avatar.ext,
        width: avatar.width,
        height: avatar.height,
        align: DocxAlign.left,
      ),
    );
  } else {
    headerLeftChildren.add(DocxParagraph.text(''));
  }

  final headerRightChildren = <DocxBlock>[
    DocxParagraph(
      children: [
        DocxText(
          scheme.fullName,
          fontSize: 22,
          fontWeight: DocxFontWeight.bold,
        ),
      ],
    ),
    DocxParagraph(
      children: [
        // TODO: при необходимости вынести цвет вторичного текста в тему/конфиг
        DocxText(
          scheme.position,
          fontSize: 13,
        ),
      ],
    ),
  ];

  builder.add(
    DocxTable(
      style: DocxTableStyle.plain,
      rows: [
        DocxTableRow(
          cells: [
            DocxTableCell(
              marginRight: 160,
              marginBottom: 120,
              children: headerLeftChildren,
            ),
            DocxTableCell(
              marginLeft: 120,
              marginBottom: 120,
              children: headerRightChildren,
            ),
          ],
        ),
      ],
    ),
  );

  if (scheme.leftColumn.isNotEmpty || scheme.rightColumn.isNotEmpty) {
    final leftBlocks = await _buildColumnBlocks(scheme.leftColumn);
    final rightBlocks = await _buildColumnBlocks(scheme.rightColumn);

    builder.add(
      DocxTable(
        style: DocxTableStyle.plain,
        rows: [
          DocxTableRow(
            cells: [
              DocxTableCell(
                marginRight: 200,
                marginTop: 80,
                marginBottom: 120,
                children: leftBlocks.isNotEmpty
                    ? leftBlocks
                    : [DocxParagraph.text('')],
              ),
              DocxTableCell(
                marginLeft: 200,
                marginTop: 80,
                marginBottom: 120,
                children: rightBlocks.isNotEmpty
                    ? rightBlocks
                    : [DocxParagraph.text('')],
              ),
            ],
          ),
        ],
      ),
    );
  }

  for (final section in scheme.sections) {
    final sectionBlocks = await _buildSectionBlocks(section);
    for (final block in sectionBlocks) {
      builder.add(block);
    }
  }

  final doc = builder.build();
  return DocxExporter().exportToBytes(doc);
}

Future<List<DocxBlock>> _buildColumnBlocks(List<ResumeSlot> slots) async {
  final blocks = <DocxBlock>[];
  for (final slot in slots) {
    blocks.addAll(
      await _buildSlotBlocks(
        slot,
        iconSize: _DocxLayoutMetrics.columnIconSize,
      ),
    );
  }
  return blocks;
}

Future<List<DocxBlock>> _buildSectionBlocks(ResumeSlot section) async {
  final blocks = <DocxBlock>[];

  if (section.title != null && section.title!.isNotEmpty) {
    final runs = <DocxInline>[];
    if (section.icon != null && section.icon!.isNotEmpty) {
      final icon = await _loadNormalizedImage(
        section.icon!,
        maxWidth: _DocxLayoutMetrics.sectionIconSize,
        maxHeight: _DocxLayoutMetrics.sectionIconSize,
      );
      if (icon != null) {
        runs.add(
          DocxInlineImage(
            bytes: icon.bytes,
            extension: icon.ext,
            width: icon.width,
            height: icon.height,
          ),
        );
        runs.add(DocxText('  '));
      }
    }
    runs.add(
      DocxText(
        section.title!,
        fontSize: 15,
        fontWeight: DocxFontWeight.bold,
      ),
    );
    blocks.add(DocxParagraph(children: runs));
  }

  blocks.addAll(
    await _buildSlotBlocks(
      section,
      iconSize: _DocxLayoutMetrics.sectionIconSize,
    ),
  );
  return blocks;
}

Future<List<DocxBlock>> _buildSlotBlocks(
    ResumeSlot slot, {
      required double iconSize,
    }) async {
  final blocks = <DocxBlock>[];

  final slotIcon = (slot.icon != null && slot.icon!.isNotEmpty)
      ? await _loadNormalizedImage(
    slot.icon!,
    maxWidth: iconSize,
    maxHeight: iconSize,
  )
      : null;

  List<DocxInline> withOptionalIcon(List<DocxInline> textRuns) {
    if (slotIcon == null) return textRuns;
    return [
      DocxInlineImage(
        bytes: slotIcon.bytes,
        extension: slotIcon.ext,
        width: slotIcon.width,
        height: slotIcon.height,
      ),
      DocxText('  '),
      ...textRuns,
    ];
  }

  if (slot.link != null) {
    blocks.add(
      DocxParagraph(
        children: withOptionalIcon([
          DocxText(_formatLinkedText(slot.link!)),
        ]),
      ),
    );
    return blocks;
  }

  if (slot.asChips && slot.items != null && slot.items!.isNotEmpty) {
    final chipRuns = _buildChipRuns(
      slot.items!,
      prefix: slotIcon != null
          ? [
        DocxInlineImage(
          bytes: slotIcon.bytes,
          extension: slotIcon.ext,
          width: slotIcon.width,
          height: slotIcon.height,
        ),
        DocxText('  '),
      ]
          : const [],
    );
    if (chipRuns.isNotEmpty) {
      blocks.add(DocxParagraph(children: chipRuns));
    }
    return blocks;
  }

  // Обычный список пунктов (например, honorsData в секциях или hobbiesData в колонке)
  if (slot.items != null && slot.items!.isNotEmpty) {
    final filtered =
    slot.items!.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    if (filtered.isNotEmpty) {
      if (slotIcon != null && (slot.title == null || slot.title!.isEmpty)) {
        blocks.add(
          DocxParagraph(
            children: withOptionalIcon([DocxText(filtered.join(', '))]),
          ),
        );
      } else {
        for (final item in filtered) {
          blocks.add(
            DocxParagraph(
              children: [
                DocxText('• ', fontWeight: DocxFontWeight.bold),
                DocxText(item),
              ],
            ),
          );
        }
      }
    }
    return blocks;
  }

  // Сгруппированные блоки: название блока, затем его элементы как чипы
  if (slot.groups != null && slot.groups!.isNotEmpty) {
    for (final entry in slot.groups!.entries) {
      blocks.add(
        DocxParagraph(
          children: [
            DocxText(
              entry.key,
              fontWeight: DocxFontWeight.bold,
            ),
          ],
        ),
      );
      final groupChips = _buildChipRuns(entry.value);
      if (groupChips.isNotEmpty) {
        blocks.add(DocxParagraph(children: groupChips));
      }
    }
    return blocks;
  }

  if (slot.experiences != null && slot.experiences!.isNotEmpty) {
    for (final exp in slot.experiences!) {
      blocks.addAll(await _buildExperienceBlocks(exp));
    }
    return blocks;
  }

  if (slot.attachments != null && slot.attachments!.isNotEmpty) {
    for (final (name, assetPath) in slot.attachments!) {
      blocks.add(
        DocxParagraph(
          children: [
            DocxText('• ', fontWeight: DocxFontWeight.bold),
            DocxText(name),
          ],
        ),
      );
      if (assetPath != null && assetPath.isNotEmpty) {
        final certImg = await _loadNormalizedImage(
          assetPath,
          maxWidth: _DocxLayoutMetrics.attachmentMaxWidth,
          maxHeight: _DocxLayoutMetrics.attachmentMaxHeight,
        );
        if (certImg != null) {
          blocks.add(
            DocxImage(
              bytes: certImg.bytes,
              extension: certImg.ext,
              width: certImg.width,
              height: certImg.height,
              align: DocxAlign.left,
            ),
          );
        }
      }
    }
    return blocks;
  }

  if (slot.text != null && slot.text!.isNotEmpty) {
    blocks.add(
      DocxParagraph(
        children: withOptionalIcon([DocxText(slot.text!)]),
      ),
    );
  }

  return blocks;
}

Future<List<DocxBlock>> _buildExperienceBlocks(ExperienceRecord exp) async {
  final blocks = <DocxBlock>[];
  final headerRuns = <DocxInline>[];

  if (exp.iconAsset != null && exp.iconAsset!.isNotEmpty) {
    final expIcon = await _loadNormalizedImage(
      exp.iconAsset!,
      maxWidth: _DocxLayoutMetrics.experienceIconSize,
      maxHeight: _DocxLayoutMetrics.experienceIconSize,
    );
    if (expIcon != null) {
      headerRuns.add(
        DocxInlineImage(
          bytes: expIcon.bytes,
          extension: expIcon.ext,
          width: expIcon.width,
          height: expIcon.height,
        ),
      );
      headerRuns.add(DocxText('  '));
    }
  }

  final titleParts = <String>[
    if (exp.position.trim().isNotEmpty) exp.position.trim(),
    if (exp.company.trim().isNotEmpty) exp.company.trim(),
  ];
  if (titleParts.isNotEmpty) {
    headerRuns.add(
      DocxText(
        titleParts.join(' — '),
        fontWeight: DocxFontWeight.bold,
      ),
    );
  }

  final periodLabel = exp.duration.trim().isNotEmpty
      ? '${exp.period} (${exp.duration})'
      : exp.period;
  if (periodLabel.trim().isNotEmpty) {
    headerRuns.add(
      DocxText('  •  ${periodLabel.trim()}'),
    );
  }

  if (headerRuns.isNotEmpty) {
    blocks.add(DocxParagraph(children: headerRuns));
  }

  for (final responsibility in exp.responsibilities) {
    final trimmed = responsibility.trim();
    if (trimmed.isNotEmpty) {
      blocks.add(
        DocxParagraph(
          children: [
            DocxText('  • '),
            DocxText(trimmed),
          ],
        ),
      );
    }
  }

  if (exp.skills.isNotEmpty) {
    // TODO: вынести метку стека/технологий из локализации/модели вместо хардкода 'Стек:'
    blocks.add(
      DocxParagraph(
        children: [
          DocxText('  Стек: ', fontWeight: DocxFontWeight.bold),
          ..._buildChipRuns(exp.skills),
        ],
      ),
    );
  }

  return blocks;
}

String _formatLinkedText(LinkedText link) {
  return switch (link.type) {
    LinkType.email => 'Email: ${link.data}',
    LinkType.phone => 'Tel: ${link.data}',
    LinkType.telegram => 'Telegram: ${link.data}',
    LinkType.link || LinkType.none => link.data,
  };
}