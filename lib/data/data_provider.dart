import 'package:material_ui/material_ui.dart';
import 'package:resume/assets/app_assets.dart';
import 'package:resume/localization/localization.dart';
import 'package:resume/theme/materialvscupertino.dart';


import 'certificate_dialog.dart';
import 'experience_item.dart';
import 'information_paragraph.dart';

class DataProvider extends ChangeNotifier {
  static DataProvider? _instance;

  /// Creates a [DataProvider] and registers it as the static instance.
  DataProvider._internal() {
    DataProvider._instance = this;
  }

  /// Creates a [DataProvider] instance.
  DataProvider() : this._internal();

  /// Static accessor that returns the singleton instance if one was created,
  /// otherwise returns null (the provider will be available once the widget tree
  /// is fully set up). Use [Provider.of<DataProvider>(context)] for reliable access.
  static DataProvider? get instance => _instance;

  /// Internal: sets the static instance reference. Used by the framework.
  static set instance(DataProvider? value) {
    _instance = value;
  }

  bool isExpanded = true;
  List<InformationParagraph> _items = [];
  bool _initialized = false;

  bool get isInitialized => _initialized;

  List<InformationParagraph> get items => List.unmodifiable(_items);

  /// Populates [_items] from localized strings.
  ///
  /// Does not call [notifyListeners()] by default when called from [initializeItems]
  /// to avoid rebuilding during widget build phase. Use [notify: true] for other callers.
  void dataPopulate(BuildContext context, {bool notify = true}) {
    if (_items.isEmpty) {
      _items = [
        InformationParagraph(
        image: Image.asset(AppAssets.personalAssessment),
        information: AdaptiveText(Strings.selfEvaluation()),
        data: AdaptiveText(Strings.contactData.selfEvaluationData),
      ),
        InformationParagraph(
          image: Image.asset(AppAssets.workExperience),
          information: AdaptiveText(Strings.workExperience()),
          data: AdaptiveText(Strings.workExperience()),
          isLeveled: true,
          list: Strings.experienceRecords
              .map((experience) => buildExperienceItem(context, experience))
              .toList(),
        ),
        // InformationParagraph(
        //   image: Image.asset(AppAssets.hobby),
        //   information: AdaptiveText(Strings.hobby()),
        //   data: AdaptiveText(Strings.contactData.hobbiesData.join(', ')),
        // ),
        InformationParagraph(
          image: Image.asset(AppAssets.skills),
          information: AdaptiveText(Strings.skills()),
          data: AdaptiveText(
            Strings.contactData.skillsData.entries
                .map((entry) => '${entry.key}: ${entry.value.join(', ')}')
                .join('\n'),
          ),
        ),
        InformationParagraph(
          image: Image.asset(AppAssets.achievement),
          information: AdaptiveText(Strings.honors()),
          data: AdaptiveText(Strings.contactData.honorsData.join(', ')),
        ),
        InformationParagraph(
          image: Image.asset(AppAssets.training),
          information: AdaptiveText(Strings.trainings()),
          data: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: Strings.contactData.trainings.map((training) {
              final (name, asset) = training;
              if (asset != null) {
                return Padding(
                  padding: const EdgeInsets.only(top: 6.0),
                  child: certificateOnTouchAlert(
                    context: context,
                    certificateName: name,
                    image: Image.asset(asset),
                  ),
                );
              }
              return AdaptiveText(name);
            }).toList(),
          ),
        ),
      ];
      _initialized = true;
      if (notify) {
        notifyListeners();
      }
    }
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
      notifyListeners();
    }
  }

  void refreshData() {
    _initialized = false;
    _items.clear();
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