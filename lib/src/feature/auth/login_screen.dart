import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../src/feature/auth/auth_controller.dart';
import '../../../src/feature/dashboard/presentation/dashboard_screen.dart';
import '../../../src/core/theme/lab_background.dart';

class LoginScreen extends ConsumerStatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailCtrl = TextEditingController();
  final otpCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    otpCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authProvider);
    final cs = Theme.of(context).colorScheme;

    ref.listen<bool>(
      authProvider.select((s) => s.isLoggedIn),
          (prev, next) {
        if (next == true && prev != true) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushReplacementNamed(context, DashboardScreen.routeName);
          });
        }
      },
    );

    return Scaffold(
      body: LabBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.biotech, size: 36, color: cs.primary),
                        const SizedBox(width: 8),
                        Text('iSmart Lab',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: emailCtrl,
                      enabled: !state.otpSent && !state.loading,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        hintText: 'name@example.com',
                        prefixIcon: Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 12),
                    if (state.otpSent)
                      TextField(
                        controller: otpCtrl,
                        decoration: const InputDecoration(
                          labelText: 'OTP',
                          hintText: 'Enter 6-digit code',
                          prefixIcon: Icon(Icons.lock),
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        style: const TextStyle(letterSpacing: 4),
                      ),
                    if (state.error != null) ...[
                      const SizedBox(height: 6),
                      Text(state.error!, style: TextStyle(color: cs.error)),
                    ],
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        textStyle: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      onPressed: state.loading
                          ? null
                          : () {
                        final notifier = ref.read(authProvider.notifier);
                        if (state.otpSent) {
                          notifier.verifyOtp(otpCtrl.text.trim());
                        } else {
                          notifier.sendOtp(emailCtrl.text.trim());
                        }
                      },
                      icon: Icon(state.otpSent ? Icons.check : Icons.send),
                      label: Text(state.otpSent ? 'Verify OTP' : 'Get OTP'),
                    ),
                    if (state.loading)
                      const Padding(
                        padding: EdgeInsets.only(top: 12),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    if (state.otpSent)
                      TextButton(
                        onPressed: state.loading
                            ? null
                            : () => ref
                            .read(authProvider.notifier)
                            .sendOtp(emailCtrl.text.trim()),
                        child: const Text('Resend OTP'),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
