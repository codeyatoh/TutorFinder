import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';
import 'screens/login_signup.dart';
import 'screens/dashboard.dart';
import 'screens/tutor_list.dart';
import 'screens/tutor_profile.dart';
import 'screens/booking_screen.dart';
import 'screens/student_profile.dart';
import 'screens/messages_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tutor Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFFFEDF3),
        scaffoldBackgroundColor: const Color(0xFFFFEDF3),
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFFFFEDF3),
          secondary: const Color(0xFF0ABAB5),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        // Handle dynamic routes
        if (settings.name?.startsWith('/tutor/') ?? false) {
          final tutorId = settings.name!.split('/').last;
          return MaterialPageRoute(
            builder: (context) => TutorProfile(tutorId: tutorId),
          );
        }
        if (settings.name?.startsWith('/booking/') ?? false) {
          final tutorId = settings.name!.split('/').last;
          return MaterialPageRoute(
            builder: (context) => BookingScreen(tutorId: tutorId),
          );
        }

        // Static routes
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (context) => const SplashScreen(),
            );
          case '/login':
            return MaterialPageRoute(builder: (context) => const LoginSignup());
          case '/dashboard':
            return MaterialPageRoute(builder: (context) => const Dashboard());
          case '/tutors':
            return MaterialPageRoute(builder: (context) => const TutorList());
          case '/profile':
            return MaterialPageRoute(
              builder: (context) => const StudentProfileScreen(),
            );
          case '/messages':
            return MaterialPageRoute(
              builder: (context) => const MessagesPage(),
            );
          default:
            return MaterialPageRoute(
              builder: (context) => const SplashScreen(),
            );
        }
      },
    );
  }
}
