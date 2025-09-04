import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';
import '../providers/post_providers.dart';
import '../screens/post_detail_screen.dart';

class PostItem extends StatelessWidget {
  final Post post;
  final int index;

  const PostItem({
    super.key,
    required this.post,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final postProvider = context.watch<PostProvider>();



    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PostDetailScreen(post: post, index: index),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              backgroundColor: Colors.black,
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "@${post.username}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                  "Created at ${post.timeAgo}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 8
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(post.content),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.thumb_up_alt_outlined, size: 20),
                        onPressed: () => postProvider.likePost(index),
                      ),
                      Text("${post.likes}"),
                      const SizedBox(width: 10),
                      IconButton(
                        icon: const Icon(Icons.comment_outlined, size: 20),
                        onPressed: () {},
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
