import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/core/enums/app_language.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

class LanguagePicker extends StatelessWidget {
  const LanguagePicker({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final language = context.select<GuidanceProvider, AppLanguage>(
      (provider) => provider.language,
    );
    return Container(
      padding: EdgeInsets.all(3.r),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: AppLanguage.values.map((option) {
          final selected = language == option;
          return InkWell(
            borderRadius: BorderRadius.circular(9.r),
            onTap: () => context.read<GuidanceProvider>().setLanguage(option),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              constraints: BoxConstraints(minWidth: compact ? 34.w : 40.w),
              height: 40.h,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 7.w),
              decoration: BoxDecoration(
                color: selected ? AppColors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(9.r),
                boxShadow: selected
                    ? const [
                        BoxShadow(
                          color: Color(0x1F000000),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                option.label,
                style: TextStyle(
                  color: selected ? AppColors.primary : AppColors.slate,
                  fontSize: compact ? 10.sp : 11.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
