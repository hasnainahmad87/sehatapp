import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/app/app.dart';
import 'package:sehat_sahulat/app/injection_container.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

void main() {
  setUpAll(initializeDependencies);

  testWidgets('demo screens and sample-case routes work end to end', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => di<GuidanceProvider>()
          ..loadHospitals()
          ..loadInitialResult(),
        child: const ScreenUtilInit(
          designSize: Size(360, 800),
          minTextAdapt: true,
          child: SehatSahulatApp(),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Show your slip or tell your symptoms'), findsOneWidget);
    await tester.ensureVisible(find.text('Skip'));
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue as guest'));
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();
    expect(
      find.text('Right Hospital. Right Queue. First Time.'),
      findsOneWidget,
    );

    await tester.ensureVisible(find.text('Case A · Chest Clinic Slip'));
    await tester.tap(find.text('Case A · Chest Clinic Slip'));
    await tester.pumpAndSettle();
    expect(find.text('Lady Reading Hospital (LRH)'), findsOneWidget);
    expect(find.text('94% match'), findsOneWidget);

    await tester.ensureVisible(find.text('Generate bilingual OPD slip'));
    await tester.tap(find.text('Generate bilingual OPD slip'));
    await tester.pumpAndSettle();
    expect(find.text('SEHATSAHULAT OPD SLIP'), findsOneWidget);

    await tester.ensureVisible(find.text('Hospitals'));
    await tester.tap(find.text('Hospitals'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('HMC').first);
    await tester.tap(find.text('HMC').first);
    await tester.pumpAndSettle();
    expect(find.text('Hayatabad Medical Complex'), findsOneWidget);
    expect(find.text('Khyber Teaching Hospital'), findsNothing);

    await tester.ensureVisible(find.text('Home').last);
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('اردو').first);
    await tester.tap(find.text('اردو').first);
    await tester.pumpAndSettle();
    expect(find.text('صحیح ہسپتال۔ صحیح قطار۔ پہلی بار۔'), findsOneWidget);
    await tester.ensureVisible(find.text('EN').first);
    await tester.tap(find.text('EN').first);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Case C · Unreadable Slip'));
    await tester.tap(find.text('Case C · Unreadable Slip'));
    await tester.pumpAndSettle();
    expect(find.text('Please confirm with the help desk'), findsOneWidget);

    await tester.ensureVisible(find.text('Home').last);
    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Case B · Chest Pain Voice'));
    await tester.tap(find.text('Case B · Chest Pain Voice'));
    await tester.pumpAndSettle();
    expect(
      find.text('Possible emergency. Go to the Emergency Department now.'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.text('Call Rescue 1122'));
    await tester.tap(find.text('Call Rescue 1122'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text('Calling is not connected in this UI prototype.'),
      findsOneWidget,
    );
  });
}
