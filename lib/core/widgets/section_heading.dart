import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading(
    this.title, {
    super.key,
    this.icon,
    this.trailing,
    this.textDirection,
  });

  final String title;
  final IconData? icon;
  final Widget? trailing;
  final TextDirection? textDirection;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 10.h),
    child: Row(
      children: [
        if (icon case final icon?) ...[
          Icon(icon, size: 19.r, color: AppColors.primary),
          SizedBox(width: 7.w),
        ],
        Expanded(
          child: Text(
            title,
            textDirection: textDirection,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w800),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}
