import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/utils/age_utils.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_age_text.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Reusable structured age input (numeric value + localized `months`/`years`
/// selector) that emits a canonical English string (e.g. `"2 years"`,
/// `"6 months"`) compatible with Firestore, SQLite, and cross-locale filtering.
///
/// Member B's post/edit animal forms can adopt this widget directly in place of
/// the plain text age field (see Day 7 integration note).
class StructuredAgeInput extends StatefulWidget {
  final String? label;
  final String? initialValue;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;

  const StructuredAgeInput({
    super.key,
    this.label,
    this.initialValue,
    required this.onChanged,
    this.validator,
  });

  @override
  State<StructuredAgeInput> createState() => _StructuredAgeInputState();
}

class _StructuredAgeInputState extends State<StructuredAgeInput> {
  late final TextEditingController _numberCtrl;
  late AgeUnit _unit;

  @override
  void initState() {
    super.initState();
    final parsed = parseAnimalAge(widget.initialValue);
    _unit = parsed?.unit ?? AgeUnit.years;
    _numberCtrl = TextEditingController(text: parsed?.formattedNumber ?? '');
  }

  @override
  void dispose() {
    _numberCtrl.dispose();
    super.dispose();
  }

  String _currentCanonical() {
    final error = validateAnimalAgeInput(_numberCtrl.text, _unit);
    if (error != null) return '';
    final value = double.parse(normalizeAgeDigits(_numberCtrl.text).trim());
    return formatCanonicalAge(AnimalAge(value, _unit));
  }

  void _emit(FormFieldState<String> field) {
    final canonical = _currentCanonical();
    field.didChange(canonical);
    widget.onChanged(canonical);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return FormField<String>(
      initialValue: _currentCanonical(),
      validator: widget.validator ??
          (_) => localizedAgeValidationError(
                l10n,
                validateAnimalAgeInput(_numberCtrl.text, _unit),
              ),
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label ?? l10n.post_age_label,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _numberCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9٠-٩۰-۹.,٫]'),
                      ),
                      LengthLimitingTextInputFormatter(4),
                    ],
                    onChanged: (_) => _emit(field),
                    style: theme.textTheme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: _unit == AgeUnit.months ? '6' : '2',
                      filled: true,
                      fillColor: AppColors.surface,
                      contentPadding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        borderSide: const BorderSide(color: AppColors.primary),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        borderSide: const BorderSide(color: AppColors.urgent),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: Container(
                    padding: const EdgeInsetsDirectional.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceDim,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      children: [
                        _UnitOption(
                          label: l10n.age_unit_months,
                          selected: _unit == AgeUnit.months,
                          onTap: () {
                            setState(() => _unit = AgeUnit.months);
                            _emit(field);
                          },
                        ),
                        _UnitOption(
                          label: l10n.age_unit_years,
                          selected: _unit == AgeUnit.years,
                          onTap: () {
                            setState(() => _unit = AgeUnit.years);
                            _emit(field);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (field.hasError) ...[
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4),
                child: Text(
                  field.errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.urgent,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _UnitOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _UnitOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsetsDirectional.symmetric(vertical: 11),
          alignment: AlignmentDirectional.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: selected ? AppColors.brown : AppColors.textSecondary,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
