import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../localization/localization.dart';


Future<dynamic> showCapturedWidget(
    BuildContext context, Uint8List? capturedImage) {
  return showDialog(
    useSafeArea: false,
    context: context,
    builder: (context) => Scaffold(
      appBar: AppBar(
        title: Text(Strings.saveCV()),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: capturedImage != null
              ? Image.memory(capturedImage)
              : Container(),
        ),
      ),
      floatingActionButton: IconButton(
        onPressed: () {
          _saved(context, capturedImage);
        },
        icon: const Icon(Icons.save_alt),
      ),
    ),
  );
}

_saved(BuildContext context, Uint8List? image) async {
  await FileSaver.instance.saveFile(
    name: '${Strings.resume()} ${Strings.contactData.profile.myName} ${Strings.languageName()}'
        .replaceAll(RegExp(r'\s+'), ''),
    bytes: image!,
    fileExtension: 'png',
    mimeType: MimeType.png,
  );
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(Strings.fileSaved()),
    ),
  );
}