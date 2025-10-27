// lib/components/splash_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';
import 'auth_controller.dart';
import 'lab_background.dart';

class SplashScreen extends ConsumerStatefulWidget {
  static const routeName = '/splash';
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  // Animation
  late final AnimationController _c =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..forward();
  late final Animation<double> _scale =
  CurvedAnimation(parent: _c, curve: Curves.easeOutBack);

  // Adjust this for longer/shorter splash time
  static const Duration _minDisplay = Duration(seconds: 3);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Preload background image to avoid flicker on next screen
    precacheImage(const AssetImage('assets/images/lab_bg.jpg'), context);
  }

  Future<void> _init() async {
    // 1) Minimum time to show splash
    final minDelay = Future.delayed(_minDisplay);

    // 2) Do your startup/auth checks in parallel
    Future<bool> authCheck() async {
      // TODO: replace with secure storage / API call if needed
      await Future.delayed(const Duration(milliseconds: 300));
      return ref.read(authProvider).isLoggedIn;
    }

    // 3) Wait for both to finish
    final results = await Future.wait([minDelay, authCheck()]);
    final isLoggedIn = results.last as bool;

    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      isLoggedIn ? DashboardScreen.routeName : LoginScreen.routeName,
    );
  }

  @override
  void initState() {
    super.initState();
    _init();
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
