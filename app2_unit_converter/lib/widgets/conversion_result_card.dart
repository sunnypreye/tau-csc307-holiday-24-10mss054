import 'package:material_ui/material_ui.dart';

import '../models/conversion_result.dart';
import '../theme/app_colors.dart';
import '../utils/number_formatter.dart';
import 'app_card.dart';

/// Displays either a friendly placeholder or the latest conversion result.
class ConversionResultCard extends StatelessWidget {
  const ConversionResultCard({super.key, required this.result});

  final ConversionResult? result;

  @override
  Widget build(BuildContext context) {
    final ConversionResult? current = result;
    return AppCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.fact_check_outlined,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Conversion result',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      current == null
                          ? 'Your answer will appear here.'
                          : 'Calculated using standard conversion formulas.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (current == null)
            const _EmptyResult()
          else
            _ResultBody(result: current),
        ],
      ),
    );
  }
}

class _EmptyResult extends StatelessWidget {
  const _EmptyResult();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('emptyResultPlaceholder'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.fieldFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calculate_outlined,
              color: AppColors.muted,
              size: 22,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Ready to convert',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontSize: 14.5),
          ),
          const SizedBox(height: 4),
          Text(
            'Enter a value and tap Convert to see the result.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _ResultBody extends StatelessWidget {
  const _ResultBody({required this.result});

  final ConversionResult result;

  @override
  Widget build(BuildContext context) {
    final String inputText = formatNumber(result.inputValue);
    final String fromText = result.fromUnit.label;
    final String toText = result.toUnit.label;
    final String outputText =
        '${formatNumber(result.outputValue)} ${result.toUnit.symbol}';

    return Semantics(
      container: true,
      label:
          'Input: $inputText, From: $fromText, To: $toText, '
          'Result: $outputText',
      child: Container(
        key: const Key('conversionResultPanel'),
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primarySoft,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Result',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              outputText,
              key: const Key('resultValueText'),
              softWrap: true,
              style: const TextStyle(
                fontSize: 30,
                height: 1.15,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 1,
              color: AppColors.primary.withValues(alpha: 0.12),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _ResultDetail(label: 'Input', value: inputText),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ResultDetail(label: 'From', value: fromText),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ResultDetail(label: 'To', value: toText),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultDetail extends StatelessWidget {
  const _ResultDetail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
