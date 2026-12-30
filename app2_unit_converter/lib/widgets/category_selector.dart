import 'package:material_ui/material_ui.dart';

import '../models/unit_category.dart';
import '../theme/app_colors.dart';

/// Segmented control for choosing between Temperature, Length and Weight.
///
/// The control always stays in one horizontal row so the form remains compact
/// on phones. Labels scale down slightly on very narrow screens.
class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final UnitCategory selected;
  final ValueChanged<UnitCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<UnitCategory>(
      key: const Key('categorySelector'),
      expandedInsets: EdgeInsets.zero,
      showSelectedIcon: false,
      segments: [
        for (final UnitCategory category in UnitCategory.values)
          ButtonSegment<UnitCategory>(
            value: category,
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(category.label, maxLines: 1, softWrap: false),
            ),
          ),
      ],
      selected: {selected},
      onSelectionChanged: (Set<UnitCategory> selection) {
        if (selection.isNotEmpty) {
          onChanged(selection.first);
        }
      },
      style: SegmentedButton.styleFrom(
        selectedBackgroundColor: AppColors.primary,
        selectedForegroundColor: Colors.white,
        foregroundColor: AppColors.textSecondary,
        backgroundColor: Colors.white,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
      ),
    );
  }
}
