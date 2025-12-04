import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    // animate-pulse: opacity changes
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(_controller);

    Timer(const Duration(milliseconds: 2500), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFEDF3), // Primary
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _animation,
              child: const Icon(
                LucideIcons.bookOpen,
                size: 96, // w-24 h-24 = 96px
                color: Color(0xFF0ABAB5), // action
              ),
            ),
            const SizedBox(height: 32), // mt-8
            Text(
              'Tutor Finder',
              style: GoogleFonts.caveat(
                fontSize: 36, // text-4xl
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
                letterSpacing: 1.0, // tracking-wide
              ),
            ),
            const SizedBox(height: 8), // mt-2
            Text(
              'Find your perfect tutor',
              style: GoogleFonts.poppins(
                fontSize: 14, // text-sm
                fontWeight: FontWeight.w300, // font-light
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
