import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:resume/src/representation/flutter_view/myhomepage.dart';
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
    return ValueListenableBuilder<ThemeMode>(
        valueListenable: themeModeNotifier,
        builder: (context, mode, _) {
          return ChangeNotifierProvider(
            create: (_) => ExpandablePanelsProvider(),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: Strings.resume(),
              theme: lightThemeDefault,
              darkTheme: darkThemeDefault,
              themeMode: mode,
              home: SelectionArea(child: LocaleBuilderWrapper(
                builder: (context) {
                  return MyHomePage();
                }
              )),
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              supportedLocales: const [
                Locale('en'),
                Locale('ru'),
                Locale('az'),
              ],
            ),
          );
        });
  }
}
