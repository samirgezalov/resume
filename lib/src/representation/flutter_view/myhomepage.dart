import 'dart:io';

import 'package:fab_circular_menu_plus/fab_circular_menu_plus.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:resume/app_state_variables.dart';
import 'package:resume/src/representation/flutter_view/mainframe.dart';
import 'package:resume/src/representation/flutter_view/secondaryframe.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:resume/theme/theme.dart';
import 'package:screenshot/screenshot.dart';

import '../../../data.dart';
import '../../../localization/localization.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key}) : super(key: key);

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin, LanguagesMixin {
  ScreenshotController screenshotController = ScreenshotController();
  var safeArea;
  var _animationController;

  @override
  void initState() {
    super.initState();
    ensureLanguageInitialized(null);
  }

  @override
  void dispose() {
    _animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _animationController ??=
        AnimationController(vsync: this, duration: Duration(seconds: 3))
          ..repeat();

    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    safeArea = SafeArea(
      child: Scaffold(
          appBar: AppBar(
            leading: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: AdaptiveText(
                  Strings.updated(params: {'date': '09.05.23'}),
                  textScaleFactor: 0.67,
                ),
              ),
            ),
            // Here we take the value from the MyHomePage object that was created by
            // the App.build method, and use it to set our appbar title.
            title: Text(
              '${Strings.resume()}: ${Strings.contactData.profile.myName}',
            ),
          ),
          body: SingleChildScrollView(
            child: Screenshot(
              controller: screenshotController,
              child: Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Center(
                  // Center is a layout widget. It takes a single child and positions it
                  // in the middle of the parent.
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Mainframe(),
                      SecondaryFrame(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          floatingActionButton: FabCircularMenuPlus(
              fabOpenIcon: Icon(Icons.menu, color: Colors.white),
              fabCloseIcon: Icon(Icons.close, color: Colors.white),
              fabColor: Theme.of(context).primaryColor,
              ringColor: Theme.of(context).primaryColor.withValues(alpha: 0.3),
              children: <Widget>[
                Tooltip(
                  message: Strings.languageChange(),
                  child: IconButton(
                      icon: Icon(Icons.language),
                      onPressed: () {
                        _showLanguageDialog(context);
                      }),
                ),
                Tooltip(
                  message: Strings.changeAppearance(),
                  child: IconButton(
                    icon: Icon(Icons.style),
                    onPressed: toggleTheme,
                  ),
                ),
                Tooltip(
                  message: Strings.expandCollapseAll(),
                  child: IconButton(
                      icon: Icon(Provider.of<DataProvider>(context).isExpanded
                          ? Icons.expand_more_rounded
                          : Icons.expand_less),
                      onPressed: () {
                        // setState(() {
                        Provider.of<DataProvider>(context, listen: false)
                            .openOrCloseAll();
                        // });
                      }),
                  // child: AnimatedSwitcher(child:),
                ),
                Tooltip(
                  message: Strings.saveAsImage(),
                  child: IconButton(
                    icon: RotationTransition(
                        turns: _animationController,
                        alignment: Alignment.center,
                        child: Icon(Icons.camera)),
                    onPressed: () {
                      screenshotController
                          .capture(delay: Duration(milliseconds: 10))
                          .then((capturedImage) async {
                        showCapturedWidget(context, capturedImage);
                      }).catchError((onError) {
                        print(onError);
                      });
                    },
                  ),
                ),
                // IconButton(
                //   icon: Icon(Icons.camera_alt_rounded),
                //   onPressed: () {
                //     screenshotController
                //         .captureFromWidget(safeArea)
                //         .then((capturedImage) async {
                //       ShowCapturedWidget(context, capturedImage);
                //     }).catchError((onError) {
                //       print(onError);
                //     });
                //   },
                // )
              ])
          // This trailing comma makes auto-formatting nicer for build methods.
          ),
    );
    return safeArea;
  }

  //TODO: refactor
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Change Language'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('English'),
                onTap: () {
                  Navigator.of(context).pop();
                  _setLanguage('en');
                },
              ),
              ListTile(
                title: Text('Русский'),
                onTap: () {
                  Navigator.of(context).pop();
                  _setLanguage('ru');
                },
              ),
              ListTile(
                title: Text('Azərbaycan'),
                onTap: () {
                  Navigator.of(context).pop();
                  _setLanguage('az');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _setLanguage(String languageCode) async {
    await setRuntimeUILanguage(langCode: languageCode);
    setState(() {});
  }
}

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
                : Container()),
      ),
      floatingActionButton: IconButton(
          onPressed: () {
            _saved(context, capturedImage);
          },
          icon: Icon(Icons.save_alt)),
    ),
  );
}

_saved(BuildContext context, Uint8List? image) async {
  if (!kIsWeb) {
    if (Platform.isIOS || Platform.isAndroid) {
      bool status = await Permission.storage.isGranted;

      if (!status) await Permission.storage.request();
    }
  }
  await FileSaver.instance.saveFile(
      name: '${Strings.resume} ${Strings.contactData.profile.myName}'
          .replaceAll(RegExp(r'\s+'), ''),
      bytes: image!,
      fileExtension: "png",
      mimeType: MimeType.png);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(Strings.fileSaved()),
    ),
  );
}
