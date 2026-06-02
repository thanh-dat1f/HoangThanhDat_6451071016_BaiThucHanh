import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/core/di/injection_container.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/check_email_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/login_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/onboarding_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/signup_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/splash_page.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/pages/success_page.dart';
import 'package:th_movie_ticket_app/features/home/presentation/pages/main_layout.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/bloc/profile_bloc.dart';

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
    // Main App (with SQLite Profile CRUD tabs)
    // ──────────────────────────────────────────
    GoRoute(
      path: '/',
      builder: (context, state) => BlocProvider<ProfileBloc>(
        create: (_) => sl<ProfileBloc>(),
        child: const MainLayout(),
      ),
    ),
  ],
);

