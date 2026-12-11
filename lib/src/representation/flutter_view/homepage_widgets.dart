part of 'myhomepage.dart';

class _ChipsWrap extends StatelessWidget {
  const _ChipsWrap({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered =
    items.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    if (filtered.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        for (final item in filtered)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              item,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSecondaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

class _ResumeSchemePreviewBody extends StatelessWidget {
  const _ResumeSchemePreviewBody({required this.scheme});

  final ResumeLayoutScheme scheme;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final avatarAsset = scheme.avatarFullAsset.isNotEmpty
        ? scheme.avatarFullAsset
        : scheme.avatarPreviewAsset;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (avatarAsset.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  avatarAsset,
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(scheme.fullName, style: textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text(scheme.position, style: textTheme.titleMedium),
                ],
              ),
            ),
          ],
        ),
        const Divider(height: 24),
        if (scheme.leftColumn.isNotEmpty || scheme.rightColumn.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final slot in scheme.leftColumn)
                      _SlotPreviewBlock(slot: slot, isCompact: true),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final slot in scheme.rightColumn)
                      _SlotPreviewBlock(slot: slot, isCompact: true),
                  ],
                ),
              ),
            ],
          ),
        for (final section in scheme.sections) ...[
          const Divider(height: 24),
          if (section.title != null && section.title!.isNotEmpty) ...[
            Row(
              children: [
                if (section.icon != null && section.icon!.isNotEmpty) ...[
                  Image.asset(
                    section.icon!,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(section.title!, style: textTheme.titleLarge),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          _SlotPreviewBlock(slot: section, isCompact: false),
        ],
      ],
    );
  }
}

class _SlotPreviewBlock extends StatelessWidget {
  const _SlotPreviewBlock({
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
            Expanded(child: _ChipsWrap(items: slot.items!)),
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
              _ChipsWrap(items: entry.value),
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
                      _ChipsWrap(items: exp.skills),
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