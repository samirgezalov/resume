import 'package:flutter/material.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:resume/assets/app_assets.dart';
import 'package:resume/widgets/experience_widget.dart';
import 'package:resume/widgets/certificate_image.dart';
import 'package:url_launcher/url_launcher.dart';

import 'localization/localization.dart';

class DataProvider with ChangeNotifier {
  static DataProvider? _instance;
  bool isExpanded = true;
  List<InformationParagraph> _items = [];
  bool _initialized = false;

  bool get isInitialized => _initialized;

  // Singleton pattern
  static DataProvider get instance {
    _instance ??= DataProvider._();
    return _instance!;
  }

  DataProvider._();

  // Public constructor for Provider
  DataProvider() {
    _instance = this;
  }

  

  void dataPopulate() {
    if (_items.isEmpty) {
      // Опыт работы должен быть первым
      _items = [
        InformationParagraph(Image.asset(AppAssets.workExperience), AdaptiveText(Strings.workExperience()),
            Container(
              child: ExperienceWidget(),
            )),
        InformationParagraph(
            Image.asset(AppAssets.status), AdaptiveText(Strings.status()),
            AdaptiveText(Strings.statusData())),
        InformationParagraph(Image.asset(AppAssets.personalAssessment),
            AdaptiveText(Strings.selfEvaluation()),
            AdaptiveText(Strings.contactData.selfEvaluationData)),
        InformationParagraph(
            Image.asset(AppAssets.hobby), AdaptiveText(Strings.hobby()),
            AdaptiveText(Strings.contactData.hobbiesData.join(', '))),
        InformationParagraph(
            Image.asset(AppAssets.skills), AdaptiveText(Strings.skills()),
            AdaptiveText(Strings.contactData.skillsData.entries.map((entry) => '${entry.key}: ${entry.value.join(', ')}').join('\n'))),
        InformationParagraph(
            Image.asset(AppAssets.achievement), AdaptiveText(Strings.honors()),
            AdaptiveText(Strings.contactData.honorsData.join(', '))),
        InformationParagraph(
            Image.asset(AppAssets.training), AdaptiveText(Strings.trainings()),
            AdaptiveText(Strings.trainings()),
            isLeveled: true,
            list: [
              InformationParagraph(
                  Image.asset(AppAssets.dev),
                  AdaptiveText(Strings.development()),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: Strings.contactData.trainings.map((training) {
                      final (name, asset) = training;
                      if (asset != null) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 6.0),
                          child: CertificateImage(
                            imagePath: asset,
                            title: name,
                          ),
                        );
                      }
                      return AdaptiveText(name);
                    }).toList(),
                  )
              ),
            ]),
      ];
      _initialized = true;
      notifyListeners();
    }
  }
  void openOrCloseAll() {
    isExpanded = !isExpanded;
    _items.forEach((element) {
      element.isOpen = isExpanded;
      if (element.isLeveled && element.list != null)
        element.list!.forEach((subElement) {
          subElement.isOpen = isExpanded;
        });
    });
    notifyListeners();
  }

  List<InformationParagraph> get items {
    return _items;
  }

  void initializeItems() {
    if (!_initialized) {
      dataPopulate();
      _initialized = true;
      notifyListeners();
    }
  }

  /// Пересобирает данные при смене языка
  void refreshData() {
    _initialized = false;
    _items.clear();
    notifyListeners();
  }

  set items(var items) {
    _items = items;
    print("changed");
    notifyListeners();
  }

  void openItem(int itemNumber) {
    _items[itemNumber].isOpen = !_items[itemNumber].isOpen;
    notifyListeners();
  }

  void openSubItem(int itemNumber, int subItemNumber) {
    if (_items[itemNumber].list != null)
      _items[itemNumber].list![subItemNumber].isOpen = !_items[itemNumber].list![subItemNumber].isOpen;
    notifyListeners();
  }

  Widget workExperience(BuildContext context, String dates, String position, String asset, String data) {
    return Align(
      alignment: Alignment.topLeft,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AdaptiveText(
          dates,
          // style: Theme.of(context).textTheme.headline5,
          // style: AdaptiveTheme.of(context).theme.textTheme.headline5,
          textScaleFactor: MediaQuery.textScalerOf(context).scale(1.2),
        ),
        AdaptiveText(
          position,
          // style: Theme.of(context).textTheme.headline4,
          // style: AdaptiveTheme.of(context).theme.textTheme.headline4,

          textScaleFactor: MediaQuery.textScalerOf(context).scale(1.2),
        ),
        AdaptiveText(
          asset,
          // style: Theme.of(context).textTheme.headline5,
          textScaleFactor: MediaQuery.textScalerOf(context).scale(1.0),
        ),
        AdaptiveText(
          data,
          // style: Theme.of(context).textTheme.bodyText1,
          textScaleFactor: MediaQuery.textScalerOf(context).scale(1.0),
        ),
      ]),
    );
  }
}

class InformationParagraph {
  Image image;
  AdaptiveText information;
  Widget data;
  bool isOpen = true;
  bool isLeveled;
  List<InformationParagraph>? list;

  InformationParagraph(this.image, this.information, this.data, {this.list, this.isLeveled = false});
// set isOpen(bool isOpen) {
//   _isOpen = isOpen;
//   // notifyListeners();
// }

// get isOpen {
//   return _isOpen;
// }
}

Widget certificateOnTouchAlert(BuildContext context, String certificateName, Image image, {String? url}) {
  return TextButton(
    onPressed: () {
      showDialog<void>(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext context) {
          return AlertDialog(
            title: TextButton(
                onPressed: () {
                  if (url != null) launchUrl(Uri.parse(url));
                  // if (url != null) launchUrl(Uri.dataFromString(url));
                },
                child: AdaptiveText(certificateName)),
            content: Stack(children: [
              Center(child: CircularProgressIndicator()),
              Center(child: SingleChildScrollView(child: InteractiveViewer(child: image))),
            ]),
            actions: <Widget>[
              TextButton(
                child: Text(Strings.ok()),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    },
    child: AdaptiveText(certificateName),
  );
}
