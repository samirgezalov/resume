import 'package:material_ui/material_ui.dart';
import 'package:resume/src/representation/widgets/slot_preview_block_widget.dart';

import '../../data/structure_builder/scheme_models.dart';

class ResumeSchemePreviewBody extends StatelessWidget {
  const ResumeSchemePreviewBody({required this.scheme});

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
                      SlotPreviewBlock(slot: slot, isCompact: true),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final slot in scheme.rightColumn)
                      SlotPreviewBlock(slot: slot, isCompact: true),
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
          SlotPreviewBlock(slot: section, isCompact: false),
        ],
      ],
    );
  }
}