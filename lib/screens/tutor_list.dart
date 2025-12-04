import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/navigation.dart';
import '../widgets/input.dart';
import '../widgets/tutor_card.dart';
import '../widgets/button.dart';
import '../data/mock_data.dart';

class TutorList extends StatefulWidget {
  const TutorList({super.key});

  @override
  State<TutorList> createState() => _TutorListState();
}

class _TutorListState extends State<TutorList> {
  String searchQuery = '';
  bool showFilters = false;
  String? selectedSubject;
  String? priceRange;

  final List<String> subjects = tutors.map((t) => t.subject).toSet().toList();
  final List<String> priceRanges = ['Under ₱300', '₱300-₱400', 'Over ₱400'];

  @override
  Widget build(BuildContext context) {
    final filteredTutors = tutors.where((tutor) {
      final matchesSearch =
          tutor.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          tutor.subject.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesSubject =
          selectedSubject == null || tutor.subject == selectedSubject;
      bool matchesPrice = true;
      if (priceRange == 'Under ₱300') {
        matchesPrice = tutor.price < 300;
      } else if (priceRange == '₱300-₱400') {
        matchesPrice = tutor.price >= 300 && tutor.price <= 400;
      } else if (priceRange == 'Over ₱400') {
        matchesPrice = tutor.price > 400;
      }

      return matchesSearch && matchesSubject && matchesPrice;
    }).toList();

    return Navigation(
      activeIndex: 1, // Search tab
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Find Tutors',
                  style: GoogleFonts.caveat(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => showFilters = !showFilters),
                  borderRadius: BorderRadius.circular(9999),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: showFilters
                          ? const Color(0xFF0ABAB5)
                          : const Color(0xFFADEED9),
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.filter,
                          size: 16,
                          color: showFilters ? Colors.white : Colors.grey[700],
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Filters',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: showFilters
                                ? Colors.white
                                : Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Search
            Input(
              icon: const Icon(LucideIcons.search),
              placeholder: 'Search by name or subject...',
              onChanged: (value) => setState(() => searchQuery = value),
            ),
            const SizedBox(height: 24),

            // Filters Panel
            if (showFilters) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFADEED9), // bg-card
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Filters',
                          style: GoogleFonts.caveat(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[800],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSubject = null;
                              priceRange = null;
                            });
                          },
                          child: Text(
                            'Clear All',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: const Color(0xFF0ABAB5),
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(0xFF0ABAB5),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Subject Filter
                    Text(
                      'Subject',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: subjects.map((subject) {
                        final isSelected = selectedSubject == subject;
                        return InkWell(
                          onTap: () => setState(
                            () => selectedSubject = isSelected ? null : subject,
                          ),
                          borderRadius: BorderRadius.circular(9999),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF0ABAB5)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(9999),
                            ),
                            child: Text(
                              subject,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.grey[700],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Price Filter
                    Text(
                      'Price Range',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: priceRanges.map((range) {
                        final isSelected = priceRange == range;
                        return InkWell(
                          onTap: () => setState(
                            () => priceRange = isSelected ? null : range,
                          ),
                          borderRadius: BorderRadius.circular(9999),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF0ABAB5)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(9999),
                            ),
                            child: Text(
                              range,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.grey[700],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Active Filters
            if (selectedSubject != null || priceRange != null) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (selectedSubject != null)
                    _ActiveFilterChip(
                      label: selectedSubject!,
                      onRemove: () => setState(() => selectedSubject = null),
                    ),
                  if (priceRange != null)
                    _ActiveFilterChip(
                      label: priceRange!,
                      onRemove: () => setState(() => priceRange = null),
                    ),
                ],
              ),
              const SizedBox(height: 24),
            ],

            // Results Count
            Text(
              '${filteredTutors.length} tutor${filteredTutors.length != 1 ? 's' : ''} found',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[500]),
            ),
            const SizedBox(height: 16),

            // Grid
            if (filteredTutors.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Column(
                    children: [
                      Text(
                        'No tutors found matching your criteria',
                        style: GoogleFonts.poppins(color: Colors.grey[500]),
                      ),
                      const SizedBox(height: 16),
                      Button(
                        variant: 'secondary',
                        onClick: () {
                          setState(() {
                            searchQuery = '';
                            selectedSubject = null;
                            priceRange = null;
                          });
                        },
                        child: const Text('Clear Filters'),
                      ),
                    ],
                  ),
                ),
              )
            else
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

                  if (crossAxisCount == 1) {
                    return Column(
                      children: filteredTutors
                          .map(
                            (tutor) => Padding(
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
                            ),
                          )
                          .toList(),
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
                    itemCount: filteredTutors.length,
                    itemBuilder: (context, index) {
                      final tutor = filteredTutors[index];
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

class _ActiveFilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;

  const _ActiveFilterChip({required this.label, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF56DFCF), // Highlight
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[800]),
          ),
          const SizedBox(width: 4),
          InkWell(
            onTap: onRemove,
            child: const Icon(LucideIcons.x, size: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
