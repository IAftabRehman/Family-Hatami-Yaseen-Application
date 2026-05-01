import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/gradient_background.dart';

/// The initial launch screen of the application.
/// Sets the spiritual tone and displays branding with a 3-second navigation timer.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Navigate to Login after 3 seconds
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/login');
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Important to cancel timer on dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            // Centered Branding Content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated Application name
                  Animate(
                    effects: const [
                      FadeEffect(duration: Duration(milliseconds: 800)),
                      SlideEffect(
                        begin: Offset(0, 0.2),
                        end: Offset.zero,
                        curve: Curves.easeOutCubic,
                        duration: Duration(milliseconds: 800),
                      ),
                    ],
                    child: Text(
                      'Hatmi Yaseen',
                      style: GoogleFonts.poppins(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary, // Navy Blue
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),

                  SizedBox(height: 8.h),

                  // Animated Subtitle
                  Animate(
                    effects: const [
                      FadeEffect(
                        delay: Duration(milliseconds: 400),
                        duration: Duration(milliseconds: 600),
                      ),
                    ],
                    child: Text(
                      'Family Edition',
                      style: GoogleFonts.tajawal(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryAction, // Sky Blue
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Loading Indicator for feedback
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: 60.h),
                child: Animate(
                  effects: const [
                    FadeEffect(delay: Duration(milliseconds: 1000)),
                  ],
                  child: SizedBox(
                    width: 32.w,
                    height: 32.w,
                    child: const CircularProgressIndicator(
                      color: AppColors.primaryAction,
                      strokeWidth: 3,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
