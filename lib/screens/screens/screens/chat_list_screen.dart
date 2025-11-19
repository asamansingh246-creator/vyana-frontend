import 'package:flutter/material.dart';

void main() {
  runApp(const TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khabar Chat Test',
      theme: ThemeData.light().copyWith(
        primaryColor: const Color(0xFF6D28D9), // Royal Purple
        scaffoldBackgroundColor: const Color(0xFFF3E8FF), // Soft Lavender
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF6D28D9), // Royal Purple
          secondary: Color(0xFFEC4899), // Hot Pink
          surface: Color(0xFFF3E8FF), // Soft Lavender
        ),
      ),
      home: const ChatListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF), // Soft Lavender
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Container(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF6D28D9), // Royal Purple
                    Color(0xFF8B5CF6), // Lighter Purple
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Khabar',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.search, color: Colors.white),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.more_vert, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Tab Bar
            Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6D28D9).withOpacity(0.1),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6D28D9), // Royal Purple
                      Color(0xFFEC4899), // Hot Pink
                    ],
                  ),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF6D28D9), // Royal Purple
                labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                tabs: const [
                  Tab(text: 'Personal Chats'),
                  Tab(text: 'Business/Student'),
                ],
              ),
            ),

            // Tab Views
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Personal Chats
                  _ChatListView(
                    chats: _getPersonalChats(),
                    emptyMessage: 'No personal chats yet',
                  ),

                  // Business/Student Chats
                  _ChatListView(
                    chats: _getBusinessChats(),
                    emptyMessage: 'No business chats yet',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [
              Color(0xFFEC4899), // Hot Pink
              Color(0xFF14B8A6), // Teal
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFEC4899).withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: () {
            // TODO: Navigate to new chat
          },
          child: const Icon(Icons.chat, color: Colors.white),
        ),
      ),
    );
  }

  List<ChatItem> _getPersonalChats() {
    return [
      ChatItem('Anjali Gupta', 'I\'m doing great, Ravi! Just finished...',
          '10:01 AM', 2, true, false),
      ChatItem('Mike Chen', 'Thanks for the notes!', '2:30 PM', 0, false, true),
      ChatItem(
          'Sarah Wilson', 'See you tomorrow 👋', '1:15 PM', 0, true, false),
      ChatItem(
          'David Kim', 'Perfect, sounds good', 'Yesterday', 1, false, true),
      ChatItem('Emma Davis', 'Happy birthday! 🎉', 'Monday', 0, true, false),
    ];
  }

  List<ChatItem> _getBusinessChats() {
    return [
      ChatItem('Marketing Team', 'Campaign results are in!', '4:20 PM', 5,
          false, false,
          isGroup: true),
      ChatItem(
          'Dev Team', 'Sprint planning at 2 PM', '3:10 PM', 12, false, false,
          isGroup: true),
      ChatItem(
          'Student Council', 'Event updates needed', '2:45 PM', 3, false, false,
          isGroup: true),
      ChatItem('Business Partners', 'Q4 review scheduled', '1:30 PM', 0, false,
          false,
          isGroup: true),
      ChatItem('Study Group - CS101', 'Assignment due tomorrow!', 'Yesterday',
          8, false, false,
          isGroup: true),
    ];
  }
}

class _ChatListView extends StatelessWidget {
  final List<ChatItem> chats;
  final String emptyMessage;

  const _ChatListView({
    required this.chats,
    required this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (chats.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: const TextStyle(
            color: Color(0xFF6D28D9), // Royal Purple
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return _ChatTile(chat: chat);
      },
    );
  }
}

class _ChatTile extends StatelessWidget {
  final ChatItem chat;

  const _ChatTile({required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(contactName: chat.name),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6D28D9).withOpacity(0.08),
              blurRadius: 12,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            // Profile picture
            Stack(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: chat.isGroup
                          ? [
                              const Color(0xFF14B8A6), // Teal for groups
                              const Color(0xFF0891B2), // Darker Teal
                            ]
                          : [
                              const Color(
                                  0xFF6D28D9), // Royal Purple for individuals
                              const Color(0xFFEC4899), // Hot Pink
                            ],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    chat.isGroup ? Icons.group : Icons.person,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                if (chat.isOnline && !chat.isGroup)
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFF14B8A6), // Teal
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 15),

            // Chat info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1F2937), // Dark Gray
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: chat.unreadCount > 0
                              ? const Color(0xFFEC4899) // Hot Pink
                              : const Color(0xFF6B7280), // Medium Gray
                          fontWeight: chat.unreadCount > 0
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: chat.unreadCount > 0
                                ? const Color(0xFF374151) // Dark Gray
                                : const Color(0xFF9CA3AF), // Light Gray
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (chat.unreadCount > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFEC4899), // Hot Pink
                                Color(0xFF14B8A6), // Teal
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEC4899).withOpacity(0.3),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Text(
                            chat.unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatItem {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;
  final bool isMuted;
  final bool isGroup;

  ChatItem(
    this.name,
    this.lastMessage,
    this.time,
    this.unreadCount,
    this.isOnline,
    this.isMuted, {
    this.isGroup = false,
  });
}

// Add to your existing ChatListScreen class
class _ChatListScreenState extends State<ChatListScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
}

// Individual chat screen with WhatsApp-style interface
class ChatScreen extends StatelessWidget {
  final String contactName;

  const ChatScreen({super.key, required this.contactName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF), // Soft Lavender
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF6D28D9), // Royal Purple
                Color(0xFF8B5CF6), // Lighter Purple
              ],
            ),
          ),
        ),
        elevation: 4,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFEC4899), // Hot Pink
                    Color(0xFF14B8A6), // Teal
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.transparent,
                child: Icon(Icons.person, color: Colors.white, size: 18),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contactName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text(
                  'online',
                  style: TextStyle(
                    color: Color(0xFF14B8A6), // Teal
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages area
          Expanded(
            child: Container(
              color: const Color(0xFFF3E8FF), // Soft Lavender
              child: const Center(
                child: Text(
                  'Individual chat messages will appear here\nPress back to return to chat list',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6D28D9), // Royal Purple
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),

          // Input area
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file,
                      color: Color(0xFF6D28D9)), // Royal Purple
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt,
                      color: Color(0xFF6D28D9)), // Royal Purple
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.currency_rupee,
                      color: Color(0xFF6D28D9)), // Royal Purple
                  onPressed: () {},
                ),
                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E8FF), // Soft Lavender
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      style: TextStyle(color: Color(0xFF1F2937)), // Dark Gray
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        border: InputBorder.none,
                        hintStyle:
                            TextStyle(color: Color(0xFF9CA3AF)), // Light Gray
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFEC4899), // Hot Pink
                        Color(0xFF14B8A6), // Teal
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEC4899).withOpacity(0.4),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: FloatingActionButton.small(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    onPressed: () {},
                    child:
                        const Icon(Icons.send, color: Colors.white, size: 18),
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
