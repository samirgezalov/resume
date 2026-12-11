import 'package:fab_circular_menu_plus/fab_circular_menu_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:resume/src/data/models/data_models.dart';
import 'package:resume/src/data/structure_builder/schema_models.dart';
import 'package:resume/src/representation/widgets/expansion_panel_view_widget.dart';
import 'package:resume/src/representation/widgets/resume_general_info_widget.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:resume/theme/theme.dart';
import 'package:screenshot/screenshot.dart';

import '../../../data.dart';
import '../../../localization/localization.dart';
import '../../../services/capture_widget_helper.dart';
import '../../data/base/common.dart';
import '../../data/structure_builder/schema.dart';
import '../docx_view/docx_view.dart';
import '../docx_view/download/download_bytes_web.dart';

part 'homepage_widgets.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin, LanguagesMixin {
  ScreenshotController screenshotController = ScreenshotController();
  AnimationController? _animationController;
  bool _isGeneratingDocx = false;

  @override
  void initState() {
    super.initState();
    ensureLanguageInitialized(null);
  }

  @override
  void dispose() {
    _animationController?.dispose();
    super.dispose();
  }

  Future<void> _openDocxPreviewDialog(BuildContext context) async {
    if (_isGeneratingDocx) return;

    setState(() => _isGeneratingDocx = true);
    try {
      final scheme = buildResumeLayoutScheme();
      final bytes = await buildResumeDocxBytes(scheme);
      final fileName = scheme.fullName.trim().isNotEmpty
          ? 'CV_${scheme.fullName.trim().replaceAll(RegExp(r'\s+'), '_')}.docx'
          : 'cv.docx';

      if (!context.mounted) return;

      bool downloaded = false;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (innerContext, setDialogState) => Dialog(
            insetPadding: const EdgeInsets.all(24),
            child: Material(
              child: SizedBox(
                width: 960,
                height: MediaQuery.of(innerContext).size.height * 0.88,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              downloaded ? '$fileName — ${Strings.downloaded()}' : fileName,
                              style: Theme.of(innerContext).textTheme.titleMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: () async {
                              await downloadBytes(
                                bytes: bytes,
                                fileName: fileName,
                              );
                              if (!innerContext.mounted) return;
                              setDialogState(() => downloaded = true);
                            },
                            icon: const Icon(Icons.download),
                            label: Text('${Strings.download()} .docx'),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => Navigator.of(dialogContext).pop(),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: SelectionArea(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(24),
                          child: _ResumeSchemePreviewBody(scheme: scheme),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${Strings.errorGenerating()} .docx: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isGeneratingDocx = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _animationController ??=
    AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..repeat();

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
        body: SingleChildScrollView(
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
        floatingActionButton: FabCircularMenuPlus(
          fabOpenIcon: const Icon(Icons.menu, color: Colors.white),
          fabCloseIcon: const Icon(Icons.close, color: Colors.white),
          fabColor: Theme.of(context).primaryColor,
          ringColor: Theme.of(context).primaryColor.withValues(alpha: 0.3),
          children: <Widget>[
            Tooltip(
              message: Strings.languageChange(),
              child: IconButton(
                icon: const Icon(Icons.language),
                onPressed: () {
                  _showLanguageDialog(context);
                },
              ),
            ),
            Tooltip(
              message: Strings.changeAppearance(),
              child: IconButton(
                icon: const Icon(Icons.style),
                onPressed: toggleTheme,
              ),
            ),
            Tooltip(
              message: Strings.expandCollapseAll(),
              child: IconButton(
                icon: Icon(
                  Provider.of<ExpandablePanelsProvider>(context).isExpanded
                      ? Icons.expand_more_rounded
                      : Icons.expand_less,
                ),
                onPressed: () {
                  Provider.of<ExpandablePanelsProvider>(context, listen: false)
                      .openOrCloseAll();
                },
              ),
            ),
            Tooltip(
              message: _isGeneratingDocx ? '${Strings.generating()} .docx...' : '${Strings.document()} .docx',
              child: IconButton(
                icon: _isGeneratingDocx
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.description),
                onPressed: _isGeneratingDocx
                    ? null
                    : () => _openDocxPreviewDialog(context),
              ),
            ),
            Tooltip(
              message: Strings.saveAsImage(),
              child: IconButton(
                icon: RotationTransition(
                  turns: _animationController!,
                  alignment: Alignment.center,
                  child: const Icon(Icons.camera),
                ),
                onPressed: () {
                  screenshotController
                      .capture(delay: const Duration(milliseconds: 10))
                      .then((capturedImage) async {
                    showCapturedWidget(context, capturedImage);
                  }).catchError((onError) {
                    print(onError);
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(Strings.languageChange() + ' Lang '),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: languageNames.entries.map((entry) {
              final isSelected = entry.key == selectedLanguage;
              return ListTile(
                title: Text(entry.value),
                trailing: isSelected
                    ? Icon(
                  Icons.check,
                  color: Theme.of(context).colorScheme.primary,
                )
                    : null,
                selected: isSelected,
                onTap: () async {
                  _setLanguage(entry.key);
                  Navigator.of(context).pop();
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _setLanguage(String languageCode) async {
    await setRuntimeUILanguage(langCode: languageCode);
    ExpandablePanelsProvider.instance?.refreshData();
    setState(() {});
  }
}


