import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'assets/app_assets.dart';
import 'localization/localization.dart';


class Mainframe extends StatelessWidget with LanguagesMixin {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      children: [
        SizedBox(
            height: MediaQuery.of(context).size.height * 0.2,
            child: GestureDetector(
                onTap: () {
                  showDialog<void>(
                    context: context,
                    barrierDismissible: true,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        // title: const Text('AlertDialog Title'),
                        content: SingleChildScrollView(
                          child: InteractiveViewer(
                            child: Image.asset(AppAssets.photo_mini),
                          ),
                        ),
                        actions: <Widget>[
                          TextButton(
                            child: const Text('Ok'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Image.asset(AppAssets.photo_micro))),
        textMain(context, Strings.contactData.myName),
        textMain(context, Strings.contactData.myPosition),
        Divider(),
        rowIconAndData(
            context,
            Image.asset(AppAssets.cell),
            TextButton(
                onPressed: () {
                  launchUrl(Uri.parse('tel:${Strings.contactData.phone}'));
                },
                child: textMain(context, Strings.contactData.phone))),
        rowIconAndData(
          context,
          Image.asset(AppAssets.email),
          TextButton(
            onPressed: () {
              launchUrl(Uri.parse('mailto:${Strings.contactData.email}'));
            },
            child: textMain(context, Strings.contactData.email),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset(AppAssets.linkedin),
          TextButton(
            onPressed: () => _openExternalUrl(Strings.contactData.linkedin),
            child: textMain(context, Strings.contactData.linkedin),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset(AppAssets.github),
          TextButton(
            onPressed: () => _openExternalUrl(Strings.contactData.github),
            child: textMain(context, Strings.contactData.github),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset(AppAssets.telegram),
          TextButton(
            onPressed: () => _openTelegram(Strings.contactData.telegram),
            child: textMain(context, Strings.contactData.telegram),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset(AppAssets.backlink),
          TextButton(
            onPressed: () => _openExternalUrl(Strings.contactData.thisResume),
            child: textMain(context, Strings.contactData.thisResume),
          ),
        ),
        rowIconAndData(context, Image.asset(AppAssets.based),
            textMain(context, Strings.contactData.myLocation)),
        rowIconAndData(context, Image.asset(AppAssets.born),
            textMain(context, Strings.contactData.birthDate)),
        rowIconAndData(context, Image.asset(AppAssets.marrital),
            textMain(context, Strings.contactData.maritalStatus)),
        rowIconAndData(context, Image.asset(AppAssets.education),
            textMain(context, Strings.contactData.degree)),
          rowIconAndData(context, Image.asset(AppAssets.academy),
            textMain(context, Strings.contactData.education)),
        rowIconAndData(context, Image.asset(AppAssets.hobby),
            textMain(context, Strings.contactData.hobbiesData.join(', '))),
        rowIconAndData(context, Image.asset(AppAssets.personalAssessment),
            textMain(context, Strings.contactData.selfEvaluationData)),
        rowIconAndData(context, Image.asset(AppAssets.preferredWorkFormat),
            textMain(context, Strings.contactData.preferredWorkFormat)),
        rowIconAndData(context, Image.asset(AppAssets.status),
            textMain(context, Strings.statusData())),
        Divider(),
      ],
    ));
  }
  Future<void> _openExternalUrl(String rawUrl) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return;

    final normalized = (trimmed.startsWith('http://') || trimmed.startsWith('https://'))
        ? trimmed
        : 'https://$trimmed';

    final uri = Uri.tryParse(normalized);
    if (uri == null) return;

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openTelegram(String rawTelegram) async {
    final value = rawTelegram.trim();
    if (value.isEmpty) return;

    final url = value.startsWith('http')
        ? value
        : 'https://t.me/${value.replaceFirst('@', '')}';

    await _openExternalUrl(url);
  }
}

Widget rowIconAndData(BuildContext context, Image imageAddress, Widget data) {
  var device = MediaQuery.of(context);
  return Card(
      child: Row(
    children: [
      SizedBox(
        width: device.size.width / 10,
        height: device.size.height / 20,
        child: imageAddress,
        // color: Colors.white,
      ),
      SizedBox(
        width: device.size.width / 30,
      ),
      data
    ],
  ));
}

Widget textMain(BuildContext context, String text) {
  return Text(
    text,
    style: Theme.of(context).textTheme.headlineSmall,
    textScaler: TextScaler.linear(MediaQuery.textScalerOf(context).scale(1.0)),
  );
}
