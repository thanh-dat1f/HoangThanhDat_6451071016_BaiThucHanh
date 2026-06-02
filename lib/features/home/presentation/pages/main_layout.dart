import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/pages/profile_page.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/widgets/edit_profile_dialogs.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 4; // Start at Profile page to show the SQLite CRUD feature immediately!

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      const _HomeTab(),
      const _PlaceholderTab(title: 'Work / Compass', icon: Icons.explore_outlined),
      const _PlaceholderTab(title: 'Add New Item', icon: Icons.add_circle_outline),
      const _PlaceholderTab(title: 'Messages / Chat', icon: Icons.chat_bubble_outline),
      const ProfilePage(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.white,
          selectedItemColor: ProfileDialogTheme.navy,
          unselectedItemColor: ProfileDialogTheme.textGray,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home, color: ProfileDialogTheme.navy),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.work_outline),
              activeIcon: Icon(Icons.work, color: ProfileDialogTheme.navy),
              label: '',
            ),
            // Custom elevated middle button representation
            BottomNavigationBarItem(
              icon: Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: ProfileDialogTheme.navy,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              activeIcon: Icon(Icons.chat_bubble, color: ProfileDialogTheme.navy),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person, color: ProfileDialogTheme.navy),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// CineMax Home Tab (Keeping the original welcome and log out flow)
// ──────────────────────────────────────────────────────────
class _HomeTab extends StatelessWidget {
  const _HomeTab();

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
              const Icon(Icons.movie_filter_rounded, color: Color(0xFFE50914), size: 64),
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

// ──────────────────────────────────────────────────────────
// General Placeholder Tab
// ──────────────────────────────────────────────────────────
class _PlaceholderTab extends StatelessWidget {
  final String title;
  final IconData icon;
  const _PlaceholderTab({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F2F8),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: ProfileDialogTheme.navy),
            const SizedBox(height: 14),
            Text(
              title,
              style: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ProfileDialogTheme.navy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Tính năng đang được phát triển...',
              style: GoogleFonts.inter(fontSize: 12, color: ProfileDialogTheme.textGray),
            ),
          ],
        ),
      ),
    );
  }
}
