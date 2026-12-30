import 'package:app1_profile_card/models/student.dart';
import 'package:app1_profile_card/theme/app_colors.dart';
import 'package:app1_profile_card/widgets/app_header.dart';
import 'package:app1_profile_card/widgets/contact_tile.dart';
import 'package:app1_profile_card/widgets/section_card.dart';
import 'package:app1_profile_card/widgets/student_profile_card.dart';
import 'package:app1_profile_card/widgets/theme_switcher.dart';
import 'package:material_ui/material_ui.dart';

/// Main Student Digital ID screen.
///
/// The layout is a single scrollable column on phones and switches to two
/// columns on wide screens (tablets in landscape and desktops). A compact
/// appearance bar pinned beneath the header holds the Light/Dark theme switch
/// so it stays reachable at every scroll position and screen size.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.student = Student.current});

  /// Student whose digital ID is shown. Defaults to the registered student.
  final Student student;

  /// Width at which the biography and contact sections move beside the card.
  static const double wideLayoutBreakpoint = 860;

  /// Key on the gradient background, used by tests to check theme colours.
  static const Key backgroundKey = Key('profile-background');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final profileCard = StudentProfileCard(student: student);

    final aboutSection = SectionCard(
      icon: Icons.auto_stories_outlined,
      title: 'About',
      subtitle: 'Student biography',
      child: Text(
        student.biography,
        style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
      ),
    );

    final contactSection = SectionCard(
      icon: Icons.contact_mail_outlined,
      title: 'Contact Information',
      subtitle: 'Email, phone and GitHub',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ContactTile(
            icon: Icons.mail_outline_rounded,
            label: 'Email',
            value: student.email,
            isPlaceholder: !student.hasEmail,
          ),
          Divider(height: 1, color: colors.outlineVariant),
          ContactTile(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: student.phone,
            isPlaceholder: !student.hasPhone,
          ),
          Divider(height: 1, color: colors.outlineVariant),
          ContactTile(
            icon: Icons.code_rounded,
            label: 'GitHub',
            value: student.github,
            isPlaceholder: !student.hasGithub,
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: StudentAppHeader(institution: student.institution),
      body: Container(
        key: backgroundKey,
        // Expand so the background gradient covers the whole viewport even
        // when the content is shorter than the screen (e.g. on tablets).
        constraints: const BoxConstraints.expand(),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [AppColors.darkBackground, AppColors.darkBackgroundAlt]
                : const [
                    AppColors.lightBackground,
                    AppColors.lightBackgroundAlt,
                  ],
          ),
        ),
        child: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final horizontalPadding = width < 360
                  ? 14.0
                  : width < 600
                  ? 20.0
                  : 28.0;
              final isWide = width >= wideLayoutBreakpoint;

              final sections = isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 11, child: profileCard),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 9,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              aboutSection,
                              const SizedBox(height: 20),
                              contactSection,
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        profileCard,
                        const SizedBox(height: 20),
                        aboutSection,
                        const SizedBox(height: 20),
                        contactSection,
                      ],
                    );

              return Column(
                children: [
                  // Pinned appearance bar: shares the header colour so it
                  // reads as part of the app bar while keeping the theme
                  // switch visible above the scrolling profile content.
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      8,
                      horizontalPadding,
                      10,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1040),
                        child: Align(
                          alignment: isWide
                              ? Alignment.centerRight
                              : Alignment.center,
                          child: SizedBox(
                            width: isWide ? 320 : double.infinity,
                            child: const ThemeSwitcher(),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1040),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              horizontalPadding,
                              isWide ? 14 : 6,
                              horizontalPadding,
                              32,
                            ),
                            child: sections,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
