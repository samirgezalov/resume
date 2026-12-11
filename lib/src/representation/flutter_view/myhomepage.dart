import 'package:fab_circular_menu_plus/fab_circular_menu_plus.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:resume/src/data/base/common.dart';
import 'package:resume/src/data/models/data_models.dart';
import 'package:resume/src/data/structure_builder/schema_models.dart';
import 'package:resume/src/representation/flutter_view/expansion_panel_frame.dart';
import 'package:resume/src/representation/flutter_view/mainframe.dart';
import 'package:resume/theme/materialvscupertino.dart';
import 'package:resume/theme/theme.dart';
import 'package:screenshot/screenshot.dart';

import '../../../data.dart';
import '../../../localization/localization.dart';
import '../../data/structure_builder/schema.dart';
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
    final avatarAsset = scheme.avatarFullAsset.isNotEmpty
        ? scheme.avatarFullAsset
        : scheme.avatarPreviewAsset;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (avatarAsset.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  avatarAsset,
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(scheme.fullName, style: textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text(scheme.position, style: textTheme.titleMedium),
                ],
              ),
            ),
          ],
        ),
        const Divider(height: 24),
        if (scheme.leftColumn.isNotEmpty || scheme.rightColumn.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final slot in scheme.leftColumn)
                      _SlotPreviewBlock(slot: slot, isCompact: true),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final slot in scheme.rightColumn)
                      _SlotPreviewBlock(slot: slot, isCompact: true),
                  ],
                ),
              ),
            ],
          ),
        for (final section in scheme.sections) ...[
          const Divider(height: 24),
          if (section.title != null && section.title!.isNotEmpty) ...[
            Row(
              children: [
                if (section.icon != null && section.icon!.isNotEmpty) ...[
                  Image.asset(
                    section.icon!,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(section.title!, style: textTheme.titleLarge),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          _SlotPreviewBlock(slot: section, isCompact: false),
        ],
      ],
    );
  }
}

class _SlotPreviewBlock extends StatelessWidget {
  const _SlotPreviewBlock({
    required this.slot,
    required this.isCompact,
  });

  final ResumeSlot slot;
  final bool isCompact;

  String _formatLink(LinkedText link) {
    return switch (link.type) {
      LinkType.email => 'Email: ${link.data}',
      LinkType.phone => 'Tel: ${link.data}',
      LinkType.telegram => 'Telegram: ${link.data}',
      LinkType.link || LinkType.none => link.data,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconSize = isCompact ? 16.0 : 18.0;

    Widget? leadingIcon;
    if (slot.icon != null && slot.icon!.isNotEmpty) {
      leadingIcon = Padding(
        padding: const EdgeInsets.only(right: 8, top: 2),
        child: Image.asset(
          slot.icon!,
          width: iconSize,
          height: iconSize,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      );
    }

    // Чипы с персональной подсветкой каждого элемента (без квадратных скобок)
    if (slot.asChips && slot.items != null && slot.items!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (leadingIcon != null) leadingIcon,
            Expanded(
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final item in slot.items!)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Сгруппированные навыки
    if (slot.groups != null && slot.groups!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final entry in slot.groups!.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: RichText(
                  text: TextSpan(
                    style: theme.textTheme.bodyMedium,
                    children: [
                      TextSpan(
                        text: '${entry.key}: ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: entry.value.join(', ')),
                    ],
                  ),
                ),
              ),
          ],
        ),
      );
    }

    // Опыт работы с иконкой, обязанностями и стеком
    if (slot.experiences != null && slot.experiences!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final exp in slot.experiences!) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (exp.iconAsset != null && exp.iconAsset!.isNotEmpty) ...[
                    Image.asset(
                      exp.iconAsset!,
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      [
                        if (exp.position.trim().isNotEmpty) exp.position.trim(),
                        if (exp.company.trim().isNotEmpty) exp.company.trim(),
                        if (exp.period.trim().isNotEmpty)
                          exp.duration.trim().isNotEmpty
                              ? '(${exp.period.trim()} • ${exp.duration.trim()})'
                              : '(${exp.period.trim()})',
                      ].join(' — '),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              for (final resp in exp.responsibilities)
                if (resp.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 2),
                    child: Text('• ${resp.trim()}'),
                  ),
              if (exp.skills.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 2, bottom: 10),
                  child: Text(
                    'Стек: ${exp.skills.join(', ')}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ],
        ),
      );
    }

    // Сертификаты / вложения с картинками
    if (slot.attachments != null && slot.attachments!.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (name, assetPath) in slot.attachments!) ...[
              Text(
                '• $name',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (assetPath != null && assetPath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 14, top: 6, bottom: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      assetPath,
                      width: 240,
                      height: 150,
                      fit: BoxFit.contain,
                      alignment: Alignment.centerLeft,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ),
            ],
          ],
        ),
      );
    }

    // Ссылка или обычный текст с иконкой
    final contentText =
    slot.link != null ? _formatLink(slot.link!) : (slot.text ?? '');
    if (contentText.isEmpty && leadingIcon == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: isCompact ? 8 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leadingIcon != null) leadingIcon,
          if (contentText.isNotEmpty)
            Expanded(
              child: Text(
                contentText,
                style: theme.textTheme.bodyMedium,
              ),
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