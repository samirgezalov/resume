import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../theme/materialvscupertino.dart';

Future<void> assetViewerDialog(
  BuildContext context,
    {
  required Image image,
  String? title,
  String? url,
}) async {
  showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return AlertDialog(
        title: title?.isNotEmpty ?? false ? TextButton(
          onPressed: () {
            if (url != null) launchUrl(Uri.parse(url!));
          },
          child: AdaptiveText(title!),
        ) : null,
        content: Stack(children: [
          const Center(child: CircularProgressIndicator()),
          Center(
            child:
                SingleChildScrollView(child: InteractiveViewer(child: image)),
          ),
        ]),
      );
    },
  );
}
