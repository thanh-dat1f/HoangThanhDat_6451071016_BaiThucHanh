import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/features/auth/auth_colors.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/widgets/auth_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _remember = false;
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (mounted) {
      setState(() => _loading = false);
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthBackButton(onTap: () => context.go('/onboarding')),
                const SizedBox(height: 28),

                // Title
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 28,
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
                const SizedBox(height: 26),

                // Email
                AuthTextField(
                  label: 'Email',
                  hint: 'brandondius@gmail.com',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nhập email của bạn';
                    if (!v.contains('@')) return 'Email không hợp lệ';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password
                AuthTextField(
                  label: 'Password',
                  hint: '••••••••••',
                  controller: _passCtrl,
                  isPassword: true,
                  isLast: true,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nhập mật khẩu';
                    if (v.length < 6) return 'Tối thiểu 6 ký tự';
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Remember me + Forgot password
                Row(
                  children: [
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
                                fontSize: 12,
                                color: AuthColors.textGray),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => context.push('/forgot-password'),
                      child: const Text(
                        'Forgot Password ?',
                        style: TextStyle(
                          fontSize: 12,
                          color: AuthColors.textLabel,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),

                // Login button
                AuthPrimaryButton(
                    label: 'LOGIN',
                    onTap: _login,
                    isLoading: _loading),
                const SizedBox(height: 14),

                // Google button
                AuthGoogleButton(
                  label: 'SIGN IN WITH GOOGLE',
                  onTap: () {},
                ),
                const SizedBox(height: 28),

                // Sign up link
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "You don't have an account yet? ",
                      style: const TextStyle(
                          fontSize: 12, color: AuthColors.textGray),
                      children: [
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () => context.push('/signup'),
                            child: const Text(
                              'Sign up',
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
      ),
    );
  }
}
