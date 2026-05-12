part of 'localization.dart';



/// Виджет-обертка для локализации
/// Обеспечивает автоматическое обновление UI при смене языка
class LocaleBuilderWrapper extends StatelessWidget {
  /// Конструктор
  const LocaleBuilderWrapper({
    required this.builder,
    this.loadingWidget,
    super.key,
  });

  /// Виджет, который будет обернут в локализацию
  final Widget Function(BuildContext context) builder;

  /// Виджет, который будет показан, если локализация не загружена
  final Widget? loadingWidget;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _LocalizationStateNotifier(),
      builder: (context, _, __) {
        return builder(context);
      },
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(ObjectFlagProperty<Widget Function(BuildContext context)>.has('builder', builder));
  }
}
