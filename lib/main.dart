import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/post_providers.dart';
import 'screens/feed_screen.dart';

void main() {
  runApp(const TwitterApp());
}

class TwitterApp extends StatelessWidget {
  const TwitterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PostProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Twitter',
        home: const FeedScreen(),
      ),
    );
  }
}
