import 'package:material_ui/material_ui.dart';

/// Visual variants supported by [CoordinaButton].
enum CoordinaButtonVariant {
  primary,
  secondary,
  tonal,
  text,
}

/// Reusable Material 3 button with consistent sizing, icons, and loading state.
class CoordinaButton extends StatelessWidget {
  const CoordinaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = CoordinaButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final CoordinaButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;

    final Widget child = isLoading
        ? const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: 8),
              ],
              Text(label),
            ],
          );

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );
    const padding = EdgeInsets.symmetric(horizontal: 18, vertical: 12);

    final Widget button = switch (variant) {
      CoordinaButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        style: FilledButton.styleFrom(shape: shape, padding: padding),
        child: child,
      ),
      CoordinaButtonVariant.secondary => OutlinedButton(
        onPressed: effectiveOnPressed,
        style: OutlinedButton.styleFrom(shape: shape, padding: padding),
        child: child,
      ),
      CoordinaButtonVariant.tonal => FilledButton.tonal(
        onPressed: effectiveOnPressed,
        style: FilledButton.styleFrom(shape: shape, padding: padding),
        child: child,
      ),
      CoordinaButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        style: TextButton.styleFrom(shape: shape, padding: padding),
        child: child,
      ),
    };

    if (!isFullWidth) return button;
    return SizedBox(width: double.infinity, child: button);
  }
}
