import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_sahulat/core/constants/app_constants.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_button.dart';
import 'package:sehat_sahulat/core/widgets/demo_feedback.dart';
import 'package:sehat_sahulat/core/widgets/status_pill.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: EdgeInsets.all(14.r),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7F1D1D), Color(0xFFB91C1C), AppColors.red],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StatusPill(
            'Red flag detected · demo',
            style: StatusPillStyle.red,
            icon: Icons.warning_amber_rounded,
          ),
          SizedBox(height: 13.h),
          Text(
            'Possible emergency. Go to the Emergency Department now.',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 24.sp,
              height: 1.15,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 7.h),
          Text(
            'Do not wait in the OPD queue. Call Rescue ${AppConstants.emergencyNumber}.',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 13.sp,
              height: 1.45,
            ),
          ),
          _localizedNotice(
            'ممکنہ ایمرجنسی۔ فوراً ایمرجنسی ڈیپارٹمنٹ جائیں۔ '
            'او پی ڈی کی قطار میں انتظار نہ کریں۔ ریسکیو 1122 کو کال کریں۔',
            isUrdu: true,
          ),
          _localizedNotice(
            'ښايي بېړنی حالت وي. سمدلاسه بېړنۍ څانګې ته لاړ شئ. '
            'د OPD په کتار کې انتظار مه کوئ. ریسکیو 1122 ته زنګ ووهئ.',
            isUrdu: false,
          ),
          SizedBox(height: 14.h),
          AppButton(
            label: 'Call Rescue ${AppConstants.emergencyNumber}',
            icon: Icons.call,
            minimumHeight: 66,
            style: AppButtonStyle.outlined,
            onPressed: () => showDemoFeedback(
              context,
              'Calling is not connected in this UI prototype.',
            ),
          ),
          SizedBox(height: 9.h),
          AppButton(
            label: 'Navigate to Nearest ER',
            icon: Icons.location_on_outlined,
            style: AppButtonStyle.outlined,
            onPressed: () => showDemoFeedback(
              context,
              'Maps and location services are not connected.',
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What to tell the doctor / rescue team',
                  style: TextStyle(
                    color: AppColors.redDark,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 6.h),
                for (final item in const [
                  'Main symptom and when it started',
                  'Age and known conditions',
                  'Medicines taken in the last 6 hours',
                  'Where you are right now',
                ])
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 16.r,
                          color: AppColors.red,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            item,
                            style: TextStyle(
                              color: AppColors.slate,
                              fontSize: 11.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            'This is a sample screen, not an emergency service. If you may be in danger, contact local emergency services directly.',
            style: TextStyle(
              color: AppColors.white.withValues(alpha: .88),
              fontSize: 10.sp,
              height: 1.4,
            ),
          ),
        ],
      ),
    ),
  );

  Widget _localizedNotice(String text, {required bool isUrdu}) => Container(
    width: double.infinity,
    margin: EdgeInsets.only(top: 8.h),
    padding: EdgeInsets.all(10.r),
    decoration: BoxDecoration(
      color: const Color(0x33000000),
      borderRadius: BorderRadius.circular(14.r),
      border: Border.all(color: const Color(0x33FFFFFF)),
    ),
    child: Text(
      text,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      style: TextStyle(
        color: AppColors.white,
        fontSize: isUrdu ? 14.sp : 13.sp,
        height: isUrdu ? 1.9 : 1.7,
      ),
    ),
  );
}
