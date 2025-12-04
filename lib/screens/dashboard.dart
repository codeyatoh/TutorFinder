import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/navigation.dart';
import '../widgets/input.dart';
import '../widgets/category_chip.dart';
import '../widgets/tutor_card.dart';
import '../data/mock_data.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String searchQuery = '';
  String? activeCategory;

  final List<Map<String, dynamic>> categories = [
    {'icon': LucideIcons.calculator, 'label': 'Math'},
    {'icon': LucideIcons.fileText, 'label': 'English'},
    {'icon': LucideIcons.flaskConical, 'label': 'Science'},
    {'icon': LucideIcons.code, 'label': 'Programming'},
    {'icon': LucideIcons.globe, 'label': 'Languages'},
  ];

  @override
  Widget build(BuildContext context) {
    final featuredTutors = tutors.take(4).toList();

    return Navigation(
      activeIndex: 0,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Text(
              'Find Your Tutor',
              style: GoogleFonts.caveat(
                fontSize: 30, // text-3xl
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Discover expert tutors for any subject',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[500]),
            ),
            const SizedBox(height: 32), // mb-8
            // Search Bar
            Input(
              icon: const Icon(LucideIcons.search),
              placeholder: 'Search tutors, subjects...',
              onChanged: (value) => setState(() => searchQuery = value),
              onSubmitted: (value) {
                Navigator.pushReplacementNamed(context, '/tutors');
              },
            ),
            const SizedBox(height: 24), // mb-6
            // Categories
            Text(
              'Browse by Subject',
              style: GoogleFonts.caveat(
                fontSize: 20, // text-xl
                fontWeight: FontWeight.w500,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16), // mb-4
            Wrap(
              spacing: 12, // gap-3
              runSpacing: 12,
              children: categories.map((category) {
                return CategoryChip(
                  icon: Icon(category['icon'] as IconData),
                  label: category['label'] as String,
                  isActive: activeCategory == category['label'],
                  onClick: () {
                    setState(() {
                      activeCategory = activeCategory == category['label']
                          ? null
                          : category['label'] as String;
                    });
                    Navigator.pushReplacementNamed(context, '/tutors');
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 32), // mb-8
            // Featured Tutors
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured Tutors',
                  style: GoogleFonts.caveat(
                    fontSize: 20, // text-xl
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                ),
                GestureDetector(
                  onTap: () =>
                      Navigator.pushReplacementNamed(context, '/tutors'),
                  child: Text(
                    'View All',
                    style: GoogleFonts.poppins(
                      fontSize: 14, // text-sm
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF0ABAB5), // action
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16), // mb-4
            // Grid
            LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = 1;
                if (constraints.maxWidth >= 1280) {
                  crossAxisCount = 4;
                } else if (constraints.maxWidth >= 1024) {
                  crossAxisCount = 3;
                } else if (constraints.maxWidth >= 768) {
                  crossAxisCount = 2;
                }

                // Calculate childAspectRatio based on card content
                // TutorCard has fixed padding and content.
                // Height approx: 20 padding + 64 avatar + 16 gap + 16 gap + 20 padding + text heights
                // Approx 250-300px height.
                // Width depends on screen.
                // If width is large, ratio needs to be adjusted.
                // For now, 0.8 is a safe bet for vertical cards.
                // Or use Wrap for mobile to avoid aspect ratio issues.
                if (crossAxisCount == 1) {
                  return Column(
                    children: featuredTutors.map((tutor) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: TutorCard(
                          name: tutor.name,
                          subject: tutor.subject,
                          rating: tutor.rating,
                          price: tutor.price,
                          avatar: tutor.avatar,
                          onViewProfile: () => Navigator.pushNamed(
                            context,
                            '/tutor/${tutor.id}',
                            arguments: tutor.id,
                          ),
                          onBookNow: () => Navigator.pushNamed(
                            context,
                            '/booking/${tutor.id}',
                            arguments: tutor.id,
                          ),
                        ),
                      );
                    }).toList(),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: featuredTutors.length,
                  itemBuilder: (context, index) {
                    final tutor = featuredTutors[index];
                    return TutorCard(
                      name: tutor.name,
                      subject: tutor.subject,
                      rating: tutor.rating,
                      price: tutor.price,
                      avatar: tutor.avatar,
                      onViewProfile: () => Navigator.pushNamed(
                        context,
                        '/tutor/${tutor.id}',
                        arguments: tutor.id,
                      ),
                      onBookNow: () => Navigator.pushNamed(
                        context,
                        '/booking/${tutor.id}',
                        arguments: tutor.id,
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
