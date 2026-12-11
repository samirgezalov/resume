




import 'package:material_ui/material_ui.dart';

import '../../data/models/data_models.dart';
import '../../data/structure_builder/schema_models.dart';
import 'chips_wrap_widget.dart';

class SlotPreviewBlock extends StatelessWidget {
  const SlotPreviewBlock({
    required this.slot,
    required this.isCompact,
  });

  final ResumeSlot slot;
  final bool isCompact;

  String _formatLink(LinkedText link) {
    return switch (link.type) {
      LinkType.email => 'Email: ${link.data}',
      LinkType.phone => 'Tel: ${link.data}',
      LinkType.telegram => 'Telegram: ${link.data}',
      LinkType.link || LinkType.none => link.data,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconSize = isCompact ? 16.0 : 18.0;

    Widget? leadingIcon;
    if (slot.icon != null && slot.icon!.isNotEmpty) {
      leadingIcon = Padding(
        padding: const EdgeInsets.only(right: 8, top: 2),
        child: Image.asset(
          slot.icon!,
          width: iconSize,
          height: iconSize,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      );
    }

    // Явные чипы (например, языки)
    if (slot.asChips && slot.items != null && slot.items!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (leadingIcon != null) leadingIcon,
            Expanded(child: ChipsWrap(items: slot.items!)),
          ],
        ),
      );
    }

    // Сгруппированные блоки/навыки: сначала заголовок блока, затем его элементы как чипы
    if (slot.groups != null && slot.groups!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final entry in slot.groups!.entries) ...[
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 6),
                child: Text(
                  entry.key,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ChipsWrap(items: entry.value),
              const SizedBox(height: 6),
            ],
          ],
        ),
      );
    }

    // Опыт работы: заголовок, обязанности, стек как чипы
    if (slot.experiences != null && slot.experiences!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final exp in slot.experiences!) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (exp.iconAsset != null && exp.iconAsset!.isNotEmpty) ...[
                    Image.asset(
                      exp.iconAsset!,
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                    const SizedBox.shrink(),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      [
                        if (exp.position.trim().isNotEmpty) exp.position.trim(),
                        if (exp.company.trim().isNotEmpty) exp.company.trim(),
                        if (exp.period.trim().isNotEmpty)
                          exp.duration.trim().isNotEmpty
                              ? '(${exp.period.trim()} • ${exp.duration.trim()})'
                              : '(${exp.period.trim()})',
                      ].join(' — '),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              for (final resp in exp.responsibilities)
                if (resp.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 2),
                    child: Text('• ${resp.trim()}'),
                  ),
              if (exp.skills.isNotEmpty) ...[
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 16, bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TODO: вынести метку стека/технологий из локализации/модели вместо хардкода 'Стек'
                      Text(
                        'Стек',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ChipsWrap(items: exp.skills),
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
      );
    }

    // Сертификаты / вложения с картинками
    if (slot.attachments != null && slot.attachments!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (name, assetPath) in slot.attachments!) ...[
              Text(
                '• $name',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (assetPath != null && assetPath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 14, top: 6, bottom: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      assetPath,
                      width: 240,
                      height: 150,
                      fit: BoxFit.contain,
                      alignment: Alignment.centerLeft,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ),
            ],
          ],
        ),
      );
    }

    // Ссылка или обычный текст с иконкой
    final contentText =
    slot.link != null ? _formatLink(slot.link!) : (slot.text ?? '');
    if (contentText.isEmpty && leadingIcon == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: isCompact ? 8 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leadingIcon != null) leadingIcon,
          if (contentText.isNotEmpty)
            Expanded(
              child: Text(
                contentText,
                style: theme.textTheme.bodyMedium,
              ),
            ),
        ],
      ),
    );
  }
}