import 'package:material_ui/material_ui.dart';

enum CustomButtonStyle { primary, secondary, danger, outline }

/// Example: CustomButton(text: 'Зберегти', onPressed: save).
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = CustomButtonStyle.primary,
    this.icon,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final CustomButtonStyle style;
  final Widget? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final press = isLoading ? null : onPressed;
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading) ...[
          const SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              semanticsLabel: 'Завантаження',
            ),
          ),
          const SizedBox(width: 8),
        ] else if (icon != null) ...[
          icon!,
          const SizedBox(width: 8),
        ],
        Flexible(child: Text(text)),
      ],
    );
    return switch (style) {
      CustomButtonStyle.primary => FilledButton(onPressed: press, child: child),
      CustomButtonStyle.secondary => FilledButton.tonal(
        onPressed: press,
        child: child,
      ),
      CustomButtonStyle.danger => FilledButton(
        onPressed: press,
        style: FilledButton.styleFrom(
          backgroundColor: colors.error,
          foregroundColor: colors.onError,
        ),
        child: child,
      ),
      CustomButtonStyle.outline => OutlinedButton(
        onPressed: press,
        child: child,
      ),
    };
  }
}
