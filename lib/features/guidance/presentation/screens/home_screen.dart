import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/core/constants/app_copy.dart';
import 'package:sehat_sahulat/core/router/route_names.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_button.dart';
import 'package:sehat_sahulat/core/widgets/app_card.dart';
import 'package:sehat_sahulat/core/widgets/demo_feedback.dart';
import 'package:sehat_sahulat/core/widgets/section_heading.dart';
import 'package:sehat_sahulat/core/widgets/status_pill.dart';
import 'package:sehat_sahulat/features/guidance/domain/entities/guidance_result_entity.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _symptomController;

  @override
  void initState() {
    super.initState();
    _symptomController = TextEditingController(
      text: context.read<GuidanceProvider>().symptomText,
    );
  }

  @override
  void dispose() {
    _symptomController.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    final status = await context.read<GuidanceProvider>().checkSymptoms();
    if (!mounted) return;
    context.go(
      status == GuidanceStatus.emergency
          ? RouteNames.emergency
          : RouteNames.result,
    );
  }

  Future<void> _selectSample(String sample) async {
    final status = await context.read<GuidanceProvider>().selectSample(sample);
    if (!mounted) return;
    _symptomController.text = context.read<GuidanceProvider>().symptomText;
    context.go(
      status == GuidanceStatus.emergency
          ? RouteNames.emergency
          : RouteNames.result,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GuidanceProvider>();
    final direction = AppCopy.direction(provider.language);
    return SingleChildScrollView(
      padding: EdgeInsets.all(14.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.r),
            margin: EdgeInsets.only(bottom: 12.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              gradient: const LinearGradient(
                colors: [
                  AppColors.primaryDark,
                  AppColors.primary,
                  Color(0xFF0D9488),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 7.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.lock_outline,
                        color: AppColors.primary,
                        size: 16.r,
                      ),
                      SizedBox(width: 6.w),
                      Flexible(
                        child: Text(
                          AppCopy.text(context, 'no_storage'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.primaryDark,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    AppCopy.text(context, 'home_title'),
                    textDirection: direction,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22.sp,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(height: 5.h),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    AppCopy.text(context, 'home_subtitle'),
                    textDirection: direction,
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: .9),
                      fontSize: 12.sp,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
          AppCard(
            child: Column(
              children: [
                SectionHeading(
                  AppCopy.text(context, 'share_symptoms'),
                  textDirection: direction,
                  trailing: const _StepNumber(number: '1'),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(14.r),
                  onTap: () =>
                      showDemoFeedback(context, 'Slip scanner opened (demo)'),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15.r),
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: AppColors.primaryLight,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.document_scanner_outlined,
                          color: AppColors.primary,
                          size: 30.r,
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          AppCopy.text(context, 'referral_photo'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'Handwritten Urdu or English',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 9.h),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Take / Upload',
                        icon: Icons.camera_alt_outlined,
                        onPressed: () => showDemoFeedback(
                          context,
                          'Camera and upload are UI placeholders.',
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: AppButton(
                        label: 'Files / Gallery',
                        icon: Icons.image_outlined,
                        style: AppButtonStyle.outlined,
                        onPressed: () => showDemoFeedback(
                          context,
                          'Gallery picker is not connected yet.',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppCard(
            child: Column(
              children: [
                SectionHeading(
                  AppCopy.text(context, 'voice_note'),
                  textDirection: direction,
                  trailing: const _StepNumber(number: '2'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: provider.isRecording
                            ? 'Listening… tap to stop'
                            : 'Record',
                        icon: provider.isRecording
                            ? Icons.stop_circle_outlined
                            : Icons.mic_none,
                        style: provider.isRecording
                            ? AppButtonStyle.emergency
                            : AppButtonStyle.dark,
                        onPressed: () {
                          provider.toggleRecording();
                          _symptomController.text = provider.symptomText;
                        },
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: AppButton(
                        label: 'Upload Audio',
                        icon: Icons.file_upload_outlined,
                        style: AppButtonStyle.outlined,
                        onPressed: () => showDemoFeedback(
                          context,
                          'Audio picker is not connected yet.',
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                TextField(
                  controller: _symptomController,
                  minLines: 2,
                  maxLines: 4,
                  onChanged: context.read<GuidanceProvider>().setSymptomText,
                  decoration: const InputDecoration(
                    hintText: 'Or type symptoms / slip text: cough for 3 weeks · سینے میں درد',
                    alignLabelWithHint: true,
                  ),
                ),
                if (provider.isRecording)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        'Recording is a visual demo; microphone access is not used.',
                        style: TextStyle(
                          color: AppColors.redDark,
                          fontSize: 10.sp,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          AppCard(
            child: Column(
              children: [
                SectionHeading(
                  'Optional details',
                  trailing: const _StepNumber(number: '3'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        initialValue: '54',
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Age'),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue: provider.selectedDistrict,
                        decoration: const InputDecoration(
                          labelText: 'District',
                        ),
                        items: const [
                          'Lower Dir',
                          'Swat',
                          'Bajaur',
                          'Bannu',
                          'Peshawar',
                        ].map(_dropdownItem).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            context.read<GuidanceProvider>().setDistrict(value);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: provider.selectedHospital,
                  decoration: const InputDecoration(labelText: 'Hospital'),
                  items: const [
                    'Auto-detect from slip',
                    'LRH',
                    'KTH',
                    'HMC',
                  ].map(_dropdownItem).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      context.read<GuidanceProvider>().setHospital(value);
                    }
                  },
                ),
                SizedBox(height: 12.h),
                AppButton(
                  label: 'Check Department & OPD Time',
                  icon: Icons.arrow_forward,
                  minimumHeight: 58,
                  onPressed: _check,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(2.w, 3.h, 2.w, 8.h),
            child: Text(
              'Quick Sample Cases',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          _SampleCaseTile(
            icon: Icons.description_outlined,
            title: 'Case A · Chest Clinic Slip',
            description: 'Pulmonology OPD',
            pill: const StatusPill('Next OPD Day', style: StatusPillStyle.blue),
            onTap: () => _selectSample('A'),
          ),
          _SampleCaseTile(
            icon: Icons.mic_none,
            title: 'Case B · Chest Pain Voice',
            description: 'Emergency 1122 override',
            pill: const StatusPill('Emergency', style: StatusPillStyle.red),
            iconColor: AppColors.red,
            onTap: () => _selectSample('B'),
          ),
          _SampleCaseTile(
            icon: Icons.visibility_outlined,
            title: 'Case C · Unreadable Slip',
            description: 'Help desk review',
            pill: const StatusPill('Help Desk', style: StatusPillStyle.amber),
            iconColor: AppColors.amber,
            onTap: () => _selectSample('C'),
          ),
          AppCard(
            color: AppColors.primarySurface,
            borderColor: AppColors.primaryLight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  'Responsible AI & Zero-Storage Privacy',
                  icon: Icons.shield_outlined,
                ),
                Text(
                  'This prototype uses local sample data only. Red-flag examples '
                  'show the emergency UI; no AI routing, diagnosis, upload, or '
                  'server storage is implemented.',
                  style: TextStyle(
                    color: AppColors.slate,
                    fontSize: 11.sp,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 9.h),
                AppButton(
                  label: 'Read safeguards',
                  style: AppButtonStyle.outlined,
                  minimumHeight: 46,
                  onPressed: () => context.go(RouteNames.directory),
                ),
              ],
            ),
          ),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  'Ask SehatSahulat AI',
                  icon: Icons.chat_bubble_outline,
                ),
                Text(
                  'Ask where to go or what to bring.',
                  style: TextStyle(color: AppColors.muted, fontSize: 11.sp),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'What should I bring?',
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 13,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 7.w),
                    SizedBox(
                      width: 52.w,
                      child: AppButton(
                        label: '',
                        icon: Icons.arrow_forward,
                        onPressed: () => showDemoFeedback(
                          context,
                          'Demo reminder: bring CNIC, old reports, slip and medicines.',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

DropdownMenuItem<String> _dropdownItem(String value) => DropdownMenuItem(
  value: value,
  child: Text(value, overflow: TextOverflow.ellipsis),
);

class _StepNumber extends StatelessWidget {
  const _StepNumber({required this.number});

  final String number;

  @override
  Widget build(BuildContext context) => Container(
    width: 24.r,
    height: 24.r,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.primarySurface,
      borderRadius: BorderRadius.circular(8.r),
    ),
    child: Text(
      number,
      style: TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.w800,
        fontSize: 11.sp,
      ),
    ),
  );
}

class _SampleCaseTile extends StatelessWidget {
  const _SampleCaseTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.pill,
    required this.onTap,
    this.iconColor = AppColors.primary,
  });

  final IconData icon;
  final String title;
  final String description;
  final StatusPill pill;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(16.r),
    onTap: onTap,
    child: Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(11.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: iconColor, size: 20.r),
          ),
          SizedBox(width: 9.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  description,
                  style: TextStyle(color: AppColors.muted, fontSize: 10.sp),
                ),
              ],
            ),
          ),
          SizedBox(width: 4.w),
          pill,
        ],
      ),
    ),
  );
}
