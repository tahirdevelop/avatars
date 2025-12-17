import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';

class PrimaryCheckbox extends StatelessWidget {
  final bool value;
  final double? size;
  final ValueChanged<bool>? onChanged;

  const PrimaryCheckbox({
    super.key,
    required this.value,
    this.size,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(!value),
      child: Container(
        width: size ?? 18.w,
        height: size ?? 18.w,
        decoration: _buildDecoration(context),
        child: value ? _buildCheckIcon() : null,
      ),
    );
  }

  BoxDecoration _buildDecoration(BuildContext context) {
    return BoxDecoration(
      color: value ? Colors.black : Colors.transparent,
      borderRadius: BorderRadius.circular(5.r),
      border: value
          ? null
          : Border.all(color: Theme.of(context).colorScheme.borderLight),
    );
  }

  Widget _buildCheckIcon() {
    return Center(
      child: Icon(
        Icons.check,
        size: (size ?? 18.w) - 6.sp,
        color: Colors.white,
      ),
    );
  }
}
