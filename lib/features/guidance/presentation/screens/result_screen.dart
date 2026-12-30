import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/core/router/route_names.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_button.dart';
import 'package:sehat_sahulat/core/widgets/app_card.dart';
import 'package:sehat_sahulat/core/widgets/demo_feedback.dart';
import 'package:sehat_sahulat/core/widgets/section_heading.dart';
import 'package:sehat_sahulat/core/widgets/status_pill.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = context.watch<GuidanceProvider>().result;
    if (result == null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(22.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              SizedBox(height: 12.h),
              const Text('Loading sample route…'),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(14.r),
      child: Column(
        children: [
          if (result.requiresHumanReview) _reviewCard(context),
          AppCard(
            borderColor: AppColors.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8.w,
                  runSpacing: 6.h,
                  children: [
                    StatusPill(
                      result.requiresHumanReview
                          ? 'Visit date: confirm at reception'
                          : 'Next OPD Day · Wed 2 Dec',
                      style: StatusPillStyle.blue,
                      icon: Icons.schedule,
                    ),
                    Text(
                      '${result.confidence}% match',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  result.hospitalName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  result.hospitalLocation,
                  style: TextStyle(color: AppColors.muted, fontSize: 11.sp),
                ),
                SizedBox(height: 5.h),
                _KeyValue('Department', result.department),
                _KeyValue(
                  'Urdu · Pashto',
                  '${result.departmentUrdu} · ${result.departmentPashto}',
                  isCompact: true,
                ),
                _KeyValue('Ward & Floor', result.ward),
                _KeyValue(
                  'OPD days & time',
                  '${result.opdDays} · ${result.opdTime}',
                ),
                _KeyValue('Entry gate', result.entryGate),
                Padding(
                  padding: EdgeInsets.only(top: 7.h),
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 5.w,
                    runSpacing: 4.h,
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        color: AppColors.green,
                        size: 15.r,
                      ),
                      Text(
                        'Last verified 15 Nov 2026 · LRH OPD notice',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 9.sp,
                        ),
                      ),
                      const StatusPill(
                        'Sample data',
                        style: StatusPillStyle.amber,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  'Campus route & lab',
                  icon: Icons.near_me_outlined,
                ),
                const _CampusMap(),
                SizedBox(height: 9.h),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Gate',
                        onPressed: () => showDemoFeedback(
                          context,
                          'Directions are sample UI only.',
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: AppButton(
                        label: 'Ward',
                        onPressed: () => showDemoFeedback(
                          context,
                          'Directions are sample UI only.',
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: AppButton(
                        label: 'Lab',
                        icon: Icons.science_outlined,
                        style: AppButtonStyle.outlined,
                        onPressed: () => showDemoFeedback(
                          context,
                          'Map data is not connected.',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppCard(
            padding: EdgeInsets.zero,
            child: Material(
              color: AppColors.white,
              child: Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  leading: const Icon(
                    Icons.visibility_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    'How the AI decided',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  childrenPadding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 12.h),
                  children: [
                    _KeyValue(
                      'Extracted text',
                      result.requiresHumanReview
                          ? 'Unreadable'
                          : '“Refer to Chest Clinic”',
                    ),
                    _KeyValue('Department', result.department),
                    _KeyValue('Confidence', '${result.confidence}%'),
                    const _KeyValue('Red-flag status', 'Passed'),
                    const _KeyValue('Data source', 'LRH notice (sample)'),
                  ],
                ),
              ),
            ),
          ),
          AppButton(
            label: 'Generate bilingual OPD slip',
            icon: Icons.arrow_forward,
            onPressed: () => context.go(RouteNames.slip),
          ),
        ],
      ),
    );
  }

  Widget _reviewCard(BuildContext context) => AppCard(
    color: AppColors.amberLight,
    borderColor: const Color(0xFFF59E0B),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          'Please confirm with the help desk',
          icon: Icons.warning_amber_rounded,
        ),
        Text(
          'Sample handwriting confidence is 42%. Choose a department or show the slip at the help desk.',
          style: TextStyle(
            color: const Color(0xFF78350F),
            fontSize: 11.sp,
            height: 1.45,
          ),
        ),
        SizedBox(height: 9.h),
        DropdownButtonFormField<String>(
          isExpanded: true,
          initialValue: 'Select department manually…',
          decoration: const InputDecoration(),
          items:
              const [
                    'Select department manually…',
                    'Pulmonology / Chest',
                    'General Medicine',
                    'Cardiology',
                    'Orthopedics',
                    'ENT',
                  ]
                  .map(
                    (value) =>
                        DropdownMenuItem(value: value, child: Text(value)),
                  )
                  .toList(),
          onChanged: (value) {
            if (value != null && value != 'Select department manually…') {
              showDemoFeedback(context, 'Department selection is demo-only.');
            }
          },
        ),
      ],
    ),
  );
}

class _KeyValue extends StatelessWidget {
  const _KeyValue(this.label, this.value, {this.isCompact = false});

  final String label;
  final String value;
  final bool isCompact;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(vertical: 8.h),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColors.surfaceMuted)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
            textAlign: TextAlign.end,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isCompact ? 11.sp : 10.sp,
              fontWeight: FontWeight.w700,
              height: isCompact ? 1.5 : 1.35,
            ),
          ),
        ),
      ],
    ),
  );
}

class _CampusMap extends StatelessWidget {
  const _CampusMap();

  @override
  Widget build(BuildContext context) => Container(
    height: 138.h,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: const Color(0xFFECFDF5),
      border: Border.all(color: AppColors.border),
      borderRadius: BorderRadius.circular(14.r),
    ),
    child: LayoutBuilder(
      builder: (context, constraints) => Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MapPainter())),
          for (final (label, x, y, color) in const [
            ('Gate 2', .2, .74, AppColors.ink),
            ('Chest OPD', .48, .43, AppColors.primary),
            ('Lab', .77, .62, AppColors.amber),
          ])
            Positioned(
              left: constraints.maxWidth * x,
              top: constraints.maxHeight * y + 6.5.r,
              child: FractionalTranslation(
                translation: const Offset(-.5, -1),
                child: _MapMarker(label: label, color: color),
              ),
            ),
        ],
      ),
    ),
  );
}

class _MapMarker extends StatelessWidget {
  const _MapMarker({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 8.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      Container(
        width: 13.r,
        height: 13.r,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.white, width: 2),
        ),
      ),
    ],
  );
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final pathPaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final road = Path()
      ..moveTo(0, size.height * .78)
      ..quadraticBezierTo(
        size.width * .42,
        size.height * .63,
        size.width,
        size.height * .81,
      );
    final route = Path()
      ..moveTo(size.width * .2, size.height * .74)
      ..lineTo(size.width * .48, size.height * .43)
      ..lineTo(size.width * .77, size.height * .62);
    canvas.drawPath(road, roadPaint);
    canvas.drawPath(route, pathPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
