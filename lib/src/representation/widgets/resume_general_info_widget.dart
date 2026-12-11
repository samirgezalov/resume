import 'package:material_ui/material_ui.dart';
import 'package:resume/assets/app_assets.dart';
import 'package:resume/src/representation/widgets/asset_viewer_dialog.dart';
import 'package:resume/src/representation/widgets/chip_widget.dart';
import 'package:resume/src/representation/widgets/single_line_info_widget.dart';

import '../../../localization/localization.dart';
import '../../data/structure_builder/schema.dart';
import '../../data/structure_builder/schema_models.dart';

class ResumeGeneralInfoWidget extends StatelessWidget with LanguagesMixin {
  ResumeGeneralInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = buildResumeLayoutScheme();

    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.2,
          child: GestureDetector(
            onTap: () => assetViewerDialog(
              context,
              image: Image.asset(scheme.avatarFullAsset),
            ),
            child: Image.asset(scheme.avatarPreviewAsset),
          ),
        ),
        _HeaderTitle(text: scheme.fullName),
        _HeaderTitle(text: scheme.position),
        const Divider(),
        // Expanded внутри Row обязателен, иначе две вложенные Column
        // не получают ограничений по ширине и ломают layout.
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final slot in scheme.leftColumn) _buildSlot(slot),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final slot in scheme.rightColumn) _buildSlot(slot),
                ],
              ),
            ),
          ],
        ),
        const Divider(),
      ],
    );
  }

  Widget _buildSlot(ResumeSlot slot) {
    final iconWidget = slot.icon != null ? Image.asset(slot.icon!) : Image.asset(AppAssets.status);

    if (slot.link != null) {
      return SingleLineInfoWidget(
        image: iconWidget,
        linkedText: slot.link,
      );
    }

    if (slot.asChips && slot.items != null) {
      return SingleLineInfoWidget(
        image: iconWidget,
        child: ChipWidget(items: slot.items!),
      );
    }

    return SingleLineInfoWidget(
      image: iconWidget,
      text: slot.text,
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  const _HeaderTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge,
        textAlign: TextAlign.center,
      ),
    );
  }
}