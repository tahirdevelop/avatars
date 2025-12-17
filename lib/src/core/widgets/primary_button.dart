import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zeely_test/src/core/core.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 62.h,
        width: double.infinity,
        decoration: _buildDecoration(),
        alignment: Alignment.center,
        child: _buildText(context),
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: backgroundColor ?? Colors.black,
      borderRadius: BorderRadius.circular(100.r),
    );
  }

  Widget _buildText(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.buttonLarge.copyWith(
            color: textColor ?? Colors.white,
          ),
    );
  }
}
