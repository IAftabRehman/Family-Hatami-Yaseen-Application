import 'package:flutter/material.dart';
import '../constants/colors.dart';

/// A utility widget that provides a global consistent background gradient.
/// Standard: Alice Blue (#F0F8FF) to Light Blue (#B3E5FC).
class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.masterGradient,
      ),
      child: child,
    );
  }
}
