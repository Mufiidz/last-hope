import 'package:dart_mappable/dart_mappable.dart';

import '../utils/default_value.dart';
import 'user.dart';

part 'story_feed.mapper.dart';

@MappableClass()
class StoryFeed with StoryFeedMappable {
  final String id;
  final String content;
  final int replyCount;
  final int likesCount;
  final User author;
  final List<String> attachments;
  final DateTime? createdAt;

  const StoryFeed({
    required this.id,
    required this.content,
    this.replyCount = kZeroInt,
    this.likesCount = kZeroInt,
    this.author = const User.empty(),
    this.attachments = const [],
    this.createdAt,
  });
}
