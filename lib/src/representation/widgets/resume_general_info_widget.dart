import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resume/assets/app_assets.dart';
import 'package:resume/src/representation/widgets/asset_viewer_dialog.dart';
import 'package:resume/src/representation/widgets/chip_widget.dart';
import 'package:resume/src/representation/widgets/single_line_info_widget.dart';

import '../../../localization/localization.dart';
import '../../data/structure_builder/scheme.dart';
import '../../data/structure_builder/scheme_models.dart';

class ResumeGeneralInfoWidget extends StatelessWidget with LanguagesMixin {
  ResumeGeneralInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isLandscape = size.width >= size.height;
    final slots = <ResumeSlot>[
      ...scheme.leftColumn,
      ...scheme.rightColumn,
    ];

    return Column(
      children: [
        SizedBox(
          height: size.height * 0.2,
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
        MasonryGridView.count(
          crossAxisCount: isLandscape ? 2 : 1,
          mainAxisSpacing: 4,
          crossAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: slots.length,
          itemBuilder: (context, index) => _buildSlot(slots[index]),
        ),
        const Divider(),
      ],
    );
  }

  Widget _buildSlot(ResumeSlot slot) {
    final iconWidget = slot.icon != null
        ? Image.asset(slot.icon!)
        : Image.asset(AppAssets.status);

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