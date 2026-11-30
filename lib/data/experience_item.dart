import 'package:material_ui/material_ui.dart';
import 'package:resume/assets/app_assets.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:resume/localization/localization.dart';

import '../src/data/models/data_models.dart';
import 'information_paragraph.dart';

/// Builds an [InformationParagraph] for a single work [experience].
///
/// The returned paragraph can be used as a nested item inside a leveled
/// [InformationParagraph].
InformationParagraph buildExperienceItem(
  BuildContext context,
  ExperienceRecord experience,
) {
  return InformationParagraph(
    image: Image.asset(experience.iconAsset ?? AppAssets.workExperience),
    information: AdaptiveText(experience.company),
    data: Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.work, size: 20),
              const SizedBox(width: 8),
              Text(
                experience.position,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.date_range, size: 20),
              const SizedBox(width: 8),
              Text(experience.period),
              if (experience.duration.isNotEmpty) ...[
                const SizedBox(width: 16),
                Text('(${Strings.duration()}: ${experience.duration})'),
              ],
            ],
          ),
          const SizedBox(height: 8),
          if (experience.responsibilities.isNotEmpty) ...[
            Text(
              Strings.responsibilities(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            ...experience.responsibilities.map((responsibility) => Padding(
                  padding: const EdgeInsets.only(left: 16.0, top: 2.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(child: Text(responsibility)),
                    ],
                  ),
                )),
            const SizedBox(height: 8),
          ],
          if (experience.skills.isNotEmpty) ...[
            Text(
              Strings.skills(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: experience.skills
                  .map((skill) => Chip(
                        label: Text(skill),
                        backgroundColor: Theme.of(context)
                            .primaryColor
                            .withValues(alpha: 0.1),
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    ),
  );
}