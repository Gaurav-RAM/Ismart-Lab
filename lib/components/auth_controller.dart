// lib/components/auth_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final String email;
  final bool otpSent;
  final bool loading;
  final String? error;
  final bool isLoggedIn;

  const AuthState({
    this.email = '',
    this.otpSent = false,
    this.loading = false,
    this.error,
    this.isLoggedIn = false,
  });

  factory AuthState.initial() => const AuthState();

  AuthState copyWith({
    String? email,
    bool? otpSent,
    bool? loading,
    String? error,
    bool? isLoggedIn,
  }) {
    return AuthState(
      email: email ?? this.email,
      otpSent: otpSent ?? this.otpSent,
      loading: loading ?? this.loading,
      error: error,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() => AuthState.initial();

  Future<void> sendOtp(String email) async {
    state = state.copyWith(loading: true, error: null);
    await Future.delayed(const Duration(milliseconds: 800));
    state = state.copyWith(email: email, otpSent: true, loading: false);
  }

  Future<void> verifyOtp(String otp) async {
    state = state.copyWith(loading: true, error: null);
    await Future.delayed(const Duration(milliseconds: 800));
    if (otp.length == 6) {
      state = state.copyWith(loading: false, isLoggedIn: true);
    } else {
      state = state.copyWith(loading: false, error: 'Invalid OTP');
    }
  }

  void signOut() {
    state = AuthState.initial();
  }
}

final authProvider =
NotifierProvider<AuthController, AuthState>(AuthController.new);
