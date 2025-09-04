import 'package:timeago/timeago.dart' as timeago;

class Post {
  final String id;
  final String username;
  final String content;
  final DateTime createdAt;
  int likes;
  List<Post> replies;

  Post({
    required this.id,
    required this.username,
    required this.content,
    required this.createdAt,
    this.likes = 0,
    List<Post>? replies,
  }) : replies = replies ?? [];

  String get timeAgo => timeago.format(createdAt);
}
