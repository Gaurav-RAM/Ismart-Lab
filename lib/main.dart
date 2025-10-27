import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'components/app_theme.dart';
import 'components/splash_screen.dart';
import 'components/login_screen.dart';
import 'components/dashboard_screen.dart';

void main() {
  runApp(const ProviderScope(child: ISmartLabApp()));
}

class ISmartLabApp extends StatelessWidget {
  const ISmartLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iSmart Lab',
      theme: buildAppTheme(),
      initialRoute: SplashScreen.routeName, // '/splash'
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        DashboardScreen.routeName: (_) => const DashboardScreen(),
      },
      onGenerateInitialRoutes: (_) => [
        MaterialPageRoute(builder: (_) => const SplashScreen()),
      ],
    );
  }
}
