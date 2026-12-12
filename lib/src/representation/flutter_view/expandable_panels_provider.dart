import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resume/theme/materialvscupertino.dart';

import '../../../assets/app_assets.dart';
import '../../data/structure_builder/scheme.dart';
import '../../data/structure_builder/scheme_models.dart';
import '../widgets/asset_viewer_dialog.dart';
import '../widgets/certificate_dialog.dart';
import '../widgets/chip_widget.dart';
import '../widgets/experience_item.dart';
import '../widgets/information_paragraph.dart';

class ExpandablePanelsProvider extends ChangeNotifier {
  static ExpandablePanelsProvider? _instance;

  /// Creates a [ExpandablePanelsProvider] and registers it as the static instance.
  ExpandablePanelsProvider._internal() {
    ExpandablePanelsProvider._instance = this;
  }

  /// Creates a [ExpandablePanelsProvider] instance.
  ExpandablePanelsProvider() : this._internal();

  /// Static accessor that returns the singleton instance if one was created,
  /// otherwise returns null (the provider will be available once the widget tree
  /// is fully set up). Use [Provider.of<DataProvider>(context)] for reliable access.
  static ExpandablePanelsProvider? get instance => _instance;

  /// Internal: sets the static instance reference. Used by the framework.
  static set instance(ExpandablePanelsProvider? value) {
    _instance = value;
  }

  bool isExpanded = true;
  List<InformationParagraph> _items = [];
  bool _initialized = false;
  ResumeLayoutScheme _layout = scheme;

  bool get isInitialized => _initialized;

  ResumeLayoutScheme get layout => _layout;

  List<InformationParagraph> get items => List.unmodifiable(_items);

  /// Populates [_items] from [ResumeLayoutScheme] sections.
  ///
  /// Does not call [notifyListeners()] by default when called from [initializeItems]
  /// to avoid rebuilding during widget build phase. Use [notify: true] for other callers.
  void dataPopulate(BuildContext context, {bool notify = true}) {
    if (_items.isEmpty) {
      _layout = scheme;
      _items = [
        for (final section in _layout.sections)
          _buildSectionParagraph(context, section),
      ];
      _initialized = true;
      if (notify) {
        notifyListeners();
      }
    }
  }

  InformationParagraph _buildSectionParagraph(
      BuildContext context,
      ResumeSlot section,
      ) {
    final headerText = section.title ?? '';
    final iconWidget = section.icon != null
        ? Image.asset(section.icon!)
        : Image.asset(AppAssets.status);

    if (section.experiences != null) {
      return InformationParagraph(
        image: iconWidget,
        information: AdaptiveText(headerText),
        data: AdaptiveText(headerText),
        isLeveled: true,
        list: section.experiences!
            .map((experience) => buildExperienceItem(context, experience))
            .toList(),
      );
    }

    if (section.groups != null) {
      final entries = section.groups!.entries.toList();
      return InformationParagraph(
        image: iconWidget,
        information: AdaptiveText(headerText),
        data: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < entries.length; i++) ...[
              Padding(
                padding: EdgeInsets.only(top: i == 0 ? 2 : 4, bottom: 6),
                child: DefaultTextStyle.merge(
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  child: AdaptiveText(entries[i].key),
                ),
              ),
              ChipWidget(items: entries[i].value),
              if (i < entries.length - 1)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Divider(
                    height: 1,
                    thickness: 0.7,
                    indent: 8,
                    endIndent: 8,
                  ),
                ),
            ],
          ],
        ),
      );
    }

    if (section.attachments != null) {
      return InformationParagraph(
        image: iconWidget,
        information: AdaptiveText(headerText),
        data: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final training in section.attachments!)
              _buildAttachmentRow(context, training),
          ],
        ),
      );
    }

    if (section.asChips && section.items != null) {
      return InformationParagraph(
        image: iconWidget,
        information: AdaptiveText(headerText),
        data: ChipWidget(items: section.items!),
      );
    }

    if (section.items != null) {
      return InformationParagraph(
        image: iconWidget,
        information: AdaptiveText(headerText),
        data: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final item in section.items!)
              if (item.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Text(
                          '•',
                          style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Flexible(
                        fit: FlexFit.loose,
                        child: AdaptiveText(item),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      );
    }

    return InformationParagraph(
      image: iconWidget,
      information: AdaptiveText(headerText),
      data: AdaptiveText(section.text ?? ''),
    );
  }

  Widget _buildAttachmentRow(
      BuildContext context,
      (String, String?) training,
      ) {
    final (name, asset) = training;
    final hasAsset = asset != null && asset.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Text(
              '•',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Flexible(
            fit: FlexFit.loose,
            child: AdaptiveText(name),
          ),
          if (hasAsset) ...[
            const SizedBox(width: 8),
            SizedBox(
              width: 36,
              height: 36,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.image_outlined, size: 20),
                onPressed: () => assetViewerDialog(
                  context,
                  image: Image.asset(asset),
                  title: name,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void openOrCloseAll() {
    isExpanded = !isExpanded;
    for (final element in _items) {
      element.isOpen = isExpanded;
      if (element.isLeveled && element.list != null) {
        for (final subElement in element.list!) {
          subElement.isOpen = isExpanded;
        }
      }
    }
    notifyListeners();
  }

  void initializeItems(BuildContext context) {
    if (!_initialized) {
      dataPopulate(context, notify: false);
      _initialized = true;
      // Уведомление слушателей перенесено за пределы текущего кадра, иначе
      // notifyListeners() → markNeedsBuild() срабатывает во время фазы build
      // виджета и порождает ошибку "setState() or markNeedsBuild() called during build".
      SchedulerBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }
  }

  // TODO: удалить если нигде не вызывается напрямую — заменён на refreshLocaleAndData()
  void refreshData() {
    _initialized = false;
    _items.clear();
    _layout = scheme;
    notifyListeners();
  }

  // TODO: удалить если не требуется отдельный вызов без сброса _items
  void refreshLayoutOnly() {
    _layout = scheme;
    notifyListeners();
  }

  void openItem(int itemNumber) {
    _items[itemNumber].isOpen = !_items[itemNumber].isOpen;
    notifyListeners();
  }

  void openSubItem(int itemNumber, int subItemNumber) {
    if (_items[itemNumber].list != null) {
      _items[itemNumber].list![subItemNumber].isOpen =
      !_items[itemNumber].list![subItemNumber].isOpen;
    }
    notifyListeners();
  }
}