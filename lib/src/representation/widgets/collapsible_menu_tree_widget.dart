import 'package:material_ui/material_ui.dart';

import '../../data/models/collapsible_menu_item_model.dart';
import 'collapsible_menu_node_widget.dart';


/// Корневой виджет вложенного сворачиваемого меню.
class CollapsibleMenuTree extends StatelessWidget {
  const CollapsibleMenuTree({
    super.key,
    required this.items,
    required this.onToggleItem,
    required this.onToggleChildItem,
  });

  final List<CollapsibleMenuItem> items;
  final ValueChanged<int> onToggleItem;
  final void Function(int parentIndex, int childIndex) onToggleChildItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: List<Widget>.generate(items.length, (index) {
        return CollapsibleMenuNode(
          item: items[index],
          onToggle: () => onToggleItem(index),
          onToggleChild: (childIndex) => onToggleChildItem(index, childIndex),
        );
      }),
    );
  }
}