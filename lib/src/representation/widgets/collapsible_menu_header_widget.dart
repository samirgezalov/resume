import 'package:material_ui/material_ui.dart';

/// Шапка пункта меню: опциональная картинка слева, текст и стрелочка справа.
class CollapsibleMenuHeader extends StatelessWidget {
  const CollapsibleMenuHeader({
    super.key,
    required this.title,
    required this.isExpanded,
    required this.onTap,
    this.leading,
  });

  final String title;
  final bool isExpanded;
  final VoidCallback onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              // Картинка рендерится только если передана.
              if (leading != null) ...[
                SizedBox(
                  width: 36,
                  height: 36,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: leading,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              // Expanded не даёт длинному заголовку вызвать overflow в Row.
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                  softWrap: true,
                ),
              ),
              const SizedBox(width: 8),
              // Стрелочка состояния открыто/закрыто справа.
              Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              ),
            ],
          ),
        ),
      ),
    );
  }
}