import 'package:material_ui/material_ui.dart';
import 'package:resume/theme/app_colors.dart';

ThemeData lightThemeDefault = originalThemeL;

ThemeData darkThemeDefault = originalThemeD;

ThemeData originalThemeL = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppColors.lightBackground,
    cardColor: AppColors.lightCard,
    colorScheme: ColorScheme.light(
      surface: AppColors.lightSurface,
      primary: AppColors.lightPrimary,
      onSurface: AppColors.lightOnSurface,
    ));

ThemeData originalThemeD = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColors.darkBackground,
    cardColor: AppColors.darkCard,
    colorScheme: ColorScheme.dark(
      surface: AppColors.darkSurface,
      primary: AppColors.darkPrimary,
      onSurface: AppColors.darkOnSurface,
    ));

// CustomTheme currentTheme = CustomTheme();
//
// class CustomTheme with ChangeNotifier {
//   static bool _isDarkTheme = true;
//   ThemeMode get currentTheme => _isDarkTheme ? ThemeMode.dark : ThemeMode.light;
//
//   void toggleTheme() {
//     _isDarkTheme = !_isDarkTheme;
//     notifyListeners();
//   }
// }
