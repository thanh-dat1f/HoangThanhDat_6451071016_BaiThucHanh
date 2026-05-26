import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/features/auth/auth_colors.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_state.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _remember = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _signUp() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthSignUpSubmitted(
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
      ),
    );
  }

  void _signUpWithGoogle() {
    context.read<AuthBloc>().add(AuthGoogleSignInSubmitted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthColors.bg,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            context.pushReplacement('/auth-success');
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
                const SizedBox(height: 28),

                // Title
                const Text(
                  'Create an Account',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AuthColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AuthColors.textGray,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),

                // Full name
                AuthTextField(
                  label: 'Full name',
                  hint: 'Dianneluo.io',
                  controller: _nameCtrl,
                  keyboardType: TextInputType.name,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Nhập tên của bạn'
                      : null,
                ),
                const SizedBox(height: 14),

                // Email
                AuthTextField(
                  label: 'Email',
                  hint: 'brandondius@gmail.com',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nhập email';
                    if (!v.contains('@')) return 'Email không hợp lệ';
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Password
                AuthTextField(
                  label: 'Password',
                  hint: '••••••••••',
                  controller: _passCtrl,
                  isPassword: true,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nhập mật khẩu';
                    if (v.length < 6) return 'Tối thiểu 6 ký tự';
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Confirm password
                AuthTextField(
                  label: 'Confirm Password',
                  hint: '••••••••••',
                  controller: _confirmCtrl,
                  isPassword: true,
                  isLast: true,
                  validator: (v) {
                    if (v != _passCtrl.text) return 'Mật khẩu không khớp';
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Remember me row
                GestureDetector(
                  onTap: () =>
                      setState(() => _remember = !_remember),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 17,
                        height: 17,
                        decoration: BoxDecoration(
                          color: _remember
                              ? AuthColors.navy
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: _remember
                                ? AuthColors.navy
                                : AuthColors.inputBorder,
                            width: 1.5,
                          ),
                        ),
                        child: _remember
                            ? const Icon(Icons.check_rounded,
                                color: Colors.white, size: 11)
                            : null,
                      ),
                      const SizedBox(width: 7),
                      const Text(
                        'Remember me',
                        style: TextStyle(
                            fontSize: 12, color: AuthColors.textGray),
                      ),
                      const Spacer(),
                      const Text(
                        'Forgot Password ?',
                        style: TextStyle(
                          fontSize: 12,
                          color: AuthColors.textLabel,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),

                // Sign up button
                AuthPrimaryButton(
                    label: 'SIGN UP',
                    onTap: isLoading ? null : _signUp,
                    isLoading: isLoading),
                const SizedBox(height: 14),

                // Google button
                AuthGoogleButton(
                  label: 'SIGN UP WITH GOOGLE',
                  onTap: isLoading ? null : _signUpWithGoogle,
                ),
                const SizedBox(height: 28),

                // Sign in link
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "You don't have an account yet? ",
                      style: const TextStyle(
                          fontSize: 12, color: AuthColors.textGray),
                      children: [
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () => context.pop(),
                            child: const Text(
                              'Sign in',
                              style: TextStyle(
                                fontSize: 12,
                                color: AuthColors.orange,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      );
    },
  ),
);
  }
}
