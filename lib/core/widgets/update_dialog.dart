import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';
import 'custom_button.dart';

/// A reusable dialog to prompt users for a mandatory or optional application update.
/// Designed for high visibility and clarity, specifically for elderly users.
class UpdateDialog extends StatelessWidget {
  final bool isForced;
  final VoidCallback onUpdate;
  final VoidCallback? onLater;

  const UpdateDialog({
    super.key,
    this.isForced = false,
    required this.onUpdate,
    this.onLater,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      backgroundColor: AppColors.cardBg,
      surfaceTintColor: Colors.transparent,
      title: Text(
        'Naya Update Dastyab Hai!',
        style: GoogleFonts.poppins(
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryAction,
        ),
        textAlign: TextAlign.center,
      ),
      content: Text(
        'App ka naya version aa gaya hai. Barae meharbani update karein.',
        style: GoogleFonts.poppins(
          fontSize: 16.sp,
          color: AppColors.textPrimary,
          height: 1.4,
        ),
        textAlign: TextAlign.center,
      ),
      actionsPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      actions: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Prominent update button
            CustomPrimaryButton(
              text: 'Update Karein',
              onPressed: onUpdate,
            ),
            
            // Secondary 'Later' button if not a forced update
            if (!isForced) ...[
              SizedBox(height: 8.h),
              TextButton(
                onPressed: onLater ?? () => Navigator.of(context).pop(),
                child: Text(
                  'Baad mein',
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
