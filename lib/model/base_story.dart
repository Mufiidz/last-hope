abstract class BaseStory {
  final String content;
  final String username;
  final DateTime? createdAt;
  final List<String> imageUrls;

  new({
    required this.content,
    required this.username,
    required this.createdAt,
    required this.imageUrls,
  });
}
