import 'package:material_ui/material_ui.dart';

import 'package:resume/localization/localization.dart';
import 'package:resume/theme/materialvscupertino.dart';

/// Виджет сертификата: текст названия всегда виден и является кликабельным.
/// При наведении мыши текст подчёркивается (как ссылка).
/// При тапе открывается диалог с картинкой сертификата в отдельном слое,
/// подогнанной под размер окна без скролла.
class CertificateImage extends StatefulWidget {
  final String imagePath;
  final String title;

  const CertificateImage({
    Key? key,
    required this.imagePath,
    required this.title,
  }) : super(key: key);

  @override
  State<CertificateImage> createState() => _CertificateImageState();
}

class _CertificateImageState extends State<CertificateImage> {
  bool _hovered = false;

  void _showImageDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AdaptiveText(widget.title),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.85,
                  maxHeight: MediaQuery.of(context).size.height * 0.75,
                ),
                child: Image.asset(widget.imagePath, fit: BoxFit.contain),
              ),
              const SizedBox(height: 16),
              TextButton(
                child: Text(Strings.ok()),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      decoration: _hovered ? TextDecoration.underline : TextDecoration.none,
      color: _hovered ? Theme.of(context).colorScheme.primary : null,
    );
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: InkWell(
        onTap: () => _showImageDialog(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2.0),
          child: AdaptiveText(widget.title, style: textStyle),
        ),
      ),
    );
  }
}
