import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/app/app.dart';
import 'package:sehat_sahulat/app/injection_container.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(
    ChangeNotifierProvider(
      create: (_) => di<GuidanceProvider>()
        ..loadHospitals()
        ..loadInitialResult(),
      child: ScreenUtilInit(
        designSize: const Size(360, 800),
        // Scale on phones only; tablets and desktop keep design sizes.
        enableScaleWH: () => ScreenUtil().screenWidth < 600,
        enableScaleText: () => ScreenUtil().screenWidth < 600,
        minTextAdapt: true,
        splitScreenMode: true,
        child: const SehatSahulatApp(),
      ),
    ),
  );
}
