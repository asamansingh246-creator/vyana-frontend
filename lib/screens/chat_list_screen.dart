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
        primaryColor: const Color(0xFFFFC107), // Vibrant Mango
        scaffoldBackgroundColor: const Color(0xFFF8F9FA), // Clean Off-White
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFFFC107), // Vibrant Mango
          surface: Color(0xFFF8F9FA), // Clean Off-White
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
      backgroundColor: const Color(0xFFF8F9FA), // Clean Off-White
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Container(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Khabar',
                    style: TextStyle(
                      color: Color(0xFF343A40), // Dark Charcoal
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.search,
                            color: Color(0xFF343A40)), // Dark Charcoal
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.more_vert,
                            color: Color(0xFF343A40)), // Dark Charcoal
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
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: const Color(0xFFFFC107), // Vibrant Mango
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF343A40), // Dark Charcoal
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFC107), // Vibrant Mango
        onPressed: () {
          // TODO: Navigate to new chat
        },
        child: const Icon(Icons.chat, color: Colors.white),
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
            color: Color(0xFF343A40), // Dark Charcoal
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
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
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
                    color: chat.isGroup
                        ? const Color(0xFFE9ECEF)
                        : const Color(
                            0xFFFFC107), // Light Grey for groups, Vibrant Mango for individuals
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    chat.isGroup ? Icons.group : Icons.person,
                    color: chat.isGroup
                        ? const Color(0xFF343A40)
                        : Colors
                            .white, // Dark Charcoal for groups, White for individuals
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
                        color: const Color(0xFF4CAF50),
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
                            color: Color(0xFF343A40), // Dark Charcoal
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: chat.unreadCount > 0
                              ? const Color(0xFFFFC107) // Vibrant Mango
                              : const Color(0xFF6C757D), // Medium grey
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
                                ? const Color(0xFF343A40) // Dark Charcoal
                                : const Color(0xFF6C757D), // Medium grey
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
                            color: const Color(0xFFFFC107), // Vibrant Mango
                            borderRadius: BorderRadius.circular(12),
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

// Individual chat screen with WhatsApp-style interface
class ChatScreen extends StatelessWidget {
  final String contactName;

  const ChatScreen({super.key, required this.contactName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Clean Off-White
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
              color: Color(0xFF343A40)), // Dark Charcoal
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFFFFC107), // Vibrant Mango
              child: Icon(Icons.person, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contactName,
                  style: const TextStyle(
                    color: Color(0xFF343A40), // Dark Charcoal
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text(
                  'online',
                  style: TextStyle(
                    color: Color(0xFF4CAF50),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam,
                color: Color(0xFF343A40)), // Dark Charcoal
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call,
                color: Color(0xFF343A40)), // Dark Charcoal
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert,
                color: Color(0xFF343A40)), // Dark Charcoal
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages area
          Expanded(
            child: Container(
              color: const Color(0xFFF8F9FA), // Clean Off-White
              child: const Center(
                child: Text(
                  'Individual chat messages will appear here\nPress back to return to chat list',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6C757D), // Medium grey
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),

          // Input area
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file,
                      color: Color(0xFF6C757D)), // Medium grey
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt,
                      color: Color(0xFF6C757D)), // Medium grey
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.currency_rupee,
                      color: Color(0xFF6C757D)), // Medium grey
                  onPressed: () {},
                ),
                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9ECEF), // Light Grey
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        border: InputBorder.none,
                        hintStyle:
                            TextStyle(color: Color(0xFF6C757D)), // Medium grey
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton.small(
                  backgroundColor: const Color(0xFFFFC107), // Vibrant Mango
                  onPressed: () {},
                  child: const Icon(Icons.send, color: Colors.white, size: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
