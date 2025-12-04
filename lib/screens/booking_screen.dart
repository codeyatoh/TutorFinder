import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/navigation.dart';
import '../widgets/button.dart';
import '../data/mock_data.dart';

class BookingScreen extends StatefulWidget {
  final String tutorId;

  const BookingScreen({super.key, required this.tutorId});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String? selectedDate;
  int selectedHour = 10;
  int selectedMinute = 0;
  String selectedPeriod = 'AM';
  String message = '';
  bool isBooked = false;

  final List<Map<String, String>> availableDates = [
    {'day': 'Mon', 'date': '15', 'full': '2024-01-15'},
    {'day': 'Tue', 'date': '16', 'full': '2024-01-16'},
    {'day': 'Wed', 'date': '17', 'full': '2024-01-17'},
    {'day': 'Thu', 'date': '18', 'full': '2024-01-18'},
    {'day': 'Fri', 'date': '19', 'full': '2024-01-19'},
  ];

  void _handleBooking() {
    if (selectedDate != null) {
      setState(() => isBooked = true);
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          Navigator.pushReplacementNamed(context, '/profile');
        }
      });
    }
  }

  String _formatTime() {
    final hour = selectedHour == 0 ? 12 : selectedHour;
    final minute = selectedMinute.toString().padLeft(2, '0');
    return '$hour:$minute $selectedPeriod';
  }

  @override
  Widget build(BuildContext context) {
    final tutor = tutors.firstWhere(
      (t) => t.id == widget.tutorId,
      orElse: () => tutors[0],
    );

    if (isBooked) {
      return Navigation(
        activeIndex: -1,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFF0ABAB5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.check,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Booking Confirmed!',
                style: GoogleFonts.caveat(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your session with ${tutor.name} has been booked.',
                style: GoogleFonts.poppins(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      );
    }

    return Navigation(
      activeIndex: -1,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 672), // max-w-2xl
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                InkWell(
                  onTap: () => Navigator.pop(context),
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
                const SizedBox(height: 24),

                // Tutor Info
                Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        image: DecorationImage(
                          image: NetworkImage(tutor.avatar),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Book ${tutor.name}',
                          style: GoogleFonts.caveat(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),
                        Text(
                          tutor.subject,
                          style: GoogleFonts.poppins(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Date Selection
                Row(
                  children: [
                    const Icon(
                      LucideIcons.calendar,
                      size: 20,
                      color: Color(0xFF0ABAB5),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Select Date',
                      style: GoogleFonts.caveat(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: availableDates.map((date) {
                      final isSelected = selectedDate == date['full'];
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                          onTap: () =>
                              setState(() => selectedDate = date['full']),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            constraints: const BoxConstraints(minWidth: 70),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFF0ABAB5)
                                  : const Color(0xFFADEED9),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  date['day']!,
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.grey[700],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  date['date']!,
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.grey[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 32),

                // Time Selection
                Row(
                  children: [
                    const Icon(
                      LucideIcons.clock,
                      size: 20,
                      color: Color(0xFF0ABAB5),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Select Time',
                      style: GoogleFonts.caveat(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFADEED9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Hour Picker
                          _TimePickerColumn(
                            value: selectedHour == 0 ? 12 : selectedHour,
                            onIncrement: () => setState(
                              () => selectedHour = selectedHour == 12
                                  ? 1
                                  : selectedHour + 1,
                            ),
                            onDecrement: () => setState(
                              () => selectedHour = selectedHour == 1
                                  ? 12
                                  : selectedHour - 1,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            ':',
                            style: GoogleFonts.poppins(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[400],
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Minute Picker
                          _TimePickerColumn(
                            value: selectedMinute,
                            isMinute: true,
                            onIncrement: () => setState(
                              () => selectedMinute = selectedMinute == 45
                                  ? 0
                                  : selectedMinute + 15,
                            ),
                            onDecrement: () => setState(
                              () => selectedMinute = selectedMinute == 0
                                  ? 45
                                  : selectedMinute - 15,
                            ),
                          ),
                          const SizedBox(width: 16),
                          // AM/PM
                          Column(
                            children: [
                              _AmPmButton(
                                label: 'AM',
                                isSelected: selectedPeriod == 'AM',
                                onTap: () =>
                                    setState(() => selectedPeriod = 'AM'),
                              ),
                              const SizedBox(height: 8),
                              _AmPmButton(
                                label: 'PM',
                                isSelected: selectedPeriod == 'PM',
                                onTap: () =>
                                    setState(() => selectedPeriod = 'PM'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Selected: ',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            TextSpan(
                              text: _formatTime(),
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF0ABAB5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Message
                Row(
                  children: [
                    const Icon(
                      LucideIcons.messageCircle,
                      size: 20,
                      color: Color(0xFF0ABAB5),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Message (Optional)',
                      style: GoogleFonts.caveat(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  maxLines: 4,
                  onChanged: (value) => setState(() => message = value),
                  style: GoogleFonts.poppins(fontSize: 14),
                  decoration: InputDecoration(
                    hintText: "Tell the tutor what you'd like to focus on...",
                    hintStyle: GoogleFonts.poppins(color: Colors.grey[400]),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.grey[200]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.grey[200]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFF56DFCF)),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Summary
                if (selectedDate != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFADEED9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Booking Summary',
                          style: GoogleFonts.caveat(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tutor: ${tutor.name}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          'Subject: ${tutor.subject}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          'Date: $selectedDate',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          'Time: ${_formatTime()}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Total: ₱${tutor.price}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Confirm Button
                Button(
                  fullWidth: true,
                  onClick: selectedDate != null ? _handleBooking : null,
                  disabled: selectedDate == null,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  fontSize: 16,
                  child: const Text('Confirm Booking'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TimePickerColumn extends StatelessWidget {
  final int value;
  final bool isMinute;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const _TimePickerColumn({
    required this.value,
    this.isMinute = false,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onIncrement,
          borderRadius: BorderRadius.circular(9999),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(
              LucideIcons.chevronUp,
              size: 20,
              color: Color(0xFF0ABAB5),
            ),
          ),
        ),
        Container(
          width: 64,
          height: 64,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF0ABAB5), width: 2),
          ),
          child: Text(
            isMinute ? value.toString().padLeft(2, '0') : value.toString(),
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
        ),
        InkWell(
          onTap: onDecrement,
          borderRadius: BorderRadius.circular(9999),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(
              LucideIcons.chevronDown,
              size: 20,
              color: Color(0xFF0ABAB5),
            ),
          ),
        ),
      ],
    );
  }
}

class _AmPmButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _AmPmButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0ABAB5) : Colors.white,
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.grey[700],
          ),
        ),
      ),
    );
  }
}
