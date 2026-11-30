import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class AdaptiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double? textScaleFactor;
  const AdaptiveText(this.text, {Key? key, this.style, this.textScaleFactor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (kIsWeb)
      return SelectableText(
        text,
        style: style,
        textScaler: textScaleFactor != null
            ? TextScaler.linear(textScaleFactor!)
            : TextScaler.noScaling,
      );
    return Text(text,
        style: style,
        textScaler: textScaleFactor != null
            ? TextScaler.linear(textScaleFactor!)
            : TextScaler.noScaling);
  }
}
