import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:resume/myhomepage.dart';
import 'package:resume/theme/theme.dart';
import 'package:resume/data.dart';

import 'localization/localization.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => DataProvider(),
        child: AdaptiveTheme(
          light: lightThemeDefault,
          dark: darkThemeDefault,
          initial: AdaptiveThemeMode.dark,
          builder: (theme, darkTheme) => MaterialApp(
            debugShowCheckedModeBanner: false,
            title: Strings.resume(),
            theme: theme,
            darkTheme: darkTheme,
            home: MyHomePage(),
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
          ),
        ),
    );
  }
}
