# Flutter Mini Twitter Clone 🐦

## 📌 Goal
This project was built to understand the difference between **Stateless vs Stateful Widgets**, and to implement **state management (Provider)** so the UI can update reactively.  

## 📱 Short Description
A simple Flutter application with core features:
- Post a new tweet.
- Like a post.
- View post details.
- Add replies to a post.
- Navigate between screens using `Navigator`.

This app mimics a **simple Twitter timeline**.

---

## ⚙️ Technical Requirements
- ✅ **MaterialApp + Navigator** (2 screens: Feed & Post Detail).  
- ✅ **Small data model** (`Post`).  
- ✅ **Provider (ChangeNotifier)** as state management.  
- ✅ **1 custom widget** (`PostItem`, `RepliesItem`).  
- ✅ **ListView** to display list of posts & replies.  
- ✅ Code structure separated into:
  - `main.dart`
  - `models/post.dart`
  - `providers/post_provider.dart`
  - `widgets/post_item.dart`, `widgets/replies_item.dart`
  - `screens/feed_screen.dart`, `screens/post_detail_screen.dart`

---

## 🗂 Folder Structure
```
lib/
├── main.dart
├── models/
│   └── post.dart
├── providers/
│   └── post_providers.dart
├── widgets/
│   ├── post_item.dart
│   └── replies_item.dart
└── screens/
    ├── feed_screen.dart
    └── post_detail_screen.dart
```

---

## 🧩 Data Model
```dart
class Post {
  final String id;
  final String username;
  final String content;
  final DateTime createdAt;
  int likes;
  List<Post> replies; // nested replies

  Post({
    required this.id,
    required this.username,
    required this.content,
    required this.createdAt,
    this.likes = 0,
    this.replies = const [],
  });
}
```

---

## 🔄 State Management
Using **Provider (ChangeNotifier)**:  

```dart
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
```
---

## 🎥 Demo
1. Add a new post → appears in the timeline.  
2. Like a post → like count increases.  
3. Tap a post → navigates to Post Detail.  
4. Add a reply → displayed under the post.  



---

## 📊 Evaluation Criteria
- ✅ Core functionality works (2 screens, state updates).  
- ✅ State management using Provider.  
- ✅ Clean file structure.  
- ✅ Basic UI layout is consistent.  
- ✅ README with description & diagram.  
- ⭐ Bonus: replies feature.  

---