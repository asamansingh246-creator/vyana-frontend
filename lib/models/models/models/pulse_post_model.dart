// lib/models/pulse_post_model.dart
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'content': content,
      'timeAgo': timeAgo,
      'likes': likes,
      'comments': comments,
      'isLiked': isLiked,
      'imageUrl': imageUrl,
    };
  }

  factory PulsePost.fromJson(Map<String, dynamic> json) {
    return PulsePost(
      id: json['id'],
      userName: json['userName'],
      content: json['content'],
      timeAgo: json['timeAgo'],
      likes: json['likes'],
      comments: json['comments'],
      isLiked: json['isLiked'],
      imageUrl: json['imageUrl'],
    );
  }
}
