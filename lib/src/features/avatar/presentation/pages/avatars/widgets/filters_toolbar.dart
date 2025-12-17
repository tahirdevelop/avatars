import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:zeely_test/src/core/core.dart';
import 'package:zeely_test/src/features/avatar/domain/domain.dart';

import '../../../widgets/filter_button.dart';
import '../../../widgets/filter_options_list.dart';
import '../../../widgets/filter_options_modal.dart';
import '../controller.dart';

class FiltersToolbar extends StatelessWidget {
  const FiltersToolbar({super.key});

  void _handleClearFilters(BuildContext context) {
    final controller = context.read<AvatarsController>();
    controller.applyFilters(const AvatarFilters());
  }

  @override
  Widget build(BuildContext context) {
    final filterOptions = context.select<AvatarsController, AvatarFilters>(
      (controller) => controller.filterOptions,
    );

    final appliedFilters = context.select<AvatarsController, AvatarFilters>(
      (controller) => controller.appliedFilters,
    );

    return SizedBox(
      height: 40.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          if (appliedFilters.isNotEmpty) ...[
            _buildClearButton(context),
            SizedBox(width: 8.w),
          ],
          _buildFilterButton<String>(
            context: context,
            label: 'Gender',
            options: filterOptions.gender,
            selected: appliedFilters.gender,
            mutator: (f, v) => f.copyWith(gender: v),
          ),
          SizedBox(width: 8.w),
          _buildFilterButton<AgeGroup>(
            context: context,
            label: 'Age',
            options: filterOptions.age,
            selected: appliedFilters.age,
            mutator: (f, v) => f.copyWith(age: v),
          ),
          SizedBox(width: 8.w),
          _buildFilterButton<String>(
            context: context,
            label: 'Mood',
            options: filterOptions.mood,
            selected: appliedFilters.mood,
            mutator: (f, v) => f.copyWith(mood: v),
          ),
          SizedBox(width: 8.w),
          _buildFilterButton<String>(
            context: context,
            label: 'Style',
            options: filterOptions.style,
            selected: appliedFilters.style,
            mutator: (f, v) => f.copyWith(style: v),
          ),
          SizedBox(width: 8.w),
          _buildFilterButton<String>(
            context: context,
            label: 'Pose',
            options: filterOptions.pose,
            selected: appliedFilters.pose,
            mutator: (f, v) => f.copyWith(pose: v),
          ),
          SizedBox(width: 8.w),
          _buildFilterButton<String>(
            context: context,
            label: 'Ethnicity',
            options: filterOptions.ethnicity,
            selected: appliedFilters.ethnicity,
            mutator: (f, v) => f.copyWith(ethnicity: v),
          ),
        ],
      ),
    );
  }

  Widget _buildClearButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleClearFilters(context),
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: Theme.of(context).colorScheme.borderLight),
        ),
        child: Icon(Icons.clear, size: 20.sp),
      ),
    );
  }

  Widget _buildFilterButton<T>({
    required BuildContext context,
    required String label,
    required Set<T> options,
    required Set<T> selected,
    required AvatarFilters Function(AvatarFilters, Set<T>) mutator,
  }) {
    return FilterButton(
      label: label,
      count: selected.length,
      onTap: () => _openFilterModal<T>(
        context: context,
        title: label,
        options: _toOptions<T>(options),
        initialSelectedValues: selected,
        mutator: mutator,
      ),
    );
  }

  void _openFilterModal<T>({
    required BuildContext context,
    required String title,
    required Set<T> initialSelectedValues,
    required List<FilterOption<T>> options,
    required AvatarFilters Function(
      AvatarFilters f,
      Set<T> selectedValues,
    ) mutator,
  }) async {
    final controller = context.read<AvatarsController>();

    final selectedValues = await showFilterOptionsModal<T>(
      context: context,
      title: title,
      options: options,
      initialSelectedValues: initialSelectedValues.toList(),
    );

    if (selectedValues == null) return;

    final filters = controller.appliedFilters;
    final newFilters = mutator(filters, Set<T>.from(selectedValues));
    controller.applyFilters(newFilters);
  }

  List<FilterOption<T>> _toOptions<T>(Set<T> values) {
    final items = values.toList();

    // TODO: Refactor
    if (T == AgeGroup) {
      (items as List<AgeGroup>).sort((a, b) => a.min.compareTo(b.min));
    }

    return items.map((item) {
      if (item is AgeGroup) {
        return FilterOption<T>(
          value: item,
          title: item.title,
          subtitle:
              item.max != 100 ? '${item.min}-${item.max}' : '${item.min}+',
        );
      }

      return FilterOption<T>(value: item, title: item.toString());
    }).toList();
  }
}
