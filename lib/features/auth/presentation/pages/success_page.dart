import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/features/auth/auth_colors.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/widgets/auth_text_field.dart';

class SuccessPage extends StatefulWidget {
  final bool isPasswordReset;
  const SuccessPage({super.key, this.isPasswordReset = false});
  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _scale = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _fade = CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.3, 1, curve: Curves.easeIn));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            children: [
              const Spacer(),

              // Animated illustration
              ScaleTransition(
                scale: _scale,
                child: _buildIllustration(),
              ),
              const SizedBox(height: 32),

              // Fade-in text + buttons
              FadeTransition(
                opacity: _fade,
                child: Column(
                  children: [
                    Text(
                      widget.isPasswordReset
                          ? 'Successfully'
                          : 'Successfully',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AuthColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.isPasswordReset
                          ? 'Your password has been reset successfully. Please change your password regularly to avoid this happening.'
                          : 'Your account has been created successfully. Please change your password regularly to avoid this happening.',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AuthColors.textGray,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 36),

                    // CONTINUE button
                    AuthPrimaryButton(
                      label: 'CONTINUE',
                      onTap: () => context.go('/'),
                    ),
                    const SizedBox(height: 14),

                    // BACK TO LOGIN (lavender)
                    AuthSecondaryButton(
                      label: 'BACK TO LOGIN',
                      onTap: () => context.go('/login'),
                    ),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return SizedBox(
      width: 220,
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.green.withValues(alpha: 0.07),
            ),
          ),
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.green.withValues(alpha: 0.10),
            ),
          ),
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: Colors.green.shade500,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mark_email_read_rounded,
                color: Colors.white, size: 44),
          ),
          Positioned(
            bottom: 18,
            right: 20,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFF5C518),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.star_rounded,
                  color: Colors.white, size: 17),
            ),
          ),
          Positioned(
            top: 12,
            left: 22,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Icon(Icons.person_rounded,
                  color: Colors.green, size: 22),
            ),
          ),
          Positioned(
            top: 14,
            right: 20,
            child: Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: AuthColors.orange,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
