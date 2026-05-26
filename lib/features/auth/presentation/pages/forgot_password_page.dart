import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/features/auth/auth_colors.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_state.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  void _reset() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthPasswordResetSubmitted(
        email: _emailCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthColors.bg,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthPasswordResetSuccess) {
            context.pushReplacement('/auth-success', extra: true);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.redAccent,
                behavior: SnackBarBehavior.floating,
                margin: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthBackButton(onTap: () => context.pop()),
                const SizedBox(height: 36),

                // Illustration
                Center(child: _buildIllustration()),
                const SizedBox(height: 32),

                // Title
                const Text(
                  'Forgot Password?',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AuthColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'To reset your password, you need your email or mobile number that can be downloaded.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AuthColors.textGray,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 24),

                // Email field
                AuthTextField(
                  label: 'Email',
                  hint: 'brandondius@gmail.com',
                  controller: _emailCtrl,
                  isLast: true,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nhập email của bạn';
                    if (!v.contains('@')) return 'Email không hợp lệ';
                    return null;
                  },
                ),
                const SizedBox(height: 26),

                // Reset password button
                AuthPrimaryButton(
                    label: 'RESET PASSWORD',
                    onTap: isLoading ? null : _reset,
                    isLoading: isLoading),
                const SizedBox(height: 14),

                // Back to login (lavender)
                AuthSecondaryButton(
                  label: 'BACK TO LOGIN',
                  onTap: isLoading ? null : () => context.go('/login'),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      );
    },
  ),
);
  }

  Widget _buildIllustration() {
    return SizedBox(
      width: 200,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer faded circle
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AuthColors.orange.withValues(alpha: 0.10),
            ),
          ),
          // Inner circle
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AuthColors.orange.withValues(alpha: 0.15),
            ),
          ),
          // Key icon
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AuthColors.orange,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.key_rounded,
                color: Colors.white, size: 36),
          ),
          // Question mark badge
          Positioned(
            top: 6,
            right: 24,
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Color(0xFFF5C518),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.question_mark_rounded,
                  color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}
