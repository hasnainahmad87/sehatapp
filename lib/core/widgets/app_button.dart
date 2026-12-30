import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';

enum AppButtonStyle { primary, outlined, dark, emergency }

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.style = AppButtonStyle.primary,
    this.minimumHeight = 56,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonStyle style;
  final double minimumHeight;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final background = switch (style) {
      AppButtonStyle.primary => AppColors.primary,
      AppButtonStyle.outlined => AppColors.white,
      AppButtonStyle.dark => AppColors.ink,
      AppButtonStyle.emergency => AppColors.red,
    };
    final foreground = style == AppButtonStyle.outlined
        ? AppColors.slate
        : AppColors.white;

    return SizedBox(
      width: expand ? double.infinity : null,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: Size(0, minimumHeight.h),
          padding: EdgeInsets.symmetric(
            horizontal: label.isEmpty ? 0 : 12.w,
            vertical: 8.h,
          ),
          backgroundColor: background,
          foregroundColor: foreground,
          side: BorderSide(
            color: style == AppButtonStyle.outlined
                ? AppColors.border
                : background,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) Icon(icon, size: 19.r),
            if (icon != null && label.isNotEmpty) SizedBox(width: 8.w),
            if (label.isNotEmpty)
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
