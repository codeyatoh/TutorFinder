import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/navigation.dart';
import '../widgets/button.dart';
import '../data/mock_data.dart';

class TutorProfile extends StatelessWidget {
  final String tutorId;

  const TutorProfile({super.key, required this.tutorId});

  @override
  Widget build(BuildContext context) {
    // In a real app, handle if tutor not found. Here we assume it exists or show error.
    final tutor = tutors.firstWhere(
      (t) => t.id == tutorId,
      orElse: () => tutors[0], // Fallback for dev
    );

    return Navigation(
      activeIndex: -1,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 768), // max-w-3xl
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.arrowLeft,
                          size: 20,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Back',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Profile Card
                Container(
                  padding: const EdgeInsets.all(24), // p-6 md:p-8
                  decoration: BoxDecoration(
                    color: const Color(0xFFADEED9), // bg-card
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      LayoutBuilder(
                        builder: (context, constraints) {
                          // Responsive layout for header
                          final isMobile = constraints.maxWidth < 600;

                          final content = Column(
                            crossAxisAlignment: isMobile
                                ? CrossAxisAlignment.center
                                : CrossAxisAlignment.start,
                            children: [
                              Text(
                                tutor.name,
                                style: GoogleFonts.caveat(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[800],
                                ),
                                textAlign: isMobile
                                    ? TextAlign.center
                                    : TextAlign.left,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                tutor.subject,
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: isMobile
                                    ? MainAxisAlignment.center
                                    : MainAxisAlignment.start,
                                children: [
                                  ...List.generate(
                                    5,
                                    (i) => Icon(
                                      Icons.star,
                                      size: 20,
                                      color: i < tutor.rating.floor()
                                          ? Colors.yellow[400]
                                          : Colors.grey[300],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${tutor.rating.toStringAsFixed(1)} rating',
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '₱${tutor.price}',
                                      style: GoogleFonts.poppins(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey[800],
                                      ),
                                    ),
                                    TextSpan(
                                      text: '/hour',
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );

                          return Flex(
                            direction: isMobile
                                ? Axis.vertical
                                : Axis.horizontal,
                            crossAxisAlignment: isMobile
                                ? CrossAxisAlignment.center
                                : CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 128, // w-32
                                height: 128,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 4,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                    ),
                                  ],
                                  image: DecorationImage(
                                    image: NetworkImage(tutor.avatar),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: isMobile ? 0 : 24,
                                height: isMobile ? 24 : 0,
                              ),
                              if (isMobile)
                                content
                              else
                                Expanded(child: content),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 32),

                      // Bio
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'About',
                            style: GoogleFonts.caveat(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[800],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            tutor.bio,
                            style: GoogleFonts.poppins(
                              color: Colors.grey[600],
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Details
                      _DetailRow(
                        icon: LucideIcons.calendar,
                        label: 'Availability',
                        value: tutor.availability,
                      ),
                      const SizedBox(height: 16),
                      _DetailRow(
                        icon: LucideIcons.clock,
                        label: 'Session Duration',
                        value: tutor.sessionDuration,
                      ),
                      const SizedBox(height: 16),
                      _DetailRow(
                        icon: LucideIcons.messageCircle,
                        label: 'Introduction',
                        value: tutor.introduction,
                      ),
                      const SizedBox(height: 32),

                      // CTA
                      Button(
                        fullWidth: true,
                        onClick: () => Navigator.pushNamed(
                          context,
                          '/booking/${tutor.id}',
                          arguments: tutor.id,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        fontSize: 16,
                        child: const Text('Book Tutor'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: const Color(0xFF0ABAB5)), // action
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
