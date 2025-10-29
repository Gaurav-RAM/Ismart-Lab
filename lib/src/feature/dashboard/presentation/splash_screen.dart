// lib/src/features/splash/presentation/splash_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/login_screen.dart';
import '../../dashboard/presentation/dashboard_screen.dart';
import '../../auth/auth_controller.dart';
import '../../../core/theme/lab_background.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static const routeName = '/splash';
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..forward();
  late final Animation<double> _scale =
  CurvedAnimation(parent: _c, curve: Curves.easeOutBack);

  static const Duration _minDisplay = Duration(seconds: 2);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/images/lab_bg.jpg'), context);
  }

  Future<void> _goNext() async {
    // Minimum splash time
    await Future.delayed(_minDisplay);
    // Read auth state once (no listening needed here)
    final isLoggedIn = ref.read(authProvider).isLoggedIn;
    if (!mounted) return;
    // Navigate AFTER first frame to avoid initState/build timing issues
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(
        context,
        isLoggedIn ? DashboardScreen.routeName : LoginScreen.routeName,
      );
    });
  }

  @override
  void initState() {
    super.initState();
    _goNext();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LabBackground(
        child: Center(
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.biotech, size: 96, color: Colors.white),
                SizedBox(height: 16),
                Text('iSmart Lab',
                    style: TextStyle(color: Colors.white, fontSize: 22)),
                SizedBox(height: 24),
                CircularProgressIndicator(color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
