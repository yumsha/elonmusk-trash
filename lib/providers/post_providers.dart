import 'package:flutter/foundation.dart';
import '../models/post.dart';

class PostProvider with ChangeNotifier {
  final List<Post> _posts = [];

  List<Post> get posts => _posts;

  void addPost(String username, String content) {
    final newPost = Post(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      content: content,
      createdAt: DateTime.now(),
    );
    _posts.insert(0, newPost);
    notifyListeners();
  }

  void likePost(int index) {
    _posts[index].likes++;
    notifyListeners();
  }


  void addReply(int postIndex, String username, String content) {
    final reply = Post(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      content: content,
      createdAt: DateTime.now(),
    );
    _posts[postIndex].replies.add(reply);
    notifyListeners();
  }
}
