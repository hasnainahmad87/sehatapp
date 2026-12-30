import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    super.key,
    this.padding,
    this.margin,
    this.color = AppColors.white,
    this.borderColor = AppColors.border,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: margin ?? EdgeInsets.only(bottom: 12.h),
    padding: padding ?? EdgeInsets.all(14.r),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18.r),
      border: Border.all(color: borderColor),
    ),
    child: child,
  );
}
