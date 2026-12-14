import 'package:dart_mappable/dart_mappable.dart';

import '../picked_file_item.dart';
import 'story_request.dart';

part 'post_story_request.mapper.dart';

@MappableClass()
class PostStoryRequest with PostStoryRequestMappable {
  final StoryRequest story;
  final List<PickedFileItem> pickedFiles;

  new({
    required this.story,
    this.pickedFiles = const [],
  });
}
