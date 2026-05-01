import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_router.dart';

/// The entry point of the Hatmi Yaseen application.
/// Initializes Riverpod for state management and ScreenUtil for responsiveness.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    const ProviderScope(
      child: HatmiYaseenApp(),
    ),
  );
}

class HatmiYaseenApp extends StatelessWidget {
  const HatmiYaseenApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ScreenUtilInit ensures the app is responsive across all devices
    return ScreenUtilInit(
      designSize: const Size(390, 844), // iPhone 13 design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Hatmi Yaseen',
          debugShowCheckedModeBanner: false,
          // Use the customized AppTheme
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.light,
          
          // Use GoRouter for navigation
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
