import 'package:app1_profile_card/widgets/icon_badge.dart';
import 'package:material_ui/material_ui.dart';

/// ListTile-based contact row with an icon badge, label and value.
///
/// Placeholder values such as "Not provided" are styled more subtly than
/// supplied contact details.
class ContactTile extends StatelessWidget {
  const ContactTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.isPlaceholder = false,
  });

  /// Icon representing the contact channel.
  final IconData icon;

  /// Channel label, e.g. "Email".
  final String label;

  /// Contact value or placeholder text.
  final String value;

  /// Whether [value] is a placeholder rather than real contact information.
  final bool isPlaceholder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final secondary = theme.textTheme.bodyMedium?.color;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 12,
      minVerticalPadding: 8,
      leading: IconBadge(icon: icon),
      title: Text(label, style: theme.textTheme.labelMedium),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Text(
          value,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: isPlaceholder ? FontWeight.w500 : FontWeight.w600,
            color: isPlaceholder ? secondary : colors.onSurface,
          ),
        ),
      ),
    );
  }
}
