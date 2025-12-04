import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/button.dart';
import '../widgets/input.dart';

class LoginSignup extends StatefulWidget {
  const LoginSignup({super.key});

  @override
  State<LoginSignup> createState() => _LoginSignupState();
}

class _LoginSignupState extends State<LoginSignup> {
  bool isLogin = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  void _handleSubmit() {
    Navigator.pushReplacementNamed(context, '/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFEDF3), // Primary
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448), // max-w-md
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                const Icon(
                  LucideIcons.bookOpen,
                  size: 64, // w-16 h-16
                  color: Color(0xFF0ABAB5), // action
                ),
                const SizedBox(height: 16), // mt-4
                Text(
                  isLogin ? 'Welcome Back' : 'Create Account',
                  style: GoogleFonts.caveat(
                    fontSize: 30, // text-3xl
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 8), // mt-2
                Text(
                  isLogin
                      ? 'Sign in to continue learning'
                      : 'Start your learning journey today',
                  style: GoogleFonts.poppins(
                    fontSize: 14, // text-sm
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 40), // mb-10
                // Form
                if (!isLogin) ...[
                  Input(
                    icon: const Icon(LucideIcons.user),
                    placeholder: 'Full Name',
                    controller: _nameController,
                  ),
                  const SizedBox(height: 16),
                ],
                Input(
                  icon: const Icon(LucideIcons.mail),
                  placeholder: 'Email Address',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                Input(
                  icon: const Icon(LucideIcons.lock),
                  placeholder: 'Password',
                  controller: _passwordController,
                  obscureText: true,
                ),
                const SizedBox(height: 24), // mt-6

                Button(
                  fullWidth: true,
                  onClick: _handleSubmit,
                  child: Text(isLogin ? 'Sign In' : 'Create Account'),
                ),

                // Divider
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24), // my-6
                  child: Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey[200])),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'or',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.grey[200])),
                    ],
                  ),
                ),

                // Google Button
                InkWell(
                  onTap: () =>
                      Navigator.pushReplacementNamed(context, '/dashboard'),
                  borderRadius: BorderRadius.circular(9999),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[200]!),
                      borderRadius: BorderRadius.circular(9999),
                      color: Colors.transparent,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Google Icon SVG (using custom painter or image asset if available, but here I'll use a placeholder or assume flutter_svg is not set up with assets yet.
                        // User said "all dependencies are explicitly listed... flutter_svg for icons if needed".
                        // I didn't add assets. I'll use a colored G icon or just text for now, or construct it with Icon if possible.
                        // Or better, I'll use a Text 'G' with colors or just 'Continue with Google'.
                        // The React code has an SVG path.
                        // I'll skip the SVG path complexity and just use a Google icon if available or text.
                        // Lucide doesn't have Google logo.
                        // I'll use a simple text representation or a placeholder icon.
                        // Or I can use `flutter_svg` with a string.
                        // But I haven't added `flutter_svg` to pubspec.
                        // I'll use a simple Row with text.
                        const Text(
                          'G',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Continue with Google',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Toggle
                const SizedBox(height: 32), // mt-8
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isLogin
                          ? "Don't have an account? "
                          : 'Already have an account? ',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isLogin = !isLogin;
                        });
                      },
                      child: Text(
                        isLogin ? 'Sign Up' : 'Sign In',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF0ABAB5), // action
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xFF0ABAB5),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
