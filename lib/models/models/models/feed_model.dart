class FeedModel {
  final String id;
  final String title;
  final String where;
  final String time;
  final String tag;

  FeedModel({
    required this.id,
    required this.title,
    required this.where,
    required this.time,
    required this.tag,
  });

  factory FeedModel.fromJson(Map<String, dynamic> json) {
    return FeedModel(
      id: json['id'],
      title: json['title'],
      where: json['where'],
      time: json['time'],
      tag: json['tag'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'where': where,
      'time': time,
      'tag': tag,
    };
  }
}
