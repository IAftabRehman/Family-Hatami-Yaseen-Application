import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../core/widgets/gradient_background.dart';
import 'package:go_router/go_router.dart';

/// Minimalist name-based authentication screen for Hatmi Yaseen.
/// Updated for Calming Light Blue theme with high Navy Blue contrast.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top Branding Section
                SizedBox(height: 80.h),
                Icon(
                  CupertinoIcons.book_solid,
                  size: 80.w,
                  color: AppColors.primaryAction, 
                ),
                
                SizedBox(height: 30.h),
                
                // Header Text
                Text(
                  'Bismillah',
                  style: GoogleFonts.tajawal(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary, // Navy Blue
                  ),
                ),
                
                SizedBox(height: 12.h),
                
                Text(
                  'Apna naam darj karein taake\nhatam mein shamil ho sakein',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16.sp,
                    color: AppColors.textPrimary, // Navy Blue for contrast
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
                
                SizedBox(height: 40.h),
                
                // Input Section
                CustomTextField(
                  controller: _nameController,
                  hintText: 'Apna Naam Likhein (e.g., Ali)',
                  prefixIcon: CupertinoIcons.person_solid,
                  keyboardType: TextInputType.name,
                ),
                
                SizedBox(height: 30.h),
                
                // Action Section
                CustomPrimaryButton(
                  text: 'Shuru Karein',
                  onPressed: () {
                    // Navigate to Home screen
                    context.go('/home');
                  },
                ),
                
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
