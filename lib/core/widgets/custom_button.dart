import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/colors.dart';

/// A primary action button designed for the Hatmi Yaseen application.
/// Optimized for accessibility and elderly users with a large tap effect.
class CustomPrimaryButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final Color? color;
  final double? width;

  const CustomPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.color,
    this.width,
  });

  @override
  State<CustomPrimaryButton> createState() => _CustomPrimaryButtonState();
}

class _CustomPrimaryButtonState extends State<CustomPrimaryButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.isLoading ? null : widget.onPressed,
      child: AnimatedContainer(
        duration: 100.ms,
        curve: Curves.easeInOut,
        transform: Matrix4.diagonal3Values(
          _isPressed ? 0.96 : 1.0,
          _isPressed ? 0.96 : 1.0,
          1.0,
        ),
        width: widget.width ?? double.infinity,
        height: 55.h,
        child: ElevatedButton(
          onPressed: null, // Disabled here so parent GestureDetector handles the tap
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.color ?? AppColors.primaryAction,
            disabledBackgroundColor: widget.color ?? AppColors.primaryAction, // Ensure color remains when disabled
            foregroundColor: AppColors.textWhite,
            disabledForegroundColor: AppColors.textWhite,
            elevation: _isPressed ? 0 : 4,
            shadowColor: (widget.color ?? AppColors.primaryAction).withValues(alpha: 0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
            textStyle: GoogleFonts.poppins(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: widget.isLoading
              ? SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: const CircularProgressIndicator(
                    color: AppColors.textWhite,
                    strokeWidth: 3,
                  ),
                )
              : Text(widget.text),
        ),
      ),
    );
  }
}
