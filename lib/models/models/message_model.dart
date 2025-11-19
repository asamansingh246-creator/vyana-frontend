class MessageModel {
  final String id;
  final bool isMe;
  final String text;
  final DateTime timestamp;
  final bool isSecret;

  MessageModel({
    required this.id,
    required this.isMe,
    required this.text,
    required this.timestamp,
    this.isSecret = false,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'],
      isMe: json['me'],
      text: json['text'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['ts']),
      isSecret: json['isSecret'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'me': isMe,
      'text': text,
      'ts': timestamp.millisecondsSinceEpoch,
      'isSecret': isSecret,
    };
  }
}
