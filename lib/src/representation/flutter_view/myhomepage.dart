import 'package:material_ui/material_ui.dart';
import 'package:resume/src/representation/widgets/circular_menu_widget.dart';
import 'package:resume/src/representation/widgets/expansion_panel_view_widget.dart';
import 'package:resume/src/representation/widgets/resume_general_info_widget.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:screenshot/screenshot.dart';

import '../../../localization/localization.dart';
import '../../data/base/common.dart';



class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin, LanguagesMixin {
  ScreenshotController screenshotController = ScreenshotController();
  AnimationController? _animationController;

  @override
  void initState() {
    super.initState();
    // ensureLanguageInitialized(null);
  }

  @override
  void dispose() {
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(3.0),
              child: AdaptiveText(
                Strings.updated(params: {'date': updateDate}),
                textScaleFactor: 0.67,
              ),
            ),
          ),
          title: Text(
            '${Strings.resume()}: ${Strings.contactData.profile.myName}',
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Screenshot(
              controller: screenshotController,
              child: Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      ResumeGeneralInfoWidget(),
                      ExpansionPanelsViewWidget(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        floatingActionButton: CircularMenuWidget(screenshotController: screenshotController,),
      ),
    );
  }


}


