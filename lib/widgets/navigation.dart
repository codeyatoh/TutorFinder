import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class Navigation extends StatelessWidget {
  final Widget child;
  final int activeIndex; // 0: Home, 1: Search, 2: Messages, 3: Profile

  const Navigation({super.key, required this.child, this.activeIndex = -1});

  @override
  Widget build(BuildContext context) {
    // Hide navigation on splash and login screens is handled by not using this widget there.
    // React code: if (location.pathname === '/' || location.pathname === '/login') return null;

    return Scaffold(
      backgroundColor: const Color(0xFFFFEDF3), // Primary
      body: Stack(
        children: [
          // Content
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(
                top: 64 + MediaQuery.of(context).padding.top,
                bottom: 64 + MediaQuery.of(context).padding.bottom,
              ),
              child: child,
            ),
          ),

          // Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 64 + MediaQuery.of(context).padding.top,
              padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEDF3).withOpacity(0.95),
                border: Border(bottom: BorderSide(color: Colors.grey[100]!)),
              ),
              child: Center(
                child: InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/dashboard');
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        LucideIcons.book,
                        color: Color(0xFF0ABAB5),
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Tutor Finder',
                        style: GoogleFonts.caveat(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Bottom Navigation Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 64 + MediaQuery.of(context).padding.bottom,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEDF3).withOpacity(0.95),
                border: Border(top: BorderSide(color: Colors.grey[100]!)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: LucideIcons.home,
                    label: 'Home',
                    isActive: activeIndex == 0,
                    onTap: () =>
                        Navigator.pushReplacementNamed(context, '/dashboard'),
                  ),
                  _NavItem(
                    icon: LucideIcons.search,
                    label: 'Search',
                    isActive: activeIndex == 1,
                    onTap: () =>
                        Navigator.pushReplacementNamed(context, '/tutors'),
                  ),
                  _NavItem(
                    icon: LucideIcons.messageCircle,
                    label: 'Messages',
                    isActive: activeIndex == 2,
                    onTap: () =>
                        Navigator.pushReplacementNamed(context, '/messages'),
                  ),
                  _NavItem(
                    icon: LucideIcons.user,
                    label: 'Profile',
                    isActive: activeIndex == 3,
                    onTap: () =>
                        Navigator.pushReplacementNamed(context, '/profile'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        constraints: const BoxConstraints(minWidth: 70),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isActive ? const Color(0xFF0ABAB5) : Colors.grey[500],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isActive ? const Color(0xFF0ABAB5) : Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
