import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';

class FilterButton extends StatelessWidget {
  final String label;
  final int? count;
  final VoidCallback? onTap;

  const FilterButton({
    super.key,
    required this.label,
    this.count,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 9.h,
        ),
        decoration: _buildDecoration(context),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLabelWithBadge(context),
            SizedBox(width: 12.w),
            _buildArrowIcon(),
          ],
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context) {
    return BoxDecoration(
      border: Border.all(color: Theme.of(context).colorScheme.borderLight),
      borderRadius: BorderRadius.circular(8.r),
    );
  }

  Widget _buildLabelWithBadge(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildLabel(context),
        if (count != null && count! > 0) ...[
          SizedBox(width: 4.w),
          _buildBadge(context),
        ],
      ],
    );
  }

  Widget _buildLabel(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.buttonSmall,
    );
  }

  Widget _buildBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.sp),
      decoration: const BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
      ),
      child: _buildBadgeText(context),
    );
  }

  Widget _buildBadgeText(BuildContext context) {
    return Text(
      '$count',
      style: Theme.of(context).textTheme.badgeText.copyWith(height: 1.1),
    );
  }

  Widget _buildArrowIcon() {
    return Icon(
      Icons.keyboard_arrow_down,
      size: 20.sp,
      color: Colors.black,
    );
  }
}
