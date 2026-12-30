import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sehat_sahulat/core/router/app_router.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/theme/app_theme.dart';

class SehatSahulatApp extends StatelessWidget {
  const SehatSahulatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SehatSahulat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
      builder: (context, child) {
        final size = MediaQuery.sizeOf(context);
        // Phones use the whole screen; wider windows show a phone-sized frame.
        final framed = size.width >= 600;
        final radius = BorderRadius.circular(framed ? 28 : 0);
        return ColoredBox(
          color: const Color(0xFFE4ECEF),
          child: Center(
            child: Container(
              width: framed ? 360 : size.width,
              height: framed ? math.min(800, size.height - 32) : size.height,
              decoration: BoxDecoration(
                color: AppColors.canvas,
                borderRadius: radius,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x470F172A),
                    blurRadius: 40,
                    offset: Offset(0, 18),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: radius,
                child: Scaffold(
                  backgroundColor: AppColors.canvas,
                  body: SizedBox.expand(
                    child: child ?? const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
