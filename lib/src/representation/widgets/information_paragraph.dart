import 'package:material_ui/material_ui.dart';
import 'package:resume/theme/materialvscupertino.dart';

/// A single expandable information section used by [DataProvider].
///
/// Contains an icon [image], a title [information], the content [data],
/// expansion state [isOpen], and optional nested [list] for leveled sections.
class InformationParagraph {
  /// Icon/image shown in the header.
  Image image;

  /// Title shown in the header.
  AdaptiveText information;

  /// Content widget shown in the expanded body.
  Widget data;

  /// Whether the section is currently expanded.
  bool isOpen;

  /// Whether this section has nested sub-items.
  bool isLeveled;

  /// Optional nested sub-items (only meaningful when [isLeveled] is true).
  List<InformationParagraph>? list;

  InformationParagraph({
    required Image image,
    required AdaptiveText information,
    required Widget data,
    List<InformationParagraph>? list,
    bool isLeveled = false,
    bool isOpen = true,
  })  : image = image,
       information = information,
       data = data,
       list = list,
       isLeveled = isLeveled,
       isOpen = isOpen;
}