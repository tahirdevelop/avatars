import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';

class FilterOption<T> {
  final T value;
  final String title;
  final String? subtitle;

  const FilterOption({
    required this.value,
    required this.title,
    this.subtitle,
  });
}

class FilterOptionsList<T> extends StatelessWidget {
  final List<FilterOption<T>> options;
  final List<T> selectedValues;
  final ValueChanged<List<T>>? onChanged;

  const FilterOptionsList({
    super.key,
    required this.options,
    required this.selectedValues,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: options.map((option) {
        final isSelected = selectedValues.contains(option.value);
        return _FilterOptionItem(
          option: option,
          isSelected: isSelected,
          onTap: () => _handleTap(option.value),
        );
      }).toList(),
    );
  }

  void _handleTap(T value) {
    final newValues = List<T>.from(selectedValues);
    if (newValues.contains(value)) {
      newValues.remove(value);
    } else {
      newValues.add(value);
    }

    onChanged?.call(newValues);
  }
}

class _FilterOptionItem<T> extends StatelessWidget {
  final FilterOption<T> option;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterOptionItem({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildTextContent(context),
            PrimaryCheckbox(
              value: isSelected,
              onChanged: (_) => onTap(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTitle(context),
        if (option.subtitle != null) ...[
          SizedBox(height: 4.h),
          _buildSubtitle(context),
        ],
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      option.title,
      style: Theme.of(context).textTheme.optionLabel,
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    return Text(
      option.subtitle!,
      style: Theme.of(context).textTheme.optionDescription,
    );
  }
}
