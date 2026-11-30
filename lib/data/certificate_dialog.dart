import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:resume/localization/localization.dart';
import 'package:resume/theme/materialvscupertino.dart';

/// Shows a certificate in an alert dialog when the certificate title is tapped.
///
/// [context] is used to show the dialog. [certificateName] is shown as the
/// dialog title and as the tappable text. [image] is the certificate image
/// shown inside the dialog. [url] is an optional link opened when the title
/// button is pressed.
Widget certificateOnTouchAlert({
  required BuildContext context,
  required String certificateName,
  required Image image,
  String? url,
}) {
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
              },
              child: AdaptiveText(certificateName),
            ),
            content: Stack(children: [
              const Center(child: CircularProgressIndicator()),
              Center(
                child: SingleChildScrollView(
                    child: InteractiveViewer(child: image)),
              ),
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
