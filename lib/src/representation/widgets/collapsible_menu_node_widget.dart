import 'package:material_ui/material_ui.dart';
import '../../data/models/collapsible_menu_item_model.dart';
import 'collapsible_menu_header_widget.dart';


/// Один сворачиваемый узел меню: может раскрывать либо вложенные пункты, либо контент.
class CollapsibleMenuNode extends StatelessWidget {
  const CollapsibleMenuNode({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onToggleChild,
    this.depth = 0,
  });

  final CollapsibleMenuItem item;
  final VoidCallback onToggle;
  final ValueChanged<int> onToggleChild;
  final int depth;

  @override
  Widget build(BuildContext context) {
    // Лёгкий отступ слева для визуальной иерархии вложенных уровней.
    final indent = depth * 16.0;

    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CollapsibleMenuHeader(
            title: item.title,
            leading: item.leading,
            isExpanded: item.isExpanded,
            onTap: onToggle,
          ),
          if (item.isExpanded) _buildExpandedContent(),
        ],
      ),
    );
  }

  Widget _buildExpandedContent() {
    if (item.hasChildren) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List<Widget>.generate(item.children.length, (childIndex) {
          final childItem = item.children[childIndex];
          return CollapsibleMenuNode(
            item: childItem,
            depth: depth + 1,
            onToggle: () => onToggleChild(childIndex),
            onToggleChild: (_) {
              // Для более глубокой вложенности можно расширить путь индексов при необходимости.
            },
          );
        }),
      );
    }

    if (item.body != null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
        child: item.body,
      );
    }

    return const SizedBox.shrink();
  }
}