import 'package:material_ui/material_ui.dart';
import 'package:resume/src/representation/widgets/asset_viewer_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:resume/localization/localization.dart';
import 'package:resume/theme/materialvscupertino.dart';

/// Shows a certificate in an alert dialog when the certificate title is tapped.
///
/// [context] is used to show the dialog. [certificateName] is shown as the
/// dialog title and as the tappable text. [image] is the certificate image
/// shown inside the dialog. [url] is an optional link opened when the title
/// button is pressed.
class CertificateButtonWidget extends StatelessWidget {
  const CertificateButtonWidget({
    super.key,
    required this.certificateName,
    required this.image,
    this.url,
  });

  final String certificateName;
  final Image image;
  final String? url;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed:()=>assetViewerDialog(context, image:image, title: certificateName, url: url),
      child: AdaptiveText(certificateName),
    );
  }
}
