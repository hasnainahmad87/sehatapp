import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_sahulat/core/router/route_names.dart';
import 'package:sehat_sahulat/core/theme/app_colors.dart';
import 'package:sehat_sahulat/core/widgets/app_button.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.canvas,
    child: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () => context.go(RouteNames.login),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              'Enter the code',
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'We sent a 4-digit code to +92 300 1234567.',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                _controllers.length,
                (index) => SizedBox(
                  width: 60,
                  height: 64,
                  child: TextField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: const InputDecoration(
                      counterText: '',
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && index < _focusNodes.length - 1) {
                        _focusNodes[index + 1].requestFocus();
                      } else if (value.isEmpty && index > 0) {
                        _focusNodes[index - 1].requestFocus();
                      }
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            AppButton(
              label: 'Verify and continue',
              onPressed: () => context.go(RouteNames.home),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: const Text(
                  'Resend code in 0:42',
                  style: TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => context.go(RouteNames.login),
                child: const Text('Change number'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
