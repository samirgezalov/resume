import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
                            child: Image.asset('assets/img/sam.png'),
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
                child: Image.asset('assets/img/sam.png'))),
        textMain(context, Strings.contactData.myName),
        textMain(context, Strings.contactData.myPosition),
        Divider(),
        rowIconAndData(
            context,
            Image.asset('assets/icons/cell.png'),
            TextButton(
                onPressed: () {
                  launchUrl(Uri.parse('tel:${Strings.contactData.phone}'));
                },
                child: textMain(context, Strings.contactData.phone))),
        rowIconAndData(
          context,
          Image.asset('assets/icons/email.png'),
          TextButton(
            onPressed: () {
              launchUrl(Uri.parse('mailto:${Strings.contactData.email}'));
            },
            child: textMain(context, Strings.contactData.email),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset('assets/icons/linkedin.png'),
          TextButton(
            onPressed: () => _openExternalUrl(Strings.contactData.linkedin),
            child: textMain(context, Strings.contactData.linkedin),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset('assets/icons/github.png'),
          TextButton(
            onPressed: () => _openExternalUrl(Strings.contactData.github),
            child: textMain(context, Strings.contactData.github),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset('assets/icons/telegram.png'),
          TextButton(
            onPressed: () => _openTelegram(Strings.contactData.telegram),
            child: textMain(context, Strings.contactData.telegram),
          ),
        ),
        rowIconAndData(
          context,
          Image.asset('assets/icons/backlink.png'),
          TextButton(
            onPressed: () => _openExternalUrl(Strings.contactData.thisResume),
            child: textMain(context, Strings.contactData.thisResume),
          ),
        ),
        rowIconAndData(context, Image.asset('assets/icons/based.png'),
            textMain(context, Strings.contactData.myLocation)),
        rowIconAndData(context, Image.asset('assets/icons/born.png'),
            textMain(context, Strings.contactData.birthDate)),
        rowIconAndData(context, Image.asset('assets/icons/marrital.png'),
            textMain(context, Strings.contactData.maritalStatus)),
        rowIconAndData(context, Image.asset('assets/icons/education.png'),
            textMain(context, Strings.contactData.degree)),
        rowIconAndData(context, Image.asset('assets/icons/academy.png'),
            textMain(context, Strings.contactData.education)),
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
