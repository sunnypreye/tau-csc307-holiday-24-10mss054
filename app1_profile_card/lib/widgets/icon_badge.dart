import 'package:material_ui/material_ui.dart';

/// Tinted rounded square that holds an icon beside a label or value.
class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    this.size = 38,
    this.iconSize,
  });

  /// Icon painted inside the badge.
  final IconData icon;

  /// Width and height of the badge in logical pixels.
  final double size;

  /// Icon size; defaults to half of [size].
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: isDark ? 0.18 : 0.09),
        borderRadius: BorderRadius.all(Radius.circular(size * 0.3)),
      ),
      child: Icon(icon, size: iconSize ?? size * 0.5, color: colors.primary),
    );
  }
}
