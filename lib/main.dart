import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(VyanaApp());
}

class VyanaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vyana',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF6D28D9), // Royal Purple
        scaffoldBackgroundColor: Color(0xFFF3E8FF), // Soft Lavender
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF6D28D9),
          secondary: Color(0xFFEC4899), // Hot Pink
        ),
      ),
      home: AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  @override
  _AuthWrapperState createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return _isLoggedIn
        ? MainNavigationScreen()
        : LoginScreen(
            onLogin: () => setState(() => _isLoggedIn = true),
          );
  }
}

class MainNavigationScreen extends StatefulWidget {
  @override
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    ChatListScreen(),
    CommunityScreen(),
    ZonesScreen(),
    PulseScreen(),
    SettingsScreen(onFontSizeChanged: (fontSize) {}), // ← Temporary fix
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF6D28D9), // Royal Purple
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: 'Zones'),
          BottomNavigationBarItem(icon: Icon(Icons.waves), label: 'Pulse'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

// Custom AppBar Widget
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;

  const CustomAppBar({Key? key, required this.title, this.subtitle = ''})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6D28D9), Color(0xFFEC4899)], // Purple to Pink
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white)),
            if (subtitle.isNotEmpty)
              Text(subtitle,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white70)),
          ],
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class MainApp extends StatefulWidget {
  final Function(double) onFontSizeChanged;
  final double currentFontSize; // ADD THIS LINE

  const MainApp({
    Key? key,
    required this.onFontSizeChanged,
    required this.currentFontSize, // ADD THIS LINE
  }) : super(key: key);

  @override
  _MainAppState createState() => _MainAppState();
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double _globalFontSize = 16.0;
  bool _isLoggedIn = false;

  void _updateFontSize(double newFontSize) {
    setState(() {
      _globalFontSize = newFontSize;
    });
  }

  void _handleLogin() {
    setState(() {
      _isLoggedIn = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khabar',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        textTheme: ThemeData.light().textTheme.apply(
              fontSizeFactor: _globalFontSize / 16.0,
            ),
      ),
      home: _isLoggedIn
          ? MainApp(
              onFontSizeChanged: _updateFontSize,
              currentFontSize: _globalFontSize,
            )
          : LoginScreen(onLogin: _handleLogin),
    );
  }
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      // ✅ CORRECT - Inside build method!
      Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome to Vyana! 🎉',
                  style: TextStyle(fontSize: widget.currentFontSize + 8)),
              Text('Home Screen',
                  style: TextStyle(fontSize: widget.currentFontSize)),
              Text('Font: ${widget.currentFontSize.toInt()}sp',
                  style: TextStyle(fontSize: 12, color: Colors.blue)),
            ],
          ),
        ),
      ),
      Scaffold(
        body: Center(
          child: Text('Chat Screen',
              style: TextStyle(fontSize: widget.currentFontSize)),
        ),
      ),
      SettingsScreen(onFontSizeChanged: widget.onFontSizeChanged),
    ];

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

// Chat Item Model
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

// Chat List Screen with Business/Personal Tabs
class ChatListScreen extends StatefulWidget {
  @override
  _ChatListScreenState createState() => _ChatListScreenState();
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
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Chats'),
      body: Column(
        children: [
          // AI Assistant
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Color(0xFF6D28D9),
                Color(0xFF14B8A6)
              ]), // Purple to Teal
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Icon(Icons.smart_toy, color: Colors.white, size: 24),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI Assistant',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      Text('Ask me anything',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
              ],
            ),
          ),

          // Tab Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
                Tab(text: 'Personal'),
                Tab(text: 'Business'),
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
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('New chat functionality - Demo mode')),
            );
          },
          child: const Icon(Icons.chat, color: Colors.white),
        ),
      ),
    );
  }

  List<ChatItem> _getPersonalChats() {
    return [
      ChatItem('Aman', 'Hey, how are you?', '12:30 PM', 2, true, false),
      ChatItem('Family', 'See you at dinner', '09:15 AM', 0, true, false),
      ChatItem(
          'Sarah Wilson', 'See you tomorrow 👋', '1:15 PM', 0, true, false),
      ChatItem('Mike Chen', 'Thanks for the notes!', '2:30 PM', 0, false, true),
      ChatItem('Emma Davis', 'Happy birthday! 🎉', 'Monday', 0, true, false),
    ];
  }

  List<ChatItem> _getBusinessChats() {
    return [
      ChatItem('Office Team', 'Meeting at 3 PM', 'Yesterday', 1, false, false,
          isGroup: true),
      ChatItem('College Friends', 'Rahul: Party tonight!', '2 hours ago', 3,
          false, false,
          isGroup: true),
      ChatItem('Marketing Team', 'Campaign results are in!', '4:20 PM', 5,
          false, false,
          isGroup: true),
      ChatItem(
          'Dev Team', 'Sprint planning at 2 PM', '3:10 PM', 12, false, false,
          isGroup: true),
      ChatItem(
          'Student Council', 'Event updates needed', '2:45 PM', 3, false, false,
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
            builder: (context) => ChatScreen(
              chatName: chat.name,
              isBusinessChat:
                  chat.isGroup, // Pass true for business/group chats
            ),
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

// Enhanced Chat Screen with Advanced Features
class ChatScreen extends StatefulWidget {
  final String chatName;
  final bool isBusinessChat;

  const ChatScreen(
      {Key? key, required this.chatName, this.isBusinessChat = false})
      : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  late AnimationController _animationController;
  bool _showQuickActions = false;
  bool _isRecording = false;
  bool _isSecretChat = false;
  bool _isTemporaryChat = false;

  List<Map<String, dynamic>> messages = [
    {
      'text': 'Hi! How are you doing?',
      'isMe': false,
      'time': '10:30 AM',
      'type': 'text'
    },
    {
      'text': 'I\'m good! Thanks for asking 😊',
      'isMe': true,
      'time': '10:32 AM',
      'type': 'text'
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildEnhancedAppBar(),
      backgroundColor: Color(0xFFF3E8FF),
      body: Column(
        children: [
          // Chat Type Indicator
          if (_isSecretChat || _isTemporaryChat) _buildChatTypeIndicator(),

          // Messages Area
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _buildMessage(messages[index]);
              },
            ),
          ),

          // Quick Actions Panel
          if (_showQuickActions) _buildQuickActionsPanel(),

          // Input Area
          _buildEnhancedInputArea(),
        ],
      ),
    );
  }

  // Replace this method in your ChatScreen class
  PreferredSizeWidget _buildEnhancedAppBar() {
    return AppBar(
      backgroundColor: Color(0xFF6D28D9),
      iconTheme: IconThemeData(color: Colors.white),
      title: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFEC4899), Color(0xFF14B8A6)],
              ),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.transparent,
              child: Icon(Icons.person, color: Colors.white, size: 18),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatName,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  _isSecretChat
                      ? '🔒 Secret Chat'
                      : _isTemporaryChat
                          ? '⏱️ Temporary Chat'
                          : 'online',
                  style: TextStyle(
                    color: _isSecretChat
                        ? Color(0xFFEC4899)
                        : _isTemporaryChat
                            ? Color(0xFF14B8A6)
                            : Color(0xFF14B8A6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        if (widget.isBusinessChat)
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: Colors.white),
            onSelected: _handleChatTypeSelection,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'temporary',
                child: Row(
                  children: [
                    Icon(Icons.timer, color: Color(0xFF14B8A6)),
                    SizedBox(width: 8),
                    Text('Enable Temporary Chat'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'secret',
                child: Row(
                  children: [
                    Icon(Icons.security, color: Color(0xFFEC4899)),
                    SizedBox(width: 8),
                    Text('Enable Secret Chat'),
                  ],
                ),
              ),
            ],
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                  icon: Icon(Icons.videocam),
                  onPressed: () => _showFeatureDemo('Video Call')),
              IconButton(
                  icon: Icon(Icons.call),
                  onPressed: () => _showFeatureDemo('Voice Call')),
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, color: Colors.white),
                onSelected: _handleChatOptions,
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'secret', child: Text('🔒 Secret Chat')),
                  PopupMenuItem(
                      value: 'vault', child: Text('🗄️ Access Vault')),
                  PopupMenuItem(value: 'lock', child: Text('🔐 Lock Chat')),
                  PopupMenuItem(
                      value: 'disappearing',
                      child: Text('⏰ Disappearing Messages')),
                ],
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildChatTypeIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: _isSecretChat
          ? Color(0xFFEC4899).withOpacity(0.1)
          : Color(0xFF14B8A6).withOpacity(0.1),
      child: Row(
        children: [
          Icon(
            _isSecretChat ? Icons.security : Icons.timer,
            color: _isSecretChat ? Color(0xFFEC4899) : Color(0xFF14B8A6),
            size: 16,
          ),
          SizedBox(width: 8),
          Text(
            _isSecretChat
                ? '🔒 Secret Chat Active - Messages auto-delete in 24 hours'
                : '⏱️ Temporary Chat - Session will expire in 1 hour',
            style: TextStyle(
              color: _isSecretChat ? Color(0xFFEC4899) : Color(0xFF14B8A6),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(Map<String, dynamic> message) {
    return Align(
      alignment: message['isMe'] ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message['isMe']
              ? (_isSecretChat ? Color(0xFFEC4899) : Color(0xFF6D28D9))
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: _isSecretChat && message['isMe']
              ? Border.all(color: Colors.red.withOpacity(0.3), width: 1)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: _buildMessageContent(message),
      ),
    );
  }

  Widget _buildMessageContent(Map<String, dynamic> message) {
    switch (message['type']) {
      case 'audio':
        return _buildAudioMessage(message);
      case 'location':
        return _buildLocationMessage(message);
      case 'file':
        return _buildFileMessage(message);
      case 'poll':
        return _buildPollMessage(message);
      case 'reminder':
        return _buildReminderMessage(message);
      default:
        return Text(
          message['text'],
          style: TextStyle(
            color: message['isMe'] ? Colors.white : Colors.black,
          ),
        );
    }
  }

  Widget _buildAudioMessage(Map<String, dynamic> message) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.play_arrow,
            color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
        SizedBox(width: 8),
        Text(
          '🎵 Audio message (0:${message['duration'] ?? '15'})',
          style:
              TextStyle(color: message['isMe'] ? Colors.white : Colors.black),
        ),
      ],
    );
  }

  Widget _buildLocationMessage(Map<String, dynamic> message) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.location_on,
                color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
            SizedBox(width: 8),
            Text(
              '📍 Location Shared',
              style: TextStyle(
                color: message['isMe'] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          message['location'] ?? 'Koramangala, Bangalore',
          style:
              TextStyle(color: message['isMe'] ? Colors.white70 : Colors.grey),
        ),
      ],
    );
  }

  Widget _buildFileMessage(Map<String, dynamic> message) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.attach_file,
            color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📎 ${message['fileName'] ?? 'document.pdf'}',
              style: TextStyle(
                color: message['isMe'] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${message['fileSize'] ?? '2.3'} MB',
              style: TextStyle(
                  color: message['isMe'] ? Colors.white70 : Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPollMessage(Map<String, dynamic> message) {
    return Container(
      width: 250,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📊 ${message['question'] ?? 'Quick Poll'}',
            style: TextStyle(
              color: message['isMe'] ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          ...['Option A', 'Option B']
              .map(
                (option) => Container(
                  margin: EdgeInsets.only(bottom: 4),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: (message['isMe']
                        ? Colors.white.withOpacity(0.2)
                        : Color(0xFF6D28D9).withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    option,
                    style: TextStyle(
                      color: message['isMe'] ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildReminderMessage(Map<String, dynamic> message) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule,
            color: message['isMe'] ? Colors.white : Color(0xFF6D28D9)),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '⏰ Reminder Set',
              style: TextStyle(
                color: message['isMe'] ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              message['reminder'] ?? 'Meeting at 3 PM tomorrow',
              style: TextStyle(
                  color: message['isMe'] ? Colors.white70 : Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionsPanel() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: _showQuickActions ? 200 : 0,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // Must-Have Quick Actions
              Text('Quick Actions',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF6D28D9))),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(Icons.photo_library, 'Gallery',
                      Color(0xFF14B8A6), () => _handleGallery()),
                  _buildActionButton(
                      _isRecording ? Icons.stop : Icons.mic,
                      _isRecording ? 'Stop' : 'Voice',
                      Color(0xFFEC4899),
                      () => _handleVoiceMessage()),
                  _buildActionButton(Icons.contacts, 'Contact',
                      Color(0xFF6D28D9), () => _handleContactShare()),
                  _buildActionButton(Icons.location_on, 'Location',
                      Colors.orange, () => _handleLocationShare()),
                ],
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildActionButton(Icons.attach_file, 'File', Colors.green,
                      () => _handleFileShare()),
                  _buildActionButton(Icons.schedule, 'Reminder', Colors.purple,
                      () => _handleReminder()),
                  _buildActionButton(
                      Icons.poll, 'Poll', Colors.blue, () => _handlePoll()),
                  _buildActionButton(Icons.event, 'Calendar', Colors.red,
                      () => _handleCalendarShare()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        ],
      ),
    );
  }

  Widget _buildEnhancedInputArea() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Plus Button
          GestureDetector(
            onTap: () => setState(() => _showQuickActions = !_showQuickActions),
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _showQuickActions
                    ? Color(0xFF6D28D9)
                    : Color(0xFF6D28D9).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                _showQuickActions ? Icons.close : Icons.add,
                color: _showQuickActions ? Colors.white : Color(0xFF6D28D9),
              ),
            ),
          ),
          SizedBox(width: 8),

          // Text Input
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFFF3E8FF),
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                controller: _messageController,
                style: TextStyle(color: Color(0xFF1F2937)),
                decoration: InputDecoration(
                  hintText: _isSecretChat
                      ? '🔒 Secret message...'
                      : _isTemporaryChat
                          ? '⏱️ Temporary message...'
                          : 'Type a message...',
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                ),
              ),
            ),
          ),

          SizedBox(width: 8),

          // Send Button
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFEC4899), Color(0xFF14B8A6)],
              ),
              shape: BoxShape.circle,
            ),
            child: FloatingActionButton.small(
              backgroundColor: Colors.transparent,
              elevation: 0,
              onPressed: _sendMessage,
              child: Icon(Icons.send, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  // Action Handlers
  void _handleGallery() {
    setState(() {
      messages.add({
        'text': '📷 Image from gallery',
        'isMe': true,
        'time': 'Now',
        'type': 'image',
      });
    });
    _showFeatureDemo('Gallery Upload');
  }

  void _handleVoiceMessage() {
    setState(() {
      _isRecording = !_isRecording;
      if (!_isRecording) {
        messages.add({
          'text': 'Voice message',
          'isMe': true,
          'time': 'Now',
          'type': 'audio',
          'duration': '15',
        });
      }
    });
    _showFeatureDemo(_isRecording ? 'Recording...' : 'Voice message sent');
  }

  void _handleContactShare() {
    setState(() {
      messages.add({
        'text': '👤 Contact: John Doe (+91 9876543210)',
        'isMe': true,
        'time': 'Now',
        'type': 'contact',
      });
    });
    _showFeatureDemo('Contact Shared');
  }

  void _handleLocationShare() {
    setState(() {
      messages.add({
        'text': 'Location shared',
        'isMe': true,
        'time': 'Now',
        'type': 'location',
        'location': 'Koramangala, Bangalore',
      });
    });
    _showFeatureDemo('Location Shared');
  }

  void _handleFileShare() {
    setState(() {
      messages.add({
        'text': 'File shared',
        'isMe': true,
        'time': 'Now',
        'type': 'file',
        'fileName': 'presentation.pdf',
        'fileSize': '2.3',
      });
    });
    _showFeatureDemo('File Shared');
  }

  void _handleReminder() {
    setState(() {
      messages.add({
        'text': 'Reminder created',
        'isMe': true,
        'time': 'Now',
        'type': 'reminder',
        'reminder': 'Meeting at 3 PM tomorrow',
      });
    });
    _showFeatureDemo('Reminder Set');
  }

  void _handlePoll() {
    setState(() {
      messages.add({
        'text': 'Poll created',
        'isMe': true,
        'time': 'Now',
        'type': 'poll',
        'question': 'Which time works better for the meeting?',
      });
    });
    _showFeatureDemo('Poll Created');
  }

  void _handleCalendarShare() {
    setState(() {
      messages.add({
        'text': '📅 Calendar Event: Team Meeting - Dec 15, 2024 at 3:00 PM',
        'isMe': true,
        'time': 'Now',
        'type': 'calendar',
      });
    });
    _showFeatureDemo('Calendar Event Shared');
  }

  void _handleChatTypeSelection(String type) {
    setState(() {
      if (type == 'temporary') {
        _isTemporaryChat = !_isTemporaryChat;
        _isSecretChat = false;
      } else if (type == 'secret') {
        _isSecretChat = !_isSecretChat;
        _isTemporaryChat = false;
      }
    });
    _showFeatureDemo(type == 'temporary'
        ? 'Temporary Chat ${_isTemporaryChat ? 'Enabled' : 'Disabled'}'
        : 'Secret Chat ${_isSecretChat ? 'Enabled' : 'Disabled'}');
  }

  void _handleChatOptions(String option) {
    switch (option) {
      case 'secret':
        setState(() => _isSecretChat = !_isSecretChat);
        _showFeatureDemo(
            'Secret Chat ${_isSecretChat ? 'Enabled' : 'Disabled'}');
        break;
      case 'vault':
        _showFeatureDemo('Vault Access - Demo Mode');
        break;
      case 'lock':
        _showFeatureDemo('Chat Lock - Demo Mode');
        break;
      case 'disappearing':
        _showFeatureDemo('Disappearing Messages - Demo Mode');
        break;
    }
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        messages.add({
          'text': _messageController.text,
          'isMe': true,
          'time': 'Now',
          'type': 'text',
        });
      });
      _messageController.clear();
      setState(() => _showQuickActions = false);
    }
  }

  void _showFeatureDemo(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Demo Mode'),
        backgroundColor: Color(0xFF6D28D9),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}

// Enhanced Community Screen with Categorized Events
class CommunityScreen extends StatefulWidget {
  @override
  _CommunityScreenState createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String selectedCategory = 'All';

  final Map<String, List<Map<String, dynamic>>> categorizedEvents = {
    'Sports': [
      {
        'title': 'Cricket Tournament',
        'location': 'Cubbon Park',
        'time': 'Tomorrow 6 AM',
        'subcategory': 'Cricket',
        'icon': '🏏'
      },
      {
        'title': 'Basketball League',
        'location': 'Kanteerava Stadium',
        'time': 'Sunday 4 PM',
        'subcategory': 'Basketball',
        'icon': '🏀'
      },
      {
        'title': 'Football Championship',
        'location': 'Sree Kanteerava Stadium',
        'time': 'Next Week',
        'subcategory': 'Football',
        'icon': '⚽'
      },
    ],
    'Celebrations': [
      {
        'title': 'Diwali Celebration',
        'location': 'Lalbagh Gardens',
        'time': 'Oct 24, 7 PM',
        'subcategory': 'Festival',
        'icon': '🪔'
      },
      {
        'title': 'New Year Party',
        'location': 'UB City Mall',
        'time': 'Dec 31, 9 PM',
        'subcategory': 'Party',
        'icon': '🎉'
      },
      {
        'title': 'Independence Day',
        'location': 'Freedom Park',
        'time': 'Aug 15, 8 AM',
        'subcategory': 'National',
        'icon': '🇮🇳'
      },
    ],
    'Medical': [
      {
        'title': 'Blood Donation Camp',
        'location': 'Koramangala',
        'time': 'Today 5 PM',
        'subcategory': 'Blood',
        'icon': '🩸'
      },
      {
        'title': 'Plasma Donation Drive',
        'location': 'Jayanagar',
        'time': 'Tomorrow 10 AM',
        'subcategory': 'Plasma',
        'icon': '💉'
      },
      {
        'title': 'Health Checkup Camp',
        'location': 'Whitefield',
        'time': 'This Weekend',
        'subcategory': 'Health',
        'icon': '🏥'
      },
    ],
    'Music': [
      {
        'title': 'Rock Concert',
        'location': 'Palace Grounds',
        'time': 'Fri 8 PM',
        'subcategory': 'Concert',
        'icon': '🎸'
      },
      {
        'title': 'Classical Music Festival',
        'location': 'Chowdiah Memorial Hall',
        'time': 'Sat 6 PM',
        'subcategory': 'Classical',
        'icon': '🎵'
      },
      {
        'title': 'DJ Night',
        'location': 'Hard Rock Cafe',
        'time': 'Sat 9 PM',
        'subcategory': 'Electronic',
        'icon': '🎧'
      },
    ],
    'Educational': [
      {
        'title': 'Tech Hackathon',
        'location': 'IISc Campus',
        'time': 'Next Month',
        'subcategory': 'Hackathon',
        'icon': '💻'
      },
      {
        'title': 'Career Fair',
        'location': 'BMS College',
        'time': 'Dec 15, 10 AM',
        'subcategory': 'Fair',
        'icon': '👔'
      },
      {
        'title': 'Science Exhibition',
        'location': 'Visvesvaraya Museum',
        'time': 'This Weekend',
        'subcategory': 'Exhibition',
        'icon': '🔬'
      },
    ],
    'Culture': [
      {
        'title': 'Dasara Celebrations',
        'location': 'Mysore Palace',
        'time': 'Oct 12-22',
        'subcategory': 'Festival',
        'icon': '🏛️'
      },
      {
        'title': 'Kannada Rajyotsava',
        'location': 'Vidhana Soudha',
        'time': 'Nov 1, 9 AM',
        'subcategory': 'Cultural',
        'icon': '🎭'
      },
      {
        'title': 'Art Exhibition',
        'location': 'National Gallery',
        'time': 'All Week',
        'subcategory': 'Art',
        'icon': '🎨'
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Community'),
      body: Column(
        children: [
          // Header Section
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Regional Feed',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D28D9))),
                Text('Powered by community + NavIC emergency hooks',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),

          // Category Filter
          Container(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: _buildCategoryTabs(),
            ),
          ),

          SizedBox(height: 16),

          // Events List
          Expanded(
            child: _buildEventsList(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCategoryTabs() {
    List<String> categories = ['All', ...categorizedEvents.keys];

    return categories.map((category) {
      bool isSelected = selectedCategory == category;
      return GestureDetector(
        onTap: () => setState(() => selectedCategory = category),
        child: Container(
          margin: EdgeInsets.only(right: 12),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFF6D28D9) : Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: isSelected ? Color(0xFF6D28D9) : Colors.grey.shade300,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Color(0xFF6D28D9).withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          child: Text(
            category,
            style: TextStyle(
              color: isSelected ? Colors.white : Color(0xFF6D28D9),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildEventsList() {
    List<Map<String, dynamic>> eventsToShow;

    if (selectedCategory == 'All') {
      eventsToShow = [];
      categorizedEvents.forEach((category, events) {
        eventsToShow
            .addAll(events.map((event) => {...event, 'category': category}));
      });
    } else {
      eventsToShow = categorizedEvents[selectedCategory]
              ?.map((event) => {...event, 'category': selectedCategory})
              .toList() ??
          [];
    }

    if (eventsToShow.isEmpty) {
      return Center(
        child: Text(
          'No events found in $selectedCategory',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: eventsToShow.length,
      itemBuilder: (context, index) {
        return _buildEventCard(eventsToShow[index]);
      },
    );
  }

  Widget _buildEventCard(Map<String, dynamic> event) {
    Color categoryColor = _getCategoryColor(event['category']);

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Event Icon
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    event['icon'],
                    style: TextStyle(fontSize: 24),
                  ),
                ),

                SizedBox(width: 16),

                // Event Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event['title'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '📍 ${event['location']} • ⏰ ${event['time']}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: categoryColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              event['category'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              event['subcategory'],
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Action Buttons
                Column(
                  children: [
                    IconButton(
                      icon: Icon(Icons.favorite_border, color: categoryColor),
                      onPressed: () =>
                          _showFeatureDemo('Interested in ${event['title']}'),
                    ),
                    IconButton(
                      icon: Icon(Icons.share, color: Color(0xFF14B8A6)),
                      onPressed: () =>
                          _showFeatureDemo('Sharing ${event['title']}'),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 12),

            // Action Buttons Row
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        _showFeatureDemo('Joined ${event['title']}'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: categoryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Join Event'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _showFeatureDemo(
                        'More details about ${event['title']}'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: categoryColor,
                      side: BorderSide(color: categoryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Details'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Sports':
        return Color(0xFF14B8A6); // Teal
      case 'Celebrations':
        return Color(0xFFEC4899); // Hot Pink
      case 'Medical':
        return Colors.red;
      case 'Music':
        return Colors.purple;
      case 'Educational':
        return Color(0xFF6D28D9); // Royal Purple
      case 'Culture':
        return Colors.orange;
      default:
        return Color(0xFF6D28D9);
    }
  }

  void _showFeatureDemo(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Demo Mode'),
        backgroundColor: Color(0xFF6D28D9),
      ),
    );
  }
}

// Zones Screen
class ZonesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Zones'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Zones',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D28D9))),
            SizedBox(height: 16),
            _buildZoneCard(context, 'Student Zone',
                'Get a unique Student ID. Keep your phone private in groups.'),
            _buildZoneCard(context, 'Business Zone',
                'Verified Business IDs build trust in chats.'),
          ],
        ),
      ),
    );
  }

  Widget _buildZoneCard(
      BuildContext context, String title, String description) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D28D9),
                    fontSize: 16)),
            SizedBox(height: 8),
            Text(description, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                String id = title.contains('Student')
                    ? 'STD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}'
                    : 'BIZ-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Generated ID: $id')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF14B8A6), // Teal accent
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Get ID'),
            ),
          ],
        ),
      ),
    );
  }
}

// Pulse Post Model
class PulsePost {
  final String id;
  final String userName;
  final String content;
  final String timeAgo;
  final int likes;
  final int comments;
  final bool isLiked;
  final String? imageUrl;

  PulsePost({
    required this.id,
    required this.userName,
    required this.content,
    required this.timeAgo,
    required this.likes,
    required this.comments,
    required this.isLiked,
    this.imageUrl,
  });
}

// Pulse Screen - Twitter-like sharing feature
class PulseScreen extends StatefulWidget {
  @override
  _PulseScreenState createState() => _PulseScreenState();
}

class _PulseScreenState extends State<PulseScreen> {
  final TextEditingController _postController = TextEditingController();
  List<PulsePost> _posts = [];

  @override
  void initState() {
    super.initState();
    _loadMockPosts();
  }

  void _loadMockPosts() {
    _posts = [
      PulsePost(
        id: '1',
        userName: 'Priya Sharma',
        content:
            'Just finished my morning jog! Nothing beats the fresh air in Bangalore 🌅 #MorningMotivation',
        timeAgo: '2 min ago',
        likes: 12,
        comments: 3,
        isLiked: false,
      ),
      PulsePost(
        id: '2',
        userName: 'Rahul Kumar',
        content:
            'Anyone else excited for the weekend? Planning to visit Lalbagh Botanical Gardens! 🌳',
        timeAgo: '15 min ago',
        likes: 8,
        comments: 2,
        isLiked: true,
      ),
      PulsePost(
        id: '3',
        userName: 'Ananya Patel',
        content:
            'Coffee tastes better when shared with friends ☕ Missing my college gang!',
        timeAgo: '1 hour ago',
        likes: 25,
        comments: 7,
        isLiked: false,
      ),
      PulsePost(
        id: '4',
        userName: 'Vikram Singh',
        content:
            'Just launched my startup! Dreams do come true with hard work 🚀 #Entrepreneurship #MakeInIndia',
        timeAgo: '3 hours ago',
        likes: 47,
        comments: 12,
        isLiked: true,
      ),
      PulsePost(
        id: '5',
        userName: 'Meera Reddy',
        content:
            'Monsoon vibes in Mumbai 🌧️ There\'s something magical about the first rain of the season!',
        timeAgo: '5 hours ago',
        likes: 31,
        comments: 9,
        isLiked: false,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Pulse'),
      body: Column(
        children: [
          // Post Creation Section
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF6D28D9).withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Color(0xFF6D28D9),
                      child: Text('You',
                          style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                    SizedBox(width: 12),
                    Text('Share your thoughts',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6D28D9))),
                  ],
                ),
                SizedBox(height: 12),
                TextField(
                  controller: _postController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'What\'s on your mind?',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF6D28D9)),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.image, color: Color(0xFF14B8A6)),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Image upload - Demo mode')),
                            );
                          },
                        ),
                        IconButton(
                          icon:
                              Icon(Icons.location_on, color: Color(0xFFEC4899)),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Location share - Demo mode')),
                            );
                          },
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _createPost,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6D28D9),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text('Pulse'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Posts Feed
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                return _buildPulsePost(_posts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPulsePost(PulsePost post) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF6D28D9).withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFFEC4899),
                child: Text(post.userName[0],
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.userName,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(post.timeAgo,
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),

          SizedBox(height: 12),

          // Post Content
          Text(
            post.content,
            style: TextStyle(fontSize: 15, height: 1.4),
          ),

          SizedBox(height: 16),

          // Interaction Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInteractionButton(
                icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
                label: '${post.likes}',
                color: post.isLiked ? Colors.red : Colors.grey,
                onTap: () => _toggleLike(post.id),
              ),
              _buildInteractionButton(
                icon: Icons.comment_outlined,
                label: '${post.comments}',
                color: Color(0xFF6D28D9),
                onTap: () => _showComments(post),
              ),
              _buildInteractionButton(
                icon: Icons.share_outlined,
                label: 'Share',
                color: Color(0xFF14B8A6),
                onTap: () => _sharePost(post),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: 4),
            Text(label, style: TextStyle(color: color, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  void _createPost() {
    if (_postController.text.trim().isNotEmpty) {
      setState(() {
        _posts.insert(
            0,
            PulsePost(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              userName: 'You',
              content: _postController.text,
              timeAgo: 'Just now',
              likes: 0,
              comments: 0,
              isLiked: false,
            ));
      });
      _postController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Your pulse has been shared!')),
      );
    }
  }

  void _toggleLike(String postId) {
    setState(() {
      int index = _posts.indexWhere((post) => post.id == postId);
      if (index != -1) {
        _posts[index] = PulsePost(
          id: _posts[index].id,
          userName: _posts[index].userName,
          content: _posts[index].content,
          timeAgo: _posts[index].timeAgo,
          likes: _posts[index].isLiked
              ? _posts[index].likes - 1
              : _posts[index].likes + 1,
          comments: _posts[index].comments,
          isLiked: !_posts[index].isLiked,
        );
      }
    });
  }

  void _showComments(PulsePost post) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text('Comments for ${post.userName}\'s post - Demo mode')),
    );
  }

  void _sharePost(PulsePost post) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sharing ${post.userName}\'s post - Demo mode')),
    );
  }
}

// REPLACE your existing SettingsScreen class with this:
class SettingsScreen extends StatefulWidget {
  final Function(double) onFontSizeChanged;

  const SettingsScreen({Key? key, required this.onFontSizeChanged})
      : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedFontSize = 'Normal';
  final Map<String, double> _fontSizes = {
    'Small': 12.0,
    'Normal': 16.0,
    'Large': 20.0,
    'Extra Large': 24.0,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'VYANA', subtitle: 'Settings'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Section
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF6D28D9),
                    child: Text('U',
                        style: TextStyle(fontSize: 24, color: Colors.white)),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('User Name',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6D28D9))),
                        Text('+91 9876543210',
                            style: TextStyle(color: Colors.grey)),
                        Text('Tap to add bio',
                            style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Edit',
                        style: TextStyle(color: Color(0xFFEC4899))),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // App Preferences Section
            _buildSettingsSection('App Preferences', [
              ListTile(
                leading: Text('🔤', style: TextStyle(fontSize: 20)),
                title: Text('Font Size',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(
                    '$_selectedFontSize (${_fontSizes[_selectedFontSize]!.toInt()}sp)',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
                trailing: DropdownButton<String>(
                  value: _selectedFontSize,
                  underline: SizedBox(),
                  items: _fontSizes.keys.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedFontSize = newValue;
                      });

                      print(
                          'DEBUG: Changing font to $newValue (${_fontSizes[newValue]!}sp)'); // ADD THIS
                      widget.onFontSizeChanged(_fontSizes[newValue]!);

                      // Apply font size globally through callback
                      widget.onFontSizeChanged(_fontSizes[newValue]!);

                      _showFontSizeDialog();
                    }
                  },
                ),
              ),
            ]),

            // Account Settings
            _buildSettingsSection('Account', [
              _buildSettingTile('🔐', 'Security & Notifications',
                  'Two-step verification, security alerts'),
              _buildSettingTile(
                  '📱', 'Change Number', 'Transfer account to new number'),
            ]),

            // Privacy Settings
            _buildSettingsSection('Privacy', [
              _buildSettingTile(
                  '🚫', 'Blocked Contacts', 'Manage blocked users'),
              _buildSettingTile(
                  '⏰', 'Disappearing Messages', 'Set default message timer'),
            ]),

            SizedBox(height: 20),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Logout functionality - Demo mode')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFontSizeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Font Size Applied! ✨'),
          content: Text(
              'Font size changed to $_selectedFontSize globally. Check other screens to see the changes!'),
          actions: [
            TextButton(
              child:
                  Text('Awesome!', style: TextStyle(color: Color(0xFF6D28D9))),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> items) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D28D9))),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildSettingTile(String icon, String title, String subtitle) {
    return ListTile(
      leading: Text(icon, style: TextStyle(fontSize: 20)),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle:
          Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey)),
      trailing:
          Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF14B8A6)),
      onTap: () {},
    );
  }
}

// Add this BEFORE your _LoginScreenState class
class LoginScreen extends StatefulWidget {
  final VoidCallback onLogin;

  const LoginScreen({Key? key, required this.onLogin}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Add this right before the LoginScreen class

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;
  bool _isLoading = false;

  // Focus nodes for better input handling
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  // Animation controllers for youthful effects
  late AnimationController _buttonAnimationController;
  late AnimationController _floatingAnimationController;
  late AnimationController _logoAnimationController;

  late Animation<double> _buttonScaleAnimation;
  late Animation<double> _floatingAnimation;
  late Animation<double> _logoRotationAnimation;

  @override
  void initState() {
    super.initState();

    // Button press animation
    _buttonAnimationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _buttonAnimationController,
      curve: Curves.easeInOut,
    ));

    // Floating animation for stats
    _floatingAnimationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    _floatingAnimation = Tween<double>(
      begin: 0.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _floatingAnimationController,
      curve: Curves.easeInOut,
    ));

    // Logo rotation animation
    _logoAnimationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    _logoRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.linear,
    ));
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _buttonAnimationController.dispose();
    _floatingAnimationController.dispose();
    _logoAnimationController.dispose();
    super.dispose();
  }

  // Dynamic password strength with youthful colors
  String _getPasswordStrength(String password) {
    if (password.isEmpty) return '';
    if (password.length < 6) return 'Weak 😕';
    if (password.length < 10) return 'Good 😊';
    return 'Strong 🔥';
  }

  Color _getPasswordStrengthColor(String strength) {
    if (strength.contains('Weak')) return Colors.red;
    if (strength.contains('Good')) return const Color(0xFFEC4899); // Hot Pink
    if (strength.contains('Strong')) return const Color(0xFF14B8A6); // Teal
    return Colors.transparent;
  }

  void _handleLogin() async {
    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter phone number or Vyana ID')),
      );
      return;
    }

    if (_passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your password')),
      );
      return;
    }

    _buttonAnimationController.forward();
    await Future.delayed(const Duration(milliseconds: 150));
    _buttonAnimationController.reverse();

    setState(() {
      _isLoading = true;
    });

    // Simulate login process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Welcome to Vyana! 🌬️')),
    );

    // Call the onLogin callback to navigate to the main app
    widget.onLogin();

    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF), // Soft Lavender
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Purple Section with Animated Gradient
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6D28D9), // Royal Purple
                      Color(0xFF8B5CF6), // Lighter Purple
                      Color(0xFFEC4899), // Hot Pink
                    ],
                    stops: [0.0, 0.6, 1.0],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Animated Vyana Logo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RotationTransition(
                          turns: _logoRotationAnimation,
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF14B8A6), // Teal
                                  Colors.white,
                                ],
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.3),
                                  blurRadius: 15,
                                  spreadRadius: 3,
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                'व्यान',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF6D28D9), // Royal Purple
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Vyana',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -1,
                              ),
                            ),
                            Text(
                              'व्यान',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // Connect with India with fun emojis
                    const Text(
                      'Connect with',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'India',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          '🇮🇳✨',
                          style: TextStyle(fontSize: 32),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // Fun tagline
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Text(
                        'Life Force • Everywhere • Breathe Free! 🌬️',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Animated Stats Row
                    AnimatedBuilder(
                      animation: _floatingAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _floatingAnimation.value),
                          child: Container(
                            padding: const EdgeInsets.all(25),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0.2),
                                  const Color(0xFF14B8A6)
                                      .withOpacity(0.3), // Teal
                                ],
                              ),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1.5,
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '50M+',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    Text(
                                      'Cool Users 😎',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text(
                                      '99.9%',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    Text(
                                      'Always On ⚡',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Icon(
                                      Icons.security_rounded,
                                      color: Colors.white,
                                      size: 28,
                                    ),
                                    Text(
                                      'Fort Knox 🔒',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Login Form Section with Modern Design
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome back with gradient text effect
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [
                          Color(0xFF6D28D9), // Royal Purple
                          Color(0xFFEC4899), // Hot Pink
                        ],
                      ).createShader(bounds),
                      child: const Text(
                        'Welcome back! 👋',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Ready to breathe life into your connections? Let\'s flow! 🌬️',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Phone Field with Modern Design
                    const Text(
                      'Phone or Vyana ID 📱',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF6D28D9), // Royal Purple
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      decoration: BoxDecoration(
                        gradient: _phoneFocus.hasFocus
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF6D28D9), // Royal Purple
                                  Color(0xFFEC4899), // Hot Pink
                                ],
                              )
                            : null,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: _phoneFocus.hasFocus
                          ? const EdgeInsets.all(2)
                          : EdgeInsets.zero,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: _phoneFocus.hasFocus
                                  ? const Color(0xFF6D28D9).withOpacity(0.3)
                                  : Colors.black.withOpacity(0.1),
                              blurRadius: _phoneFocus.hasFocus ? 15 : 8,
                              spreadRadius: _phoneFocus.hasFocus ? 3 : 1,
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _phoneController,
                          focusNode: _phoneFocus,
                          keyboardType: TextInputType.phone,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Enter your phone or Vyana ID',
                            hintStyle: TextStyle(
                              color: Color(0xFF9CA3AF),
                              fontWeight: FontWeight.w500,
                            ),
                            prefixIcon: Icon(
                              Icons.phone_android_rounded,
                              color: Color(0xFF14B8A6), // Teal
                              size: 24,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 20,
                              horizontal: 20,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Password Field with Strength Meter
                    const Text(
                      'Password 🔐',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF6D28D9), // Royal Purple
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      decoration: BoxDecoration(
                        gradient: _passwordFocus.hasFocus
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFFEC4899), // Hot Pink
                                  Color(0xFF14B8A6), // Teal
                                ],
                              )
                            : null,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: _passwordFocus.hasFocus
                          ? const EdgeInsets.all(2)
                          : EdgeInsets.zero,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: _passwordFocus.hasFocus
                                  ? const Color(0xFFEC4899).withOpacity(0.3)
                                  : Colors.black.withOpacity(0.1),
                              blurRadius: _passwordFocus.hasFocus ? 15 : 8,
                              spreadRadius: _passwordFocus.hasFocus ? 3 : 1,
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          obscureText: !_isPasswordVisible,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          onChanged: (value) {
                            setState(() {}); // Update password strength
                          },
                          decoration: InputDecoration(
                            hintText: 'Enter your super secret password',
                            hintStyle: const TextStyle(
                              color: Color(0xFF9CA3AF),
                              fontWeight: FontWeight.w500,
                            ),
                            prefixIcon: const Icon(
                              Icons.lock_rounded,
                              color: Color(0xFF6D28D9), // Royal Purple
                              size: 24,
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                                HapticFeedback.lightImpact();
                              },
                              icon: Icon(
                                _isPasswordVisible
                                    ? Icons.visibility_off_rounded
                                    : Icons.visibility_rounded,
                                color: const Color(0xFFEC4899), // Hot Pink
                              ),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 20,
                              horizontal: 20,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Password Strength Indicator with Fun Emojis
                    if (_passwordController.text.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _getPasswordStrengthColor(
                            _getPasswordStrength(_passwordController.text),
                          ).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'Password Strength: ',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              _getPasswordStrength(_passwordController.text),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _getPasswordStrengthColor(
                                  _getPasswordStrength(
                                      _passwordController.text),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 25),

                    // Remember Me & Forgot Password with Modern Style
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: _rememberMe
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF6D28D9), // Royal Purple
                                      Color(0xFFEC4899), // Hot Pink
                                    ],
                                  )
                                : null,
                            borderRadius: BorderRadius.circular(6),
                            border: !_rememberMe
                                ? Border.all(color: Colors.grey[300]!, width: 2)
                                : null,
                          ),
                          child: Checkbox(
                            value: _rememberMe,
                            onChanged: (value) {
                              setState(() {
                                _rememberMe = value ?? false;
                              });
                              HapticFeedback.lightImpact();
                            },
                            activeColor: Colors.transparent,
                            checkColor: Colors.white,
                            side: BorderSide.none,
                          ),
                        ),
                        const Text(
                          'Remember me 💭',
                          style: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            print('Forgot password');
                          },
                          child: const Text(
                            'Forgot password? 🤔',
                            style: TextStyle(
                              color: Color(0xFFEC4899), // Hot Pink
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    // Super Animated Sign In Button
                    ScaleTransition(
                      scale: _buttonScaleAnimation,
                      child: Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF6D28D9), // Royal Purple
                              Color(0xFFEC4899), // Hot Pink
                              Color(0xFF14B8A6), // Teal
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6D28D9).withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.air_rounded,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      'BREATHE IN! 🌬️',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Biometric Login with Fun Style
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFF14B8A6).withOpacity(0.1), // Teal
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: TextButton.icon(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            print('Biometric login');
                          },
                          icon: const Icon(
                            Icons.fingerprint_rounded,
                            color: Color(0xFF14B8A6), // Teal
                            size: 28,
                          ),
                          label: const Text(
                            'Quick Login with Touch ID 👆',
                            style: TextStyle(
                              color: Color(0xFF14B8A6), // Teal
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Modern Divider
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Color(0xFFE5E7EB),
                                  Colors.transparent,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'or connect with 🌟',
                            style: TextStyle(
                              color: Color(0xFF6B7280),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Color(0xFFE5E7EB),
                                  Colors.transparent,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Social Login Buttons with Modern Style
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: OutlinedButton.icon(
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                print('Google sign in');
                              },
                              icon: const Icon(
                                Icons.g_mobiledata_rounded,
                                color: Color(0xFF4285F4),
                                size: 32,
                              ),
                              label: const Text(
                                'Google',
                                style: TextStyle(
                                  color: Color(0xFF374151),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: OutlinedButton.icon(
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                print('Facebook sign in');
                              },
                              icon: const Icon(
                                Icons.facebook_rounded,
                                color: Color(0xFF1877F2),
                                size: 28,
                              ),
                              label: const Text(
                                'Facebook',
                                style: TextStyle(
                                  color: Color(0xFF374151),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
