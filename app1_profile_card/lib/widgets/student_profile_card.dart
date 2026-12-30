import 'package:app1_profile_card/models/student.dart';
import 'package:app1_profile_card/theme/app_colors.dart';
import 'package:app1_profile_card/widgets/icon_badge.dart';
import 'package:app1_profile_card/widgets/tau_brand_mark.dart';
import 'package:material_ui/material_ui.dart';

/// Prominent Student Identity Card with the avatar, name, matric number and
/// academic details.
class StudentProfileCard extends StatelessWidget {
  const StudentProfileCard({super.key, required this.student});

  /// Student whose identity is displayed on the card.
  final Student student;

  static const double _bannerHeight = 104;
  static const double _avatarSize = 84;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _IdentityBanner(height: _bannerHeight),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useTwoColumns = constraints.maxWidth >= 460;
                  final details = <Widget>[
                    _ProfileDetail(
                      icon: Icons.school_outlined,
                      label: 'Department',
                      value: student.department,
                    ),
                    _ProfileDetail(
                      icon: Icons.account_balance_outlined,
                      label: 'Institution',
                      value: student.institution,
                    ),
                    _ProfileDetail(
                      icon: Icons.layers_outlined,
                      label: 'Academic Level',
                      value: student.level,
                      isPlaceholder: !student.hasLevel,
                    ),
                    _ProfileDetail(
                      icon: Icons.menu_book_outlined,
                      label: 'Course',
                      value: student.course,
                    ),
                  ];

                  return Padding(
                    padding: const EdgeInsets.fromLTRB(20, 56, 20, 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.fullName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _MatricBadge(matricNumber: student.matricNumber),
                        const SizedBox(height: 20),
                        Divider(
                          height: 1,
                          color: theme.colorScheme.outlineVariant,
                        ),
                        const SizedBox(height: 18),
                        if (useTwoColumns) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: details[0]),
                              const SizedBox(width: 18),
                              Expanded(child: details[1]),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: details[2]),
                              const SizedBox(width: 18),
                              Expanded(child: details[3]),
                            ],
                          ),
                        ] else ...[
                          details[0],
                          const SizedBox(height: 16),
                          details[1],
                          const SizedBox(height: 16),
                          details[2],
                          const SizedBox(height: 16),
                          details[3],
                        ],
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          Positioned(
            top: _bannerHeight - _avatarSize / 2,
            left: 20,
            child: _StudentAvatar(initials: student.initials),
          ),
        ],
      ),
    );
  }
}

/// Blue gradient banner at the top of the identity card.
class _IdentityBanner extends StatelessWidget {
  const _IdentityBanner({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryDark,
              AppColors.primary,
              AppColors.primaryBright,
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              right: -34,
              top: -46,
              child: _GlowCircle(diameter: 150, opacity: 0.09),
            ),
            const Positioned(
              right: 54,
              bottom: -58,
              child: _GlowCircle(diameter: 120, opacity: 0.06),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TauBrandMark(size: 40, onBrand: true),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DIGITAL STUDENT IDENTITY',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.78),
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Student Identity Card',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Translucent decorative circle used inside the banner.
class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.diameter, required this.opacity});

  final double diameter;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }
}

/// Circular avatar placeholder built from the student's initials.
class _StudentAvatar extends StatelessWidget {
  const _StudentAvatar({required this.initials});

  final String initials;

  static const double _innerSize = 76;
  static const double _ringWidth = 4;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: _innerSize + _ringWidth * 2,
      height: _innerSize + _ringWidth * 2,
      padding: const EdgeInsets.all(_ringWidth),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDark ? AppColors.darkBackground : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.16),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Container(
        width: _innerSize,
        height: _innerSize,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primaryBright, AppColors.primary],
          ),
        ),
        child: CircleAvatar(
          radius: _innerSize / 2,
          backgroundColor: Colors.transparent,
          child: initials.isEmpty
              ? const Icon(Icons.person_rounded, color: Colors.white, size: 38)
              : Text(
                  initials,
                  textScaler: TextScaler.noScaling,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
        ),
      ),
    );
  }
}

/// Rounded badge containing the student's matriculation number.
class _MatricBadge extends StatelessWidget {
  const _MatricBadge({required this.matricNumber});

  final String matricNumber;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: isDark ? 0.18 : 0.08),
        borderRadius: const BorderRadius.all(Radius.circular(999)),
        border: Border.all(
          color: colors.primary.withValues(alpha: isDark ? 0.35 : 0.22),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.badge_outlined, size: 17, color: colors.primary),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              'Matric No · $matricNumber',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Labelled value with an icon, used for academic details.
class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail({
    required this.icon,
    required this.label,
    required this.value,
    this.isPlaceholder = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isPlaceholder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final secondary = theme.textTheme.bodyMedium?.color;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconBadge(icon: icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.labelMedium),
              const SizedBox(height: 3),
              Text(
                value,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: isPlaceholder ? FontWeight.w500 : FontWeight.w600,
                  color: isPlaceholder ? secondary : colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
