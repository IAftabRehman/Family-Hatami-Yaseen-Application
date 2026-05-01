import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/gradient_background.dart';

/// Command-center dashboard for Hatmi Yaseen administrators.
/// Provides real-time status monitoring and quick access to management tools.
class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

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
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
        ),
        title: Text(
          'Admin Dashboard',
          style: GoogleFonts.poppins(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: GradientBackground(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 24.w, 
            right: 24.w, 
            top: MediaQuery.of(context).padding.top + 60.h,
            bottom: 20.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Task 2: Current Hatam Status Card
              _buildStatusCard(),
              
              SizedBox(height: 30.h),
              
              // Task 3: Admin Controls Grid
              Text(
                'Admin Controls',
                style: GoogleFonts.poppins(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              
              SizedBox(height: 16.h),
              
              _buildControlsGrid(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the primary status card for the current Hatam session.
  Widget _buildStatusCard() {
    return Card(
      elevation: 0,
      color: AppColors.cardBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(color: AppColors.primaryAction.withAlpha(40), width: 1),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hatam Status: Active',
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryAction,
                  ),
                ),
                Icon(Icons.circle, color: AppColors.primaryAction, size: 12),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              'Current Count: 35 / 41',
              style: GoogleFonts.poppins(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 20.h),
            CustomPrimaryButton(
              text: 'Hatam Mukammal Karein (Stop)',
              color: AppColors.danger,
              onPressed: () {
                // Future: Logic to stop/finalize Hatam
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Builds a 2-column grid of administrative actions.
  Widget _buildControlsGrid() {
    final List<Map<String, dynamic>> gridItems = [
      {
        'icon': CupertinoIcons.play_arrow_solid,
        'label': 'Naya Hatam Start',
        'route': null
      },
      {
        'icon': CupertinoIcons.person_add_solid,
        'label': 'Manual Entry (Bina Phone)',
        'route': null
      },
      {
        'icon': CupertinoIcons.bell_solid,
        'label': 'Custom Notification',
        'route': '/admin/notifications'
      },
      {
        'icon': CupertinoIcons.group_solid,
        'label': 'Family Members List',
        'route': null
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1.1,
      ),
      itemCount: gridItems.length,
      itemBuilder: (context, index) {
        final item = gridItems[index];
        final String? route = item['route'] as String?;

        return InkWell(
          onTap: () {
            if (route != null) {
              context.push(route);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${item['label']} feature coming soon!'),
                  backgroundColor: AppColors.primaryAction,
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(16.r),
          child: Card(
            elevation: 1,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            color: AppColors.cardBg,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  item['icon'] as IconData,
                  color: AppColors.accentWarm,
                  size: 40.w,
                ),
                SizedBox(height: 12.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Text(
                    item['label'] as String,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
