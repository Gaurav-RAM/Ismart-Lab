import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
<<<<<<< HEAD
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
=======
import 'src/core/routing/app_routes.dart';
import 'src/feature/dashboard/presentation/splash_screen.dart';

void main() => runApp(const ProviderScope(child: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'iSmartLab',
      theme: ThemeData(useMaterial3: true),
      routes: AppRoutes.routes,
      initialRoute: SplashScreen.routeName,
>>>>>>> 0396006 (Added side bar all buttons and drop downs  and dashboard part in progress)
    );
  }
}
