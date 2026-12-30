import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_button.dart';
import 'package:sehat_sahulat/core/widgets/demo_feedback.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

class SlipScreen extends StatelessWidget {
  const SlipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final guidance = context.watch<GuidanceProvider>();
    final result = guidance.result;
    final hospital = result?.hospitalName ?? 'Lady Reading Hospital (LRH)';
    final department = result?.department ?? 'Pulmonology / Chest';
    return SingleChildScrollView(
      padding: EdgeInsets.all(14.r),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(18.r),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x140F172A),
                  blurRadius: 18,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(17.r),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SEHATSAHULAT OPD SLIP',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.white.withValues(alpha: .85),
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'SS-20261201-0042',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 9.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: .18),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          '1 Dec 2026',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(14.r),
                  child: Column(
                    children: [
                      _SlipRow(
                        'Patient',
                        'Age 54 · ${guidance.selectedDistrict}',
                      ),
                      _SlipRow('Hospital', hospital),
                      _SlipRow('اردو', 'لیڈی ریڈنگ ہسپتال، پشاور', rtl: true),
                      _SlipRow('پښتو', 'د لیډي ریډنګ روغتون، پېښور', rtl: true),
                      _SlipRow('Department', department),
                      _SlipRow(
                        'شعبہ · څانګه',
                        '${result?.departmentUrdu ?? 'امراضِ سینہ'} · '
                            '${result?.departmentPashto ?? 'د سینې ناروغۍ'}',
                        rtl: true,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 9.h),
                        child: const Divider(
                          color: AppColors.border,
                          thickness: 1.5,
                        ),
                      ),
                      _SlipRow(
                        'Visit',
                        '${result?.visitDate ?? 'Wed 2 Dec'} · 08:00 AM',
                      ),
                      _SlipRow(
                        'Gate · Ward · Floor',
                        '${result?.entryGate ?? 'Gate 2'} · '
                            '${result?.ward ?? 'Chest OPD · Ground'}',
                      ),
                      const _SlipRow('Nearest lab', 'LRH Central Lab'),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: EdgeInsets.only(top: 10.h, bottom: 5.h),
                          child: Text(
                            'Bring with you',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      Wrap(
                        spacing: 7.w,
                        runSpacing: 7.h,
                        children: const [
                          _BringChip(Icons.badge_outlined, 'CNIC'),
                          _BringChip(Icons.description_outlined, 'Old Reports'),
                          _BringChip(
                            Icons.document_scanner_outlined,
                            'This Slip',
                          ),
                          _BringChip(Icons.medication_outlined, 'Medicines'),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceMuted,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Text(
                          'Note: Urdu and Pashto lines are sample translations. '
                          'Please confirm at the reception desk.\n'
                          'دا ژباړه د AI لخوا شوې ده، مهرباني وکړئ په استقبالیه کې یې تایید کړئ.',
                          style: TextStyle(
                            color: AppColors.slate,
                            fontSize: 10.sp,
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 11.h),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: 'Print / PDF',
                  icon: Icons.print_outlined,
                  onPressed: () => showDemoFeedback(
                    context,
                    'PDF and print export are not connected.',
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: AppButton(
                  label: 'Calendar',
                  icon: Icons.calendar_month_outlined,
                  style: AppButtonStyle.outlined,
                  onPressed: () => showDemoFeedback(
                    context,
                    'Calendar export is not connected.',
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          AppButton(
            label: 'Share via WhatsApp',
            icon: Icons.share_outlined,
            style: AppButtonStyle.dark,
            onPressed: () => showDemoFeedback(
              context,
              'Sharing is not connected in this prototype.',
            ),
          ),
        ],
      ),
    );
  }
}

class _SlipRow extends StatelessWidget {
  const _SlipRow(this.label, this.value, {this.rtl = false});

  final String label;
  final String value;
  final bool rtl;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 7.h),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: AppColors.muted, fontSize: 10.sp),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          flex: 2,
          child: Text(
            value,
            textDirection: rtl ? TextDirection.rtl : null,
            textAlign: TextAlign.end,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: rtl ? 11.sp : 10.sp,
              fontWeight: FontWeight.w700,
              height: rtl ? 1.6 : 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}

class _BringChip extends StatelessWidget {
  const _BringChip(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: AppColors.primarySurface,
      border: Border.all(color: AppColors.primaryLight),
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15.r, color: AppColors.primaryDark),
        SizedBox(width: 5.w),
        Text(
          label,
          style: TextStyle(
            color: AppColors.primaryDeep,
            fontSize: 9.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
