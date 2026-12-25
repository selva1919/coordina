import 'package:material_ui/material_ui.dart';

/// Reusable themed card wrapper with consistent border radius, padding,
/// optional tap ripple, and subtle gradient tint.
class CoordinaCard extends StatelessWidget {
  const CoordinaCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(14),
    this.accentColor,
    this.borderRadius = 18,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? accentColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);

    Widget content = Padding(padding: padding, child: child);

    if (accentColor != null) {
      content = DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              accentColor!.withValues(alpha: 0.08),
              accentColor!.withValues(alpha: 0.01),
            ],
          ),
        ),
        child: content,
      );
    }

    if (onTap != null) {
      content = InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: content,
      );
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: radius),
      child: content,
    );
  }
}
