// lib/services/pulse_service.dart
import '../models/pulse_post_model.dart';
import 'storage_service.dart';

class PulseService {
  static Future<List<PulsePost>> getPosts() async {
    final postsData = await StorageService.getData<List>('khabar_pulse_posts');
    if (postsData != null) {
      return postsData.map((json) => PulsePost.fromJson(json)).toList();
    }
    return _getDefaultPosts();
  }

  static Future<void> savePosts(List<PulsePost> posts) async {
    final postsJson = posts.map((post) => post.toJson()).toList();
    await StorageService.saveData('khabar_pulse_posts', postsJson);
  }

  static Future<void> createPost(String content, String userName) async {
    final posts = await getPosts();
    final newPost = PulsePost(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userName: userName,
      content: content,
      timeAgo: 'Just now',
      likes: 0,
      comments: 0,
      isLiked: false,
    );

    posts.insert(0, newPost);
    await savePosts(posts);
  }

  static Future<void> toggleLike(String postId) async {
    final posts = await getPosts();
    final postIndex = posts.indexWhere((post) => post.id == postId);
    if (postIndex != -1) {
      final post = posts[postIndex];
      posts[postIndex] = PulsePost(
        id: post.id,
        userName: post.userName,
        content: post.content,
        timeAgo: post.timeAgo,
        likes: post.isLiked ? post.likes - 1 : post.likes + 1,
        comments: post.comments,
        isLiked: !post.isLiked,
      );
      await savePosts(posts);
    }
  }

  static List<PulsePost> _getDefaultPosts() {
    return [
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
      // Add more default posts...
    ];
  }
}
