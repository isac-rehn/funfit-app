class Post {
  final String id;
  final String username;
  final String profileImage;
  final String time;
  final String content;
  final List<Comment> comments;

  Post({
    required this.id,
    required this.username,
    required this.profileImage,
    required this.time,
    required this.content,
    required this.comments,
  });
}

class Comment {
  final String id;
  final String username;
  final String profileImage;
  final String time;
  final String content;

  Comment({
    required this.id,
    required this.username,
    required this.profileImage,
    required this.time,
    required this.content,
  });
}
