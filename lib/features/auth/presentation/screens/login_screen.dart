import 'package:flutter/material.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_sahulat/core/constants/app_copy.dart';
import 'package:sehat_sahulat/core/router/route_names.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_button.dart';
import 'package:sehat_sahulat/core/widgets/brand_mark.dart';
import 'package:sehat_sahulat/core/widgets/language_picker.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController(text: '300 1234567');

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.canvas,
    child: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 28, 22, 28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  BrandMark(size: 48),
                  LanguagePicker(compact: true),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                AppCopy.text(context, 'welcome'),
                textDirection: AppCopy.direction(
                  context.watch<GuidanceProvider>().language,
                ),
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 26,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                AppCopy.text(context, 'phone_prompt'),
                textDirection: AppCopy.direction(
                  context.watch<GuidanceProvider>().language,
                ),
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Container(
                    height: 56,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.border, width: 1.4),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.phone_android, size: 18),
                        const SizedBox(width: 6),
                        const Text(
                          '+92',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        hintText: '3XX XXXXXXX',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              AppButton(
                label: AppCopy.text(context, 'send_code'),
                onPressed: () => context.go(RouteNames.otp),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 15.h),
                child: Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.border)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Text(
                        'or',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.border)),
                  ],
                ),
              ),
              AppButton(
                label: AppCopy.text(context, 'guest'),
                icon: Icons.person_outline,
                style: AppButtonStyle.outlined,
                onPressed: () => context.go(RouteNames.home),
              ),
              SizedBox(height: 74.h),
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  border: Border.all(color: AppColors.primaryLight),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      color: AppColors.primaryDark,
                      size: 18.r,
                    ),
                    SizedBox(width: 9.w),
                    Expanded(
                      child: Text(
                        'Your number is only for the demo sign-in flow. '
                        'Photos and voice notes are not uploaded or stored.',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
