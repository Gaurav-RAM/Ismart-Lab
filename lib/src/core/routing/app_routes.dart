import 'package:flutter/material.dart';
import '../../../src/feature/dashboard/presentation/splash_screen.dart';
import '../../../src/feature/auth/login_screen.dart';
import '../../../src/feature/dashboard/presentation/dashboard_screen.dart';

class AppRoutes {
  static final Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    SplashScreen.routeName: (_) => const SplashScreen(),
    LoginScreen.routeName: (_) => const LoginScreen(),
    DashboardScreen.routeName: (_) => const DashboardScreen(),
  };
}
