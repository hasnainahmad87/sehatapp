import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';

enum StatusPillStyle { teal, blue, amber, red }

class StatusPill extends StatelessWidget {
  const StatusPill(
    this.label, {
    super.key,
    this.style = StatusPillStyle.teal,
    this.icon,
  });

  final String label;
  final StatusPillStyle style;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (style) {
      StatusPillStyle.teal => (AppColors.primaryLight, AppColors.primaryDark),
      StatusPillStyle.blue => (
        const Color(0xFFDBEAFE),
        const Color(0xFF1E40AF),
      ),
      StatusPillStyle.amber => (AppColors.amberLight, AppColors.amber),
      StatusPillStyle.red => (AppColors.redLight, AppColors.redDark),
    };
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13.r, color: foreground),
            SizedBox(width: 4.w),
          ],
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: foreground,
                fontSize: 10.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
