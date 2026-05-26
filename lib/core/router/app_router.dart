import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/check_email_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/login_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/onboarding_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/signup_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/splash_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/success_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_state.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // ──────────────────────────────────────────
    // Auth Flow
    // ──────────────────────────────────────────
    GoRoute(
      path: '/splash',
      builder: (_, _) => const SplashPage(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (_, _) => const OnboardingPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (_, _) => const LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (_, _) => const SignupPage(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (_, _) => const ForgotPasswordPage(),
    ),
    GoRoute(
      path: '/check-email',
      builder: (context, state) {
        final email = state.extra as String? ?? '';
        return CheckEmailPage(email: email);
      },
    ),
    GoRoute(
      path: '/auth-success',
      builder: (_, state) {
        final isReset = state.extra as bool? ?? false;
        return SuccessPage(isPasswordReset: isReset);
      },
    ),

    // ──────────────────────────────────────────
    // Main App (placeholder — movies & booking added later)
    // ──────────────────────────────────────────
    GoRoute(
      path: '/',
      builder: (context, state) => const _PlaceholderHomePage(),
    ),
  ],
);

/// Temporary home screen — will be replaced once movies feature is implemented
class _PlaceholderHomePage extends StatelessWidget {
   const _PlaceholderHomePage();
 
   @override
   Widget build(BuildContext context) {
    final state = context.watch<AuthBloc>().state;
    String userEmail = 'Not logged in';
    if (state is AuthAuthenticated) {
      userEmail = state.user.email ?? 'No email';
    }

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go('/login');
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0F),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.movie_filter_rounded,
                  color: Color(0xFFE50914), size: 64),
              const SizedBox(height: 16),
              const Text(
                'CineMax',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Welcome, $userEmail!',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Movies & Booking — Coming Soon',
                style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<AuthBloc>().add(AuthSignOutRequested());
                },
                icon: const Icon(Icons.logout),
                label: const Text('LOG OUT'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE50914),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
   }
}
