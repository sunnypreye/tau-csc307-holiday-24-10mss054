import 'package:material_ui/material_ui.dart';

import '../models/measurement_unit.dart';
import '../theme/app_colors.dart';

/// A form-field dropdown for choosing a measurement unit.
///
/// [DropdownButtonFormField] keeps its value in sync whenever [value] changes
/// through its `initialValue` (the non-deprecated API in this Flutter version),
/// which lets the parent swap or reset units safely.
class UnitDropdownField extends StatelessWidget {
  const UnitDropdownField({
    super.key,
    this.fieldKey,
    required this.label,
    required this.value,
    required this.units,
    required this.onChanged,
    required this.icon,
  });

  /// Optional key placed on the inner [DropdownButtonFormField] for testing.
  final Key? fieldKey;
  final String label;
  final MeasurementUnit value;
  final List<MeasurementUnit> units;
  final ValueChanged<MeasurementUnit> onChanged;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<MeasurementUnit>(
      key: fieldKey,
      initialValue: value,
      isExpanded: true,
      icon: const Icon(Icons.expand_more_rounded),
      borderRadius: BorderRadius.circular(14),
      dropdownColor: Colors.white,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
      ),
      items: [
        for (final MeasurementUnit unit in units)
          DropdownMenuItem<MeasurementUnit>(
            value: unit,
            child: Text(
              unit.labelWithSymbol,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: (MeasurementUnit? unit) {
        if (unit != null) {
          onChanged(unit);
        }
      },
    );
  }
}
