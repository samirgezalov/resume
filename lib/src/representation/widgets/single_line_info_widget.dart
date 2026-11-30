import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/models/data_models.dart';

/// Отображает строку с картинкой/иконкой слева и произвольным [child] или [linkedText] справа.
/// Если не переданы ни [child], ни [linkedText], возвращает пустой виджет.
class SingleLineInfoWidget extends StatelessWidget {
  const SingleLineInfoWidget({
    super.key,
    required this.image,
    String? text,
    this.child,
    LinkedText? linkedText,
  })  : linkedText = text != null ? (data: text,type: LinkType.none) : linkedText,
        assert(
        child != null || text != null || linkedText != null,
        'Передай хотя бы child, text или linkedText, иначе виджет не отобразит контент.',
        );

  /// Виджет изображения (например, Image.asset или Image.network).
  final Image image;

  /// Кастомный виджет содержимого; имеет приоритет над [linkedText].
  final Widget? child;

  /// Текстовое содержимое, если не передан [child].
  final LinkedText? linkedText;

  @override
  Widget build(BuildContext context) {
    final hasChild = child != null;
    final hasText = linkedText != null && linkedText!.data.isNotEmpty;
    final hasAction = linkedText != null && linkedText!.type != LinkType.none;

    // Выходим раньше обращения к MediaQuery, чтобы не подписываться зря.
    if (!hasChild && !hasText) {
      return const SizedBox.shrink();
    }

    final mediaQuery = MediaQuery.of(context);
    // Ограничиваем размер превью, чтобы на широком вебе или узком экране не разъезжалось.
    final imageSize = mediaQuery.size.shortestSide.clamp(240.0, 900.0) / 14;
    final spacing = mediaQuery.size.shortestSide.clamp(240.0, 900.0) / 36;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: imageSize,
              height: imageSize,
              child: image,
            ),
            SizedBox(width: spacing),
            // Expanded защищает Row от горизонтального overflow при длинном тексте.
            Expanded(
              child: TextButton(
                onPressed: hasAction ? ()=>_handleTap(linkedText) : null,
                child: child ??
                    Text(
                      linkedText!.data,
                      style: Theme.of(context).textTheme.headlineSmall,
                      maxLines: 7,
                      overflow: TextOverflow.ellipsis,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleTap(LinkedText? data) async {
    String value = data?.data ?? '';
    switch (data?.type) {
      case LinkType.link:
        await _openExternalUrl(value);
      case LinkType.email:
        await _openEmail(value);
      case LinkType.phone:
        await _openPhone(value);
      case LinkType.telegram:
        await _openTelegram(value);
      case LinkType.none:
      default:
        break;
    }
  }

  Future<void> _openExternalUrl(String rawUrl) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return;

    final normalized =
        (trimmed.startsWith('http://') || trimmed.startsWith('https://'))
            ? trimmed
            : 'https://$trimmed';

    final uri = Uri.tryParse(normalized);
    if (uri == null) return;

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openTelegram(String rawTelegram) async {
    final value = rawTelegram.trim();
    if (value.isEmpty) return;

    final url = value.startsWith('http')
        ? value
        : 'https://t.me/${value.replaceFirst('@', '')}';

    await _openExternalUrl(url);
  }

  Future<void> _openPhone(String rawPhone) async {
    final cleaned = rawPhone.replaceAll(RegExp(r'[^\d+]'), '');
    if (cleaned.isEmpty) return;

    final uri = Uri(scheme: 'tel', path: cleaned);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openEmail(String rawEmail) async {
    final trimmed = rawEmail.trim();
    if (trimmed.isEmpty) return;

    final uri = Uri(scheme: 'mailto', path: trimmed);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
