import 'package:dart_mappable/dart_mappable.dart';

import '../../utils/default_value.dart';
import '../base_data.dart';
import '../user.dart';

part 'story_response.mapper.dart';

@MappableClass()
class StoryResponse extends BaseData with StoryResponseMappable {
  final String collectionId;
  final String collectionName;
  final String content;
  final List<String> attachments;
  final User author;
  final int replyCount;
  final int likesCount;

  StoryResponse({
    super.id = kEmptyString,
    this.collectionId = kEmptyString,
    this.collectionName = kEmptyString,
    this.content = kEmptyString,
    this.attachments = const [],
    this.author = const User.empty(),
    this.replyCount = kZeroInt,
    this.likesCount = kZeroInt,
    super.updated,
    super.created,
  });
}
