import 'package:material_ui/material_ui.dart';

final ValueNotifier<ThemeMode> themeModeNotifier =
ValueNotifier<ThemeMode>(ThemeMode.system);

void toggleTheme() {
  themeModeNotifier.value =
  themeModeNotifier.value == ThemeMode.dark
      ? ThemeMode.light
      : ThemeMode.dark;
}