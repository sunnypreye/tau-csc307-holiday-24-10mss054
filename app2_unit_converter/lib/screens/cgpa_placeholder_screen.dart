import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/info_note.dart';

/// Clearly labelled placeholder for the second tab.
///
/// Session 1 intentionally implements no CGPA logic, inputs or calculations.
/// The real Quick CGPA Calculator is reserved for Session 2.
class CgpaPlaceholderScreen extends StatelessWidget {
  const CgpaPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double horizontalPadding = constraints.maxWidth >= 700 ? 32 : 16;

        return ListView(
          key: const PageStorageKey<String>('cgpaPlaceholderList'),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            20,
            horizontalPadding,
            28,
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Quick CGPA Calculator',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Reserved for the next session of the assignment.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    AppCard(
                      key: const Key('cgpaPlaceholderCard'),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: AppColors.primarySoft,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: const Icon(
                              Icons.school_outlined,
                              size: 34,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.noticeSoft,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: AppColors.noticeBorder),
                            ),
                            child: const Text(
                              'PLACEHOLDER  •  SESSION 2',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.7,
                                color: AppColors.noticeInk,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Coming in Session 2',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 460),
                            child: Text(
                              'The CGPA calculator is not implemented in '
                              'Session 1. This tab is intentionally a '
                              'placeholder — no grades, credit units or GPA '
                              'calculations are performed here yet.',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.fieldFill,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Planned for Session 2',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink,
                                  ),
                                ),
                                SizedBox(height: 10),
                                _PlannedItem(
                                  icon: Icons.checklist_rounded,
                                  text: 'Enter course grades and credit units',
                                ),
                                SizedBox(height: 8),
                                _PlannedItem(
                                  icon: Icons.calculate_outlined,
                                  text:
                                      'Compute semester GPA and cumulative '
                                      'CGPA',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    const InfoNote(
                      message:
                          'Session 1 scope: Unit Converter only. The CGPA '
                          'feature will be built separately in Session 2.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PlannedItem extends StatelessWidget {
  const _PlannedItem({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: AppColors.textSecondary, fontSize: 13.5),
          ),
        ),
      ],
    );
  }
}
