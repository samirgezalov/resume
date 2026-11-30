import 'package:material_ui/material_ui.dart';

class ChipWidget extends StatelessWidget {
  const ChipWidget({
    super.key,
    required this.items,
  });

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: items
            .map((skill) {
              String text = skill;
              // if(text.endsWith(',')) {
              //   text.re
              // }
              return Chip(
                  label: Text(skill),
                  backgroundColor:
                      Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                );
            },
        )
            .toList());
  }
}
