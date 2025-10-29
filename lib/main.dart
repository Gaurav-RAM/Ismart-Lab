import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    );
  }
}
