import 'package:material_ui/material_ui.dart';

/// Модель элемента вложенного сворачиваемого меню.
class CollapsibleMenuItem {
  const CollapsibleMenuItem({
    required this.title,
    this.leading,
    this.body,
    this.children = const [],
    this.isExpanded = false,
  });

  /// Заголовок пункта меню.
  final String title;

  /// Необязательная картинка или иконка слева от заголовка.
  final Widget? leading;

  /// Содержимое для конечного (листового) пункта, если нет вложенных [children].
  final Widget? body;

  /// Вложенные пункты меню (если не пусто — пункт работает как ветка дерева).
  final List<CollapsibleMenuItem> children;

  /// Состояние раскрытия текущего пункта.
  final bool isExpanded;

  /// Есть ли у пункта дочерние элементы.
  bool get hasChildren => children.isNotEmpty;
}