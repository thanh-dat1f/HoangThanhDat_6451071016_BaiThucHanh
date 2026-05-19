import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:th_movie_ticket_app/features/auth/auth_colors.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/widgets/auth_text_field.dart';

class CheckEmailPage extends StatefulWidget {
  final String email;
  const CheckEmailPage({super.key, required this.email});
  @override
  State<CheckEmailPage> createState() => _CheckEmailPageState();
}

class _CheckEmailPageState extends State<CheckEmailPage> {
  bool _openingEmail = false;
  bool _resending = false;

  /// Tries Gmail → Outlook → fallback mailto:
  Future<void> _openEmailApp() async {
    setState(() => _openingEmail = true);

    final candidates = <Uri>[
      Uri.parse('googlegmail://'),
      Uri.parse('ms-outlook://'),
      Uri.parse('com.google.android.gm://'),
      Uri(scheme: 'mailto', path: ''),
    ];

    bool launched = false;
    for (final uri in candidates) {
      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          launched = true;
          break;
        }
      } catch (_) {
        continue;
      }
    }

    if (mounted) {
      setState(() => _openingEmail = false);
      if (!launched) {
        _showNoEmailAppDialog();
      }
    }
  }

  void _showNoEmailAppDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Mở Email',
          style: TextStyle(
              color: AuthColors.textDark, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Vui lòng mở ứng dụng email trên thiết bị và kiểm tra hộp thư đến.\n\nEmail đã gửi tới:\n${widget.email.isEmpty ? 'your@email.com' : widget.email}',
          style: const TextStyle(
              color: AuthColors.textGray, fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đã hiểu',
                style: TextStyle(
                    color: AuthColors.navy, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Future<void> _resend() async {
    setState(() => _resending = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) {
      setState(() => _resending = false);
      _snack('Email đã được gửi lại!');
    }
  }

  void _snack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg,
          style: const TextStyle(fontSize: 12, color: Colors.white)),
      backgroundColor:
          isError ? Colors.redAccent : Colors.green.shade700,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(14),
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthBackButton(onTap: () => context.pop()),
              const SizedBox(height: 32),

              // Illustration centered
              Center(child: _buildIllustration()),
              const SizedBox(height: 28),

              // Title
              const Text(
                'Check Your Email',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AuthColors.textDark,
                ),
              ),
              const SizedBox(height: 8),

              // Description
              RichText(
                text: TextSpan(
                  text:
                      'We have sent the reset password to the email address ',
                  style: const TextStyle(
                      fontSize: 12,
                      color: AuthColors.textGray,
                      height: 1.55),
                  children: [
                    TextSpan(
                      text: widget.email.isEmpty
                          ? 'your@email.com'
                          : widget.email,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AuthColors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // OPEN YOUR EMAIL button
              AuthPrimaryButton(
                label: 'OPEN YOUR EMAIL',
                onTap: _openEmailApp,
                isLoading: _openingEmail,
              ),
              const SizedBox(height: 14),

              // BACK TO LOGIN (lavender)
              AuthSecondaryButton(
                label: 'BACK TO LOGIN',
                onTap: () => context.go('/login'),
              ),
              const Spacer(),

              // Resend row
              Center(
                child: _resending
                    ? const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 13,
                            height: 13,
                            child: CircularProgressIndicator(
                                color: AuthColors.navy, strokeWidth: 2),
                          ),
                          SizedBox(width: 8),
                          Text('Đang gửi lại...',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: AuthColors.textGray)),
                        ],
                      )
                    : GestureDetector(
                        onTap: _resend,
                        child: RichText(
                          text: TextSpan(
                            text: 'You have not received the email? ',
                            style: const TextStyle(
                                fontSize: 12,
                                color: AuthColors.textGray),
                            children: [
                              TextSpan(
                                text: 'Resend',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AuthColors.orange,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return SizedBox(
      width: 220,
      height: 170,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF6C63FF).withValues(alpha: 0.08),
            ),
          ),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF6C63FF).withValues(alpha: 0.12),
            ),
          ),
          Container(
            width: 78,
            height: 78,
            decoration: const BoxDecoration(
              color: Color(0xFF6C63FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mark_email_read_rounded,
                color: Colors.white, size: 38),
          ),
          Positioned(
            bottom: 16,
            right: 22,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.green.shade500,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.check_rounded,
                  color: Colors.white, size: 15),
            ),
          ),
          Positioned(
            top: 10,
            right: 16,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                  )
                ],
              ),
              child: const Icon(Icons.person_outline_rounded,
                  color: Color(0xFF6C63FF), size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
