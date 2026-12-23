import 'package:dart_mappable/dart_mappable.dart';

import '../utils/default_value.dart';
import 'base_story.dart';
import 'user.dart';

part 'story_feed.mapper.dart';

// TODO : Better use this or Story
@MappableClass()
class StoryFeed with StoryFeedMappable implements BaseStory {
  final String id;
  final int replyCount;
  final int likesCount;
  final User author;
  @override
  final String content;
  final List<String> attachments;
  @override
  final DateTime? createdAt;

  StoryFeed({
    required this.id,
    required this.content,
    this.replyCount = kZeroInt,
    this.likesCount = kZeroInt,
    this.author = const User.empty(),
    this.attachments = const [],
    this.createdAt,
  });

  @override
  String get username => author.username;

  @override
  List<String> get imageUrls => attachments;
}
