import 'package:dart_mappable/dart_mappable.dart';

import '../utils/default_value.dart';
import 'attachment.dart';
import 'base_story.dart';

part 'story.mapper.dart';

// TODO : Better use this or StoryFeed
@MappableClass()
class Story with StoryMappable implements BaseStory {
  final String id;
  final CreatorStory creator;
  final List<Attachment> attachments;
  @override
  final String content;
  @override
  final DateTime? createdAt;

  new({
    required this.content,
    this.id = kEmptyString,
    this.creator = const CreatorStory(),
    this.attachments = const [],
    this.createdAt,
  });

  @override
  List<String> get imageUrls => attachments.map((e) => e.content).toList();

  @override
  String get username => creator.username;
}

@MappableClass()
class CreatorStory with CreatorStoryMappable {
  final String id;
  final String username;
  final String name;

  const new({
    this.id = kEmptyString,
    this.username = kEmptyString,
    this.name = kEmptyString,
  });
}
