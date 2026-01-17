import 'package:flutter/material.dart';
import 'package:foodbrain/routes/app_routes.dart';
import 'package:foodbrain/screens/login/login_screen.dart';
import 'package:foodbrain/splash/splash_screen.dart';

import 'dashboard/screens/dashboard_screen.dart';
import 'onboarding/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FoodbrainApp());
}

class FoodbrainApp extends StatelessWidget {
  const FoodbrainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodbrain',
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.home: (_) => const DashboardScreen(),
        AppRoutes.onboarding: (_) => OnboardingScreen(),
      },
    );
  }
}
