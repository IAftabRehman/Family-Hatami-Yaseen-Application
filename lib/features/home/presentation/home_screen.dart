import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/dialog_utils.dart';
import '../../../core/widgets/success_popup.dart';
import '../../../core/widgets/gradient_background.dart';
import 'package:go_router/go_router.dart';
import '../../../core/services/count_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _menuKey = GlobalKey();
  int _pendingCount = 0;
  final int _currentTarget = 41;
  final int _currentProgress = 20;
  void _onNumberPressed(int value) {
    setState(() {
      _pendingCount = value;
    });
  }

  void _onClearPressed() {
    setState(() {
      _pendingCount = 0;
    });
  }

  void _onDonePressed() async {
    if (_pendingCount == 0) return;

    final confirmed = await DialogUtils.showConfirmationDialog(
      context,
      _pendingCount,
    );
    if (confirmed == true) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => const SuccessPopup(),
        );
        _onClearPressed();
      }
    }
  }

  void _onMorePressed() {
    DialogUtils.showMoreDropdownModal(
      context,
      onSelected: (val) {
        setState(() {
          _pendingCount = val;
        });
      },
    );
  }

  void _showParticipantsMenu(BuildContext context) async {
    final RenderBox renderBox =
        _menuKey.currentContext!.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final RelativeRect position = RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + renderBox.size.height, // Zero gap below the icon
      MediaQuery.of(context).size.width - offset.dx - renderBox.size.width,
      0,
    );

    await showMenu(
      context: context,
      position: position,
      color: AppColors.cardBg,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      items: [
        PopupMenuItem(
          enabled: false,
          child: Container(
            width: 250.w,
            constraints: BoxConstraints(maxHeight: 350.h),
            child: FutureBuilder<String>(
              future: CountService().getCurrentWeekId(),
              builder: (context, weekSnapshot) {
                if (!weekSnapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                return StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("counts")
                      .doc(weekSnapshot.data)
                      .collection("users")
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return Center(
                        child: Text(
                          "No user counts yet",
                          style: GoogleFonts.poppins(
                            color: AppColors.textPrimary,
                            fontSize: 14.sp,
                          ),
                        ),
                      );
                    }

                    final docs = snapshot.data!.docs;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: Text(
                            "Mojooda Participants",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const Divider(),
                        Flexible(
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: docs.length,
                            separatorBuilder: (_, __) => const Divider(),
                            itemBuilder: (context, index) {
                              final data =
                                  docs[index].data() as Map<String, dynamic>;
                              final userName = data['userName'] ?? "Unknown";
                              final count = data['count'] ?? 0;

                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.h),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        userName,
                                        style: GoogleFonts.poppins(
                                          color: AppColors.textPrimary,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15.sp,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                        vertical: 4.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryAction
                                            .withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(
                                          8.r,
                                        ),
                                      ),
                                      child: Text(
                                        "$count Dafa",
                                        style: GoogleFonts.poppins(
                                          color: AppColors.primaryAction,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.push('/surat-yaseen'),
            icon: Icon(
              Icons.picture_as_pdf,
              color: AppColors.primaryAction,
              size: 32.w,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          toolbarHeight: 60.h,
          actions: [
            IconButton(
              key: _menuKey,
              icon: Icon(
                CupertinoIcons.group_solid,
                color: AppColors.primaryAction,
                size: 32.w,
              ),
              onPressed: () => _showParticipantsMenu(context),
            ),
            SizedBox(width: 8.w),
          ],
        ),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.06,
              vertical: MediaQuery.of(context).size.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Center(
                  child: Text(
                    "Khush Amdeed,\nAftab",
                    style: GoogleFonts.poppins(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn().slideX(begin: -0.2, end: 0),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.03),

                // Progress Section
                Center(
                  child: Builder(builder: (context) {
                    double dynamicRadius =
                        MediaQuery.of(context).size.shortestSide * 0.25;
                    dynamicRadius = dynamicRadius.clamp(80.0, 130.0);

                    return CircularPercentIndicator(
                      radius: dynamicRadius,
                      lineWidth: 15.w,
                      animation: true,
                      animationDuration: 1000,
                      percent: _currentProgress / _currentTarget,
                      center: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "$_currentProgress / $_currentTarget",
                              style: GoogleFonts.poppins(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary, // Navy Blue
                              ),
                            ),
                            Text(
                              "Hatam",
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: AppColors.textSecondary, // Blue-Grey
                              ),
                            ),
                          ],
                        ),
                      ),
                      circularStrokeCap: CircularStrokeCap.round,
                      progressColor: AppColors.primaryAction,
                      backgroundColor: Colors.white.withValues(alpha: 0.5),
                    ).animate().scale(delay: 200.ms, curve: Curves.easeOutBack);
                  }),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.04),

                // Custom 8-button Keypad (Centered & Tablet-Safe)
                Center(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // Constrain maximum width for tablet/landscape
                      double effectiveWidth = constraints.maxWidth > 400
                          ? 400
                          : constraints.maxWidth;
                      double buttonSize = (effectiveWidth - 80.w) / 3;

                      return SizedBox(
                        width: effectiveWidth,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 20.w,
                          runSpacing: 20.h,
                          children: [
                            _buildNumberButton(1, buttonSize),
                            _buildNumberButton(2, buttonSize),
                            _buildNumberButton(3, buttonSize),
                            _buildNumberButton(4, buttonSize),
                            _buildNumberButton(5, buttonSize),
                            _buildKeypadButton(
                              "M",
                              _onMorePressed,
                              size: buttonSize,
                              isActive: _pendingCount > 5,
                            ),
                            _buildKeypadButton(
                              "CLR",
                              _onClearPressed,
                              size: buttonSize,
                              forceColor: AppColors.danger,
                              forceTextColor: Colors.white,
                            ),
                            _buildKeypadButton(
                              "Done",
                              _onDonePressed,
                              size: buttonSize,
                              forceColor: AppColors.primaryAction,
                              forceTextColor: Colors.white,
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(delay: 400.ms)
                            .slideY(begin: 0.2, end: 0),
                      );
                    },
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Yeh chota helper function sirf numbers (1-5) kiliye hai taake code clean rahay
  Widget _buildNumberButton(int number, double size) {
    return _buildKeypadButton(
      number.toString(),
      () => _onNumberPressed(number),
      size: size,
      isActive: _pendingCount == number,
    );
  }

  Widget _buildKeypadButton(
    String label,
    VoidCallback onTap, {
    required double size, // Width aur height set karne ke liye zaroori hai
    bool isActive = false,
    Color? forceColor,
    Color? forceTextColor,
  }) {
    final bgColor =
        forceColor ?? (isActive ? AppColors.primaryAction : AppColors.cardBg);
    final txtColor =
        forceTextColor ?? (isActive ? Colors.white : AppColors.primaryAction);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size, // Exact width
        height: size, // Exact height (Square shape)
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(50.r), // Golai (Roundness)
          boxShadow: [
            BoxShadow(
              color: isActive
                  ? AppColors.primaryAction.withValues(alpha: 0.4)
                  : Colors.blue.withValues(alpha: 0.9),
              blurRadius: isActive ? 15 : 10,
              offset: const Offset(0, 5)
            ),
          ],
        ),
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: GoogleFonts.poppins(
              fontSize: label.length > 2 ? 16.sp : 22.sp,
              fontWeight: FontWeight.bold,
              color: txtColor,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}
