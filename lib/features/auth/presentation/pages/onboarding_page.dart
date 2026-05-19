import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:th_movie_ticket_app/features/auth/auth_colors.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _pageCtrl = PageController();
  int _current = 0;

  final _items = const [
    _Item(
      icon: Icons.movie_filter_rounded,
      label: 'Perfect Movie',
      intro: 'Find Your',
      outro: ' Here!',
      sub:
          'Explore all the most exciting movie roles based on your interest and favorite genres.',
    ),
    _Item(
      icon: Icons.event_seat_rounded,
      label: 'Best Seats',
      intro: 'Book The',
      outro: ' Instantly!',
      sub:
          'Pick your favorite seats, choose your showtime and confirm your booking in seconds.',
    ),
    _Item(
      icon: Icons.confirmation_number_rounded,
      label: 'Your Tickets',
      intro: 'Manage',
      outro: ' Anywhere!',
      sub:
          'All your cinema tickets stored in one place. Never miss a show again.',
    ),
  ];

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AuthColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Brand text top-right
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Text(
                    'CineMax',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AuthColors.navy,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),

            // Illustration (PageView)
            SizedBox(
              height: size.height * 0.42,
              child: PageView.builder(
                controller: _pageCtrl,
                itemCount: _items.length,
                onPageChanged: (i) => setState(() => _current = i),
                itemBuilder: (_, i) =>
                    _buildIllustration(_items[i], size),
              ),
            ),

            const SizedBox(height: 24),

            // Text content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title row with orange accent
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${_items[_current].intro} ',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AuthColors.textDark,
                              height: 1.2,
                            ),
                          ),
                          TextSpan(
                            text: _items[_current].label,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AuthColors.orange,
                              height: 1.2,
                            ),
                          ),
                          TextSpan(
                            text: _items[_current].outro,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AuthColors.textDark,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _items[_current].sub,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AuthColors.textGray,
                        height: 1.55,
                      ),
                    ),
                    const Spacer(),

                    // Bottom row: dots + arrow button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Dots
                        Row(
                          children: List.generate(_items.length, (i) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 280),
                              margin: const EdgeInsets.only(right: 6),
                              width: i == _current ? 22 : 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: i == _current
                                    ? AuthColors.orange
                                    : AuthColors.inputBorder,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),
                        // Arrow button
                        GestureDetector(
                          onTap: () {
                            if (_current < _items.length - 1) {
                              _pageCtrl.nextPage(
                                duration: const Duration(milliseconds: 350),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              context.go('/login');
                            }
                          },
                          child: Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: AuthColors.orange,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AuthColors.orange
                                      .withValues(alpha: 0.35),
                                  blurRadius: 14,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.arrow_forward_rounded,
                                color: Colors.white, size: 24),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration(_Item item, Size size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Large orange circle background
          Positioned(
            top: size.height * 0.02,
            child: Container(
              width: size.width * 0.65,
              height: size.width * 0.65,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AuthColors.orange.withValues(alpha: 0.12),
              ),
            ),
          ),
          // Orange accent blob (offset)
          Positioned(
            top: size.height * 0.04,
            right: size.width * 0.08,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AuthColors.orange.withValues(alpha: 0.18),
              ),
            ),
          ),
          // Main icon
          Container(
            width: size.width * 0.38,
            height: size.width * 0.38,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AuthColors.navy.withValues(alpha: 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(item.icon,
                color: AuthColors.navy, size: size.width * 0.16),
          ),
          // Floating badge top-left
          Positioned(
            top: size.height * 0.03,
            left: size.width * 0.04,
            child: _floatingBadge(
              icon: Icons.star_rounded,
              color: AuthColors.orange,
            ),
          ),
          // Floating badge bottom-right
          Positioned(
            bottom: size.height * 0.02,
            right: size.width * 0.04,
            child: _floatingBadge(
              icon: Icons.movie_rounded,
              color: AuthColors.navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _floatingBadge({required IconData icon, required Color color}) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}

class _Item {
  final IconData icon;
  final String intro;
  final String label;
  final String outro;
  final String sub;
  const _Item({
    required this.icon,
    required this.intro,
    required this.label,
    required this.outro,
    required this.sub,
  });
}
