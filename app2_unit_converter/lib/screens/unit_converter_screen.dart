import 'package:material_ui/material_ui.dart';

import '../models/conversion_result.dart';
import '../models/measurement_unit.dart';
import '../models/unit_category.dart';
import '../theme/app_colors.dart';
import '../utils/unit_conversion.dart';
import '../widgets/app_card.dart';
import '../widgets/category_selector.dart';
import '../widgets/conversion_result_card.dart';
import '../widgets/unit_dropdown_field.dart';
import '../widgets/value_input_field.dart';

/// Session 1 feature: converts Temperature, Length and Weight values.
///
/// The widget owns the form state and a single [TextEditingController]. All
/// mathematics is delegated to [UnitConversion] so the UI stays declarative.
class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Created once with the State and disposed below; never recreated on rebuild.
  final TextEditingController _inputController = TextEditingController();

  UnitCategory _category = UnitCategory.temperature;
  MeasurementUnit _fromUnit = MeasurementUnit.celsius;
  MeasurementUnit _toUnit = MeasurementUnit.fahrenheit;
  ConversionResult? _result;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _handleCategoryChanged(UnitCategory category) {
    if (category == _category) {
      return;
    }

    final List<MeasurementUnit> units = MeasurementUnit.unitsFor(category);
    FocusManager.instance.primaryFocus?.unfocus();
    _inputController.clear();

    setState(() {
      _category = category;
      _fromUnit = units.first;
      _toUnit = units[1];
      _result = null;
    });
  }

  void _handleInputChanged(String value) {
    // Once the user edits the input, the previous result is stale.
    if (_result != null) {
      setState(() => _result = null);
    }
  }

  void _handleFromChanged(MeasurementUnit unit) {
    if (unit == _fromUnit) {
      return;
    }
    setState(() {
      _fromUnit = unit;
      _result = null;
    });
  }

  void _handleToChanged(MeasurementUnit unit) {
    if (unit == _toUnit) {
      return;
    }
    setState(() {
      _toUnit = unit;
      _result = null;
    });
  }

  void _swapUnits() {
    setState(() {
      final MeasurementUnit previousFrom = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = previousFrom;
      _result = null;
    });
  }

  void _handleConvert() {
    FocusManager.instance.primaryFocus?.unfocus();

    final bool isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      setState(() => _result = null);
      return;
    }

    try {
      final double inputValue = UnitConversion.parseValue(
        _inputController.text,
      );
      final double outputValue = UnitConversion.convert(
        value: inputValue,
        from: _fromUnit,
        to: _toUnit,
      );

      setState(() {
        _result = ConversionResult(
          inputValue: inputValue,
          outputValue: outputValue,
          fromUnit: _fromUnit,
          toUnit: _toUnit,
        );
      });
    } on ConversionException catch (error) {
      setState(() => _result = null);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  void _handleClear() {
    FocusManager.instance.primaryFocus?.unfocus();
    _inputController.clear();
    // Clears inline validation errors and returns form fields to their initial
    // values without touching the selected category or units.
    _formKey.currentState?.reset();
    setState(() => _result = null);
  }

  @override
  Widget build(BuildContext context) {
    final List<MeasurementUnit> units = MeasurementUnit.unitsFor(_category);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double horizontalPadding = constraints.maxWidth >= 700 ? 32 : 16;

        return ListView(
          key: const PageStorageKey<String>('unitConverterList'),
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
                      'Unit Converter',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Choose a category, enter a value, and convert.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    AppCard(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _SectionHeading(
                              icon: Icons.tune_rounded,
                              title: 'Conversion setup',
                              subtitle: 'Pick a category, then set your units.',
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Category',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            CategorySelector(
                              selected: _category,
                              onChanged: _handleCategoryChanged,
                            ),
                            const SizedBox(height: 18),
                            ValueInputField(
                              // Re-keying the field (not the controller) clears
                              // stale validation messages after a category switch.
                              key: ValueKey<String>(
                                'valueInput-${_category.name}',
                              ),
                              fieldKey: const Key('valueTextField'),
                              controller: _inputController,
                              category: _category,
                              suffixText: _fromUnit.symbol,
                              onChanged: _handleInputChanged,
                              onSubmitted: (_) => _handleConvert(),
                            ),
                            const SizedBox(height: 16),
                            LayoutBuilder(
                              builder:
                                  (
                                    BuildContext context,
                                    BoxConstraints fieldConstraints,
                                  ) {
                                    final bool sideBySide =
                                        fieldConstraints.maxWidth >= 460;
                                    return sideBySide
                                        ? _buildWideUnitFields(units)
                                        : _buildStackedUnitFields(units);
                                  },
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: ElevatedButton.icon(
                                    key: const Key('convertButton'),
                                    onPressed: _handleConvert,
                                    icon: const Icon(
                                      Icons.calculate_rounded,
                                      size: 19,
                                    ),
                                    label: const Text('Convert'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  flex: 2,
                                  child: OutlinedButton.icon(
                                    key: const Key('clearButton'),
                                    onPressed: _handleClear,
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 14,
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.restart_alt_rounded,
                                      size: 19,
                                    ),
                                    label: const Text('Clear'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ConversionResultCard(result: _result),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWideUnitFields(List<MeasurementUnit> units) {
    return Row(
      children: [
        Expanded(
          child: UnitDropdownField(
            fieldKey: const Key('fromUnitField'),
            label: 'From',
            value: _fromUnit,
            units: units,
            onChanged: _handleFromChanged,
            icon: Icons.upload_rounded,
          ),
        ),
        const SizedBox(width: 6),
        IconButton(
          key: const Key('swapUnitsButton'),
          tooltip: 'Swap units',
          onPressed: _swapUnits,
          style: IconButton.styleFrom(
            backgroundColor: AppColors.primarySoft,
            foregroundColor: AppColors.primary,
            minimumSize: const Size(44, 44),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.swap_horiz_rounded),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: UnitDropdownField(
            fieldKey: const Key('toUnitField'),
            label: 'To',
            value: _toUnit,
            units: units,
            onChanged: _handleToChanged,
            icon: Icons.download_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildStackedUnitFields(List<MeasurementUnit> units) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        UnitDropdownField(
          fieldKey: const Key('fromUnitField'),
          label: 'From',
          value: _fromUnit,
          units: units,
          onChanged: _handleFromChanged,
          icon: Icons.upload_rounded,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            key: const Key('swapUnitsButton'),
            onPressed: _swapUnits,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: const Size(0, 34),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            icon: const Icon(Icons.swap_vert_rounded, size: 18),
            label: const Text('Swap units'),
          ),
        ),
        UnitDropdownField(
          fieldKey: const Key('toUnitField'),
          label: 'To',
          value: _toUnit,
          units: units,
          onChanged: _handleToChanged,
          icon: Icons.download_rounded,
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, color: AppColors.primary, size: 19),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
