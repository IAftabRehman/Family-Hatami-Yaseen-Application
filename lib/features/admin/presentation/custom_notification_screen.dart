import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/gradient_background.dart';

/// Screen for administrators to draft and send localized notifications to family members.
/// Focuses on ease of communication for reminders and Hatam milestones.
class CustomNotificationScreen extends StatelessWidget {
  const CustomNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
        ),
        title: Text(
          'Custom Notification',
          style: GoogleFonts.poppins(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Task 2: Notification Type Selector
                _buildSectionTitle('Message ki Qisam (Type)'),
                SizedBox(height: 12.h),
                _buildTypeSelector(),
                
                SizedBox(height: 30.h),
                
                // Task 3: Custom Message Input
                _buildSectionTitle('Aap ka Message'),
                SizedBox(height: 12.h),
                _buildMessageInput(),
                
                SizedBox(height: 40.h),
                
                // Task 4: Action Section
                CustomPrimaryButton(
                  text: 'Notification Bhejein',
                  onPressed: () {
                    // Future: FCM logic to be integrated in Phase 2
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Label for form sections.
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary.withAlpha(200),
      ),
    );
  }

  /// Horizontal choice chips for notification types.
  Widget _buildTypeSelector() {
    final List<String> types = ['Start', 'Reminder', 'Mukammal'];
    const String selectedType = 'Reminder'; // Dummy state

    return Wrap(
      spacing: 12.w,
      runSpacing: 10.h,
      children: types.map((type) {
        final bool isSelected = type == selectedType;
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryAction : AppColors.cardBg,
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(
              color: isSelected ? AppColors.primaryAction : AppColors.primaryAction.withAlpha(30),
              width: 1.5,
            ),
          ),
          child: Text(
            type,
            style: GoogleFonts.poppins(
              fontSize: 14.sp,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        );
      }).toList(),
    );
  }

  /// Multiline input field for message composition.
  Widget _buildMessageInput() {
    return TextFormField(
      maxLines: 5,
      minLines: 3,
      style: GoogleFonts.poppins(
        fontSize: 15.sp,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: 'Yahan apna custom message type karein (Urdu/Roman)...',
        hintStyle: GoogleFonts.poppins(
          fontSize: 14.sp,
          color: AppColors.textSecondary.withAlpha(120),
        ),
        filled: true,
        fillColor: AppColors.cardBg,
        contentPadding: EdgeInsets.all(16.r),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(color: AppColors.primaryAction.withAlpha(30)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(color: AppColors.primaryAction.withAlpha(30)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: const BorderSide(color: AppColors.primaryAction, width: 2),
        ),
      ),
    );
  }
}
