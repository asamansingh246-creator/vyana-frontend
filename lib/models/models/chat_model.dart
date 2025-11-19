class ChatModel {
  final String id;
  final String name;
  final String section;
  final String lastMessage;
  final String time;
  final int unread;
  final bool online;
  final bool isGroup;
  final int? members;

  ChatModel({
    required this.id,
    required this.name,
    required this.section,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.online,
    this.isGroup = false,
    this.members,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'],
      name: json['name'],
      section: json['section'],
      lastMessage: json['lastMessage'],
      time: json['time'],
      unread: json['unread'],
      online: json['online'],
      isGroup: json['isGroup'] ?? false,
      members: json['members'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'section': section,
      'lastMessage': lastMessage,
      'time': time,
      'unread': unread,
      'online': online,
      'isGroup': isGroup,
      'members': members,
    };
  }
}
