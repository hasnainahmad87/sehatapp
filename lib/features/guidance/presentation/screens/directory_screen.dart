import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_card.dart';
import 'package:sehat_sahulat/core/widgets/section_heading.dart';
import 'package:sehat_sahulat/core/widgets/status_pill.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

class DirectoryScreen extends StatelessWidget {
  const DirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GuidanceProvider>();
    return SingleChildScrollView(
      padding: EdgeInsets.all(14.r),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'LRH', 'KTH', 'HMC'].map((filter) {
                final selected = provider.directoryFilter == filter;
                return Padding(
                  padding: EdgeInsetsDirectional.only(end: 7.w),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    onSelected: (_) => context
                        .read<GuidanceProvider>()
                        .setDirectoryFilter(filter),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.white,
                    side: const BorderSide(color: AppColors.primary),
                    labelStyle: TextStyle(
                      color: selected ? AppColors.white : AppColors.primary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w800,
                    ),
                    showCheckmark: false,
                  ),
                );
              }).toList(),
            ),
          ),
          if (provider.isLoading)
            const Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            )
          else if (provider.errorMessage != null)
            AppCard(
              child: Text(
                provider.errorMessage!,
                style: const TextStyle(color: AppColors.redDark),
              ),
            )
          else
            ...provider.filteredHospitals.map(
              (hospital) => AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            hospital.name,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        StatusPill(
                          hospital.verified ? 'Verified' : 'Check first',
                          style: hospital.verified
                              ? StatusPillStyle.teal
                              : StatusPillStyle.amber,
                          icon: hospital.verified ? Icons.check : null,
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      '${hospital.location} · ${hospital.departments.join(', ')}',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 10.sp,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    _InfoRow('Morning OPD', hospital.opdHours),
                    _InfoRow('Last verified', hospital.lastVerified),
                  ],
                ),
              ),
            ),
          AppCard(
            color: AppColors.primarySurface,
            borderColor: AppColors.primaryLight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  'Safety & AI',
                  icon: Icons.shield_outlined,
                ),
                const _SafetyRow(
                  'Fixed red-flag examples display the emergency screen before demo routing.',
                ),
                const _SafetyRow(
                  'Unclear slips are presented for help-desk review in the sample flow.',
                ),
                const _SafetyRow(
                  'This prototype has no server, file upload, analytics, or persistence.',
                ),
                const _SafetyRow(
                  'Navigation guidance only—not a diagnosis or substitute for a doctor.',
                ),
                SizedBox(height: 6.h),
                Text(
                  'Hospital names and OPD details shown here are sample content from the design. Verify all real-world information before launch.',
                  style: TextStyle(
                    color: AppColors.amber,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: 8.h),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: AppColors.muted, fontSize: 10.sp),
          ),
        ),
        Text(
          value,
          style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
}

class _SafetyRow extends StatelessWidget {
  const _SafetyRow(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 4.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle_outline, size: 16.r, color: AppColors.primary),
        SizedBox(width: 7.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.slate,
              fontSize: 10.sp,
              height: 1.45,
            ),
          ),
        ),
      ],
    ),
  );
}
