import 'package:fab_circular_menu_plus/fab_circular_menu_plus.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:resume/src/data/base/common.dart';
import 'package:resume/src/representation/flutter_view/expansion_panel_frame.dart';
import 'package:resume/src/representation/flutter_view/mainframe.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:resume/theme/theme.dart';
import 'package:screenshot/screenshot.dart';

import '../../../data.dart';
import '../../../localization/localization.dart';
import '../../data/structure_builder/schema.dart';
import '../../data/structure_builder/schema_models.dart';
import '../docx_view/docx_view.dart';
import '../docx_view/download/download_bytes_web.dart';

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
          ? '${scheme.fullName.trim().replaceAll(RegExp(r'\s+'), '_')}_resume.docx'
          : 'resume.docx';

      if (!context.mounted) return;

      bool downloaded = false;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (innerContext, setDialogState) => Dialog(
            insetPadding: const EdgeInsets.all(24),
            child: Material(
              child: SizedBox(
                width: 900,
                height: MediaQuery.of(innerContext).size.height * 0.85,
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
                              downloaded ? '$fileName — скачано' : fileName,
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
                            label: const Text('Скачать .docx'),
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
        SnackBar(content: Text('Ошибка генерации .docx: $e')),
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
                Strings.updated(params: {'date': '09.05.23'}),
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
                    Mainframe(),
                    ExpansionPanelFrame(),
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
              message: _isGeneratingDocx ? 'Генерация .docx...' : 'Документ .docx',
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

  // TODO: refactor
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Change Language'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('English'),
                onTap: () {
                  Navigator.of(context).pop();
                  _setLanguage('en');
                },
              ),
              ListTile(
                title: const Text('Русский'),
                onTap: () {
                  Navigator.of(context).pop();
                  _setLanguage('ru');
                },
              ),
              ListTile(
                title: const Text('Azərbaycan'),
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
    ExpandablePanelsProvider.instance?.refreshData();
    setState(() {});
  }
}

class _ResumeSchemePreviewBody extends StatelessWidget {
  const _ResumeSchemePreviewBody({required this.scheme});

  final ResumeLayoutScheme scheme;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(scheme.fullName, style: textTheme.headlineMedium),
        const SizedBox(height: 4),
        Text(scheme.position, style: textTheme.titleMedium),
        const Divider(height: 24),
        for (final slot in [...scheme.leftColumn, ...scheme.rightColumn])
          _SlotPreviewBlock(slot: slot),
        for (final section in scheme.sections) ...[
          if (section.title != null && section.title!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(section.title!, style: textTheme.titleLarge),
            const SizedBox(height: 6),
          ],
          _SlotPreviewBlock(slot: section),
        ],
      ],
    );
  }
}

class _SlotPreviewBlock extends StatelessWidget {
  const _SlotPreviewBlock({required this.slot});

  final ResumeSlot slot;

  @override
  Widget build(BuildContext context) {
    final lines = <String>[];

    if (slot.link != null) {
      lines.add(slot.link!.data);
    }
    if (slot.items != null && slot.items!.isNotEmpty) {
      lines.add(slot.asChips ? slot.items!.join(' • ') : slot.items!.join(', '));
    }
    if (slot.groups != null) {
      for (final entry in slot.groups!.entries) {
        lines.add('${entry.key}: ${entry.value.join(', ')}');
      }
    }
    if (slot.experiences != null) {
      for (final exp in slot.experiences!) {
        lines.add(exp.toString());
      }
    }
    if (slot.attachments != null) {
      for (final (name, _) in slot.attachments!) {
        lines.add('• $name');
      }
    }
    if (slot.text != null && slot.text!.isNotEmpty) {
      lines.add(slot.text!);
    }

    if (lines.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(line),
            ),
        ],
      ),
    );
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
    name: '${Strings.resume()} ${Strings.contactData.profile.myName}'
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