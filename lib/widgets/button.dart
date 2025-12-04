import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Button extends StatelessWidget {
  final Widget child;
  final String variant; // 'primary' | 'secondary'
  final VoidCallback? onClick;
  final String className;
  final bool disabled;
  final bool fullWidth;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;

  const Button({
    super.key,
    required this.child,
    this.variant = 'primary',
    this.onClick,
    this.className = '',
    this.disabled = false,
    this.fullWidth = false,
    this.padding,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == 'primary';
    // Primary: #0ABAB5 (Action), Secondary: #ADEED9 (Card)
    // Hover Secondary: #56DFCF (Highlight)
    final baseColor = isPrimary
        ? const Color(0xFF0ABAB5)
        : const Color(0xFFADEED9);
    final textColor = isPrimary ? Colors.white : Colors.grey[700];

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: Material(
        color: disabled ? baseColor.withOpacity(0.5) : baseColor,
        borderRadius: BorderRadius.circular(9999),
        child: InkWell(
          onTap: disabled ? null : onClick,
          borderRadius: BorderRadius.circular(9999),
          // Hover effect is handled by InkWell's splash/highlight, but we can customize if needed
          // React: hover:bg-action/90 (primary), hover:bg-highlight (secondary)
          hoverColor: isPrimary
              ? const Color(0xFF0ABAB5).withOpacity(0.9)
              : const Color(0xFF56DFCF),
          child: Padding(
            padding:
                padding ??
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Center(
              widthFactor: 1.0,
              heightFactor: 1.0,
              child: DefaultTextStyle(
                style: GoogleFonts.poppins(
                  fontSize: fontSize ?? 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
