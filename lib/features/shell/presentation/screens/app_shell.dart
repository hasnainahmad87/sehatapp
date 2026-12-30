import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_sahulat/core/constants/app_constants.dart';
import 'package:sehat_sahulat/core/router/route_names.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/brand_mark.dart';
import 'package:sehat_sahulat/core/widgets/language_picker.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final selectedIndex = switch (path) {
      RouteNames.result => 1,
      RouteNames.slip => 2,
      RouteNames.directory => 3,
      RouteNames.home => 0,
      _ => -1,
    };

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              child: Row(
                children: [
                  const BrandMark(size: 34),
                  SizedBox(width: 7.w),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        AppConstants.appName,
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const LanguagePicker(compact: true),
                  SizedBox(width: 6.w),
                  SizedBox(
                    height: 42.h,
                    child: FilledButton.icon(
                      onPressed: () => context.go(RouteNames.emergency),
                      icon: Icon(Icons.call, size: 15.r),
                      label: Text(
                        AppConstants.emergencyNumber,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.red,
                        padding: EdgeInsets.symmetric(horizontal: 9.w),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: child),
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(12.w, 6.h, 12.w, 5.h),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Navigation guidance only—not a diagnosis. In an emergency call ',
                    ),
                    TextSpan(
                      text: AppConstants.emergencyNumber,
                      style: const TextStyle(
                        color: AppColors.red,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 9.sp,
                  height: 1.4,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(4.w, 3.h, 4.w, 2.h),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  _NavItem(
                    icon: Icons.home_outlined,
                    label: 'Home',
                    selected: selectedIndex == 0,
                    onTap: () => context.go(RouteNames.home),
                  ),
                  _NavItem(
                    icon: Icons.near_me_outlined,
                    label: 'Route',
                    selected: selectedIndex == 1,
                    onTap: () => context.go(RouteNames.result),
                  ),
                  _NavItem(
                    icon: Icons.description_outlined,
                    label: 'OPD Slip',
                    selected: selectedIndex == 2,
                    onTap: () => context.go(RouteNames.slip),
                  ),
                  _NavItem(
                    icon: Icons.local_hospital_outlined,
                    label: 'Hospitals',
                    selected: selectedIndex == 3,
                    onTap: () => context.go(RouteNames.directory),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Expanded(
    child: InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 52.h,
        decoration: BoxDecoration(
          color: selected ? AppColors.primarySurface : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20.r,
              color: selected ? AppColors.primary : AppColors.muted,
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: TextStyle(
                color: selected ? AppColors.primary : AppColors.muted,
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
