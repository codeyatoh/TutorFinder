import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryChip extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback? onClick;
  final bool isActive;

  const CategoryChip({
    super.key,
    required this.icon,
    required this.label,
    this.onClick,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    // Active: bg-action (#0ABAB5) text-white
    // Inactive: bg-card (#ADEED9) text-gray-700 hover:bg-highlight (#56DFCF)
    final backgroundColor = isActive
        ? const Color(0xFF0ABAB5)
        : const Color(0xFFADEED9);
    final textColor = isActive ? Colors.white : Colors.grey[700];

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(9999),
      child: InkWell(
        onTap: onClick,
        borderRadius: BorderRadius.circular(9999),
        hoverColor: isActive ? null : const Color(0xFF56DFCF).withOpacity(0.5),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme(
                data: IconThemeData(color: textColor, size: 20),
                child: SizedBox(width: 20, height: 20, child: icon),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
