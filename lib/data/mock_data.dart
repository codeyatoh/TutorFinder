class Tutor {
  final String id;
  final String name;
  final String subject;
  final double rating;
  final double price;
  final String avatar;
  final String bio;
  final String availability;
  final String sessionDuration;
  final String introduction;

  const Tutor({
    required this.id,
    required this.name,
    required this.subject,
    required this.rating,
    required this.price,
    required this.avatar,
    required this.bio,
    required this.availability,
    required this.sessionDuration,
    required this.introduction,
  });
}

class Session {
  final String id;
  final String tutorName;
  final String subject;
  final String date;
  final String time;
  final String status; // 'upcoming', 'completed', 'cancelled'

  const Session({
    required this.id,
    required this.tutorName,
    required this.subject,
    required this.date,
    required this.time,
    required this.status,
  });
}

class StudentProfile {
  final String name;
  final String avatar;
  final String school;
  final String year;
  final String email;

  const StudentProfile({
    required this.name,
    required this.avatar,
    required this.school,
    required this.year,
    required this.email,
  });
}

const List<Tutor> tutors = [
  Tutor(
    id: '1',
    name: 'Maria Santos',
    subject: 'Mathematics',
    rating: 4.9,
    price: 350,
    avatar:
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&h=150&fit=crop&crop=face',
    bio:
        'Experienced math tutor with 8+ years helping students excel in algebra, calculus, and statistics. Licensed Professional Teacher specializing in Senior High School and College Math.',
    availability: 'Mon-Fri, 2PM-8PM',
    sessionDuration: '60 minutes',
    introduction:
        'Hi! Kaya natin yan! I believe every student can master math with the right approach.',
  ),
  Tutor(
    id: '2',
    name: 'Juan Dela Cruz',
    subject: 'Programming',
    rating: 4.8,
    price: 450,
    avatar:
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
    bio:
        'Software engineer turned educator. Specializing in Python, JavaScript, and web development. Graduate of UP Diliman Computer Science. Building real projects together.',
    availability: 'Tue-Sat, 10AM-8PM',
    sessionDuration: '90 minutes',
    introduction: "Let's code something amazing together! Tara na!",
  ),
  Tutor(
    id: '3',
    name: 'Ana Reyes',
    subject: 'English',
    rating: 4.7,
    price: 300,
    avatar:
        'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
    bio:
        'English literature graduate from Ateneo de Manila. Passionate about creative writing and grammar. Helping students improve their English communication skills for academics and work.',
    availability: 'Mon-Thu, 3PM-9PM',
    sessionDuration: '45 minutes',
    introduction: 'Words have power. Let me help you express yourself better!',
  ),
  Tutor(
    id: '4',
    name: 'Carlos Mendoza',
    subject: 'Science',
    rating: 4.9,
    price: 400,
    avatar:
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&h=150&fit=crop&crop=face',
    bio:
        'PhD in Physics from UST. Experience teaching chemistry, biology, and physics. Making science accessible and exciting for Grade 7-12 students. Board passer and licensed teacher.',
    availability: 'Wed-Sun, 1PM-7PM',
    sessionDuration: '60 minutes',
    introduction: "Science is everywhere. Let's explore it together!",
  ),
  Tutor(
    id: '5',
    name: 'Isabel Garcia',
    subject: 'Languages',
    rating: 4.6,
    price: 280,
    avatar:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&h=150&fit=crop&crop=face',
    bio:
        'Multilingual tutor fluent in Filipino, English, Spanish, and Mandarin. Conversational approach to language learning. TESOL certified with 5 years teaching experience.',
    availability: 'Mon-Fri, 9AM-5PM',
    sessionDuration: '45 minutes',
    introduction: 'Language opens doors to new worlds! Tara, mag-aral tayo!',
  ),
  Tutor(
    id: '6',
    name: 'Miguel Torres',
    subject: 'Mathematics',
    rating: 4.5,
    price: 320,
    avatar:
        'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face',
    bio:
        'Former public high school math teacher from Quezon City. Now offering personalized tutoring. Specializing in Grade 10-12 Math and college entrance exam prep (UPCAT, ACET).',
    availability: 'Tue-Sat, 4PM-10PM',
    sessionDuration: '60 minutes',
    introduction: "Math doesn't have to be scary. Kaya mo yan, I'll prove it!",
  ),
];

const List<Session> sessions = [
  Session(
    id: '1',
    tutorName: 'Maria Santos',
    subject: 'Mathematics',
    date: '2024-01-15',
    time: '3:00 PM',
    status: 'upcoming',
  ),
  Session(
    id: '2',
    tutorName: 'Juan Dela Cruz',
    subject: 'Programming',
    date: '2024-01-18',
    time: '2:00 PM',
    status: 'upcoming',
  ),
  Session(
    id: '3',
    tutorName: 'Ana Reyes',
    subject: 'English',
    date: '2024-01-10',
    time: '4:00 PM',
    status: 'completed',
  ),
  Session(
    id: '4',
    tutorName: 'Carlos Mendoza',
    subject: 'Science',
    date: '2024-01-08',
    time: '1:00 PM',
    status: 'completed',
  ),
];

const StudentProfile studentProfile = StudentProfile(
  name: 'Jose Rizal Cruz',
  avatar:
      'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150&h=150&fit=crop&crop=face',
  school: 'Manila Science High School',
  year: 'Grade 11 - STEM',
  email: 'jose.cruz@email.com',
);
