import 'package:material_ui/material_ui.dart';

import '../models/unit_category.dart';
import '../theme/app_colors.dart';
import '../utils/unit_conversion.dart';

/// Numeric input built from a Material [TextField] wrapped in a [FormField].
///
/// Using a [FormField] means validation is handled by the enclosing [Form],
/// while [TextField] gives us direct control over the external
/// [TextEditingController] owned by the screen.
class ValueInputField extends StatelessWidget {
  const ValueInputField({
    super.key,
    this.fieldKey,
    required this.controller,
    required this.category,
    required this.suffixText,
    required this.onChanged,
    required this.onSubmitted,
  });

  /// Key placed on the inner [TextField] so tests can locate it reliably.
  final Key? fieldKey;
  final TextEditingController controller;
  final UnitCategory category;
  final String suffixText;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (String? value) {
        return UnitConversion.validateInput(value, category);
      },
      builder: (FormFieldState<String> field) {
        return TextField(
          key: fieldKey,
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          textInputAction: TextInputAction.done,
          onChanged: (String value) {
            field.didChange(value);
            onChanged(value);
          },
          onSubmitted: onSubmitted,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
          decoration: InputDecoration(
            labelText: 'Value',
            hintText: 'e.g. 25',
            helperText: category.inputHelper,
            prefixIcon: const Icon(Icons.edit_outlined, size: 20),
            suffixText: suffixText,
            errorText: field.errorText,
          ),
        );
      },
    );
  }
}
