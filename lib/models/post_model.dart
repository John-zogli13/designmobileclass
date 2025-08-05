class Post {
  final String id;
  final String title;
  final String author;
  final int views;
  final int likes;
  final int comments;
  final String imageUrl;
  final String category;

  Post({
    required this.id,
    required this.title,
    required this.author,
    required this.views,
    required this.likes,
    required this.comments,
    required this.imageUrl,
    required this.category,
  });
}

class Comment {
  final String id;
  final String author;
  final String content;
  final DateTime timestamp;
  final String avatar;

  Comment({
    required this.id,
    required this.author,
    required this.content,
    required this.timestamp,
    required this.avatar,
  });
}
