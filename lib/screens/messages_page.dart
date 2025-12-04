import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/navigation.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  String? selectedChatId;
  final TextEditingController _messageController = TextEditingController();

  // Mock conversations
  final List<Map<String, dynamic>> conversations = [
    {
      'id': '1',
      'tutorId': '1',
      'name': 'Sarah Wilson',
      'avatar':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=150',
      'lastMessage': 'See you tomorrow at 2 PM!',
      'time': '10:30 AM',
      'unread': 2,
    },
    {
      'id': '2',
      'tutorId': '2',
      'name': 'Michael Chen',
      'avatar':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&q=80&w=150',
      'lastMessage': 'Great progress today!',
      'time': 'Yesterday',
      'unread': 0,
    },
  ];

  final List<Map<String, dynamic>> messages = [
    {
      'id': '1',
      'text': 'Hi! I am interested in booking a session.',
      'sender': 'me',
      'time': '10:00 AM',
    },
    {
      'id': '2',
      'text':
          'Hello! I would be happy to help. What subject are you looking for?',
      'sender': 'them',
      'time': '10:05 AM',
    },
    {
      'id': '3',
      'text': 'I need help with Calculus.',
      'sender': 'me',
      'time': '10:10 AM',
    },
    {
      'id': '4',
      'text': 'Perfect! I specialize in Calculus. When are you available?',
      'sender': 'them',
      'time': '10:15 AM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (selectedChatId != null) {
      final conversation = conversations.firstWhere(
        (c) => c['id'] == selectedChatId,
      );

      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          setState(() => selectedChatId = null);
        },
        child: Scaffold(
          backgroundColor: const Color(0xFFFFEDF3),
          appBar: AppBar(
            backgroundColor: const Color(0xFFFFEDF3),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(LucideIcons.arrowLeft, color: Colors.grey),
              onPressed: () => setState(() => selectedChatId = null),
            ),
            title: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(conversation['avatar']),
                  radius: 16,
                ),
                const SizedBox(width: 12),
                Text(
                  conversation['name'],
                  style: GoogleFonts.caveat(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(color: Colors.grey[200], height: 1),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final isMe = msg['sender'] == 'me';
                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        constraints: const BoxConstraints(maxWidth: 280),
                        decoration: BoxDecoration(
                          color: isMe ? const Color(0xFF0ABAB5) : Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(16),
                            topRight: const Radius.circular(16),
                            bottomLeft: Radius.circular(isMe ? 16 : 4),
                            bottomRight: Radius.circular(isMe ? 4 : 16),
                          ),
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
                            Text(
                              msg['text'],
                              style: GoogleFonts.poppins(
                                color: isMe ? Colors.white : Colors.grey[800],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              msg['time'],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: isMe
                                    ? Colors.white.withOpacity(0.8)
                                    : Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey[200]!)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey[400],
                          ),
                          filled: true,
                          fillColor: Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(9999),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () {
                        if (_messageController.text.isNotEmpty) {
                          setState(() {
                            messages.add({
                              'id': DateTime.now().toString(),
                              'text': _messageController.text,
                              'sender': 'me',
                              'time': 'Now',
                            });
                            _messageController.clear();
                          });
                        }
                      },
                      borderRadius: BorderRadius.circular(9999),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Color(0xFF0ABAB5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          LucideIcons.send,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Navigation(
      activeIndex: 2, // Messages tab
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Messages',
              style: GoogleFonts.caveat(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 24),
            ...conversations.map((conversation) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () =>
                      setState(() => selectedChatId = conversation['id']),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFADEED9), // bg-card
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(
                                conversation['avatar'],
                              ),
                              radius: 24,
                            ),
                            if (conversation['unread'] > 0)
                              Positioned(
                                right: 0,
                                top: 0,
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0ABAB5),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    conversation['name'],
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  Text(
                                    conversation['time'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                conversation['lastMessage'],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: conversation['unread'] > 0
                                      ? Colors.grey[800]
                                      : Colors.grey[500],
                                  fontWeight: conversation['unread'] > 0
                                      ? FontWeight.w500
                                      : FontWeight.normal,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
